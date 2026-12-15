#!/usr/bin/env python3
"""
scripts/0153-reports-to-zotero.py
---------------------------------------------------------------------------
File harvested EcoCat reports into their watershed-group Zotero collection, with
the report's main PDF and its data files attached (every document with --all-docs).

WHY THIS EXISTS (pipeline step, not a one-off):
  The rag store holds extracted TEXT; the PDFs live in an ephemeral harvest dir.
  Zotero is the durable, synced, canonical home for the corpus and is what
  0150-store.R (ACTION=build) rebuilds from. A group that is harvested and
  ingested but never filed cannot be rebuilt -- it silently disappears on the
  next rebuild or on another machine. Run this after 0152 (ingest), always.

WHY MORE THAN THE FIRST PDF:
  An EcoCat report is usually several documents: main report + appendices +
  maps + data files (3-19 seen; report 163 has 19). The harvest grabs only the
  first PDF, so the data files were being dropped -- including the FPCI
  form spreadsheets that carry per-site "no fish captured" comments -- and the
  first PDF is not always the main report.
WHAT THE DEFAULT ATTACHES (select_docs(), policy below), of the documents DOC_RE
  finds on the report page (pdf zip xls xlsx xlsm doc docx csv txt): every data file (xls xlsx xlsm zip csv doc
  docx) and one PDF chosen as the main report (none when the page lists no PDF).
  Every other document DOC_RE found is left out: the other PDFs (appendices, the
  1:20k inventory map sheets, plates, figures, photos) and any .txt file. The left-out documents are listed in the new item's Extra with the
  EcoCat link; a re-file onto an existing parent writes no Extra, so there the
  EcoCat report page is the list. A chosen file over MAX_MB (25 by default) is
  skipped at upload, the main report excepted, and shows only as `skip-<n>MB` in
  the report's status line. --all-docs attaches every document DOC_RE found; the
  MAX_MB cap still applies, except to a leading PDF. In either mode a
  document EcoCat does not serve, or one under 512 bytes, is not attached
  (`fetch-fail`, `tiny/failed` in the status line).

IDEMPOTENT: a report is matched to the parent items of its target collection by
its report id, read from a parent's Extra or url in either form the library uses
(`EcoCat reportId: N`, `EcoCat reportId N; extent X`, `reportId=N`). Each report
falls in one of four sets, printed per collection:
  filed      one parent holding at least one live attachment with a stored file:
             skipped. A report with SOME of its chosen documents attached reads as
             filed too: telling partial from whole would need each report's EcoCat
             page, a read per report this does not make.
  re-file    one parent holding no live attachment with a stored file (a run that
             stopped mid-upload, or an upload that failed and was trashed): the
             report's documents are attached to that parent, no new item (#334).
  ambiguous  two or more parents carry the report id: printed with their keys and
             skipped, never guessed.
  new        no parent in two listings of the collection: a new item is filed.
Trashed attachments are not counted: one listing of the collection
(/collections/<key>/items) returns live children only, with their md5, where the
parent's meta.numChildren counts trashed children too. Zotero's S3 layer dedups
attachments by md5, so re-runs are cheap.

TOP-UP  --top-up [--codes C,..] [--reports C:id,..] [--dry-run]  (#407): visits the FILED reports, which a normal
        run never revisits, and attaches the data files (select_docs()'s: xls xlsx xlsm zip csv doc docx) their page
        lists and their parent lacks. Never a PDF (--all-docs is refused), and no store is read (--from-store is
        refused): the reports are every parent of each collection. A name held by a live attachment with a stored
        file (filename or title), bytes held under another name (`held-as-<name>`), a name whose trashed copy held
        a file (an owner trashed it: listed, not re-attached) and a file a `bytes=0-0` Range probe says is over
        MAX_MB, under 512 bytes or not served (`skip-<n>MB`, `tiny`, `dead`) are not attached. A parent carrying
        several report ids, an ambiguous report, one with no stored file and an id --reports names that is not
        in the collection are printed and left alone. --dry-run reads and downloads nothing and prints, per report,
        the missing names with sizes, then the totals, the files not attachable and why, the pages that failed or
        list nothing (and the --reports argument that re-runs them) and the extensions the pages carry that
        DOC_RE does not read. ECOCAT_PAUSE (0.5 s) spaces the page reads.
INPUT   --reports COTR:48,80;FRAN:80,...  -- or --  --from-store data/rag/fraser.duckdb
        (--from-store reads `EXTENT__reportId.pdf` origins straight out of a
         ragnar store, which is how we recover ids after a harvest dir is gone)
        ZOTERO_API_KEY environment variable (write access to the group), or when it is
        unset the first non-blank line of the file ZOTERO_API_KEY_FILE names ; group 4733734
OUTPUT  items + attachments in Zotero; a per-report status line; nothing local.
        --dry-run prints, per collection, each set's count, the new report ids, each
        re-file with its parent key and each ambiguous report with its parents' keys
        (the filed set only as a count), and writes nothing.
---------------------------------------------------------------------------
"""
import argparse, hashlib, json, os, re, sys, time, urllib.error, urllib.parse, urllib.request

GROUP = "4733734"
BASE = f"https://api.zotero.org/groups/{GROUP}"
ACAT = "https://a100.gov.bc.ca"
UA = {"User-Agent": "Mozilla/5.0"}

