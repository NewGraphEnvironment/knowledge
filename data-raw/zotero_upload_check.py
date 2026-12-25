#!/usr/bin/env python3
"""
data-raw/zotero_upload_check.py
---------------------------------------------------------------------------
Checks 0153's upload(), re-filing and top-up of filed reports and 0270's PDF handling against an
in-memory fake of the group library, with no network (#286, #278, #334, #407), and 0270's
choice of Zotero profile (#484). Run from the repo root:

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
of two chosen documents (`report_<id>.pdf`, `data_<id>.xls`) unless the fake's `pages` table names the report's
documents, `fetch()` serves their bytes, and `probe_size()` answers the Range probe from `sizes` and `dead`.
The top-up cases (ah)-(ar) call 0153's `top_up()` (or its `__main__` block) with `--top-up`.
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
      `.xlsm` is read as a data file too (#407), and the extensions the page lists that DOC_RE does
      not read (`.xlsb`, `.pptx`) come back through `unread=`;
  (ah) a filed report's page lists a workbook and a document its parent lacks: both are attached to
      the existing parent, no new item, its PDF untouched, and `filed 1 report(s)` is printed;
  (ai) a name a live attachment with a stored file carries, by filename or by title, is not attached
      again; a name with a trashed copy is not attached either, and is listed;
  (aj) a file whose md5 a live attachment holds under another name is skipped as `held-as-<name>`,
      with no write;
  (ak) a live empty attachment of a missing file's name is trashed once the file lands;
  (al) a PDF the page lists that the parent lacks is not attached (a parent holding only a data file
      is filed), and `--all-docs` with `--top-up` is refused by 0153's own guard, before a read;
  (am) a file the probe says is over MAX_MB, under 512 bytes or not served is not attached and never
      downloaded, one the probe reads and the fetch then refuses reads `fetch-fail(404)`, each is
      named with its reason, and a dry run on the same library names the same files and downloads
      none;
  (an) a parent carrying two report ids, an ambiguous report, a re-file report and one `--reports`
      names that is not in the collection are printed, not topped up, and write and read nothing;
  (ao) a page that fails (read twice) or lists no document is counted apart and its id printed as a
      `--reports` re-run, a page that fails once is read on the retry, and one report id carried by
      two collections is fetched once for both parents;
  (ap) `--top-up --dry-run` writes and downloads nothing and prints a header per collection;
  (aq) the count agrees with select_docs() on a page listing every extension, written out, with
      `.xlsm` in and `.xlsb` reported as not read;
  (ar) `--top-up` with no ids visits the collections, and `--codes` and `--reports` narrow it;
  (as) the real probe_size() reads a 206's Content-Range total and a 200's Content-Length, a 404, 410
      or 403 as not served, a 416 as empty and a total it is not told as -1, and raises on a 429 or a
      5xx, which classify() reports `unreachable`, never `dead`;
  (at) a trashed attachment holding no file (a failed upload's) does not make a name a trashed copy,
      so it is attached again; a trashed one that held a file is listed and left;
  (au) two files of identical bytes on one page: the second is `held-as` the first;
  (aw) a linked-URL attachment titled with a missing file's name is neither held nor empty: the file is
      attached and the link is not trashed;
  (av) `--codes COTR --reports FRAN:id` visits nothing, and `--codes FRAN,COTR --reports FRAN:id`
      visits only that id;
  (ax) 0270's base_attachment_path() (#484), on made-up Zotero support folders: one profile's folder is
      read; (ay) of two, the one profiles.ini marks default, listed second and sorted either way; (az)
      two that disagree with none marked are refused, naming the profiles and neither folder; (ba) two
      that agree, or of which one sets a folder, give it; (bb) no profile gives none; (bc) a default that
      sets no folder gives none whatever another sets; (bd) with no profiles.ini the profiles are read
      as with none marked; (be) a default given by an absolute path is read there.

Exit status 1 when any case fails.
---------------------------------------------------------------------------
"""
import ast, contextlib, datetime, hashlib, importlib.util, io, json, os, sys, tempfile, traceback, urllib.error, urllib.parse, urllib.request

ROOT = os.path.normpath(os.path.join(os.path.dirname(os.path.abspath(__file__)), ".."))
os.environ["ZOTERO_API_KEY"] = "dummy-key-for-the-fake"     # 0153 reads a key at load; no call leaves this process

