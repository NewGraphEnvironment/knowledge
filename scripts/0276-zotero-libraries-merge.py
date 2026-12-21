#!/usr/bin/env python3
"""
scripts/0276-zotero-libraries-merge.py
---------------------------------------------------------------------------
Carry what the five satellite group libraries and the personal library hold,
and the central library (the NewGraphEnvironment group, 4733734) lacks, into the
central library, so the satellite groups can be retired (#251, backlog move 21,
#273) and no group key answers from the personal library (#295, #313).

WHY: `data/zotero_library_triage.csv` records, per satellite item, whether the
central library holds it (`present`), should take a copy (`merge`) or lets it go
(`discard`), and whether it holds the item's files (`central_file`). Retiring a
group deletes its items and their files, so every `merge` has to be copied and
every file the central library lacks carried over first. 0270 copies by
citation key, takes the first library holding it and one child PDF, and tags the
copy with its collection's name; this script copies by library and item key,
every stored file with its own content type, and no tags.

ACTIONS (data/zotero_library_merges.csv, one row per item, applied in file order)
  copy    a `merge` row: copy the item's fields and creators into the central
          library, in `collection_key`, then upload its stored files. A standalone
          attachment has no record to copy: `fields` gives the record to make (JSON,
          0275's split convention: itemType, title, creators "Last, First; ...",
          creatorType when not author, date and any other field), read from the file,
          and the file is uploaded as its child. `fields` is blank on every other row.
  upload  a `present` row: upload the item's stored files to its central copy
          (the triage row's `library9_key`)
  file    a `present` row: add its central copy to `collection_key` (#313's
          decision 4); nothing is uploaded and no note is added
`files` is blank (every stored file of the item) or the attachment keys to carry,
`;`-separated; a row that carries only some gives `why` the others need not be
kept, and its triage reason then starts `same document:`. A PDF is never uploaded
to a central item that already holds a stored PDF with other bytes (#126). The
personal library's rows (`user` in group_id) carry its linked files (linkMode 2)
too, found by 0270's attachment_file() and checked against nothing Zotero recorded
(it records no md5 for a linked file), so the md5 is the bytes read.

Each item it touches gets a child note naming the satellite group by id (or "the
personal library"), the item key and the date (never a group's name: one names a
client project; never the account). A copy found
already made (by the triage row, or by its title, creators and year as 0270's
group_copy() reads them) is finished rather than skipped: collection, files and
note are checked and whatever is missing is done. An attachment with no file on
the server (an upload that stopped) is refused: trash it and re-run.

The triage row is written after the item's files are held: a copied `merge` row
becomes a `hand` `present` naming the copy, reason `merged into the central
library <date> (#251)` (#295 for a personal row); an `upload` row that carries only some files becomes a
`hand` `present` whose reason starts `same document:`. data-raw/zotero_library_triage.py
refuses a `present` key the local database lacks, so run it after Zotero syncs.

INPUT   data/zotero_library_merges.csv (group_id, item_key, action, collection_key, files, why, fields)
        data/zotero_library_triage.csv
        ~/Zotero/zotero.sqlite, read through 0270's guarded copy (db()), and the
        stored files under ~/Zotero/storage/ and the linked files: run where Zotero holds every
        satellite group named in the rows acted on, signed in to the account the personal rows describe
        ZOTERO_API_KEY, or the file ZOTERO_API_KEY_FILE names (0153's api_key()); group 4733734
OUTPUT  Zotero writes; data/zotero_library_triage.csv, row by row as each item lands;
        one status line per row. --dry-run does every read and no write.
---------------------------------------------------------------------------
"""
import argparse, csv, datetime, hashlib, importlib.util, io, json, os, sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.normpath(os.path.join(HERE, ".."))
_spec = importlib.util.spec_from_file_location("z0270", os.path.join(HERE, "0270-habitat-collection-build.py"))
z70 = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(z70)        # 0270 has a __main__ guard; this only defines helpers
z = z70.z                            # 0153: api(), upload(), tok(), BASE, GROUP

CENTRAL = int(z.GROUP)
TRIAGE = os.path.join(ROOT, "data", "zotero_library_triage.csv")
MERGES = os.path.join(ROOT, "data", "zotero_library_merges.csv")
MERGES_COLS = ["group_id", "item_key", "action", "collection_key", "files", "why", "fields"]
USER = "user"                        # the personal library's group_id (#295)
MERGED = "merged into the central library"
SAME = "same document:"