# watershed group code -> Zotero collection key (all under Fisheries > regions)
COLLECTIONS = {
    "BOWR": "KVAZMDU9", "MCGR": "8PE924W9", "COTR": "TD384BBA", "WILL": "6MAEDJJK",
    "UFRA": "9GE8WK2K", "TABR": "E8SC2MAW", "FRAN": "JVPHQ8KK", "LCHL": "UKKDUN7W",
    "NECR": "977GE58E",
}
# A document's href ends at its closing quote (spaces allowed before it), so the match reads the whole name
# whatever extension it holds before its last one (.xlsx, .docx, `.xls_1243_84.xls`).
DOC_RE = re.compile(r'/pub/acat/documents/r\d+/[^"\']+?\.(?:pdf|zip|xls|xlsx|xlsm|doc|docx|csv|txt)(?=\s*["\'])', re.I)
# Every document href on a page, read or not: report_page() sets the extensions DOC_RE leaves unread beside its documents.
ANY_DOC_RE = re.compile(r'/pub/acat/documents/r\d+/[^"\']+(?=\s*["\'])', re.I)
def api_key():
    """The Web API key: ZOTERO_API_KEY when set and not blank, else the first non-blank
    line of the file ZOTERO_API_KEY_FILE names. Exits when neither gives one, because an
    empty key otherwise reads as a JSON parse error three calls later. 0270 reaches this
    through its load of 0153, so the two scripts cannot read the key differently."""
    key = os.environ.get("ZOTERO_API_KEY", "").strip()
    if key:
        return key
    path = os.environ.get("ZOTERO_API_KEY_FILE", "").strip()
    if not path:
        sys.exit("ZOTERO_API_KEY is unset or empty and ZOTERO_API_KEY_FILE is unset: set one to a Zotero "
                 "Web API key with write access to the group (the file's first non-blank line)")
    try:
        with open(os.path.expanduser(path), encoding="utf-8-sig") as f:   # -sig: a leading BOM is not the key
            key = next((ln.strip() for ln in f if ln.strip()), "")
    except (OSError, UnicodeDecodeError) as e:
        sys.exit(f"ZOTERO_API_KEY is unset or empty and ZOTERO_API_KEY_FILE cannot be read: "
                 f"{getattr(e, 'strerror', None) or e.reason}")
    if not key:
        sys.exit("ZOTERO_API_KEY is unset or empty and the file ZOTERO_API_KEY_FILE names has no key in it")
    return key


API = api_key()

# ---- document selection policy -------------------------------------------
# An EcoCat report is 3-19 documents (main report + appendices + scanned 1:20k map
# sheets + data files). Attaching everything is several GB across a corpus this size
# and the scanned appendix parts (23-43 MB each) dominate that, so by default we take:
#   * ALL data files  (.xls/.xlsx/.zip/.csv/.doc/.docx) -- small, and the highest-value
#     material: FPCI form spreadsheets carry per-site "no fish captured" comments,
#     .zip are shapefiles
#   * ONE PDF as the MAIN report -- prefer a filename saying report/final and not
#     appendix/attach/map/plate/figure/photo/overview, else the first PDF not so named, else the
#     first PDF; no other PDF is taken
#   * hard size guard: skip any single file over MAX_MB, the main report excepted
# Documents the selection leaves out are listed in a NEW item's Extra with the EcoCat link;
# a re-file writes no Extra, and a file skipped for size shows only as `skip-<n>MB` in the
# status line. Either way they can be pulled from the EcoCat report page.
DATA_EXT = re.compile(r"\.(xls|xlsx|xlsm|zip|csv|doc|docx)$", re.I)
SUPPORTING = re.compile(r"(appendix|attach|map|plate|figure|photo|overview)", re.I)
MAX_MB = float(os.environ.get("MAX_MB", "25"))


def select_docs(docs, all_docs=False):
    """-> (chosen, skipped). See policy above."""
    if all_docs:
        return list(docs), []
    data = [d for d in docs if DATA_EXT.search(d)]
    pdfs = [d for d in docs if d.lower().endswith(".pdf")]
    main = [p for p in pdfs if re.search(r"(report|final)", p.rsplit("/", 1)[-1], re.I) and not SUPPORTING.search(p.rsplit("/", 1)[-1])]
    if not main:
        main = [p for p in pdfs if not SUPPORTING.search(p.rsplit("/", 1)[-1])]
    if not main:
        main = pdfs[:1]
    chosen = ([main[0]] if main else []) + data
    return chosen, [d for d in docs if d not in chosen]


def api(method, url, data=None, headers=None, raw=False, tries=6):
    """One Web API call -> (status, body).

    A 429 or 503 is retried after the server's Retry-After (the API sends one with
    each; 10 s when absent): the request was not processed, so a retried POST
    creates nothing twice. A Backoff header on a success asks for a pause before
    the next request, so it is honoured before returning (a 69-row dry run of
    0270 hit 429 on 25 titles in a row without it, 2026-11-01).
    """
    h = {"Zotero-API-Key": API}
    if headers:
        h.update(headers)
    body = data if raw else (json.dumps(data).encode() if data is not None else None)
    for i in range(tries):
        try:
            r = urllib.request.urlopen(urllib.request.Request(url, data=body, headers=h, method=method))
            st, bd, wait = r.status, r.read(), r.headers.get("Backoff")
        except urllib.error.HTTPError as e:
            st, bd = e.code, e.read()
            if st in (429, 503) and i < tries - 1:
                time.sleep(float(e.headers.get("Retry-After") or 10))
                continue
            wait = e.headers.get("Backoff")
        if wait:
            time.sleep(float(wait))
        return st, bd


def tok():
    return hashlib.md5(os.urandom(16)).hexdigest()[:32]


def fetch(url, timeout=90):
    return urllib.request.urlopen(urllib.request.Request(url, headers=UA), timeout=timeout).read()