_spec = importlib.util.spec_from_file_location("m270", os.path.join(ROOT, "scripts", "0270-habitat-collection-build.py"))
m270 = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(m270)
z = m270.z
BASE = z.BASE
REAL_PROBE = z.probe_size
REAL_REPORT_PAGE = z.report_page          # install() stubs it; (ad) runs the real one
REAL_PROBE = z.probe_size                 # install() stubs it; (as) runs the real one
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
        self.pages = {}                       # report id -> [document names] its EcoCat page lists, or an Exception (#407)
        self.unread = {}                      # report id -> extensions its page lists that DOC_RE does not read
        self.fail_page_once = set()           # report ids whose first page read raises
        self.page_reads = {}                  # report id -> page reads served
        self.sizes = {}                       # document name -> total bytes the Range probe reports (default: the body's)
        self.dead = set()                     # document names EcoCat does not serve (404 to the probe and the fetch)
        self.flaky = set()                    # document names the probe reads and the full fetch then refuses (404)
        self.fetched = []                     # document URLs fetched in full
        self.bodies = {}                      # document name -> the bytes fetch() serves (default: doc_bytes(url))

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
                if self.serve_trashed or query.get("includeTrashed") == ["1"] else self.children(parts[1])
            start = int(query.get("start", ["0"])[0])
            limit = int(query["limit"][0]) if "limit" in query else len(kids)
            return 200, json.dumps(kids[start:start + limit]).encode()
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
            name = z.doc_name(url)
            if name in self.dead or name in self.flaky:
                raise urllib.error.HTTPError(url, 404, "Not Found", {}, io.BytesIO(b""))
            self.fetched.append(url)
            return self.bodies.get(name) or doc_bytes(url)
        raise AssertionError(f"fetch outside the fake: {url}")

    def probe_size(self, url, timeout=60):
        """The Range probe: the document's total bytes, None when EcoCat does not serve it."""
        name = z.doc_name(url)
        if name in self.dead:
            return None
        return self.sizes.get(name, len(doc_bytes(url)))

    def report_page(self, rid, unread=None):
        self.page_reads[rid] = self.page_reads.get(rid, 0) + 1
        if rid in self.fail_page_once:
            self.fail_page_once.discard(rid)
            raise ConnectionResetError("EcoCat page reset")
        if unread is not None:
            unread.update(self.unread.get(rid, ()))
        if rid in self.pages:
            if isinstance(self.pages[rid], Exception):
                raise self.pages[rid]
            return f"Report {rid}", "An author", "2001", sorted(
                f"{z.ACAT}/pub/acat/documents/r{rid}/{urllib.parse.quote(n)}" for n in self.pages[rid])
        return report_page(rid)


def install(fake):
    z.api, z.fetch, urllib.request.urlopen = fake.api, fake.fetch, fake.urlopen
    z.report_page, z.probe_size, z.PAUSE = fake.report_page, fake.probe_size, 0


# --- 0153's re-filing (#334) -------------------------------------------------
CODE = "FRAN"
COLL = z.COLLECTIONS[CODE]


def docs_for(rid):
    return [f"{z.ACAT}/pub/acat/documents/r{rid}/report_{rid}.pdf", f"{z.ACAT}/pub/acat/documents/r{rid}/data_{rid}.xls"]


def doc_bytes(url):
    return b"%PDF-1.4 " + url.encode() + b" " + b"x" * 600


def report_page(rid):
    return f"Report {rid}", "An author", "2001", docs_for(rid)


