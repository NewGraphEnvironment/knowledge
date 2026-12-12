#!/usr/bin/env python3
"""
data-raw/zotero_upload_check.py
---------------------------------------------------------------------------
Checks 0153's upload() and re-filing and 0270's PDF handling against an in-memory fake
of the group library, with no network (#286, #278, #334). Run from the repo root:

    python3 data-raw/zotero_upload_check.py

It loads 0270 as a module (which loads 0153 as `m270.z`), replaces `m270.z.api` and
`m270.z.fetch` with the fake, and stubs `urllib.request.urlopen` so the S3 step reaches
the fake and any other URL raises. The fake follows the Web API as measured on
2026-12-03 and 2026-12-06: `/items/<key>/children` and `/collections/<key>/items` omit
trashed children (the latter lists each parent of the collection followed by its live
children, paged by `start` and `limit`), `/collections/<key>/items/top`'s
`meta.numChildren` counts trashed children too, and an attachment holds an `md5` only once
its file is registered. The switch `serve_trashed` (off by default) makes the `/children`
read serve trashed children as well: it stands in for the API changing, a guard on 0270's
`deleted` skip, and is not a model of today's behaviour. 0153's EcoCat reads are stubbed: `report_page()` returns a report
of two chosen documents (`report_<id>.pdf`, `data_<id>.xls`) and `fetch()` serves their bytes.
The re-filing cases (u)-(ac), (ae) and (af) run 0153's own `__main__` block (taken from its source by
`ast`, so the same cases run against any copy of 0153) on the fake, with `--reports`.

Cases:
  (a) a 4xx at the file-authorization step, (b) an S3 HTTPError, (c) a registration
      refused with a 4xx and (d) an S3 URLError (dropped connection) each return a status
      that is not a success and leave the attachment upload() created in the trash;
  (e) a registration that returns 412 while the attachment holds the bytes' md5 (a
      retried call whose first try landed) returns `uploaded` and trashes nothing;
  (f) an item holding an empty PDF attachment from an earlier failure ends ensure()
      with exactly one live PDF attachment, holding an md5;
  (g) a trashed child PDF with an md5 does not count as a PDF present, with the `/children`
      read made to serve it (`serve_trashed`), so 0270's `deleted` skip is reached; a live
      stored PDF beside it does count;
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
  (t) an empty attachment that comes to hold a file after ensure() listed it is kept;
  (u) a report whose parent's only child is trashed is re-filed onto that parent, with no
      new parent; (v) one whose parent holds a live attachment with a file is skipped,
      writing nothing; (w) one whose parent holds only a live empty attachment is re-filed
      and the empty one trashed once the file of its name lands, and, when the upload fails
      (`s3-403`, `0/2 attached`), the empty one is left live; (x) a report id on two
      parents writes nothing and is printed with both keys; (y) a report id written
      `EcoCat reportId NNNN; extent X` reads as filed; (z) a child whose title carries
      "reportId" is not read as a parent; (aa) a re-file onto a parent that gained one chosen
      file since the listing attaches only the other; (ab) a listing over 100 items is read
      to its last page; (ac) a dry run prints the new, re-file and ambiguous sets with the
      parent keys and writes nothing; (ae) a parent one listing misses (an item shifted past a
      page by a write between pages) gets no second parent;
  (ad) report_page() percent-encodes a `#` in a document's name (EcoCat report 59949's,
      whose raw href a fetch reads as a fragment), keeps an escape already written, and
      doc_name() gives the name back;
  (af) a standalone attachment in the collection carrying a report id is not a parent: a report
      whose only such item it is is filed as a new item with nothing attached under the attachment,
      and beside a real parent holding a stored file it makes no second parent (`1 filed`,
      `0 ambiguous`, no writes); a standalone note is skipped by the same filter and is not tested,
      since a real note carries neither a `url` nor an `extra` for the reader to match;
  (ag) report_page() reads each document's href whole (#399): `.xlsx` and `.docx` (either case,
      either quote) are not cut to `.xls` or `.doc`, a name holding a listed extension before its
      real one (`d.pdf.zip`, `e.doc_v2.pdf`, `FJ08_Mar09.xls_1243_84.xls`) is read to the end, and a
      space before the closing quote still reads; select_docs() then chooses the written-out list.

Exit status 1 when any case fails.
---------------------------------------------------------------------------
"""
import ast, contextlib, datetime, hashlib, importlib.util, io, json, os, sys, traceback, urllib.error, urllib.parse, urllib.request