PAUSE = float(os.environ.get("ECOCAT_PAUSE", "0.5"))     # seconds between two EcoCat page reads of a top-up


def probe_size(url, timeout=60):
    """-> a document's total bytes (-1 when the server does not say), or None when EcoCat does not serve
    it (404, 410, 403), from a `bytes=0-0` Range request: EcoCat answers 206 with the total in
    Content-Range, and a server that ignores the Range (200) gives its Content-Length, so no body is read
    either way. A 416 is an empty file (0). Any other HTTP error (429, 5xx) and any network error is not
    an answer about the document: it raises, and classify() reports it `unreachable` (#407)."""
    try:
        r = urllib.request.urlopen(urllib.request.Request(url, headers={**UA, "Range": "bytes=0-0"}), timeout=timeout)
    except urllib.error.HTTPError as e:
        if e.code in (403, 404, 410):
            return None
        if e.code == 416:
            return 0
        raise
    with r:
        if r.status == 206:                       # the total is after the slash; absent or `*` is unknown
            total = (r.headers.get("Content-Range") or "").rsplit("/", 1)[-1]
        else:                                     # the whole file is the answer: its Content-Length
            total = r.headers.get("Content-Length") or ""
        return int(total) if total.isdigit() else -1


def report_page(rid, unread=None):
    """Return (title, author, year, [doc urls]) for an EcoCat report. With `unread` (a set) the
    extension of every document href DOC_RE does not read is added to it (`.xlsb`), so a count can say
    what the pages carry beyond what 0153 attaches (#407).

    Page structure (verified against several reports):
      title  -> a heading reading "Report:  <the actual title>"
      fields -> "<Label>:</B>&nbsp; <value><BR>" pairs (Author, Date Published, ...)
    Do NOT fall back to <title>, which is the site-wide "Aquatic Report Catalogue".
    """
    import html as _h
    raw = fetch(f"{ACAT}/pub/acat/public/viewReport.do?reportId={rid}", timeout=60).decode("utf8", "ignore")
    # A document's href is percent-encoded here, where its URL is built: EcoCat serves names
    # holding `#` (report 59949's "...ProgressReport#3_..."), which a fetch of the raw href reads
    # as a fragment and asks for a truncated path (404). `%` stays safe, so an escape EcoCat
    # already wrote is not encoded twice, and doc_name() unquotes back to the same name.
    docs = sorted(set(ACAT + urllib.parse.quote(m, safe="/%") for m in DOC_RE.findall(raw)))
    if unread is not None:
        unread.update(os.path.splitext(h.rstrip())[1].lower() or "(none)"
                      for h in ANY_DOC_RE.findall(raw) if not DOC_RE.match(h.rstrip() + '"'))

    def field(label):
        m = re.search(label + r"\s*:\s*</B>\s*(?:&nbsp;)*\s*([^<]{2,300})", raw, re.I)
        return re.sub(r"\s+", " ", _h.unescape(m.group(1))).strip() if m else ""

    title = ""
    for m in re.finditer(r"<(H[1-4])[^>]*>(.*?)</\1>", raw, re.I | re.S):
        txt = re.sub(r"\s+", " ", _h.unescape(re.sub(r"<[^>]+>", "", m.group(2)))).strip()
        if re.match(r"^Report\s*:", txt, re.I):
            title = re.sub(r"^Report\s*:\s*", "", txt, flags=re.I).strip()
            break
    if not title:
        title = f"EcoCat report {rid}"
    y = re.search(r"\b(19|20)\d{2}\b", field("Date Published") or field("Publication Date"))
    return title[:400], field("Author")[:300], (y.group(0) if y else ""), docs


RID_RE = re.compile(r"reportId[=:]?\s*(\d+)")


def collection_reports(coll_key, kids=None):
    """-> {reportId: [(parent key, holds a file)]} for the parent items of a collection.

    One paged listing of /collections/<key>/items, which returns the collection's
    parent items and their live children (trashed children are omitted; each
    attachment carries its `md5`, None when no file is stored). A parent "holds a
    file" when at least one live attachment under it has an md5. Report ids are read
    from parent items only, in Extra and url, in every form the library uses (RID_RE),
    so a child whose title carries "reportId" is never read as a report.

    A parent is a top-level item (no `parentItem`) that is not trashed, an attachment or
    a note: a standalone attachment or note carrying a report id is no report. That
    matches data-raw/store_key_map.R, which holds the same definition in SQL (the whole
    library, attachments and notes left out); the two are tied by this note, not by
    shared code, so a change to one is made to the other. A standalone attachment is skipped silently
    (data-raw/zotero_upload_check.py case (af)); a note is skipped by the same test and
    not tested, since a real note carries neither a url nor an Extra to match.

    With `kids` (a dict) each parent's live attachments are added to it as
    {parent key: [(names: its filename and title, md5 or None)]}, so a caller can read what a
    parent holds without a read of its own (#407).

    The listing is read by offset, so a write to the collection between two pages (a child
    trashed by 0270, 0275 or 0276, a sync) can shift an item past the page boundary unread;
    sorting by dateAdded keeps an item added meanwhile from doing so, and the caller lists
    again before creating a parent (see the main loop).
    """
    parents, held, start = {}, set(), 0
    while True:
        st, bd = api("GET", f"{BASE}/collections/{coll_key}/items?sort=dateAdded&direction=asc"
                            f"&limit=100&start={start}")
        if st != 200:
            sys.exit(f"listing collection {coll_key} failed: HTTP {st} {bd[:200]}")
        items = json.loads(bd)
        for it in items:
            d = it["data"]
            if d.get("deleted"):
                continue
            if d.get("parentItem"):
                if d.get("itemType") == "attachment" and d.get("md5"):
                    held.add(d["parentItem"])
                if kids is not None and d.get("itemType") == "attachment":
                    kids.setdefault(d["parentItem"], []).append(
                        ({n for n in (d.get("filename"), d.get("title")) if n}, d.get("md5")))
                continue
            if d.get("itemType") in ("attachment", "note"):
                continue
            blob = " ".join(str(d.get(k, "")) for k in ("url", "extra"))
            for rid in set(RID_RE.findall(blob)):
                parents.setdefault(rid, []).append(it["key"])
        start += 100
        if len(items) < 100:
            break
    return {rid: [(k, k in held) for k in sorted(set(ks))] for rid, ks in parents.items()}


