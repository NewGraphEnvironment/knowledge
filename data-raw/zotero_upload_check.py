#!/usr/bin/env python3
"""
data-raw/zotero_upload_check.py
---------------------------------------------------------------------------
Checks 0153's upload() and 0270's PDF handling against an in-memory fake of the
group library, with no network (#286, #278). Run from the repo root:

    python3 data-raw/zotero_upload_check.py

It loads 0270 as a module (which loads 0153 as `m270.z`), replaces `m270.z.api` and
`m270.z.fetch` with the fake, and stubs `urllib.request.urlopen` so the S3 step reaches
the fake and any other URL raises. The fake follows the Web API as measured on
2026-12-03: `/items/<key>/children` omits trashed children, and an attachment holds an
`md5` only once its file is registered.

Cases:
  (a) a 4xx at the file-authorization step, (b) an S3 HTTPError, (c) a registration
      refused with a 4xx and (d) an S3 URLError (dropped connection) each return a status
      that is not a success and leave the attachment upload() created in the trash;
  (e) a registration that returns 412 while the attachment holds the bytes' md5 (a
      retried call whose first try landed) returns `uploaded` and trashes nothing;
  (f) an item holding an empty PDF attachment from an earlier failure ends ensure()
      with exactly one live PDF attachment, holding an md5;
  (g) a trashed child PDF with an md5 does not count as a PDF present;
  (h) a dry run writes nothing and names the attachment it would trash;
  (i) a trash that fails gives an upper-case TRASH-FAIL step, in upload() and ensure();
  (j) crossref_item() decodes an entity in a deposited container-title;
  (k) an empty attachment named unlike every stored PDF (another document), (l) one added
      within EMPTY_AGE (an upload in flight) and (m) one titled unlike its file name (the
      desktop client's or the Connector's) are kept;
  (n) a read-back that fails leaves the attachment, saying UNREAD, and trashes nothing;
  (o) an attachment that comes to hold the bytes' md5 between the read-back and the
      trash's own read is not trashed, and the upload reads `uploaded`;
  (p) a registration answered with a 5xx and (q) one whose connection drops after it was
      sent leave the attachment, saying UNSETTLED: the server may still commit it;
  (r) a 502 at authorization and (s) a connection dropped there do the same (authorization
      attaches a file through the server's md5 dedup);
  (t) an empty attachment that comes to hold a file after ensure() listed it is kept.

Exit status 1 when any case fails.
---------------------------------------------------------------------------
"""
import datetime, hashlib, importlib.util, io, json, os, sys, traceback, urllib.error, urllib.parse, urllib.request

ROOT = os.path.normpath(os.path.join(os.path.dirname(os.path.abspath(__file__)), ".."))
os.environ["ZOTERO_API_KEY"] = "dummy-key-for-the-fake"     # 0153 reads a key at load; no call leaves this process

_spec = importlib.util.spec_from_file_location("m270", os.path.join(ROOT, "scripts", "0270-habitat-collection-build.py"))
m270 = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(m270)
z = m270.z
BASE = z.BASE
S3 = "https://s3.fake.invalid/upload"
PDF = b"%PDF-1.4 fake bytes " + b"x" * 600
NOW = datetime.datetime.now(datetime.timezone.utc)
OLD = (NOW - datetime.timedelta(days=2)).strftime("%Y-%m-%dT%H:%M:%SZ")
RECENT = (NOW - datetime.timedelta(minutes=5)).strftime("%Y-%m-%dT%H:%M:%SZ")