ROOT = os.path.normpath(os.path.join(os.path.dirname(os.path.abspath(__file__)), ".."))
os.environ["ZOTERO_API_KEY"] = "dummy-key-for-the-fake"     # 0153 reads a key at load; no call leaves this process

_spec = importlib.util.spec_from_file_location("m270", os.path.join(ROOT, "scripts", "0270-habitat-collection-build.py"))
m270 = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(m270)
z = m270.z
BASE = z.BASE
REAL_REPORT_PAGE = z.report_page          # install() stubs it; (ad) runs the real one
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
        self.after_listing = None             # called once, after a collection listing is served
        self.hide_once = set()                # parent keys one full collection listing omits (a shifted page)
        self.serve_trashed = False            # True: the /items/<key>/children read also serves trashed children

    def add(self, data):
        self.n += 1
        key = "K%07d" % self.n
        self.items[key] = {"key": key, "version": 1, "data": dict(data, key=key)}
        return key

    def children(self, parent):
        return [it for it in self.items.values()
                if it["data"].get("parentItem") == parent and not it["data"].get("deleted")]

    def in_collection(self, coll):
        return [it for it in self.items.values() if coll in it["data"].get("collections", [])
                and not it["data"].get("parentItem") and not it["data"].get("deleted")]

    def api(self, method, url, data=None, headers=None, raw=False, tries=6):
        path = url[len(BASE):].split("?")[0]
        query = urllib.parse.parse_qs(urllib.parse.urlsplit(url).query)
        parts = path.strip("/").split("/")
        if method != "GET":
            self.writes.append((method, path))
        if method == "GET" and parts[0] == "collections" and parts[2:3] == ["items"]:
            start, limit = int(query.get("start", ["0"])[0]), int(query.get("limit", ["25"])[0])
            if parts[3:] == ["top"]:                              # numChildren counts trashed children
                rows = [dict(it, meta={"numChildren": sum(1 for c in self.items.values()
                                                          if c["data"].get("parentItem") == it["key"])})
                        for it in self.in_collection(parts[1])]
            else:
                rows = []
                for it in self.in_collection(parts[1]):
                    if it["key"] not in self.hide_once:
                        rows += [it] + self.children(it["key"])
            page = rows[start:start + limit]
            if parts[3:] != ["top"] and start + limit >= len(rows):
                self.hide_once = set()
            if self.after_listing and start + limit >= len(rows):
                cb, self.after_listing = self.after_listing, None
                cb()
            return 200, json.dumps(page).encode()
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
            kids = [it for it in self.items.values() if it["data"].get("parentItem") == parts[1]] \
                if self.serve_trashed else self.children(parts[1])
            return 200, json.dumps(kids).encode()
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
        if url.startswith(z.ACAT + "/pub/acat/documents/"):
            return doc_bytes(url)
        raise AssertionError(f"fetch outside the fake: {url}")


def install(fake):
    z.api, z.fetch, urllib.request.urlopen = fake.api, fake.fetch, fake.urlopen
    z.report_page = report_page


# --- 0153's re-filing (#334) -------------------------------------------------
CODE = "FRAN"
COLL = z.COLLECTIONS[CODE]


def docs_for(rid):
    return [f"{z.ACAT}/pub/acat/documents/r{rid}/report_{rid}.pdf", f"{z.ACAT}/pub/acat/documents/r{rid}/data_{rid}.xls"]


def doc_bytes(url):
    return b"%PDF-1.4 " + url.encode() + b" " + b"x" * 600