def sort_reports(ids, reports):
    """-> (new, filed, refile {rid: parent}, ambiguous {rid: [parents]}) for target report ids."""
    new, filed, refile, ambiguous = [], [], {}, {}
    for rid in sorted(ids, key=int):
        ps = reports.get(rid, [])
        if not ps:
            new.append(rid)
        elif len(ps) > 1:
            ambiguous[rid] = [k for k, _ in ps]
        elif ps[0][1]:
            filed.append(rid)
        else:
            refile[rid] = ps[0][0]
    return new, filed, refile, ambiguous


def attach(parent_key, url, fname, exempt_size=False, held_md5=None):
    """Create an attachment item under parent and upload the file (4-step S3).

    Never raises: EcoCat serves the occasional dead document link (404) and a
    single bad file must not abort a batch of hundreds of reports.

    `exempt_size` bypasses MAX_MB — used for the MAIN report, which must always
    be attached. The size guard exists to keep scanned appendix/map bulk out of
    the shared library, not to drop the report itself (52364's report is 32 MB,
    and capping it left the item with no attachment at all).

    `held_md5` ({md5: name} of the parent's live stored files) skips a file whose bytes the parent
    already holds under another name, `held-as-<name>`, as 0276's held() does (#407).
    """
    try:
        data = fetch(url)
    except Exception as e:
        return f"fetch-fail({getattr(e, 'code', type(e).__name__)})"
    if len(data) < 512:
        return "tiny/failed"
    if not exempt_size and len(data) > MAX_MB * 1048576:
        return f"skip-{len(data)//1048576}MB"
    h = hashlib.md5(data).hexdigest()
    if held_md5 is not None and h in held_md5:
        return f"held-as-{held_md5[h]}"
    res = upload(parent_key, data, fname)
    if held_md5 is not None and res in ("uploaded", "exists"):
        held_md5[h] = fname                       # a later file of the same bytes on this page is held now
    return res


def trash(key, empty_only=False):
    """Move an item to the trash: read it, then PATCH `deleted: 1` at its version.

    With `empty_only`, an attachment that holds a file at this read is refused, "holds <md5>":
    a caller clearing an empty attachment acts on an earlier read, and a file can land on it
    since (a registration that committed late, the desktop client's upload). Returns
    "trashed" (also for an item already in the trash), "holds <md5>", or the failure, and
    never raises, so a caller cleaning up after a failed upload still reports that upload.
    """
    try:
        st, bd = api("GET", f"{BASE}/items/{key}")
        if st != 200:
            return f"get-{st}"
        it = json.loads(bd)
        if it["data"].get("deleted"):
            return "trashed"
        if empty_only and it["data"].get("md5"):
            return f"holds {it['data']['md5']}"
        st, _ = api("PATCH", f"{BASE}/items/{key}", data={"deleted": 1},
                    headers={"Content-Type": "application/json",
                             "If-Unmodified-Since-Version": str(it["version"])})
        return "trashed" if st == 204 else f"patch-{st}"
    except Exception as e:
        return type(e).__name__


def _stored_md5(key):
    """-> (read, md5): whether the attachment could be read, and the md5 the server holds
    for its file (None when none is stored). A read that fails is not "no file"."""
    try:
        st, bd = api("GET", f"{BASE}/items/{key}")
        if st != 200:
            return False, None
        return True, json.loads(bd)["data"].get("md5")
    except Exception:
        return False, None


def _send(att, data, fname, md5, stage):
    """Steps 2-4 of an upload into the attachment `att`: authorize, S3, register. -> status.
    `stage[0]` names the step reached, so a caller knows whether a registration was sent."""
    body = f"md5={md5}&filename={urllib.parse.quote(fname)}&filesize={len(data)}&mtime={int(time.time()*1000)}".encode()
    st, bd = api("POST", f"{BASE}/items/{att}/file", data=body, raw=True,
                 headers={"Content-Type": "application/x-www-form-urlencoded", "If-None-Match": "*"})
    try:
        a = json.loads(bd)
    except Exception:
        return f"auth-fail {st}"
    if a.get("exists") == 1:
        return "exists"
    s3 = a["prefix"].encode() + data + a["suffix"].encode()
    stage[0] = "s3"
    try:
        urllib.request.urlopen(urllib.request.Request(a["url"], data=s3, headers={"Content-Type": a["contentType"]}, method="POST"), timeout=600)
    except urllib.error.HTTPError as e:
        return f"s3-{e.code}"
    stage[0] = "register"
    st, _ = api("POST", f"{BASE}/items/{att}/file", data=f"upload={a['uploadKey']}".encode(), raw=True,
                headers={"Content-Type": "application/x-www-form-urlencoded", "If-None-Match": "*"})
    return "uploaded" if st == 204 else f"register-{st}"