class Fake:
    """The group library: items by key, each {"key", "version", "data"}. `fail` maps a step
    name to what that step does instead of succeeding."""

    def __init__(self, fail=None):
        self.items, self.n, self.writes, self.fail = {}, 0, [], dict(fail or {})
        self.pending = {}                     # attachment key -> md5 sent at authorization
        self.gets = {}                        # attachment key -> GETs served
        self.fill = {}                        # key -> md5 that lands on it at its next single-item GET

    def add(self, data):
        self.n += 1
        key = "K%07d" % self.n
        self.items[key] = {"key": key, "version": 1, "data": dict(data, key=key)}
        return key

    def children(self, parent):
        return [it for it in self.items.values()
                if it["data"].get("parentItem") == parent and not it["data"].get("deleted")]

    def api(self, method, url, data=None, headers=None, raw=False, tries=6):
        path = url[len(BASE):].split("?")[0]
        parts = path.strip("/").split("/")
        if method != "GET":
            self.writes.append((method, path))
        if method == "GET" and len(parts) == 2:
            it = self.items.get(parts[1])
            if not it:
                return 404, b"Not found"
            n = self.gets[parts[1]] = self.gets.get(parts[1], 0) + 1
            if parts[1] in self.fill:
                it["data"]["md5"] = self.fill.pop(parts[1])
            if it["data"].get("itemType") == "attachment" and parts[1] in self.pending:
                if self.fail.get("readback") == "fail" and n == 1:
                    return 500, b"server error"
                if self.fail.get("readback") == "late" and n == 2:   # the file shows up after the first read
                    it["data"]["md5"] = self.pending[parts[1]]
            return 200, json.dumps(it).encode()
        if method == "GET" and len(parts) == 3 and parts[2] == "children":
            return 200, json.dumps(self.children(parts[1])).encode()
        if method == "POST" and parts == ["items"]:
            key = self.add(dict(data[0], dateAdded=NOW.strftime("%Y-%m-%dT%H:%M:%SZ")))
            return 200, json.dumps({"successful": {"0": {"key": key}}}).encode()
        if method == "PATCH" and len(parts) == 2:
            if "patch" in self.fail:
                return self.fail["patch"], b"patch refused"
            it = self.items[parts[1]]
            if headers.get("If-Unmodified-Since-Version") != str(it["version"]):
                return 412, b"version"
            it["data"].update(data)
            it["version"] += 1
            return 204, b""
        if method == "POST" and len(parts) == 3 and parts[2] == "file":
            key, body = parts[1], urllib.parse.parse_qs(data.decode())
            if "upload" not in body:                               # authorization
                if self.fail.get("auth") == "raise":
                    raise ConnectionResetError("connection reset after the request was sent")
                if "auth" in self.fail:
                    return self.fail["auth"], b"server error"
                self.pending[key] = body["md5"][0]
                return 200, json.dumps({"url": S3, "prefix": "", "suffix": "", "contentType": "x",
                                        "uploadKey": "UK-" + key}).encode()
            mode = self.fail.get("register")                      # registration
            if mode == "raise":
                raise ConnectionResetError("connection reset after the request was sent")
            if mode == "landed-412":                               # the first try landed, the retry reads 412
                self.items[key]["data"]["md5"] = self.pending[key]
                return 412, b"If-None-Match: * set but file exists"
            if mode:
                return mode, b"registration refused"
            self.items[key]["data"]["md5"] = self.pending[key]
            return 204, b""
        raise AssertionError(f"fake: unexpected {method} {url}")

    def urlopen(self, req, *a, **k):
        url = req.full_url if hasattr(req, "full_url") else req
        if url != S3:
            raise AssertionError(f"network call outside the fake: {url}")
        mode = self.fail.get("s3")
        if mode == "http":
            raise urllib.error.HTTPError(url, 403, "Forbidden", {}, io.BytesIO(b""))
        if mode == "url":
            raise urllib.error.URLError("connection reset by peer")
        return io.BytesIO(b"")

    def fetch(self, url, timeout=90):
        if url.startswith("https://api.crossref.org/works/"):
            return json.dumps(self.crossref).encode()
        raise AssertionError(f"fetch outside the fake: {url}")


def install(fake):
    z.api, z.fetch, urllib.request.urlopen = fake.api, fake.fetch, fake.urlopen


def parent(fake):
    return fake.add({"itemType": "journalArticle", "title": "A work", "collections": ["COLL"]})


def pdf_attachment(fake, par, md5=None, deleted=False, filename="a.pdf", title=None, added=OLD):
    d = {"itemType": "attachment", "parentItem": par, "linkMode": "imported_file",
         "contentType": "application/pdf", "filename": filename,
         "title": filename if title is None else title, "dateAdded": added}
    if md5:
        d["md5"] = md5
    if deleted:
        d["deleted"] = 1
    return fake.add(d)


def live_pdfs(fake, par):
    return [it["data"] for it in fake.children(par)
            if it["data"].get("itemType") == "attachment" and it["data"].get("contentType") == "application/pdf"]


def created_attachments(fake, par):
    return [it["data"] for it in fake.items.values() if it["data"].get("parentItem") == par]