def report_page(rid):
    return f"Report {rid}", "An author", "2001", docs_for(rid)


def report(fake, rid, extra=None, url=None):
    view = f"{z.ACAT}/pub/acat/public/viewReport.do?reportId={rid}"
    return fake.add({"itemType": "report", "title": f"Report {rid}", "collections": [COLL],
                     "extra": f"EcoCat reportId: {rid}\nacat_report_url: {view}" if extra is None else extra,
                     "url": view if url is None else url})


def doc_attachment(fake, par, name, md5=None, deleted=False):
    return pdf_attachment(fake, par, md5=md5, deleted=deleted, filename=name)


def run_main(args):
    """Run 0153's own __main__ block on the fake with `args`, -> its stdout."""
    tree = ast.parse(open(z.__file__, encoding="utf-8").read())
    block = [n for n in tree.body if isinstance(n, ast.If) and "__main__" in ast.unparse(n.test)]
    assert len(block) == 1, "0153 has no single __main__ block"
    code = compile(ast.Module(body=block[0].body, type_ignores=[]), z.__file__, "exec")
    out, argv = io.StringIO(), sys.argv
    sys.argv = ["0153"] + list(args)
    try:
        with contextlib.redirect_stdout(out):
            exec(code, z.__dict__)
    finally:
        sys.argv = argv
    return out.getvalue()


def reports_filed(fake, rid):
    return [it["key"] for it in fake.items.values() if it["data"].get("itemType") == "report"
            and not it["data"].get("deleted") and f"reportId: {rid}" in it["data"].get("extra", "")]


def live_docs(fake, par):
    return {it["data"]["filename"]: it["data"].get("md5") for it in fake.children(par)
            if it["data"].get("itemType") == "attachment"}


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
    fake.serve_trashed = True             # the read serves the trashed child, so has_pdf() must skip it itself
    install(fake)
    par = parent(fake)
    md5 = hashlib.md5(PDF).hexdigest()
    trashed = pdf_attachment(fake, par, md5=md5, deleted=True)
    st, bd = fake.api("GET", f"{BASE}/items/{par}/children?limit=100")
    served = [(it["key"], it["data"].get("deleted")) for it in json.loads(bd)]
    assert served == [(trashed, 1)], f"the children read does not serve the trashed PDF: {served}"
    assert not m270.has_pdf(par), "a trashed PDF counts as present"
    pdf_attachment(fake, par, md5=md5, filename="b.pdf")
    assert m270.has_pdf(par), "a live stored PDF beside a trashed one does not count as present"
    return "trashed PDF served and not counted; a live one counts"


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


def case_u():
    fake = Fake()
    install(fake)
    par = report(fake, "100")
    doc_attachment(fake, par, "report_100.pdf", md5="0" * 32, deleted=True)
    out = run_main(["--reports", f"{CODE}:100"])
    assert reports_filed(fake, "100") == [par], f"report items for 100: {reports_filed(fake, '100')}\n{out}"
    docs = live_docs(fake, par)
    assert set(docs) == {"report_100.pdf", "data_100.xls"} and all(docs.values()), f"live documents: {docs}\n{out}"
    return [ln.strip() for ln in out.splitlines() if ln.strip().startswith(CODE + " 100")][0]


def case_v():
    fake = Fake()
    install(fake)
    par = report(fake, "101")
    doc_attachment(fake, par, "report_101.pdf", md5="1" * 32)
    out = run_main(["--reports", f"{CODE}:101"])
    assert not fake.writes, f"wrote {fake.writes}\n{out}"
    return "no writes; " + [ln.strip() for ln in out.splitlines() if ln.startswith("===")][0]