def report(fake, rid, extra=None, url=None, coll=COLL):
    view = f"{z.ACAT}/pub/acat/public/viewReport.do?reportId={rid}"
    return fake.add({"itemType": "report", "title": f"Report {rid}", "collections": [coll],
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
            if it["data"].get("itemType") == "attachment" and it["data"].get("filename")}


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
            f'<a href="{base}m.xlsm"{t}>m</a><a href="{base}n.XLSM"{t}>n</a>'      # #407: a macro-enabled workbook is a data file
            f'<a href="{base}u.xlsb"{t}>u</a><a href="{base}v.pptx"{t}>v</a>'     # read by nothing: collected, not chosen
            f'<a href="{base}f.pdf"{t}>f</a><a href="{base}g.pdf "{t}>g</a>')   # the last two read right today
    real_fetch, real_page = z.fetch, z.report_page
    z.report_page = REAL_REPORT_PAGE
    z.fetch = lambda url, timeout=90: page.encode() if "viewReport.do" in url else real_fetch(url, timeout)
    unread = set()
    try:
        _, _, _, docs = z.report_page("1", unread=unread)
    finally:
        z.fetch, z.report_page = real_fetch, real_page
    assert unread == {".xlsb", ".pptx"}, f"extensions DOC_RE does not read: {unread}"
    names = ["a.xlsx", "b.docx", "p.xls", "p.xlsx", "q.doc", "q.docx", "C.XLSX", "s.xlsx", "d.pdf.zip",
             "e.doc_v2.pdf", "FJ08_Mar09.xls_1243_84.xls", "f.pdf", "g.pdf", "m.xlsm", "n.XLSM"]
    want = sorted(z.ACAT + base + n for n in names)
    assert docs == want, f"document URLs: {sorted(set(docs) ^ set(want))}"
    # written out, not derived from docs: a truncated name (a.xls) still matches DATA_EXT
    data = [z.ACAT + base + n for n in ["C.XLSX", "FJ08_Mar09.xls_1243_84.xls", "a.xlsx", "b.docx", "d.pdf.zip",
                                         "m.xlsm", "n.XLSM", "p.xls", "p.xlsx", "q.doc", "q.docx", "s.xlsx"]]
    chosen, skipped = z.select_docs(docs)
    assert chosen == [z.ACAT + base + "e.doc_v2.pdf"] + data, f"chosen: {chosen}"
    assert skipped == [z.ACAT + base + n for n in ["f.pdf", "g.pdf"]], f"skipped: {skipped}"
    return f"{len(docs)} documents read whole, {len(data)} data files chosen, {sorted(unread)} not read"


# --- 0153's top-up of filed reports (#407) ---------------------------------------
def silent(fn, *a, **k):
    """-> (fn's result, its stdout)."""
    out = io.StringIO()
    with contextlib.redirect_stdout(out):
        res = fn(*a, **k)
    return res, out.getvalue()


def filed(fake, rid, held=None, coll=COLL):
    """A filed report: a parent in `coll` holding a stored file under each of `held` (default: its PDF)."""
    par = report(fake, rid, coll=coll)
    for n in (held if held is not None else [f"report_{rid}.pdf"]):
        doc_attachment(fake, par, n, md5=hashlib.md5(n.encode()).hexdigest())
    return par


def url_of(rid, name):
    return f"{z.ACAT}/pub/acat/documents/r{rid}/{urllib.parse.quote(name)}"


def top_up(fake, **kw):
    """z.top_up on the fake -> (stats, stdout)."""
    kw.setdefault("codes", {CODE})
    return silent(z.top_up, **kw)


def names_of(rows):
    return sorted(r[-1] if isinstance(r[-1], str) and len(r) == 3 else r[2] for r in rows)


def case_ah():
    fake = Fake()
    install(fake)
    par = filed(fake, "200")
    pdf = [k for k, it in fake.items.items() if it["data"].get("filename") == "report_200.pdf"][0]
    fake.pages["200"] = ["report_200.pdf", "form_200.xlsx", "notes_200.docx", "appendix_200.pdf"]
    out = run_main(["--top-up", "--codes", CODE])
    assert reports_filed(fake, "200") == [par], f"report items for 200: {reports_filed(fake, '200')}\n{out}"
    docs = live_docs(fake, par)
    assert set(docs) == {"report_200.pdf", "form_200.xlsx", "notes_200.docx"} and all(docs.values()), f"{docs}\n{out}"
    assert not [w for w in fake.writes if w[1].startswith(f"/items/{pdf}")], f"the PDF was written to: {fake.writes}"
    assert "filed 1 report(s)" in out, out
    return [ln.strip() for ln in out.splitlines() if ln.strip().startswith(CODE + " 200")][0]


def case_ai():
    fake = Fake()
    install(fake)
    par = filed(fake, "201", held=["report_201.pdf", "form_201.xlsx"])
    by_title = fake.add({"itemType": "attachment", "parentItem": par, "linkMode": "imported_file", "dateAdded": OLD,
                         "contentType": "application/octet-stream", "filename": "scan.bin",
                         "title": "titled_201.xlsx", "md5": "5" * 32})
    doc_attachment(fake, par, "old_201.xlsx", md5="6" * 32, deleted=True)          # an owner trashed it
    fake.pages["201"] = ["report_201.pdf", "form_201.xlsx", "titled_201.xlsx", "old_201.xlsx", "new_201.xlsx"]
    stats, out = top_up(fake)
    made = sorted(it["data"]["filename"] for it in fake.items.values()
                  if it["data"].get("parentItem") == par and it["key"] != by_title and not it["data"].get("deleted")
                  and it["data"].get("dateAdded") != OLD)
    assert made == ["new_201.xlsx"], f"attached: {made}\n{out}"
    kept = [it["data"]["filename"] for it in fake.items.values() if it["data"].get("parentItem") == par
            and it["data"].get("filename") in ("form_201.xlsx", "old_201.xlsx") and not it["data"].get("deleted")]
    assert kept == ["form_201.xlsx"], f"live copies of a held or trashed name: {kept}"
    assert [r[:3] for r in stats["trashed_copy"]] == [(CODE, "201", "old_201.xlsx")], stats["trashed_copy"]
    return f"attached {made}; trashed copy {stats['trashed_copy'][0][2]} left, listed"