def read_csv(path):
    with open(path, newline="") as f:
        r = csv.DictReader(f)
        return list(r), r.fieldnames


def write_triage(rows, cols):
    """The triage file as data-raw/zotero_library_triage.py writes it."""
    buf = io.StringIO()
    w = csv.DictWriter(buf, fieldnames=cols, lineterminator="\n")
    w.writeheader()
    w.writerows(rows)
    with open(TRIAGE, "w") as f:
        f.write(buf.getvalue())


def sat_item(con, lib, key):
    r = con.execute("""SELECT i.itemID FROM items i LEFT JOIN deletedItems d ON d.itemID = i.itemID
        WHERE i.libraryID = ? AND i.key = ? AND d.itemID IS NULL""", (lib, key)).fetchone()
    if not r:
        raise RuntimeError("not a live item of its library in this Zotero database")
    return r[0]


def sat_files(con, item_id):
    """Every live stored file of the item (its children's, or its own for a standalone
    attachment): attachment key, content type, md5, local path and file name. The bytes
    are checked against the md5 Zotero recorded, so a file changed on disk is refused. A
    linked file (linkMode 2) that 0270's attachment_file() finds counts too, its md5 the
    bytes read (Zotero records none). -> (files, keys of linked files found nowhere)."""
    out, missing = [], []
    base = z70.base_attachment_path()
    for akey, ctype, path in con.execute("""
            SELECT a.key, ia.contentType, ia.path FROM itemAttachments ia
            JOIN items a ON a.itemID = ia.itemID LEFT JOIN deletedItems d ON d.itemID = a.itemID
            WHERE (ia.parentItemID = ? OR ia.itemID = ?) AND d.itemID IS NULL
              AND ia.linkMode = 2 ORDER BY a.key""", (item_id, item_id)):
        p = z70.attachment_file(path, akey, base)
        if p:
            with open(p, "rb") as fh:
                md5 = hashlib.md5(fh.read()).hexdigest()
            out.append(dict(key=akey, ctype=ctype or "application/octet-stream", md5=md5, path=p,
                            fname=os.path.basename(p)))
        else:
            missing.append(akey)
    # A stored attachment with no hash reads as the triage reads it (0270's hashless_file()): its file on disk is
    # carried by the md5 of its bytes; a stub or a file still to download cannot be, so a row that would carry one is
    # refused (chosen()) rather than done short of it.
    for akey, ctype, path, sync in con.execute("""
            SELECT a.key, ia.contentType, ia.path, ia.syncState FROM itemAttachments ia
            JOIN items a ON a.itemID = ia.itemID LEFT JOIN deletedItems d ON d.itemID = a.itemID
            WHERE (ia.parentItemID = ? OR ia.itemID = ?) AND d.itemID IS NULL
              AND ia.linkMode IN (0, 1) AND ia.storageHash IS NULL ORDER BY a.key""", (item_id, item_id)):
        state, p = z70.hashless_file(path, akey, base, sync)
        if state == "file":
            with open(p, "rb") as fh:
                md5 = hashlib.md5(fh.read()).hexdigest()
            out.append(dict(key=akey, ctype=ctype or "application/octet-stream", md5=md5, path=p,
                            fname=os.path.basename(p)))
        else:
            missing.append(akey)
    for akey, ctype, md5, path, sync in con.execute("""
            SELECT a.key, ia.contentType, ia.storageHash, ia.path, ia.syncState FROM itemAttachments ia
            JOIN items a ON a.itemID = ia.itemID LEFT JOIN deletedItems d ON d.itemID = a.itemID
            WHERE (ia.parentItemID = ? OR ia.itemID = ?) AND d.itemID IS NULL
              AND ia.linkMode IN (0, 1) AND ia.storageHash IS NOT NULL ORDER BY a.key""", (item_id, item_id)):
        if sync in (1, 4):               # a download owed (#440): the hash and the bytes on disk are the old file's
            missing.append(akey)
            continue
        if not (path or "").startswith("storage:"):
            raise RuntimeError(f"{akey}: stored file with path {path!r}, not storage:")
        fname = path[len("storage:"):]
        p = os.path.join(z70.ZDIR, "storage", akey, fname)
        if not os.path.isfile(p):
            raise RuntimeError(f"{akey}: its file is not on disk; let Zotero download it, then re-run")
        out.append(dict(key=akey, ctype=ctype or "application/octet-stream", md5=md5, path=p, fname=fname))
    return sorted(out, key=lambda f: f["key"]), missing