def case_w():
    fake = Fake()
    install(fake)
    par = report(fake, "102")
    empty = doc_attachment(fake, par, "report_102.pdf")
    out = run_main(["--reports", f"{CODE}:102"])
    assert reports_filed(fake, "102") == [par], f"report items for 102: {reports_filed(fake, '102')}\n{out}"
    assert fake.items[empty]["data"].get("deleted"), f"the empty attachment is live\n{out}"
    docs = live_docs(fake, par)
    assert set(docs) == {"report_102.pdf", "data_102.xls"} and all(docs.values()), f"live documents: {docs}\n{out}"
    # an upload that fails leaves the empty attachment of its name live
    fake2 = Fake({"s3": "http"})
    install(fake2)
    par2 = report(fake2, "102")
    empty2 = doc_attachment(fake2, par2, "report_102.pdf")
    out2 = run_main(["--reports", f"{CODE}:102"])
    assert "s3-403" in out2 and "0/2 attached" in out2, f"the upload did not fail as the fake makes it fail\n{out2}"
    assert not fake2.items[empty2]["data"].get("deleted"), f"trashed the empty attachment after a failed upload\n{out2}"
    return [ln.strip() for ln in out.splitlines() if ln.strip().startswith(CODE + " 102")][0]


def case_x():
    fake = Fake()
    install(fake)
    a, b = report(fake, "103"), report(fake, "103")
    out = run_main(["--reports", f"{CODE}:103"])
    assert not fake.writes, f"wrote {fake.writes}\n{out}"
    line = [ln.strip() for ln in out.splitlines() if "103" in ln and a in ln and b in ln]
    assert line, f"no line names both parents of 103:\n{out}"
    return line[0]


def case_y():
    fake = Fake()
    install(fake)
    view = f"{z.ACAT}/pub/acat/public/viewReport.do"
    par = report(fake, "104", extra="EcoCat reportId 104; extent FRAN", url=view)
    doc_attachment(fake, par, "report_104.pdf", md5="4" * 32)
    out = run_main(["--reports", f"{CODE}:104"])
    assert not fake.writes, f"wrote {fake.writes}\n{out}"
    return "no writes; " + [ln.strip() for ln in out.splitlines() if ln.startswith("===")][0]


def case_z():
    fake = Fake()
    install(fake)
    other = report(fake, "106")
    doc_attachment(fake, other, "report_106.pdf", md5="6" * 32)
    child = pdf_attachment(fake, other, md5="7" * 32, filename="notes.pdf", title="EcoCat reportId: 105")
    fake.items[child]["data"]["extra"] = "EcoCat reportId: 105"
    out = run_main(["--reports", f"{CODE}:105"])
    made = reports_filed(fake, "105")
    assert len(made) == 1 and made[0] != other, f"report items for 105: {made}\n{out}"
    return [ln.strip() for ln in out.splitlines() if ln.strip().startswith(CODE + " 105")][0]


def case_aa():
    fake = Fake()
    install(fake)
    par = report(fake, "107")
    fake.after_listing = lambda: doc_attachment(fake, par, "report_107.pdf", md5="8" * 32)
    out = run_main(["--reports", f"{CODE}:107"])
    assert reports_filed(fake, "107") == [par], f"report items for 107: {reports_filed(fake, '107')}\n{out}"
    made = [it["data"]["filename"] for it in fake.items.values()
            if it["data"].get("parentItem") == par and it["data"].get("md5") != "8" * 32]
    assert made == ["data_107.xls"], f"attachments created on re-file: {made}\n{out}"
    return [ln.strip() for ln in out.splitlines() if ln.strip().startswith(CODE + " 107")][0]


def case_ab():
    fake = Fake()
    install(fake)
    for i in range(150):
        par = report(fake, str(1000 + i))
        doc_attachment(fake, par, f"report_{1000 + i}.pdf", md5="%032x" % i)
    out = run_main(["--reports", f"{CODE}:1149"])
    assert not fake.writes, f"wrote {fake.writes}\n{out}"
    return "no writes; " + [ln.strip() for ln in out.splitlines() if ln.startswith("===")][0]