def case_aj():
    fake = Fake()
    install(fake)
    par = filed(fake, "202")
    held = hashlib.md5(doc_bytes(url_of("202", "data_202.xlsx"))).hexdigest()
    doc_attachment(fake, par, "copy_202.xlsx", md5=held)           # the same bytes, filed under another name
    fake.pages["202"] = ["report_202.pdf", "data_202.xlsx"]
    stats, out = top_up(fake)
    assert not fake.writes, f"wrote {fake.writes}\n{out}"
    assert ("data_202.xlsx", "held-as-copy_202.xlsx") in [(r[2], r[3]) for r in stats["not_attached"]], stats["not_attached"]
    assert stats["topped"] == 0, stats["topped"]
    return "held-as-copy_202.xlsx, no writes"


def case_ak():
    fake = Fake()
    install(fake)
    par = filed(fake, "203")
    empty = doc_attachment(fake, par, "form_203.xlsx")             # an earlier failed upload left it empty
    fake.pages["203"] = ["report_203.pdf", "form_203.xlsx"]
    stats, out = top_up(fake)
    assert fake.items[empty]["data"].get("deleted"), f"the empty attachment is live\n{out}"
    assert live_docs(fake, par).get("form_203.xlsx"), f"{live_docs(fake, par)}\n{out}"
    return "empty attachment trashed once the file landed"


def refused(args):
    """-> the message 0153 exits with for `args`; fails when it accepts them or argparse does not know a flag."""
    err, msg = io.StringIO(), None
    try:
        with contextlib.redirect_stderr(err):
            run_main(args)
    except SystemExit as e:
        msg = err.getvalue() + str(e.code if isinstance(e.code, str) else "")
    assert msg is not None, f"{args} was accepted"
    assert "unrecognized" not in msg and "top-up" in msg, f"{args} was refused by argparse, not by the guard: {msg!r}"
    return msg


def case_al():
    fake = Fake()
    install(fake)
    par = filed(fake, "204", held=["form_204.xlsx"])               # holds a stored file: filed; its PDF was never kept
    fake.pages["204"] = ["main_204.pdf", "appendix_204.pdf", "form_204.xlsx", "new_204.xlsx"]
    stats, out = top_up(fake)
    assert set(live_docs(fake, par)) == {"form_204.xlsx", "new_204.xlsx"}, f"{live_docs(fake, par)}\n{out}"
    # --all-docs with --top-up is refused before anything is read or written
    fake2 = Fake()
    install(fake2)
    filed(fake2, "204")
    refused(["--top-up", "--all-docs"])
    assert not fake2.writes and not fake2.page_reads, f"{fake2.writes} {fake2.page_reads}"
    return "no PDF attached; --all-docs refused"


def sized_page(fake, rid):
    """A filed report whose page lists one data file of each kind of trouble."""
    par = filed(fake, rid)
    fake.pages[rid] = [f"report_{rid}.pdf", f"ok_{rid}.xlsx", f"big_{rid}.xlsx", f"tiny_{rid}.docx",
                       f"dead_{rid}.xlsx", f"flaky_{rid}.xlsx"]
    fake.sizes.update({f"big_{rid}.xlsx": 30 * 1048576, f"tiny_{rid}.docx": 100})
    fake.dead.add(f"dead_{rid}.xlsx")
    fake.flaky.add(f"flaky_{rid}.xlsx")
    return par


