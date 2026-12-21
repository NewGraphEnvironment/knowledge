#!/usr/bin/env python3
"""
data-raw/zotero_library_triage.py
---------------------------------------------------------------------------
Record, for each item the five satellite group libraries and the personal library hold,
whether the central NewGraphEnvironment group library (group 4733734) already has it, and
what was decided for each one it does not (#13, #295).

WHY: the central library is the single source (CLAUDE.md, "One Zotero library is the
source"). Five other group libraries are dormant, and before they can be retired every
item in them that the central library lacks has to be merged into it or let go. #13's
first count matched titles only, which reads case, punctuation and subtitle drift as
"missing"; this script matches on the strongest evidence first:
  pdf_md5       a live PDF of the item has the same bytes (storageHash, or for a linked
                file the md5 of the file it links to) as a live central PDF, the item's
                own or a standalone one
  doi           the same DOI (case and any https://doi.org/ prefix ignored)
  title         the same title, lower case with everything but letters and digits removed
  title_prefix  the same title before its first colon, or its first 60 such characters,
                where that prefix is at least 20 characters (a shorter one joins unrelated
                works: `1`, `http`)
decided_by says who decided each row, so a re-run never has to guess it. A `script` row is
rewritten in full every run: `present`, "matched by <kind>" where it matches, undecided
where it does not (so a verdict never outlives its evidence); the script refuses a `script`
row whose verdict or reason someone edited. To decide a row, set decided_by to `hand` and
write the verdict and reason: a `hand` row keeps them on every run, matched or not, so a
wrong match can be overridden. Hand verdicts: `present` (under another title; library9_key
must name the copy, a live central item), `merge` (copy it into the central library) or
`discard` (let it go with the library); on a hand `merge` or `discard` row library9_key is
the script's current match, for reference. A row no longer in the libraries drops out.

The personal library (#295) is read as one more library, `user` in group_id, its rows after
the groups'. It is never retired: its summary line reads as a kept library's. Its verdicts are
`present`, `merge` and `keep` (left where it is, as reading: decision 1 of #313), never
`discard`, and `keep` is refused on a group row. Its library is whoever is signed in to this
Zotero, so the script refuses a personal library holding fewer than half the personal item
keys the file records (item keys are random, so another account's library shares none). Most
of its PDFs are linked files (linkMode 2), found by 0270's attachment_file(). A linked file
found nowhere would read as no file, and so a row as held, so the script stops on one unless
KNOWN_ABSENT lists it with the reason it is absent.

`present` says the central library holds a record of the work, not that it holds the
satellite's file. central_file says that, over every stored file of the item (any type):
`same` (every one has a central file with the same bytes), `part` (some do, some do not),
`other` (none does, and a central item the row matched or names holds a file with other
bytes), `none` (none
does, and the central copy holds no file) or blank (the item holds no file). Anything but
`same` and blank is a file retiring the library would delete: carried over (scripts/0276), or decided the
same document, first. A row's files are held when it is a hand `present` whose reason starts `same document:` (the
satellite's files need not be kept; #251) and its central copy, the item library9_key names, holds a stored file;
any other `present` holds them when central_file is `same` or blank. The verdict covers the files the item held when it was judged: a file
added to a kept group's item later is not seen, so re-judge such rows before that group is retired. A group is ready to
retire when every row is a held `present` or a `discard`; the summary prints one line per group.

A group retired (deleted, or left where another account owns it) is listed in RETIRED with its date. Once
this database no longer holds it, its rows are carried as they stand and judged on the fields they carry
(ready_at_retirement()): a group listed there that the database still holds is refused, and so is one with a row
that is neither a `discard` nor a `present` whose central_file reads `same` or blank, or, for a same-document row,
anything but `none`. A later change to the central library is warned of, not refused: a carried `present` whose
central copy is no longer live, or a `same document:` one whose central copy no longer holds a stored file. Any
other group missing from the database is refused, as before. A group in KEPT stays live here; its summary line
says it is kept.

The tracked file carries Zotero ids only. A satellite library's name, and the titles of
its items, can name a client or a project, which nothing tracked here may (CLAUDE.md, "One
discipline"); --titles prints them to the terminal for the review, and nowhere else.

INPUT   ~/Zotero/zotero.sqlite, read through 0270's guarded copy (db()), so a commit still
        in zotero.sqlite-wal is seen (#127)
        data/zotero_library_triage.csv, for the verdicts already decided, if it exists
OUTPUT  data/zotero_library_triage.csv: group_id, item_key, item_type, pdfs, match_kind,
        library9_key, central_file, decided_by, verdict, reason; one row per live top-level item (notes and
        annotations aside), sorted by group_id (the groups by number, then `user`) and item_key
        a count per library, match kind and verdict on stdout
        --check writes nothing and exits 1 when the file differs from what a run would write
---------------------------------------------------------------------------
"""
import argparse, csv, importlib.util, io, os, re, sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.normpath(os.path.join(HERE, ".."))
# 0270 loads 0153, which reads a Web API key when it loads and exits without one. This script
# makes no Web API call, so a placeholder stands in where no key is set (any call would be refused).
# An exported empty key reads to 0153 as no key, so test the value, not whether it is set.
if not os.environ.get("ZOTERO_API_KEY", "").strip():
    os.environ["ZOTERO_API_KEY"] = "none: data-raw/zotero_library_triage.py reads only the local database"