def case_ac():
    fake = Fake()
    install(fake)
    trashed = report(fake, "110")
    doc_attachment(fake, trashed, "report_110.pdf", md5="a" * 32, deleted=True)
    a, b = report(fake, "111"), report(fake, "111")
    out = run_main(["--dry-run", "--reports", f"{CODE}:110,111,112"])
    assert not fake.writes, f"a dry run wrote: {fake.writes}\n{out}"
    assert f"re-file 110 onto {trashed}" in out, f"no re-file line for 110:\n{out}"
    assert any(a in ln and b in ln and "111" in ln for ln in out.splitlines()), f"no ambiguous line for 111:\n{out}"
    assert any("new" in ln and "112" in ln for ln in out.splitlines()), f"112 not listed as new:\n{out}"
    return " | ".join(ln.strip() for ln in out.splitlines() if ln.strip() and not ln.startswith("filed"))


def case_ad():
    fake = Fake()
    install(fake)
    page = ('<H2>Report: A report</H2><B>Author:</B>&nbsp; Someone<BR>'
            '<a href="/pub/acat/documents/r59949/Progress Report%20Final#3_1666.pdf">a</a>')
    real_fetch, real_page = z.fetch, z.report_page
    z.report_page = REAL_REPORT_PAGE
    z.fetch = lambda url, timeout=90: page.encode() if "viewReport.do" in url else real_fetch(url, timeout)
    try:
        title, _, _, docs = z.report_page("59949")
    finally:
        z.fetch, z.report_page = real_fetch, real_page
    want = z.ACAT + "/pub/acat/documents/r59949/Progress%20Report%20Final%233_1666.pdf"
    assert docs == [want], f"document URLs: {docs}"
    assert urllib.parse.urlsplit(docs[0]).fragment == "", f"a fragment in {docs[0]}"
    name = z.doc_name(docs[0])
    assert name == "Progress Report Final#3_1666.pdf", f"name: {name!r}"
    return f"{title}: {docs[0].rsplit('/', 1)[-1]}"


def case_ae():
    fake = Fake()
    install(fake)
    par = report(fake, "113")
    fake.hide_once = {par}
    out = run_main(["--reports", f"{CODE}:113"])
    assert reports_filed(fake, "113") == [par], f"report items for 113: {reports_filed(fake, '113')}\n{out}"
    return [ln.strip() for ln in out.splitlines() if "113" in ln][-1]


def standalone(fake, rid, kind="attachment"):
    """A top-level item of the collection that is not a report: an attachment whose url carries the id."""
    return fake.add({"itemType": kind, "title": f"Report {rid} as a link", "collections": [COLL], "linkMode": "linked_url",
                     "contentType": "application/pdf",
                     "url": f"{z.ACAT}/pub/acat/public/viewReport.do?reportId={rid}"})


def case_af():
    # (A) the only item carrying the id is a standalone attachment: not a parent, so the report is filed new
    fake = Fake()
    install(fake)
    lone = standalone(fake, "120")
    out = run_main(["--reports", f"{CODE}:120"])
    made = reports_filed(fake, "120")
    assert len(made) == 1 and made[0] != lone, f"report items for 120: {made}\n{out}"
    under = [it["data"].get("filename") for it in fake.items.values() if it["data"].get("parentItem") == lone]
    assert not under, f"documents attached under the standalone attachment: {under}\n{out}"
    assert set(live_docs(fake, made[0])) == {"report_120.pdf", "data_120.xls"}, f"{live_docs(fake, made[0])}\n{out}"
    # (B) beside a real parent holding a stored file it makes no second parent
    fake2 = Fake()
    install(fake2)
    par = report(fake2, "121")
    doc_attachment(fake2, par, "report_121.pdf", md5="9" * 32)
    standalone(fake2, "121")
    out2 = run_main(["--reports", f"{CODE}:121"])
    assert not fake2.writes, f"wrote {fake2.writes}\n{out2}"
    head = [ln.strip() for ln in out2.splitlines() if ln.startswith("===")][0]
    assert "1 filed" in head and "0 ambiguous" in head, head
    return f"{[ln.strip() for ln in out.splitlines() if ln.strip().startswith(CODE + ' 120')][0]} | {head}"