def chosen(found, cell):
    """The files a row carries: every one when `cell` is blank, else the keys it names. A linked file found nowhere
    is refused when the row would carry it, so a row is never done short of a file."""
    files, missing = found
    want = [k for k in (cell or "").split(";") if k.strip()]
    gone = [k for k in missing if not want or k in want]
    if gone:
        raise RuntimeError(f"file(s) {', '.join(gone)} are not on disk (a linked file found nowhere, or a stored one "
                           "not downloaded or a stub): let Zotero download it, or name in `files` only those to "
                           "carry, with `why`")
    if not want:
        return files
    have = {f["key"] for f in files}
    bad = [k for k in want if k not in have]
    if bad:
        raise RuntimeError(f"files names {', '.join(bad)}, not a stored file of the item ({', '.join(sorted(have))})")
    return [f for f in files if f["key"] in want]


def children(gkey):
    """Live children of a central item: attachments and notes."""
    return [c["data"] for c in z70.get_json(f"{z.BASE}/items/{gkey}/children?limit=100")
            if not c["data"].get("deleted")]


def held(ch):
    """md5s of the stored attachments; an imported attachment with no md5 is an upload that stopped."""
    att = [c for c in ch if c.get("itemType") == "attachment" and c.get("linkMode") in ("imported_file", "imported_url")]
    empty = [c["key"] for c in att if not c.get("md5")]
    if empty:
        raise RuntimeError(f"{', '.join(empty)} holds no file (an upload that stopped): trash it and re-run")
    return {c["md5"] for c in att}, {c["md5"] for c in att if c.get("contentType") == "application/pdf"}


def carry(gkey, files, dry, steps):
    """Upload each file the central item does not hold, by md5. -> True when every file is held."""
    ch = children(gkey)
    have, pdfs = held(ch)
    done = True
    for f in files:
        if f["md5"] in have:
            steps.append(f"{f['key']} held")
            continue
        if f["ctype"] == "application/pdf" and pdfs:
            raise RuntimeError(f"{gkey} already holds a stored PDF with other bytes: {f['key']} would be a second "
                               "(decide the file in the triage, not here)")
        if dry:
            steps.append(f"would upload {f['key']} ({f['ctype']})")
            done = False
            continue
        with open(f["path"], "rb") as fh:
            data = fh.read()
        if hashlib.md5(data).hexdigest() != f["md5"]:
            raise RuntimeError(f"{f['key']}: the file on disk is not the md5 Zotero recorded")
        res = z.upload(gkey, data, f["fname"], f["ctype"])
        if res not in ("uploaded", "exists"):
            raise RuntimeError(f"upload of {f['key']} to {gkey}: {res}")
        have, pdfs = held(children(gkey))
        if f["md5"] not in have:
            raise RuntimeError(f"{f['key']} was {res} but {gkey} does not hold its md5")
        steps.append(f"{f['key']} {res}")
    return done


def note(gkey, gid, ikey, date, what, dry, steps):
    """A child note on the central item naming where it came from, by ids only (the personal library by that name,
    never its account)."""
    mark = f"the personal Zotero library, item {ikey}" if gid == USER else f"Zotero group library {gid}, item {ikey}"
    if any(c.get("itemType") == "note" and mark in (c.get("note") or "") for c in children(gkey)):
        steps.append("note present")
        return
    if dry:
        steps.append("would add note")
        return
    st, bd = z.api("POST", f"{z.BASE}/items",
                   data=[{"itemType": "note", "parentItem": gkey,
                          "note": f"<p>{what} from {mark}, on {date} (knowledge#{issue(gid)}).</p>"}],
                   headers={"Content-Type": "application/json", "Zotero-Write-Token": z.tok()})
    try:
        json.loads(bd)["successful"]["0"]["key"]
    except Exception:
        raise RuntimeError(f"note on {gkey}: {st} {bd[:160]!r}")
    steps.append("note added")


def issue(gid):
    """The issue a row's carrying is recorded under: #295 for the personal library, #251 for the groups."""
    return "295" if gid == USER else "251"


def record(fields, coll):
    """Web API JSON for a record made from `fields` (a standalone attachment's parent), 0275's split convention."""
    body = dict(fields)
    role = body.pop("creatorType", "author")
    out = []
    for name in filter(None, (x.strip() for x in body.get("creators", "").split(";"))):
        if name.startswith("{") and name.endswith("}"):
            out.append({"creatorType": role, "name": name[1:-1].strip()})
        elif "," in name:
            last, first = (p.strip() for p in name.split(",", 1))
            out.append({"creatorType": role, "lastName": last, "firstName": first})
        else:
            out.append({"creatorType": role, "name": name})
    body.update(creators=out, collections=[coll], tags=[])
    return body