_spec = importlib.util.spec_from_file_location("z0270", os.path.join(ROOT, "scripts", "0270-habitat-collection-build.py"))
z = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(z)          # 0270 has a __main__ guard; this only defines helpers

CENTRAL = 4733734
OUT = os.path.join(ROOT, "data", "zotero_library_triage.csv")
COLS = ["group_id", "item_key", "item_type", "pdfs", "match_kind", "library9_key", "central_file", "decided_by",
        "verdict", "reason"]
AUTO = re.compile(r"matched by (pdf_md5|doi|title|title_prefix)")
PREFIX_MIN = 20
VERDICTS = {"present", "merge", "discard"}
USER = "user"                        # the personal library's group_id (#295)
USER_VERDICTS = {"present", "merge", "keep"}
# Linked files of the personal library that are on no disk checked, with where they were looked for (#313). Any
# other linked file found nowhere stops the run.
KNOWN_ABSENT = {"DBFD76TB": "not under the base attachment folder on either Mac, 2026-12-21 (#313)"}
SAME = "same document:"
# group id -> the date (UTC) it was retired (#251): 2796581 deleted; the account was already out of the other three,
# whose local copies were removed that day. 2517476, a collaborator's shared group, is kept.
RETIRED = {2769586: "2026-11-29", 2796581: "2026-11-29", 2796596: "2026-11-29", 4573988: "2026-11-29"}
KEPT = {2517476}                     # a satellite group kept, not retired: its summary line says so (#251)


def gsort(g):
    """Sort key for a group_id: the groups by number, then the personal library."""
    return (1, 0) if str(g) == USER else (0, int(g))


def gnum(g):
    """A group's number, or None for the personal library (never in RETIRED or KEPT)."""
    return None if str(g) == USER else int(g)


def norm(s):
    return re.sub(r"[^a-z0-9]", "", (s or "").lower())


def prefix(s):
    p = norm((s or "").split(":")[0])[:60]
    return p if len(p) >= PREFIX_MIN else ""


def doi(s):
    s = (s or "").strip().lower()
    return re.sub(r"^(https?://(dx\.)?doi\.org/|doi:\s*)", "", s)