def upload(parent_key, data, fname, ctype=None):
    """Create an imported-file attachment under parent and upload `data` (4-step S3).

    Shared with 0270, which uploads PDFs from the local Zotero storage rather than
    from a URL, and with 0275 and 0276, which pass `ctype` for a file that is not a PDF
    (with none, anything not named .pdf is application/octet-stream). Returns a status
    string, "uploaded" or "exists" on success, and never raises.

    A failure after the attachment is created (an HTTP error, a dropped connection, a
    timeout) leaves no empty attachment behind (#286): the attachment is read once, and
    if it holds the bytes' md5 the upload landed and "uploaded" is returned (api()
    retries a 503 with If-None-Match: *, so a retry of a registration that succeeded
    reads 412); if it holds none it is trashed (never once a file has landed on it), and the
    failure is returned with "; attachment <key> trashed", or "; TRASH-FAIL <key>" when the
    trash failed too. Where whether a file landed is unknown, the attachment is left: when it
    cannot be read back ("; attachment <key> UNREAD, left"), and when the authorization or the
    registration was sent and not refused with a 4xx ("UNSETTLED, left"). One that stays empty
    is cleared by a later 0270 run where it sits beside a stored PDF of its name, or by a later
    0153 re-file of its report once a file of its name lands; elsewhere it waits to be trashed by
    hand (0275 and 0276 refuse an item holding one).
    """
    ctype = ctype or ("application/pdf" if fname.lower().endswith(".pdf") else "application/octet-stream")
    st = None
    try:
        st, bd = api("POST", f"{BASE}/items",
                     data=[{"itemType": "attachment", "parentItem": parent_key, "linkMode": "imported_file",
                            "title": fname, "contentType": ctype, "filename": fname}],
                     headers={"Content-Type": "application/json", "Zotero-Write-Token": tok()})
        att = json.loads(bd)["successful"]["0"]["key"]
    except Exception as e:
        return f"att-fail {st if st is not None else type(e).__name__}"
    md5 = hashlib.md5(data).hexdigest()
    stage = ["authorize"]
    try:
        res = _send(att, data, fname, md5, stage)
    except Exception as e:
        res = f"error {type(e).__name__}"
    if res in ("uploaded", "exists"):
        return res
    read, held = _stored_md5(att)
    if read and held == md5:
        return "uploaded"
    # Whether a file landed is unknown when the read failed (as it may just after a dropped
    # connection), or when the authorization or the registration was sent and not refused
    # outright with a 4xx (a 502, a 504, a connection dropped after sending): both can attach a
    # file (authorization through the server's md5 dedup, "exists"), and the server may commit
    # it after this read. Only a failure at S3 (registration never sent) or a 4xx is settled.
    if not read:
        return f"{res}; attachment {att} UNREAD, left"
    if stage[0] in ("authorize", "register") and not re.match(r"(auth-fail |register-)4[0-9]{2}$", res):
        return f"{res}; attachment {att} UNSETTLED, left"
    t = trash(att, empty_only=True)
    if t == f"holds {md5}":
        return "uploaded"
    if t.startswith("holds "):
        return f"{res}; attachment {att} holds another file, left"
    return f"{res}; attachment {att} trashed" if t == "trashed" else f"{res}; TRASH-FAIL {att} ({t})"


def doc_name(url):
    """The attachment name 0153 gives a document: its unquoted file name, cut to 120 characters."""
    return urllib.parse.unquote(url.rsplit("/", 1)[-1])[:120]


def child_files(parent):
    """-> (held {name: md5}, empty {name: [empty attachment keys]}, trashed {names}) under `parent`, read
    now (trashed children included, paged), or None when the read fails. A name is held when a live
    attachment carrying it (filename or title) has a stored file; an empty one is an imported-file attachment with
    none (a link has no file to lack, and is neither held nor empty); a trashed one
    is in the trash and held a file, so an owner trashed it (a failed upload's attachment is trashed with no file, and
    is no copy: a name with only that is attached again) (#407)."""
    held, empty, trashed, start = {}, {}, set(), 0
    while True:
        st, bd = api("GET", f"{BASE}/items/{parent}/children?includeTrashed=1&limit=100&start={start}")
        if st != 200:
            return None
        kids = json.loads(bd)
        for c in kids:
            d = c["data"]
            if d.get("itemType") != "attachment":
                continue
            names = {n for n in (d.get("filename"), d.get("title")) if n}
            if d.get("deleted"):
                if d.get("md5"):                  # a trashed copy: it held a file. One with none is a failed upload's residue
                    trashed |= names
            elif d.get("md5"):
                held.update({n: d["md5"] for n in names})
            elif d.get("linkMode") in ("imported_file", "imported_url"):   # a link has no file to be empty of
                for n in names:
                    empty.setdefault(n, []).append(c["key"])
        if len(kids) < 100:
            return held, empty, trashed
        start += 100


def live_children(parent):
    """-> (held names, {name: [empty attachment keys]}) under `parent`, read now, or None when the
    read fails (child_files(), live children only)."""
    r = child_files(parent)
    return None if r is None else (set(r[0]), r[1])