def in_collection(gkey, coll, dry, steps):
    it = z70.get_json(f"{z.BASE}/items/{gkey}")
    if it["data"].get("deleted"):
        raise RuntimeError(f"{gkey} is in the trash")
    colls = it["data"].get("collections", [])
    if coll in colls:
        steps.append("member")
    elif dry:
        steps.append(f"would add to {coll}")
    else:
        st, bd = z.api("PATCH", f"{z.BASE}/items/{gkey}", data={"collections": colls + [coll]},
                       headers={"Content-Type": "application/json",
                                "If-Unmodified-Since-Version": str(it["version"])})
        if st != 204:
            raise RuntimeError(f"adding {gkey} to {coll}: {st} {bd[:160]!r}")
        steps.append(f"added to {coll}")


def do_copy(con, row, trow, lib, date, dry):
    """-> (central key or None, steps, every file held)."""
    steps = []
    iid = sat_item(con, lib, row["item_key"])
    files = chosen(sat_files(con, iid), row["files"])
    if trow["verdict"] == "present":
        gkey = trow["library9_key"]
        steps.append("copy exists")
    else:
        if row["fields"].strip():        # a standalone attachment: the record is made from the file (check())
            body = record(json.loads(row["fields"]), row["collection_key"])
        else:
            body = z70.item_json(con, iid, row["collection_key"])
            body["tags"] = []            # 0270's item_json() tags every copy with its collection name
        gkey = z70.group_copy(body)
        if gkey:
            steps.append("copy exists")
        elif dry:
            steps.append(f"would copy into {row['collection_key']}, {len(files)} file(s)")
            return None, steps, False
        else:
            st, bd = z.api("POST", f"{z.BASE}/items", data=[body],
                           headers={"Content-Type": "application/json", "Zotero-Write-Token": z.tok()})
            try:
                gkey = json.loads(bd)["successful"]["0"]["key"]
            except Exception:
                raise RuntimeError(f"copy failed: {st} {bd[:200]!r}")
            steps.append("copied")
    in_collection(gkey, row["collection_key"], dry, steps)
    done = carry(gkey, files, dry, steps)
    note(gkey, row["group_id"], row["item_key"], date, "Merged", dry, steps)
    return gkey, steps, done


def do_file(con, row, trow, lib, date, dry):
    """Add a present row's central copy to `collection_key`; every file it holds already counts as held."""
    steps = []
    gkey = trow["library9_key"]
    sat_item(con, lib, row["item_key"])
    in_collection(gkey, row["collection_key"], dry, steps)
    return gkey, steps, True


def do_upload(con, row, trow, lib, date, dry):
    steps = []
    gkey = trow["library9_key"]
    iid = sat_item(con, lib, row["item_key"])
    files = chosen(sat_files(con, iid), row["files"])
    if z70.get_json(f"{z.BASE}/items/{gkey}")["data"].get("deleted"):
        raise RuntimeError(f"{gkey} is in the trash")
    done = carry(gkey, files, dry, steps)
    note(gkey, row["group_id"], row["item_key"], date, "File carried", dry, steps)
    return gkey, steps, done