def items(con, lib, unfound=None, stubs=None):
    """Live top-level items of one library: key, type, title, DOI, the md5 of each live PDF, and
    the md5 of each live stored file of any type.

    A standalone attachment is its own row, and its own file is its PDF (or its file). A linked
    file (linkMode 2) counts as a file when 0270's attachment_file() finds it, by the md5 of its
    bytes; the key of each one found nowhere is appended to `unfound`. Given `stubs`, a stored file with no hash is
    read too, by 0270's hashless_file() (R/zot_check_files.R's order, #440): one on disk is hashed, a stub (Zotero
    holds no file) is appended to `stubs`, and any other (a file still to download) to `unfound`."""
    rows = con.execute("""
        SELECT i.itemID, i.key, t.typeName,
          (SELECT v.value FROM itemData d JOIN itemDataValues v ON v.valueID = d.valueID
             JOIN fields f ON f.fieldID = d.fieldID WHERE d.itemID = i.itemID AND f.fieldName = 'title'),
          (SELECT v.value FROM itemData d JOIN itemDataValues v ON v.valueID = d.valueID
             JOIN fields f ON f.fieldID = d.fieldID WHERE d.itemID = i.itemID AND f.fieldName = 'DOI')
        FROM items i
        JOIN itemTypes t ON t.itemTypeID = i.itemTypeID
        LEFT JOIN itemAttachments self ON self.itemID = i.itemID
        LEFT JOIN deletedItems di ON di.itemID = i.itemID
        WHERE i.libraryID = ? AND di.itemID IS NULL
          AND t.typeName NOT IN ('note', 'annotation')
          AND (t.typeName <> 'attachment' OR self.parentItemID IS NULL)
        ORDER BY i.key""", (lib,)).fetchall()
    pdf, files = {}, {}
    for item_id, h, ctype, akey, sync in con.execute("""
        SELECT COALESCE(ia.parentItemID, ia.itemID), ia.storageHash, ia.contentType, a.key, ia.syncState
        FROM itemAttachments ia
        JOIN items a ON a.itemID = ia.itemID
        LEFT JOIN deletedItems da ON da.itemID = ia.itemID
        WHERE a.libraryID = ? AND da.itemID IS NULL AND ia.storageHash IS NOT NULL""", (lib,)):
        if stubs is not None and sync in (1, 4):
            # A download owed (#440): the hash is the superseded file's, so it stops the run like a missing file.
            if unfound is not None:
                unfound.append(akey)
            continue
        files.setdefault(item_id, set()).add(h)
        if ctype == "application/pdf":
            pdf.setdefault(item_id, set()).add(h)
    base = z.base_attachment_path()
    for item_id, akey, path, ctype in con.execute("""
        SELECT COALESCE(ia.parentItemID, ia.itemID), a.key, ia.path, ia.contentType
        FROM itemAttachments ia
        JOIN items a ON a.itemID = ia.itemID
        LEFT JOIN deletedItems da ON da.itemID = ia.itemID
        WHERE a.libraryID = ? AND da.itemID IS NULL AND ia.linkMode = 2
        ORDER BY a.key""", (lib,)):
        p = z.attachment_file(path, akey, base)
        if not p:
            if unfound is not None:
                unfound.append(akey)
            continue
        h = md5_file(p)
        files.setdefault(item_id, set()).add(h)
        if ctype == "application/pdf":
            pdf.setdefault(item_id, set()).add(h)
    if stubs is not None:
        for item_id, akey, path, ctype, sync in con.execute("""
            SELECT COALESCE(ia.parentItemID, ia.itemID), a.key, ia.path, ia.contentType, ia.syncState
            FROM itemAttachments ia
            JOIN items a ON a.itemID = ia.itemID
            LEFT JOIN deletedItems da ON da.itemID = ia.itemID
            WHERE a.libraryID = ? AND da.itemID IS NULL AND ia.linkMode IN (0, 1) AND ia.storageHash IS NULL
            ORDER BY a.key""", (lib,)):
            state, p = z.hashless_file(path, akey, base, sync)
            if state == "file":
                h = md5_file(p)
                files.setdefault(item_id, set()).add(h)
                if ctype == "application/pdf":
                    pdf.setdefault(item_id, set()).add(h)
            elif state == "stub":
                stubs.append(akey)
            elif unfound is not None:
                unfound.append(akey)
    return [dict(key=k, type=t, title=ti, doi=doi(d), pdf=sorted(pdf.get(i, ())), files=sorted(files.get(i, ())))
            for i, k, t, ti, d in rows]


def md5_file(path):
    import hashlib
    h = hashlib.md5()
    with open(path, "rb") as f:
        for chunk in iter(lambda: f.read(1 << 20), b""):
            h.update(chunk)
    return h.hexdigest()