def case_am():
    fake = Fake()
    install(fake)
    par = sized_page(fake, "205")
    stats, out = top_up(fake)
    assert set(live_docs(fake, par)) == {"report_205.pdf", "ok_205.xlsx"}, f"{live_docs(fake, par)}\n{out}"
    assert not any("big_205" in u or "tiny_205" in u or "dead_205" in u for u in fake.fetched), \
        f"a file the probe ruled out was downloaded: {fake.fetched}"
    why = {r[2]: r[3] for r in stats["not_attached"]}
    assert why == {"big_205.xlsx": "skip-30MB", "tiny_205.docx": "tiny", "dead_205.xlsx": "dead",
                   "flaky_205.xlsx": "fetch-fail(404)"}, why
    assert stats["bytes"] == 30 * 1048576 + 100 + len(doc_bytes(url_of("205", "ok_205.xlsx"))) + \
        len(doc_bytes(url_of("205", "flaky_205.xlsx"))), stats["bytes"]
    # a dry run on the same library names the same files and downloads nothing
    fake2 = Fake()
    install(fake2)
    sized_page(fake2, "205")
    dry, out2 = top_up(fake2, dry_run=True)
    assert not fake2.writes and not fake2.fetched, f"a dry run wrote {fake2.writes} / fetched {fake2.fetched}"
    assert sorted(r[2] for r in dry["missing"]) == sorted(["ok_205.xlsx", "big_205.xlsx", "tiny_205.docx",
                                                           "dead_205.xlsx", "flaky_205.xlsx"]), dry["missing"]
    assert {r[2]: r[3] for r in dry["not_attached"]} == {"big_205.xlsx": "skip-30MB", "tiny_205.docx": "tiny",
                                                         "dead_205.xlsx": "dead"}, dry["not_attached"]
    return f"{len(why)} files not attached, each named; the dry run downloads none"


def case_an():
    fake = Fake()
    install(fake)
    multi = fake.add({"itemType": "report", "title": "Two reports", "collections": [COLL],
                      "extra": "EcoCat reportId: 206\nEcoCat reportId: 207"})
    doc_attachment(fake, multi, "report_206.pdf", md5="2" * 32)
    a, b = report(fake, "208"), report(fake, "208")
    refile = report(fake, "209")
    doc_attachment(fake, refile, "report_209.pdf", md5="9" * 32, deleted=True)
    for rid in ("206", "207", "208", "209", "210"):
        fake.pages[rid] = [f"report_{rid}.pdf", f"form_{rid}.xlsx"]
    stats, out = top_up(fake, ids={CODE: {"206", "207", "208", "209", "210"}})
    assert not fake.writes, f"wrote {fake.writes}\n{out}"
    sk = {k: sorted(r[1] for r in v) for k, v in stats["skipped"].items()}
    assert sk == {"multi": ["206", "207"], "ambiguous": ["208"], "refile": ["209"], "new": ["210"]}, sk
    assert not fake.page_reads, f"a page was read for a report that is not topped up: {fake.page_reads}"
    assert a in out and b in out and multi in out, f"the skipped parents are not printed:\n{out}"
    return sk


def case_ao():
    fake = Fake()
    install(fake)
    filed(fake, "211")
    fake.pages["211"] = RuntimeError("boom")                       # a page that cannot be read
    filed(fake, "212")
    fake.pages["212"] = []                                         # a page that lists no documents
    p213, c213 = filed(fake, "213"), filed(fake, "213", coll=z.COLLECTIONS["COTR"])
    fake.pages["213"] = ["report_213.pdf", "form_213.xlsx"]       # one report id in two collections
    p214 = filed(fake, "214")
    fake.pages["214"] = ["report_214.pdf", "form_214.xlsx"]
    fake.fail_page_once.add("214")                                 # the retry reads it
    stats, out = top_up(fake, codes={CODE, "COTR"})
    assert [r[:2] for r in stats["page_fail"]] == [(CODE, "211")], stats["page_fail"]
    assert [r[:2] for r in stats["no_docs"]] == [(CODE, "212")], stats["no_docs"]
    assert fake.page_reads["211"] == 2 and fake.page_reads["214"] == 2, fake.page_reads        # one retry
    assert fake.page_reads["213"] == 1, f"report 213 fetched {fake.page_reads['213']} times"
    for par in (p213, c213, p214):
        assert live_docs(fake, par).get("form_" + fake.items[par]["data"]["title"].split()[-1] + ".xlsx"), \
            f"{par}: {live_docs(fake, par)}"
    assert "--reports FRAN:211" in out, f"the failed ids are not printed as a re-run:\n{out}"
    assert stats["topped"] == 3, stats["topped"]
    return "page_fail 211, no_docs 212, 213 fetched once for two parents, 214 read on the retry"


def case_ap():
    fake = Fake()
    install(fake)
    for rid in ("220", "221", "222"):
        filed(fake, rid)
        fake.pages[rid] = [f"report_{rid}.pdf", f"form_{rid}.xlsx"]
    fake.pages["222"] = [f"report_222.pdf"]                        # nothing missing
    out = run_main(["--top-up", "--dry-run"])
    assert not fake.writes, f"a dry run wrote: {fake.writes}"
    assert not fake.fetched, f"a dry run downloaded: {fake.fetched}"
    head = [ln for ln in out.splitlines() if ln.startswith("=== " + CODE)]
    assert len(head) == 1 and "3 filed" in head[0], f"per-collection header: {head}\n{out}"
    assert "form_220.xlsx" in out and "form_221.xlsx" in out and "form_222.xlsx" not in out, out
    assert "filed 0 report(s)" in out, out
    return head[0]