def check(merges, triage):
    """Refuse an input that does not describe the triage: before any read of Zotero."""
    tri = {(r["group_id"], r["item_key"]): r for r in triage}
    seen, errs = set(), []
    for r in merges:
        k = (r["group_id"], r["item_key"])
        t = tri.get(k)
        if k in seen:
            errs.append(f"{' '.join(k)}: two rows")
        seen.add(k)
        if not t:
            errs.append(f"{' '.join(k)}: no triage row")
            continue
        standalone = t["item_type"] == "attachment"
        if r["action"] == "copy":
            if not (t["verdict"] == "merge" or (t["verdict"] == "present" and MERGED in t["reason"])):
                errs.append(f"{' '.join(k)}: copy row, but the triage verdict is {t['verdict'] or 'undecided'}")
            if not r["collection_key"]:
                errs.append(f"{' '.join(k)}: copy row with no collection_key")
            if standalone != bool(r["fields"].strip()):
                errs.append(f"{' '.join(k)}: a copy row has `fields` exactly when its item is a standalone attachment")
            elif standalone:
                try:
                    f = json.loads(r["fields"])
                    if not (isinstance(f, dict) and f.get("itemType") and f.get("title")
                            and all(isinstance(v, str) for v in f.values())):
                        raise ValueError
                except ValueError:
                    errs.append(f"{' '.join(k)}: `fields` is not a JSON object of strings with itemType and title")
        elif r["action"] == "file":
            if t["verdict"] != "present" or not t["library9_key"]:
                errs.append(f"{' '.join(k)}: file row, but the triage row is not a present naming its copy")
            if not r["collection_key"]:
                errs.append(f"{' '.join(k)}: file row with no collection_key")
            if r["files"].strip() or r["why"].strip():
                errs.append(f"{' '.join(k)}: a file row carries no files")
        elif r["action"] == "upload":
            if t["verdict"] != "present" or not t["library9_key"]:
                errs.append(f"{' '.join(k)}: upload row, but the triage row is not a present naming its copy")
            if r["collection_key"]:
                errs.append(f"{' '.join(k)}: upload row with a collection_key")
        else:
            errs.append(f"{' '.join(k)}: action '{r['action']}' is not copy, upload or file")
        if r["action"] != "copy" and r["fields"].strip():
            errs.append(f"{' '.join(k)}: `fields` on a {r['action']} row")
        if bool(r["files"].strip()) != bool(r["why"].strip()):
            errs.append(f"{' '.join(k)}: `files` and `why` go together (a row carrying only some files says why)")
    for k, t in tri.items():
        if t["verdict"] == "merge" and k not in seen:
            errs.append(f"{' '.join(k)}: a merge verdict with no row in {os.path.relpath(MERGES, ROOT)}")
    if errs:
        sys.exit("\n".join(errs))


def main():
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[3])
    ap.add_argument("--dry-run", action="store_true", help="every read, no write")
    ap.add_argument("--only", help="comma-separated item keys: act on these rows alone")
    args = ap.parse_args()

    merges, mcols = read_csv(MERGES)
    if mcols != MERGES_COLS:
        sys.exit(f"{os.path.relpath(MERGES, ROOT)} columns are {mcols}, not {MERGES_COLS}")
    triage, tcols = read_csv(TRIAGE)
    check(merges, triage)
    tri = {(r["group_id"], r["item_key"]): r for r in triage}
    only = set(args.only.split(",")) if args.only else None

    con = z70.db()
    lib_of = {str(g): l for g, l in con.execute("SELECT groupID, libraryID FROM groups")}
    if any(r["group_id"] == USER for r in merges if not only or r["item_key"] in only):
        lib_of[USER] = z70.personal_library(con)      # whoever is signed in: sat_item() refuses a key it lacks
    date = datetime.datetime.now(datetime.timezone.utc).date().isoformat()
    n, fails = 0, 0
    for row in merges:
        if only and row["item_key"] not in only:
            continue
        n += 1
        k = (row["group_id"], row["item_key"])
        t = tri[k]
        try:
            if row["group_id"] not in lib_of:
                raise RuntimeError("its group is not in this Zotero database")
            act = {"copy": do_copy, "upload": do_upload, "file": do_file}[row["action"]]
            gkey, steps, done = act(con, row, t, lib_of[row["group_id"]], date, args.dry_run)
        except RuntimeError as e:
            fails += 1
            print(f"{row['group_id']} {row['item_key']} {row['action']} | FAIL {e}")
            continue
        print(f"{row['group_id']} {row['item_key']} {row['action']} | {gkey or '-'} | {', '.join(steps)}")
        if args.dry_run or not done:
            continue
        # The record lands only once the item's files are held.
        why = row["why"].strip()
        if row["action"] == "copy" and t["verdict"] == "merge":
            t.update(decided_by="hand", verdict="present", library9_key=gkey,
                     reason=(f"{SAME} {why}; " if why else "") + f"{MERGED} {date} (#{issue(row['group_id'])})")
        elif row["action"] == "upload" and why and not t["reason"].startswith(SAME):
            t.update(decided_by="hand", verdict="present",
                     reason=f"{SAME} {why}; carried {date} (#{issue(row['group_id'])})")
        else:
            continue
        write_triage(triage, tcols)
    print(f"{n} rows, {fails} failed" + (" (dry run: nothing written)" if args.dry_run else ""))
    if fails:
        sys.exit(1)


if __name__ == "__main__":
    main()