def file_report(code, rid, coll, all_docs=False, parent=None):
    """File one report. With `parent` (a re-file, #334) no item is created: the parent's children
    are read again just before attaching, a chosen document whose name a live attachment holding a
    file already carries is not attached again (a file that landed since the listing), and a live
    empty attachment of a document's name is trashed (empty_only) once that document's file lands."""
    try:
        title, author, year, docs = report_page(rid)
    except Exception as e:
        return f"{code} {rid}: page-fail {e}"
    if not docs:
        return f"{code} {rid}: no documents (record-only)"
    chosen, skipped = select_docs(docs, all_docs)
    if parent:
        kids = live_children(parent)
        if kids is None:
            return f"{code} {rid}: re-file onto {parent}: children-read-fail"
        held, empty = kids
        todo = [u for u in chosen if doc_name(u) not in held]
        key = parent
    else:
        view = f"{ACAT}/pub/acat/public/viewReport.do?reportId={rid}"
        extra = f"EcoCat reportId: {rid}\nacat_report_url: {view}"
        if skipped:
            extra += ("\nNot attached (%d of %d docs — fetch from the EcoCat link above): %s"
                      % (len(skipped), len(docs), ", ".join(s.rsplit("/", 1)[-1][:40] for s in skipped)))
        item = {"itemType": "report", "title": title, "date": year, "url": view,
                "institution": author, "extra": extra, "collections": [coll],
                "tags": [{"tag": code}, {"tag": "ecocat-harvest"}, {"tag": "fish-passage"}]}
        if author:
            item["creators"] = [{"creatorType": "author", "name": author}]
        st, bd = api("POST", f"{BASE}/items", data=[item],
                     headers={"Content-Type": "application/json", "Zotero-Write-Token": tok()})
        try:
            key = json.loads(bd)["successful"]["0"]["key"]
        except Exception:
            return f"{code} {rid}: create-fail {st} {bd[:100]}"
        empty, todo = {}, chosen
    res, cleared = [], []
    for u in todo:
        # chosen[0] is the main report when a PDF was picked -> never size-capped
        main_pdf = (u == chosen[0] and u.lower().endswith(".pdf"))
        r = attach(key, u, doc_name(u), exempt_size=main_pdf)
        res.append(r)
        if r in ("uploaded", "exists"):
            for k in empty.get(doc_name(u), []):
                t = trash(k, empty_only=True)
                cleared.append(f"trashed empty {k}" if t == "trashed" else f"kept {k}: {t}")
    ok = sum(1 for r in res if r in ("uploaded", "exists"))
    head = f"{code} {rid}: {key}" + (f" (re-filed, {len(chosen) - len(todo)} already held)" if parent else "")
    return (f"{head} | {ok}/{len(todo)} attached, {len(skipped)} skipped "
            f"[{','.join(sorted(set(res))) or '-'}]" + (f" [{'; '.join(cleared)}]" if cleared else "")
            + f" | {title[:46]}")


def _store_origins(path):
    """Read `origin` out of a ragnar store. Prefers python duckdb; falls back to
    Rscript (the repo is R-centric and R's duckdb is always present here)."""
    try:
        import duckdb
        con = duckdb.connect(path, read_only=True)
        rows = [r[0] for r in con.execute("SELECT origin FROM documents").fetchall()]
        con.close()
        return rows
    except ImportError:
        import subprocess
        r = subprocess.run(["Rscript", "-e", (
            "suppressMessages(library(DBI));"
            f"s<-dbConnect(duckdb::duckdb(),'{path}',read_only=TRUE);"
            "cat(dbGetQuery(s,'SELECT origin FROM documents')$origin,sep='\\n');"
            "dbDisconnect(s,shutdown=TRUE)")], capture_output=True, text=True)
        if r.returncode != 0:
            sys.exit(f"could not read store: {r.stderr[-400:]}")
        return [l for l in r.stdout.splitlines() if l.strip()]


def ids_from_store(path, codes):
    rows = [(o,) for o in _store_origins(path)]
    out = {}
    for (o,) in rows:
        m = re.match(r"^([A-Za-z]+)__(\d+)\.pdf$", os.path.basename(o))
        if m and (not codes or m.group(1).upper() in codes) and m.group(1).upper() in COLLECTIONS:
            out.setdefault(m.group(1).upper(), set()).add(m.group(2))
    return out


# ---- the top-up of filed reports (#407) ------------------------------------------
def data_docs(docs):
    """The data files select_docs() chooses from a page's documents, so a top-up and a first filing
    cannot disagree on what a report's data files are."""
    return [d for d in select_docs(docs)[0] if DATA_EXT.search(d)]


def classify(url):
    """-> (kind, size) for a document a top-up would attach: kind is `ok`, `dead` (EcoCat does not
    serve it), `tiny` (under 512 bytes, which attach() refuses), `over-cap` (over MAX_MB, never
    downloaded) or `unreachable` (the probe itself failed); size is None unless the probe read it."""
    try:
        size = probe_size(url)
    except Exception:
        return "unreachable", None
    if size is None:
        return "dead", None
    if 0 <= size < 512:
        return "tiny", size
    if size > MAX_MB * 1048576:
        return "over-cap", size
    return "ok", (size if size >= 0 else None)


def read_page(rid, cache, stats):
    """-> ("ok", docs) or ("fail", error) for a report's EcoCat page, read at most once per run (a
    report id carried by two collections is fetched once), after a pause, with one retry."""
    if rid not in cache:
        for attempt in (1, 2):
            time.sleep(PAUSE)
            unread = set()
            try:
                docs = report_page(rid, unread=unread)[3]
            except Exception as e:
                cache[rid] = ("fail", f"{type(e).__name__} {e}"[:120])
                continue
            cache[rid] = ("ok", docs)
            for ext in unread:
                stats["unread_ext"].setdefault(ext, set()).add(rid)
            break
    return cache[rid]


def _size_mb(n):
    return "?" if n is None else f"{n / 1048576:.1f} MB"