def case_aq():
    fake = Fake()
    install(fake)
    par = filed(fake, "230")
    names = ["report_230.pdf", "b.zip", "c.xls", "d.xlsx", "e.xlsm", "f.doc", "g.docx", "h.csv", "i.txt", "j.pdf"]
    fake.pages["230"] = names
    fake.unread["230"] = {".xlsb"}
    stats, out = top_up(fake, dry_run=True)
    data = ["b.zip", "c.xls", "d.xlsx", "e.xlsm", "f.doc", "g.docx", "h.csv"]       # written out, not derived
    assert sorted(r[2] for r in stats["missing"]) == data, stats["missing"]
    assert sorted(r[2] for r in stats["missing"]) == sorted(
        z.doc_name(u) for u in z.select_docs([url_of("230", n) for n in names])[0] if z.DATA_EXT.search(u)), \
        "the count and select_docs() disagree"
    assert stats["unread_ext"] == {".xlsb": {"230"}}, stats["unread_ext"]
    assert stats["by_ext"] == {".zip": 1, ".xls": 1, ".xlsx": 1, ".xlsm": 1, ".doc": 1, ".docx": 1, ".csv": 1}, stats["by_ext"]
    return f"{len(data)} data files counted; .xlsb reported as not read"


def case_ar():
    fake = Fake()
    install(fake)
    filed(fake, "240")
    filed(fake, "241", coll=z.COLLECTIONS["COTR"])
    for rid in ("240", "241"):
        fake.pages[rid] = [f"report_{rid}.pdf", f"form_{rid}.xlsx"]
    out = run_main(["--top-up", "--codes", "COTR"])
    assert fake.page_reads == {"241": 1}, f"--codes COTR read {fake.page_reads}"
    fake.page_reads.clear()
    out = run_main(["--top-up", "--dry-run", "--reports", f"{CODE}:240"])
    assert fake.page_reads == {"240": 1}, f"--reports FRAN:240 read {fake.page_reads}"
    fake.page_reads.clear()
    run_main(["--top-up", "--dry-run"])
    assert fake.page_reads == {"240": 1, "241": 1}, f"no --codes read {fake.page_reads}"
    return "collections visited with no ids; --codes and --reports narrow"


def case_as():
    """probe_size() reads the answer a Range request gets, and raises on what is no answer about the file."""
    class Resp:
        def __init__(self, status, headers):
            self.status, self.headers = status, headers
        def __enter__(self):
            return self
        def __exit__(self, *a):
            return False

    def serve(status=None, headers=None, code=None):
        def urlopen(req, timeout=None):
            assert req.get_header("Range") == "bytes=0-0", req.headers
            if code:
                raise urllib.error.HTTPError(req.full_url, code, "x", {}, io.BytesIO(b""))
            return Resp(status, headers or {})
        return urlopen
    real = urllib.request.urlopen
    got = {}
    try:
        for label, kw in [("206 total", dict(status=206, headers={"Content-Range": "bytes 0-0/12345"})),
                          ("206 no total", dict(status=206, headers={"Content-Range": "bytes 0-0/*", "Content-Length": "1"})),
                          ("206 no header", dict(status=206, headers={"Content-Length": "1"})),
                          ("200 length", dict(status=200, headers={"Content-Length": "777"})),
                          ("200 none", dict(status=200, headers={})),
                          ("404", dict(code=404)), ("410", dict(code=410)), ("403", dict(code=403)), ("416", dict(code=416))]:
            urllib.request.urlopen = serve(**kw)
            got[label] = REAL_PROBE("https://example.invalid/d.xlsx")
        for code in (429, 502, 503, 504):
            urllib.request.urlopen = serve(code=code)
            try:
                REAL_PROBE("https://example.invalid/d.xlsx")
            except urllib.error.HTTPError:
                got[str(code)] = "raises"
        urllib.request.urlopen = lambda *a, **k: (_ for _ in ()).throw(urllib.error.URLError("down"))
        z.probe_size = REAL_PROBE
        assert z.classify("https://example.invalid/d.xlsx") == ("unreachable", None), z.classify("https://example.invalid/d.xlsx")
    finally:
        urllib.request.urlopen = real
    want = {"206 total": 12345, "206 no total": -1, "206 no header": -1, "200 length": 777, "200 none": -1,
            "404": None, "410": None, "403": None, "416": 0, "429": "raises", "502": "raises", "503": "raises", "504": "raises"}
    assert got == want, got
    return "206/200 totals, 404/410/403 not served, 416 empty, 429/5xx raise and read `unreachable`"


