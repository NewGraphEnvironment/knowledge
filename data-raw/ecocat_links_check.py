#!/usr/bin/env python3
"""
data-raw/ecocat_links_check.py
---------------------------------------------------------------------------
Measures 0153's DOC_RE (#399) on the live EcoCat report pages of every report the tracked
data/*/fiss_xls_manifest.csv files list. Reads only: it never calls the Zotero API (a dummy key
satisfies 0153's load) and fetches each page once. Run from the repo root, with network:

    python3 data-raw/ecocat_links_check.py

Each page is read three ways:
  new     0153's report_page(), with its fetch() replaced by the bytes already fetched;
  old     the pattern before #399 (no terminator), encoded as report_page() does;
  parser  the stdlib HTMLParser: each href, stripped, holding /pub/acat/documents/r<id>/ and ending
          (case ignored) in a listed extension (LISTED: DOC_RE's, `.xlsm` since #407), encoded the same way.

Pass conditions (exit status 1 when one fails):
  1. new equals parser on every fetched page. A mismatch where the match ends fails; any other
     (an HTML entity, an apostrophe, which neither pattern reads) is listed as predating #399.
  2. every old URL absent from new is a truncation of a new URL, a truncation of an href whose
     extension is not listed, or text that is no href; one that is itself a parser URL, or whose href
     holds a listed extension followed by text (`?`, `#`, `;`, `/`, `&`, a space), is a lost link; one it cannot place fails too.
  3. a page that fails to fetch, or fetches and lists no document, is counted and listed, never counted
     as agreeing.
  4. a range request (bytes=0-1023) for every URL new reads and old does not answers 200 or 206;
     the short names old read instead are requested too, counting apart those that are themselves
     a document on the page (a same-stem pair); their answers are printed, not judged.
"""
import collections
import concurrent.futures
import csv
import glob
import html.parser
import importlib.util
import os
import re
import sys
import time
import urllib.error
import urllib.parse
import urllib.request

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
os.environ["ZOTERO_API_KEY"] = "dummy-key-never-sent"      # 0153 reads a key at load; no Zotero call is made here
_spec = importlib.util.spec_from_file_location("z0153", os.path.join(ROOT, "scripts", "0153-reports-to-zotero.py"))
z = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(z)

OLD_RE = re.compile(r'/pub/acat/documents/r\d+/[^"\']+?\.(?:pdf|zip|xls|xlsx|doc|docx|csv|txt)', re.I)
# OLD_RE stays the pattern as it was before #399 (no .xlsm, no terminator); LISTED and AFTER_EXT are what 0153 reads now,
# .xlsm among them since #407
LISTED = (".pdf", ".zip", ".xls", ".xlsx", ".xlsm", ".doc", ".docx", ".csv", ".txt")
# a listed extension the name goes on past without another word character or dot (`.pdf?x=1`, `.pdf;id=1`, `.pdf final`)
AFTER_EXT = re.compile(r"\.(?:pdf|zip|xls|xlsx|xlsm|doc|docx|csv|txt)(?![\w.])", re.I)
DOCPATH = re.compile(r"/pub/acat/documents/r\d+/")


def encode(path):
    return z.ACAT + urllib.parse.quote(path, safe="/%")


class Hrefs(html.parser.HTMLParser):
    def __init__(self):
        super().__init__()
        self.hrefs = []

    def handle_starttag(self, tag, attrs):
        for k, v in attrs:
            if k == "href" and v:
                self.hrefs.append(v.strip())


def doc_hrefs(raw):
    p = Hrefs()
    p.feed(raw)
    p.close()
    return [h[h.index("/pub/acat/documents/"):] for h in p.hrefs if DOCPATH.search(h)]


def fetch_page(rid):
    url = f"{z.ACAT}/pub/acat/public/viewReport.do?reportId={rid}"
    err = ""
    for k in range(2):
        try:
            return z.fetch(url, timeout=60), ""
        except Exception as e:                       # 403 and timeouts are common here (0200)
            err = f"{type(e).__name__}: {e}"
            time.sleep(2)
    return None, err


def range_status(url):
    req = urllib.request.Request(url, headers={**z.UA, "Range": "bytes=0-1023"})
    try:
        with urllib.request.urlopen(req, timeout=60) as r:
            r.read(1024)
            return r.status
    except urllib.error.HTTPError as e:
        return e.code
    except Exception as e:
        return f"{type(e).__name__}"