def case_ag():
    """DOC_RE reads each href whole (#399): an .xlsx or .docx is no longer cut to .xls or .doc."""
    fake = Fake()
    install(fake)
    base = "/pub/acat/documents/r1/"
    absolute = "https://a100.gov.bc.ca" + base
    t = ' title="By Downloading, you agree"'
    page = ("<H2>Report: A report</H2><B>Author:</B>&nbsp; Someone<BR>"
            f'<a href="{absolute}a.xlsx"{t}>a</a><a href="{base}b.docx"{t}>b</a>'
            f'<a href="{base}p.xls"{t}>p</a><a href="{absolute}p.xlsx"{t}>p</a>'
            f'<a href="{base}q.doc"{t}>q</a><a href="{base}q.docx"{t}>q</a>'
            f'<a href="{base}C.XLSX"{t}>c</a><a href=\'{base}s.xlsx\'{t}>s</a>'
            f'<a href="{base}d.pdf.zip"{t}>d</a><a href="{base}e.doc_v2.pdf"{t}>e</a>'
            f'<a href="{absolute}FJ08_Mar09.xls_1243_84.xls"{t}>fj</a>'
            f'<a href="{base}f.pdf"{t}>f</a><a href="{base}g.pdf "{t}>g</a>')   # the last two read right today
    real_fetch, real_page = z.fetch, z.report_page
    z.report_page = REAL_REPORT_PAGE
    z.fetch = lambda url, timeout=90: page.encode() if "viewReport.do" in url else real_fetch(url, timeout)
    try:
        _, _, _, docs = z.report_page("1")
    finally:
        z.fetch, z.report_page = real_fetch, real_page
    names = ["a.xlsx", "b.docx", "p.xls", "p.xlsx", "q.doc", "q.docx", "C.XLSX", "s.xlsx", "d.pdf.zip",
             "e.doc_v2.pdf", "FJ08_Mar09.xls_1243_84.xls", "f.pdf", "g.pdf"]
    want = sorted(z.ACAT + base + n for n in names)
    assert docs == want, f"document URLs: {sorted(set(docs) ^ set(want))}"
    # written out, not derived from docs: a truncated name (a.xls) still matches DATA_EXT
    data = [z.ACAT + base + n for n in ["C.XLSX", "FJ08_Mar09.xls_1243_84.xls", "a.xlsx", "b.docx", "d.pdf.zip",
                                         "p.xls", "p.xlsx", "q.doc", "q.docx", "s.xlsx"]]
    chosen, skipped = z.select_docs(docs)
    assert chosen == [z.ACAT + base + "e.doc_v2.pdf"] + data, f"chosen: {chosen}"
    assert skipped == [z.ACAT + base + n for n in ["f.pdf", "g.pdf"]], f"skipped: {skipped}"
    return f"{len(docs)} documents read whole, {len(data)} data files chosen"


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
    ("u", "a parent whose only child is trashed is re-filed onto itself", case_u),
    ("v", "a parent holding a file is skipped", case_v),
    ("w", "a parent holding only an empty attachment is re-filed, the empty one trashed", case_w),
    ("x", "a report id on two parents writes nothing and is printed", case_x),
    ("y", "'EcoCat reportId NNNN; extent X' reads as filed", case_y),
    ("z", "a child carrying reportId text is not a parent", case_z),
    ("aa", "a file that landed since the listing is not attached again", case_aa),
    ("ab", "a listing over 100 items is read to its last page", case_ab),
    ("ac", "a dry run prints the new, re-file and ambiguous sets with parent keys and writes nothing", case_ac),
    ("ad", "a '#' in a document's name is percent-encoded", case_ad),
    ("ae", "a parent one listing misses gets no second parent", case_ae),
    ("af", "a standalone attachment carrying a report id is not a parent", case_af),
    ("ag", "an .xlsx or .docx href is read whole, as are names holding a listed extension mid-name", case_ag),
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