def case_at():
    fake = Fake()
    install(fake)
    par = filed(fake, "250")
    doc_attachment(fake, par, "form_250.xlsx", deleted=True)                       # a failed upload's residue: trashed, no file
    doc_attachment(fake, par, "kept_250.xlsx", md5="7" * 32, deleted=True)         # an owner's trashed copy: it held a file
    fake.pages["250"] = ["report_250.pdf", "form_250.xlsx", "kept_250.xlsx"]
    stats, out = top_up(fake)
    assert live_docs(fake, par).get("form_250.xlsx"), f"{live_docs(fake, par)}\n{out}"
    assert "kept_250.xlsx" not in live_docs(fake, par), live_docs(fake, par)
    assert [r[2] for r in stats["trashed_copy"]] == ["kept_250.xlsx"], stats["trashed_copy"]
    return "a trashed attachment with no file is no copy: attached; one that held a file is listed"


def case_aw():
    fake = Fake()
    install(fake)
    par = filed(fake, "254")
    link = fake.add({"itemType": "attachment", "parentItem": par, "linkMode": "linked_url", "dateAdded": OLD,
                     "contentType": "application/vnd.ms-excel", "title": "form_254.xlsx", "url": "https://example.invalid/form_254.xlsx"})
    fake.pages["254"] = ["report_254.pdf", "form_254.xlsx"]
    stats, out = top_up(fake)
    assert not fake.items[link]["data"].get("deleted"), "a person's linked-URL attachment was trashed"
    assert live_docs(fake, par).get("form_254.xlsx"), f"{live_docs(fake, par)}\n{out}"
    return "the file is attached and a link carrying its name is left"


def case_au():
    fake = Fake()
    install(fake)
    par = filed(fake, "251")
    fake.pages["251"] = ["report_251.pdf", "a_251.xlsx", "b_251.xlsx"]
    fake.bodies.update({"a_251.xlsx": b"same bytes " * 100, "b_251.xlsx": b"same bytes " * 100})
    stats, out = top_up(fake)
    assert set(live_docs(fake, par)) == {"report_251.pdf", "a_251.xlsx"}, f"{live_docs(fake, par)}\n{out}"
    assert [(r[2], r[3]) for r in stats["not_attached"]] == [("b_251.xlsx", "held-as-a_251.xlsx")], stats["not_attached"]
    return "the second file of identical bytes is held-as the first"


def case_av():
    fake = Fake()
    install(fake)
    filed(fake, "252")
    filed(fake, "253", coll=z.COLLECTIONS["COTR"])
    for rid in ("252", "253"):
        fake.pages[rid] = [f"report_{rid}.pdf", f"form_{rid}.xlsx"]
    out = run_main(["--top-up", "--codes", "COTR", "--reports", f"{CODE}:252"])
    assert not fake.page_reads and not fake.writes, f"read {fake.page_reads}, wrote {fake.writes}\n{out}"
    out = run_main(["--top-up", "--dry-run", "--codes", f"{CODE},COTR", "--reports", f"{CODE}:252"])
    assert fake.page_reads == {"252": 1}, fake.page_reads
    return "--codes and --reports each narrow: a code only one names is not visited"


# --- 0270's base_attachment_path() (#484) -------------------------------------
def support(td, profiles, default=None, ini=True, absolute=False):
    """A Zotero support folder under `td`: `profiles` is {folder name: base folder, or None where the profile sets
    none}, listed in profiles.ini in that order, `default` the one it marks. `absolute` puts the profiles outside
    it, by absolute path (IsRelative=0)."""
    root = os.path.join(td, "Zotero")
    home = os.path.join(td, "elsewhere") if absolute else os.path.join(root, "Profiles")
    os.makedirs(root)
    lines = ["[General]", "StartWithLastProfile=1", ""]
    for i, (name, folder) in enumerate(profiles.items()):
        os.makedirs(os.path.join(home, name))
        with open(os.path.join(home, name, "prefs.js"), "w") as f:
            f.write('user_pref("app.update.auto", true);\n')
            if folder:
                f.write(f'user_pref("extensions.zotero.baseAttachmentPath", "{folder}");\n')
        lines += [f"[Profile{i}]", f"Name={name}", f"IsRelative={0 if absolute else 1}",
                  f"Path={os.path.join(home, name) if absolute else 'Profiles/' + name}"]
        lines += (["Default=1"] if name == default else []) + [""]
    if ini:
        with open(os.path.join(root, "profiles.ini"), "w") as f:
            f.write("\n".join(lines))
    return root