def top_up_report(code, rid, parent, listed, docs, dry_run, stats):
    """Attach the data files a filed report's page lists and its parent lacks, onto that parent: never
    a PDF, never a name held by a live attachment with a file (by filename or title), never bytes the
    parent already holds under another name, never a name with a trashed copy (an owner may have
    trashed it on purpose, or a failed upload did: listed, not attached), never a file the Range probe
    says is over MAX_MB, under 512 bytes or not served. -> a status line, or None when nothing is missing.
    `listed` is what the collection listing showed the parent hold; a dry run only reads."""
    urls = {doc_name(u): u for u in data_docs(docs)}
    if all(n in listed for n in urls):
        return None
    kids = child_files(parent)               # fresh: held names and bytes now, empties, trashed copies
    if kids is None:
        stats["children_fail"].append((code, rid, parent))
        return f"{code} {rid}: {parent}: children-read-fail"
    held, empty, trashed = kids
    held_md5 = {md5: n for n, md5 in held.items()}
    missing = [n for n in urls if n not in held]
    if not missing:
        return None
    res, cleared, parts = [], [], []
    for n in missing:
        stats["missing"].append((code, rid, n))
        stats["by_ext"][os.path.splitext(n)[1].lower()] = stats["by_ext"].get(os.path.splitext(n)[1].lower(), 0) + 1
        if n in trashed:
            stats["trashed_copy"].append((code, rid, n))
            stats["not_attached"].append((code, rid, n, "trashed-copy"))
            parts.append(f"{n}: trashed-copy")
            continue
        kind, size = classify(urls[n])
        if size is not None and size > 0:
            stats["bytes"] += size
        if kind != "ok":
            why = f"skip-{size // 1048576}MB" if kind == "over-cap" else kind
            stats["not_attached"].append((code, rid, n, why))
            parts.append(f"{n}: {why}")
            continue
        if dry_run:
            parts.append(f"{n} ({_size_mb(size)})")
            continue
        r = attach(parent, urls[n], n, held_md5=held_md5)
        res.append(r)
        if r in ("uploaded", "exists"):
            stats["attached"].append((code, rid, n))
            parts.append(n)
            for k in empty.get(n, []):
                t = trash(k, empty_only=True)
                cleared.append(f"trashed empty {k}" if t == "trashed" else f"kept {k}: {t}")
        else:
            stats["not_attached"].append((code, rid, n, r))
            parts.append(f"{n}: {r}")
    ok = sum(1 for r in res if r in ("uploaded", "exists"))
    if ok:
        stats["topped"] += 1
    verb = "missing" if dry_run else f"{ok}/{len(res)} attached; missing"
    return (f"{code} {rid}: {parent} | {verb} {len(missing)}: {'; '.join(parts)}"
            + (f" [{'; '.join(cleared)}]" if cleared else ""))


def _rerun(rows):
    """The `--reports` argument that re-runs only the (code, rid, ...) rows."""
    by = {}
    for r in rows:
        by.setdefault(r[0], []).append(r[1])
    arg = ";".join(f"{c}:{','.join(ids)}" for c, ids in sorted(by.items()))
    return f'--reports "{arg}"' if len(by) > 1 else f"--reports {arg}"