def index(central):
    """Lookups into the central library: each kind of evidence -> the sorted keys holding it."""
    idx = {"pdf_md5": {}, "doi": {}, "title": {}, "title_prefix": {},
           "keys": set(), "files": set(), "with_file": set()}
    for it in central:
        idx["keys"].add(it["key"])
        idx["files"].update(it["files"])
        if it["files"]:
            idx["with_file"].add(it["key"])
        for h in it["pdf"]:
            idx["pdf_md5"].setdefault(h, set()).add(it["key"])
        if it["doi"]:
            idx["doi"].setdefault(it["doi"], set()).add(it["key"])
        if norm(it["title"]):
            idx["title"].setdefault(norm(it["title"]), set()).add(it["key"])
        if prefix(it["title"]):
            idx["title_prefix"].setdefault(prefix(it["title"]), set()).add(it["key"])
    return idx


def match(it, idx):
    """The strongest evidence that the central library holds this item, the copy it names and
    every central item holding that evidence (duplicates in the central library share it).

    The copy named is one holding a file where any does, then the first key in order, so the
    choice does not rest on key order alone."""
    tries = [("pdf_md5", h) for h in it["pdf"]] + [("doi", it["doi"]), ("title", norm(it["title"])),
                                                   ("title_prefix", prefix(it["title"]))]
    for kind, value in tries:
        if value and value in idx[kind]:
            cands = sorted(idx[kind][value], key=lambda k: (k not in idx["with_file"], k))
            return kind, cands[0], cands
    return "none", "", []


def central_file(it, cands, idx):
    """Whether the central library holds this item's file: same, part, other, none, or blank (no
    file). `other` and `none` are judged over every central item the row names or matched."""
    if not it["files"]:
        return ""
    held = [h in idx["files"] for h in it["files"]]
    if all(held):
        return "same"
    if any(held):
        return "part"
    return "other" if any(k in idx["with_file"] for k in cands) else "none"


def held(r, with_file):
    """The central library holds this row's work and every file it needs kept. `with_file` is the set of central
    items holding a stored file (index()'s)."""
    # A same-document verdict says the named central copy holds the same document, so it holds exactly while that
    # copy holds a stored file, read live; central_file cannot say so (its `other` means any central item the row
    # matched holds one, and a carried row's is frozen).
    if r["verdict"] != "present":
        return False
    if same_document(r):
        return r["library9_key"] in with_file
    return r["central_file"] in ("same", "")


def same_document(r):
    return r["decided_by"] == "hand" and r["reason"].startswith(SAME)


def ready_at_retirement(r):
    """A carried row as it stood when its group was last read: a discard, or a present whose files were held then.
    Its central_file is that run's, so for a same-document row `none` is the only state it can rule out."""
    if r["verdict"] == "discard":
        return True
    if r["verdict"] != "present":
        return False
    return r["central_file"] != "none" if same_document(r) else r["central_file"] in ("same", "")


def readiness(rows, with_file):
    """One line per group: ready to retire, or what it still holds back. The personal library is never retired, and a
    `keep` row in it is settled."""
    out = []
    for gid in sorted({r["group_id"] for r in rows}, key=gsort):
        g = [r for r in rows if r["group_id"] == gid]
        back = {"to merge": sum(r["verdict"] == "merge" for r in g),
                "with a file to carry or decide": sum(r["verdict"] == "present" and not held(r, with_file) for r in g),
                "undecided": sum(not r["verdict"] for r in g)}
        if gnum(gid) in RETIRED:
            out.append(f"group {gid}: retired {RETIRED[gnum(gid)]}")
            continue
        kept = "kept, " if gnum(gid) in KEPT or str(gid) == USER else ""
        out.append(("personal library: " if str(gid) == USER else f"group {gid}: ") + kept + (("every row held" if kept else "ready to retire") if not any(back.values())
                                              else "holds back " + ", ".join(f"{n} {k}" for k, n in back.items() if n)))
    return out


def render(rows):
    buf = io.StringIO()
    w = csv.DictWriter(buf, fieldnames=COLS, lineterminator="\n")
    w.writeheader()
    w.writerows(rows)
    return buf.getvalue()