def base_path(profiles, **kw):
    with tempfile.TemporaryDirectory() as td:
        return m270.base_attachment_path(support(td, profiles, **kw))


def reads(want, *folders, **kw):
    """A case: each of `folders` (a support() profile table) reads as `want`."""
    def fn():
        for f in folders:
            got = base_path(f, **kw)
            assert got == want, f"{f} read as {got!r}, not {want!r}"
        return f"reads {want!r}"
    return fn


def profiles_refused(ini):
    def fn():
        for f in ({"a.one": "/x", "b.two": "/y"}, {"b.two": "/y", "a.one": "/x"}):
            try:
                got = base_path(f, ini=ini)
            except SystemExit as e:
                msg = str(e.code)
                assert "a.one" in msg and "b.two" in msg and "/x" not in msg and "/y" not in msg, msg
            else:
                raise AssertionError(f"{f} read as {got!r}, not refused")
        return "refused, naming both profiles and neither folder"
    return fn


def case_bd():
    reads("/x", {"a.one": "/x"}, {"a.one": "/x", "b.two": "/x"}, ini=False)()
    profiles_refused(ini=False)()
    return "read as with none marked"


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
    ("ag", "an .xlsx, .xlsm or .docx href is read whole, as are names holding a listed extension mid-name", case_ag),
    ("ah", "a filed report's missing workbooks are attached to its parent, the PDF untouched", case_ah),
    ("ai", "a name held by filename or title is not attached again; a trashed copy is listed, not attached", case_ai),
    ("aj", "a file whose md5 a live attachment holds under another name is skipped as held-as", case_aj),
    ("ak", "an empty attachment of a missing file's name is trashed once the file lands", case_ak),
    ("al", "a PDF the parent lacks is not attached; --all-docs with --top-up is refused", case_al),
    ("am", "over-cap, tiny, dead and unfetchable files are not attached, and the probe downloads none", case_am),
    ("an", "multi-report, ambiguous, re-file and new reports are printed and not topped up", case_an),
    ("ao", "a failed or empty page is counted apart; one report id in two collections is fetched once", case_ao),
    ("ap", "a top-up dry run writes and downloads nothing and prints per collection", case_ap),
    ("aq", "the count agrees with select_docs() on a page listing every extension", case_aq),
    ("ar", "--top-up needs no ids; --codes and --reports narrow it", case_ar),
    ("as", "the Range probe reads 206 and 200 totals, a 404 as not served, a 429 or 5xx as no answer", case_as),
    ("at", "a trashed attachment with no file is no trashed copy; one that held a file is", case_at),
    ("au", "a second file of the same bytes on one page is held-as the first", case_au),
    ("av", "--codes and --reports each narrow the visit", case_av),
    ("aw", "a linked-URL attachment carrying a file's name is not an empty attachment to trash", case_aw),
    ("ax", "one Zotero profile's base folder is read", reads("/x", {"a.one": "/x"}, default="a.one")),
    ("ay", "the default profile's folder is read, listed second or sorted first or last",
     reads("/x", {"b.two": "/y", "a.one": "/x"}, {"0.two": "/y", "a.one": "/x"}, default="a.one")),
    ("az", "two profiles that disagree with none marked are refused", profiles_refused(ini=True)),
    ("ba", "two profiles that agree, or of which one sets a folder, give it",
     reads("/x", {"a.one": "/x", "b.two": "/x"}, {"a.one": "/x", "b.two": None}, {"a.one": None, "b.two": "/x"})),
    ("bb", "no profile gives none", reads(None, {})),
    ("bc", "a default profile that sets no folder gives none whatever another sets",
     reads(None, {"a.one": None, "b.two": "/y"}, {"b.two": "/y", "a.one": None}, default="a.one")),
    ("bd", "no profiles.ini reads as none marked", case_bd),
    ("be", "a default given by an absolute path is read there",
     reads("/x", {"b.two": "/y", "a.one": "/x"}, default="a.one", absolute=True)),
]

if __name__ == "__main__":
    real = urllib.request.urlopen
    bad = 0
    for tag, what, fn in CASES:
        try:
            out = fn()
            print(f"PASS ({tag}) {what}: {out}")
        except (Exception, SystemExit) as e:          # a SystemExit is a refused argument or a guard's exit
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