def failed_upload(fail):
    def case():
        fake = Fake(fail)
        install(fake)
        par = parent(fake)
        res = z.upload(par, PDF, "a.pdf")
        made = created_attachments(fake, par)
        assert res not in ("uploaded", "exists"), f"upload returned {res!r}"
        assert len(made) == 1, f"{len(made)} attachments created"
        assert made[0].get("deleted"), f"the attachment upload() created is live after {res!r}"
        assert "trashed" in res, f"the status does not say the attachment was trashed: {res!r}"
        return res
    return case


def case_e():
    fake = Fake({"register": "landed-412"})
    install(fake)
    par = parent(fake)
    res = z.upload(par, PDF, "a.pdf")
    made = created_attachments(fake, par)
    assert res == "uploaded", f"upload returned {res!r}"
    assert not made[0].get("deleted"), "a landed upload was trashed"
    return res


def case_f():
    fake = Fake()
    install(fake)
    par = parent(fake)
    empty = pdf_attachment(fake, par)
    steps = m270.ensure(par, "COLL", False, lambda: ("a.pdf", PDF))
    pdfs = live_pdfs(fake, par)
    assert len(pdfs) == 1 and pdfs[0].get("md5"), f"live PDF attachments after ensure(): {pdfs}"
    assert fake.items[empty]["data"].get("deleted"), "the empty attachment is still live"
    assert f"trashed empty {empty}" in steps, f"steps do not name the trash: {steps}"
    # an item whose PDF is present and that also holds an empty one gets the same cleanup
    par2 = parent(fake)
    pdf_attachment(fake, par2, md5=hashlib.md5(PDF).hexdigest())
    empty2 = pdf_attachment(fake, par2)
    steps2 = m270.ensure(par2, "COLL", False, lambda: None)
    assert fake.items[empty2]["data"].get("deleted"), f"empty beside a stored PDF still live: {steps2}"
    assert steps2[:2] == ["member", "pdf present"], steps2
    return "; ".join(steps + steps2)


def case_g():
    fake = Fake()
    install(fake)
    par = parent(fake)
    pdf_attachment(fake, par, md5=hashlib.md5(PDF).hexdigest(), deleted=True)
    assert not m270.has_pdf(par), "a trashed PDF counts as present"
    return "trashed PDF not counted"


def case_h():
    fake = Fake()
    install(fake)
    par = parent(fake)
    empty = pdf_attachment(fake, par)
    steps = m270.ensure(par, "COLL", True, lambda: ("a.pdf", PDF))
    par2 = parent(fake)
    pdf_attachment(fake, par2, md5=hashlib.md5(PDF).hexdigest())
    empty2 = pdf_attachment(fake, par2)
    steps2 = m270.ensure(par2, "COLL", True, lambda: None)
    assert not fake.writes, f"a dry run wrote: {fake.writes}"
    assert f"would trash empty {empty}" in steps, steps
    assert f"would trash empty {empty2}" in steps2, steps2
    return "; ".join(steps + steps2)


def case_i():
    fake = Fake({"auth": 403, "patch": 500})
    install(fake)
    par = parent(fake)
    res = z.upload(par, PDF, "a.pdf")
    assert "TRASH-FAIL" in res, f"upload returned {res!r}"
    fake2 = Fake({"patch": 500})
    install(fake2)
    par2 = parent(fake2)
    pdf_attachment(fake2, par2, md5=hashlib.md5(PDF).hexdigest())
    empty = pdf_attachment(fake2, par2)
    steps = m270.ensure(par2, "COLL", False, lambda: None)
    assert f"TRASH-FAIL {empty}" in steps, steps
    return f"{res}; " + "; ".join(steps)


def case_j():
    fake = Fake()
    fake.crossref = {"message": {"title": ["A title"], "author": [], "issued": {"date-parts": [[2007]]},
                                 "container-title": ["Computational Statistics &amp; Data Analysis"]}}
    install(fake)
    got = m270.crossref_item("10.0000/fake")["publicationTitle"]
    assert got == "Computational Statistics & Data Analysis", repr(got)
    return got


def kept(**kw):
    def case():
        fake = Fake()
        install(fake)
        par = parent(fake)
        pdf_attachment(fake, par, md5=hashlib.md5(PDF).hexdigest())
        other = pdf_attachment(fake, par, **kw)
        steps = m270.ensure(par, "COLL", False, lambda: None)
        assert not fake.items[other]["data"].get("deleted"), f"trashed {other}: {steps}"
        assert not any("trash" in st for st in steps), steps
        return "; ".join(steps)
    return case