def main():
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[3])
    ap.add_argument("--titles", action="store_true", help="print each unmatched item's title (terminal only)")
    ap.add_argument("--check", action="store_true", help="write nothing; exit 1 if the file is out of date")
    args = ap.parse_args()

    prior = {}
    if os.path.exists(OUT):
        with open(OUT, newline="") as f:
            for r in csv.DictReader(f):
                k = (r["group_id"], r["item_key"])
                # Two rows for one item (a merge conflict kept both sides) would let the last one win
                # and drop the other's decision; refuse.
                if k in prior:
                    sys.exit(f"{' '.join(k)} has two rows in {os.path.relpath(OUT, ROOT)}; keep one")
                prior[k] = r

    con = z.db()
    libs = con.execute("SELECT groupID, libraryID FROM groups ORDER BY groupID").fetchall()
    libs.append((USER, z.personal_library(con)))
    # The personal library is whoever is signed in: hold it to the item keys this file records for it.
    mine = {k for g, k in prior if g == USER}
    if mine:
        live = {it["key"] for it in items(con, libs[-1][1])}   # the population the rows come from: trashed items out
        if len(mine & live) * 2 < len(mine):
            sys.exit(f"this Zotero's personal library holds {len(mine & live)} of the {len(mine)} personal items "
                     f"{os.path.relpath(OUT, ROOT)} records: another account is signed in, or the library was emptied")
    lib_of = dict(libs)
    if CENTRAL not in lib_of:
        sys.exit(f"group {CENTRAL} is not in this Zotero database")
    # A group listed as retired is held to having gone, and to having nothing left in it that is not ready.
    still = sorted(g for g in RETIRED if g in lib_of)
    if still:
        sys.exit(f"group(s) {', '.join(map(str, still))} are listed in RETIRED but this Zotero database still holds "
                 "them: retire them in Zotero and let it sync, or take them out of RETIRED")
    carried = [r for (g, _), r in prior.items() if gnum(g) in RETIRED]
    # Any other satellite group this database lacks (not synced here, or left) would drop every row and hand
    # verdict of it from the file; refuse instead.
    gone = sorted({g for g, _ in prior} - {str(g) for g in lib_of} - {str(g) for g in RETIRED})
    if gone:
        sys.exit(f"group(s) {', '.join(gone)} hold rows in {os.path.relpath(OUT, ROOT)} but are not in this "
                 "Zotero database: sync them here, or list them in RETIRED once they are retired and ready")
    idx = index(items(con, lib_of[CENTRAL]))
    unready = sorted({r["group_id"] for r in carried if not ready_at_retirement(r)})
    if unready:
        sys.exit(f"retired group(s) {', '.join(unready)} hold rows that were neither a held `present` nor a "
                 "`discard` when last read: what they held is lost unless it was carried; decide those rows by hand")
    for r in carried:
        if r["verdict"] != "present":
            continue
        if r["library9_key"] not in idx["keys"]:
            print(f"WARNING: retired {r['group_id']} {r['item_key']}: its central copy {r['library9_key']} is no longer "
                  "a live item of the central library", file=sys.stderr)
        elif not held(r, idx["with_file"]):
            print(f"WARNING: retired {r['group_id']} {r['item_key']}: its central copy {r['library9_key']} no longer "
                  "holds a stored file", file=sys.stderr)

    rows, titles, unfound, stubs = [], [], [], []
    for gid, lib in libs:
        if gid == CENTRAL:
            continue
        for it in items(con, lib, unfound, stubs if gid == USER else None):
            kind, k9, cands = match(it, idx)
            old = prior.get((str(gid), it["key"]), {})
            who = old.get("decided_by", "script") or "script"
            if who not in ("script", "hand"):
                sys.exit(f"{gid} {it['key']}: decided_by '{who}' is not script or hand")
            if who == "hand":
                verdict, reason = old.get("verdict", ""), old.get("reason", "")
                if not verdict:
                    sys.exit(f"{gid} {it['key']}: a hand row has no verdict; write one, or set decided_by to "
                             "script to let the script decide it")
                if verdict == "present":
                    k9 = old.get("library9_key", "")
                    if not k9:
                        sys.exit(f"{gid} {it['key']}: a hand `present` names no library9_key")
                    if k9 not in idx["keys"]:
                        sys.exit(f"{gid} {it['key']}: library9_key {k9} is not a live item of the central "
                                 "library; decide the row again")
                    cands = sorted(set(cands) | {k9})
            else:
                # A script row as the script writes it: the automatic pair, or undecided. Anything
                # else is an edit made without marking the row as decided by hand.
                ov, orr = old.get("verdict", ""), old.get("reason", "")
                if old and not ((ov, orr) == ("", "") or (ov == "present" and AUTO.fullmatch(orr))):
                    sys.exit(f"{gid} {it['key']}: a script row's verdict or reason was edited "
                             f"('{ov}', '{orr}'); set decided_by to hand to keep it")
                verdict, reason = ("present", f"matched by {kind}") if kind != "none" else ("", "")
            if kind == "none":
                titles.append((gid, it["key"], it["type"], len(it["pdf"]), it["title"] or ""))
            allowed = USER_VERDICTS if gid == USER else VERDICTS
            if verdict and verdict not in allowed:
                sys.exit(f"{gid} {it['key']}: verdict '{verdict}' is not one of {sorted(allowed)}")
            rows.append(dict(group_id=gid, item_key=it["key"], item_type=it["type"], pdfs=len(it["pdf"]),
                             match_kind=kind, library9_key=k9, central_file=central_file(it, cands, idx),
                             decided_by=who, verdict=verdict, reason=reason))
    rows += [{**{c: r[c] for c in COLS}, "group_id": int(r["group_id"])} for r in carried]   # as the live rows hold it
    rows.sort(key=lambda r: (gsort(r["group_id"]), r["item_key"]))

    lost = sorted(set(unfound) - set(KNOWN_ABSENT))
    if lost:
        sys.exit(f"{len(lost)} linked or still-to-download file(s) resolve nowhere ({', '.join(lost[:10])}): their items would read as "
                 "holding no file, and so as held; find them under the base attachment folder (0270's "
                 "base_attachment_path()), or list each in KNOWN_ABSENT with where it was looked for")
    out = render(rows)
    counts = {}
    for r in rows:
        k = (r["group_id"], r["match_kind"], r["verdict"] or "undecided")
        counts[k] = counts.get(k, 0) + 1
    for (gid, kind, verdict), n in sorted(counts.items(), key=lambda kv: (gsort(kv[0][0]), kv[0][1:])):
        print(f"{gid}\t{kind}\t{verdict}\t{n}")
    print(f"{sum(r['verdict'] == 'present' and not held(r, idx['with_file']) for r in rows)} `present` items are not held: a file the "
          "central library has no copy of and no same-document verdict, or a same-document verdict whose central copy "
          "holds no stored file")
    for line in readiness(rows, idx["with_file"]):
        print(line)
    print(f"{len(unfound)} linked file(s) resolve nowhere, each listed in KNOWN_ABSENT; {len(stubs)} stored "
          f"attachment(s) of the personal library are stubs with no file ({', '.join(stubs)})")
    print(f"{len(rows)} items in {len(libs) - 1} live libraries (the personal library among them) and "
          f"{len({r['group_id'] for r in carried})} retired libraries; "
          f"{sum(r['match_kind'] == 'none' for r in rows)} unmatched, "
          f"{sum(not r['verdict'] for r in rows)} undecided")
    if args.titles:
        for gid, key, typ, n, title in titles:
            print(f"  {gid} {key} {typ} pdfs={n}  {title}")

    current = open(OUT).read() if os.path.exists(OUT) else ""
    if args.check:
        if current != out:
            sys.exit(f"{os.path.relpath(OUT, ROOT)} is out of date: run without --check")
        print(f"{os.path.relpath(OUT, ROOT)} is current")
        return
    if current != out:
        with open(OUT, "w") as f:
            f.write(out)
        print(f"wrote {os.path.relpath(OUT, ROOT)}")
    else:
        print(f"{os.path.relpath(OUT, ROOT)} unchanged")


if __name__ == "__main__":
    main()