def top_up(codes=None, ids=None, dry_run=False):
    """Visit the filed reports of the collections of `codes` (default every one; with `ids`, {code:
    {report ids}}, only those) and attach the data files each one's page lists and its parent lacks.

    A report is topped up when one parent in the collection holds a stored file and carries only that
    report id. Reports with no stored file (a re-file), two parents (ambiguous), a parent that carries
    several report ids (a workbook could land on the wrong report) or no parent in the collection (new:
    filed elsewhere, or by id only) are printed and left alone. -> stats, a dict of the lists and counts
    the log prints (data-raw/zotero_upload_check.py reads them)."""
    stats = {"visited": [], "missing": [], "not_attached": [], "trashed_copy": [], "attached": [], "topped": 0,
             "skipped": {"multi": [], "ambiguous": [], "refile": [], "new": []}, "page_fail": [], "no_docs": [],
             "children_fail": [], "unread_ext": {}, "by_ext": {}, "bytes": 0}
    cache = {}
    codes = set(codes) if codes else set(ids or COLLECTIONS)
    if ids:
        codes &= set(ids)                      # --codes and --reports each narrow: a code only one names is not visited
    for code in sorted(codes):
        if code not in COLLECTIONS:
            print(f"\n=== {code}: no collection for this code; skipped ===", flush=True)
            continue
        coll, kids = COLLECTIONS[code], {}
        reports = collection_reports(coll, kids)
        want = set((ids or {}).get(code, reports))
        new, filed, refile, ambiguous = sort_reports(want, reports)
        carried = {}
        for rid, ps in reports.items():
            for k, _ in ps:
                carried.setdefault(k, set()).add(rid)
        multi = [r for r in filed if len(carried[reports[r][0][0]]) > 1]
        todo = [r for r in filed if r not in multi]
        for kind, rows in (("multi", [(code, r, reports[r][0][0]) for r in multi]),
                           ("ambiguous", [(code, r, ",".join(k for k, _ in reports[r])) for r in ambiguous]),
                           ("refile", [(code, r, reports[r][0][0]) for r in refile]),
                           ("new", [(code, r, "") for r in new])):
            stats["skipped"][kind] += rows
        print(f"\n=== {code} ({coll}): top-up | {len(want)} targeted | {len(filed)} filed | {len(multi)} on a parent "
              f"carrying several reports | {len(ambiguous)} ambiguous | {len(refile)} to re-file | {len(new)} new ===",
              flush=True)
        for kind in ("multi", "ambiguous", "refile", "new"):
            for _, rid, ks in [r for r in stats["skipped"][kind] if r[0] == code]:
                print(f"    {kind} {rid}{': parents ' + ks if ks else ''} (not topped up)", flush=True)
        for rid in todo:
            parent = reports[rid][0][0]
            state, docs = read_page(rid, cache, stats)
            if state == "fail":
                stats["page_fail"].append((code, rid, docs))
                print(f"    {code} {rid}: page-fail {docs}", flush=True)
                continue
            if not docs:
                stats["no_docs"].append((code, rid))
                print(f"    {code} {rid}: no documents on the page", flush=True)
                continue
            stats["visited"].append((code, rid))
            listed = {n for names, md5 in kids.get(parent, []) if md5 for n in names}
            try:
                line = top_up_report(code, rid, parent, listed, docs, dry_run, stats)
            except Exception as e:                      # never abort the batch
                line = f"{code} {rid}: ERROR {type(e).__name__} {e}"
            if line:
                print("    " + line, flush=True)
        mine = lambda rows: sum(1 for r in rows if r[0] == code)
        print(f"    {code}: {mine(stats['visited'])} visited | {mine(stats['missing'])} data files missing | "
              f"{mine(stats['not_attached'])} not attachable | {mine(stats['attached'])} attached | "
              f"{mine(stats['page_fail'])} page(s) failed | {mine(stats['no_docs'])} with no documents", flush=True)
    miss = len({(r[0], r[1]) for r in stats["missing"]})
    print(f"\ntop-up {'dry run' if dry_run else 'live'}: {len(stats['visited'])} reports visited | {miss} with a data file "
          f"missing | {len(stats['missing'])} files missing, {_size_mb(stats['bytes'])} probed | "
          f"by extension {dict(sorted(stats['by_ext'].items()))}", flush=True)
    na = {}
    for r in stats["not_attached"]:
        why = re.sub(r"\d+", "<n>", r[3]) if r[3].startswith("skip-") else r[3].split(";")[0]
        na[why] = na.get(why, 0) + 1
    print(f"not attached: {na or 'none'} | trashed copies {len(stats['trashed_copy'])} | skipped reports "
          f"{ {k: len(v) for k, v in stats['skipped'].items()} } | extensions DOC_RE does not read "
          f"{ {e: sorted(v, key=int) for e, v in sorted(stats['unread_ext'].items())} or 'none' }", flush=True)
    for label, rows in (("page failed", stats["page_fail"]), ("no documents", stats["no_docs"]),
                        ("children unread", stats["children_fail"])):
        if rows:
            print(f"{label}: {', '.join(f'{r[0]}:{r[1]}' for r in rows)}; re-run only them with: --top-up {_rerun(rows)}")
    return stats


if __name__ == "__main__":
    p = argparse.ArgumentParser()
    p.add_argument("--from-store")
    p.add_argument("--codes", default="")
    p.add_argument("--reports", default="")           # CODE:id,id;CODE:id
    p.add_argument("--dry-run", action="store_true")
    p.add_argument("--all-docs", action="store_true", help="attach every document (ignores the selection policy)")
    p.add_argument("--top-up", action="store_true",
                   help="visit the filed reports of the collections and attach the data files they lack (#407)")
    a = p.parse_args()
    if a.top_up and a.from_store:
        p.error("--top-up reads the collections, not a store: leave out --from-store (--codes and --reports narrow it)")
    if a.top_up and a.all_docs:
        p.error("--top-up attaches data files only and never a PDF: leave out --all-docs")
    codes = {c.strip().upper() for c in a.codes.split(",") if c.strip()}

    targets = {}
    if a.from_store:
        targets = ids_from_store(a.from_store, codes)
    for chunk in filter(None, a.reports.split(";")):
        c, ids = chunk.split(":", 1)
        targets.setdefault(c.strip().upper(), set()).update(i.strip() for i in ids.split(",") if i.strip())

    grand = 0
    if a.top_up:
        grand = top_up(codes or None, targets or None, a.dry_run)["topped"]
        targets = {}
    for code, ids in sorted(targets.items()):
        if code not in COLLECTIONS:
            print(f"\n=== {code}: no collection for this code; skipped ===", flush=True)
            continue
        coll = COLLECTIONS[code]
        new, filed, refile, ambiguous = sort_reports(ids, collection_reports(coll))
        print(f"\n=== {code} ({coll}): {len(ids)} targeted | {len(filed)} filed | {len(new)} new | "
              f"{len(refile)} to re-file | {len(ambiguous)} ambiguous ===", flush=True)
        for rid, ks in ambiguous.items():
            print(f"    ambiguous {rid}: parents {','.join(ks)} (skipped)", flush=True)
        if new and not a.dry_run:
            # A parent missed by one paged read (a write between pages) must not get a second
            # parent that every later run would then skip as ambiguous: create only a report
            # missing from a second listing too.
            again = sort_reports(new, collection_reports(coll))
            if again[0] != new:
                print(f"    listed on a second read, not filed this run: {','.join(sorted(set(new) - set(again[0]), key=int))}", flush=True)
            new = again[0]
        if a.dry_run:
            print("    new:", ",".join(new) or "-")
            for rid, k in refile.items():
                print(f"    re-file {rid} onto {k}")
            continue
        for rid, k in [(r, None) for r in new] + list(refile.items()):
            try:
                print("  " + file_report(code, rid, coll, a.all_docs, parent=k), flush=True)
            except Exception as e:                      # never abort the batch
                print(f"  {code} {rid}: ERROR {type(e).__name__} {e}", flush=True)
            grand += 1
    print(f"\nfiled {grand} report(s)")