def case_n():
    fake = Fake({"register": 500, "readback": "fail"})
    install(fake)
    par = parent(fake)
    res = z.upload(par, PDF, "a.pdf")
    made = created_attachments(fake, par)
    assert "UNREAD" in res and res not in ("uploaded", "exists"), f"upload returned {res!r}"
    assert not made[0].get("deleted"), "an attachment whose read failed was trashed"
    return res


def unsettled(fail):
    def case():
        fake = Fake(fail)
        install(fake)
        par = parent(fake)
        res = z.upload(par, PDF, "a.pdf")
        made = created_attachments(fake, par)
        assert "UNSETTLED" in res and res not in ("uploaded", "exists"), f"upload returned {res!r}"
        assert not made[0].get("deleted"), "a registration that may still land was trashed"
        return res
    return case


def case_t():
    fake = Fake()
    install(fake)
    par = parent(fake)
    pdf_attachment(fake, par, md5=hashlib.md5(PDF).hexdigest())
    late = pdf_attachment(fake, par)
    fake.fill[late] = "f" * 32          # lands between the children listing and the trash's own read
    steps = m270.ensure(par, "COLL", False, lambda: None)
    assert not fake.items[late]["data"].get("deleted"), f"trashed an attachment holding a file: {steps}"
    assert f"kept {late}: holds a file now" in steps, steps
    return "; ".join(steps)


def case_o():
    fake = Fake({"register": 400, "readback": "late"})
    install(fake)
    par = parent(fake)
    res = z.upload(par, PDF, "a.pdf")
    made = created_attachments(fake, par)
    assert res == "uploaded", f"upload returned {res!r}"
    assert not made[0].get("deleted"), "an attachment holding the bytes was trashed"
    return res


CASES = [
    ("a", "4xx at file authorization", failed_upload({"auth": 403})),
    ("b", "S3 HTTPError", failed_upload({"s3": "http"})),
    ("c", "registration refused with a 4xx", failed_upload({"register": 400})),
    ("d", "S3 URLError", failed_upload({"s3": "url"})),
    ("e", "registration 412 after a landed try", case_e),
    ("f", "an earlier empty attachment is cleared", case_f),
    ("g", "a trashed PDF is not present", case_g),
    ("h", "dry run writes nothing, names the trash", case_h),
    ("i", "a failed trash is TRASH-FAIL", case_i),
    ("j", "CrossRef container-title entity", case_j),
    ("k", "an empty attachment of another name is kept", kept(filename="supplement.pdf")),
    ("l", "a recent empty attachment is kept", kept(added=RECENT)),
    ("m", "an empty attachment titled unlike its file is kept", kept(title="Full Text PDF")),
    ("n", "a failed read-back leaves the attachment", case_n),
    ("o", "the trash refuses an attachment holding the bytes", case_o),
    ("p", "a 502 at registration leaves the attachment", unsettled({"register": 502})),
    ("q", "a dropped registration leaves the attachment", unsettled({"register": "raise"})),
    ("r", "a 502 at authorization leaves the attachment", unsettled({"auth": 502})),
    ("s", "a dropped authorization leaves the attachment", unsettled({"auth": "raise"})),
    ("t", "an empty attachment a file lands on is kept", case_t),
]

if __name__ == "__main__":
    real = urllib.request.urlopen
    bad = 0
    for tag, what, fn in CASES:
        try:
            out = fn()
            print(f"PASS ({tag}) {what}: {out}")
        except Exception as e:
            bad += 1
            kind = "" if isinstance(e, AssertionError) else f"{type(e).__name__}: "
            print(f"FAIL ({tag}) {what}: {kind}{e}")
            if not isinstance(e, AssertionError):        # where it raised, repo-relative (no home path)
                for fr in traceback.extract_tb(e.__traceback__)[-3:]:
                    print(f"    at {os.path.relpath(fr.filename, ROOT)}:{fr.lineno} in {fr.name}")
        finally:
            urllib.request.urlopen = real
    print(f"\n{len(CASES) - bad} of {len(CASES)} passed")
    sys.exit(1 if bad else 0)