def main():
    rids = set()
    for f in sorted(glob.glob(os.path.join(ROOT, "data", "*", "fiss_xls_manifest.csv"))):
        with open(f, newline="") as fh:
            rids.update(r["report_id"] for r in csv.DictReader(fh))
    rids = sorted(rids, key=int)
    print(f"reports in the manifests: {len(rids)}")

    with concurrent.futures.ThreadPoolExecutor(max_workers=4) as ex:
        got = dict(zip(rids, ex.map(fetch_page, rids)))
    failed = {r: e for r, (b, e) in got.items() if b is None}
    pages = {r: b for r, (b, e) in got.items() if b is not None}
    print(f"pages read: {len(pages)}; failed to fetch: {len(failed)}")
    for r, e in failed.items():
        print(f"  fetch failed, report {r}: {e}")

    real_fetch = z.fetch
    bad = bool(failed)
    only_new, kinds = {}, collections.Counter()
    ends, other = [], []
    for rid, body in pages.items():
        z.fetch = lambda url, timeout=90, body=body: body
        try:
            new = set(z.report_page(rid)[3])
        finally:
            z.fetch = real_fetch
        raw = body.decode("utf8", "ignore")
        old = set(encode(m) for m in OLD_RE.findall(raw))
        allh = set(encode(h) for h in doc_hrefs(raw))
        par = set(h for h in (encode(h) for h in doc_hrefs(raw)) if h.lower().endswith(LISTED))
        if not par:
            bad = True
            print(f"  NO DOCUMENTS READ, report {rid}: the page fetched and lists no document href")
        # 1. new against the parser
        for p in par - new:
            (ends if any(n.startswith(p) or p.startswith(n) for n in new - par) else other).append((rid, "parser only", p))
        for n in new - par:
            (ends if any(n.startswith(p) or p.startswith(n) for p in par - new) else other).append((rid, "new only", n))
        # 2. old URLs new does not read
        for o in sorted(old - new):
            if o in par:
                kinds["lost link"] += 1
                bad = True
                print(f"  LOST LINK, report {rid}: {o}")
            elif any(AFTER_EXT.search(urllib.parse.unquote(h)) for h in allh - par if h.startswith(o)):
                kinds["lost link: text after a listed extension"] += 1
                bad = True
                print(f"  LOST LINK (text after a listed extension), report {rid}: {o}")
            elif any(n.startswith(o) for n in new):
                kinds["truncation of a new URL"] += 1
            elif any(h.startswith(o) for h in allh - par):
                kinds["truncation of an href with an unlisted extension"] += 1
                print(f"  unlisted extension, report {rid}: {o} -> {sorted(h for h in allh - par if h.startswith(o))}")
            elif not any(h.startswith(o) for h in allh):
                kinds["text that is no href"] += 1
            else:
                kinds["unclassified"] += 1
                bad = True
                print(f"  UNCLASSIFIED, report {rid}: {o}")
        for n in sorted(new - old):
            only_new[n] = (rid, sorted(o for o in old if o != n and n.startswith(o)), new)
    print(f"\nnew against parser, mismatch where the match ends: {len(ends)}")
    for row in ends:
        print("  ", *row)
    print(f"new against parser, mismatch of another kind (predates #399): {len(other)}")
    for row in other:
        print("  ", *row)
    bad = bad or bool(ends)
    print("old URLs absent from new, by kind:")
    for k, v in sorted(kinds.items()):
        print(f"  {k}: {v}")
    exts = collections.Counter(os.path.splitext(n)[1].lower() for n in only_new)
    print(f"URLs read by new and not by old: {len(only_new)}, by extension: {dict(sorted(exts.items()))}")
    if not exts.get(".docx"):
        print("  no .docx among them: its proof is the offline case (ag) only")

    # 4. what EcoCat serves
    asked = {}
    with concurrent.futures.ThreadPoolExecutor(max_workers=4) as ex:
        urls = sorted(only_new)
        asked["new"] = dict(zip(urls, ex.map(range_status, urls)))
        shorts = sorted({o for n in urls for o in only_new[n][1]})
        asked["short"] = dict(zip(shorts, ex.map(range_status, shorts)))
    st = collections.Counter(str(s) for s in asked["new"].values())
    print(f"range request, URLs new reads: {dict(sorted(st.items()))}")
    for u, s in asked["new"].items():
        if s not in (200, 206):
            bad = True
            print(f"  NOT SERVED ({s}): {u}")
    pair = {o for n in only_new for o in only_new[n][1] if o in only_new[n][2]}   # a short name old read that new also reads
    st2 = collections.Counter(str(s) for o, s in asked["short"].items() if o not in pair)
    st3 = collections.Counter(str(s) for o, s in asked["short"].items() if o in pair)
    print(f"range request, the short names old read instead (not a document on the page): {dict(sorted(st2.items()))}")
    print(f"range request, short names that are themselves a document on the page: {dict(sorted(st3.items()))}")
    print("\nFAIL" if bad else "\nPASS")
    sys.exit(1 if bad else 0)


if __name__ == "__main__":
    main()
