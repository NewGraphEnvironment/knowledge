#!/usr/bin/env python3
"""
data-raw/zotero_duplicate_groups.py
---------------------------------------------------------------------------
List the central library's records that look like one work, and hold the list to
the verdicts read for them (#482, #521; backlog moves 67 and 73).

WHY: two records of one work let a citation key name the copy without the PDF, and a
store hold one report twice. A shared DOI, title or file is only a lead: volumes of one
study, neighbouring creeks and two stages of a report share them too, so each group is
read, file against file, before anything is merged, and what was decided is kept here.

GROUPS  live records of the central NewGraphEnvironment group (4733734), standalone
        attachments aside, joined where two share a DOI, a normalised title and year, or
        a stored PDF's bytes; the joins chain, so one group can hold several works.
SCOPE   every group (#521; until then, only those a store reads). A store reads a group when its
        build collections hold one of the records (the `0150 ACTION=build` lines of
        scripts/README.md, read from there); those groups are counted apart
VERDICTS (data/zotero_duplicate_groups.csv: items, verdict, kept, reason; item keys joined by
        `;`, never a title, since one can name a client)
  merge      one work: the others give way to `kept` (scripts/0275's rows carry it out)
  different  different works, or different documents of one study; `kept` blank
  left       one work, not merged, for the reason given; `kept` blank
        A group of several works takes several rows. A group is settled when every
        two of its live records share a row (a merged one read as the record it gave way to),
        and a `merge` row is carried out when `kept` is the one live record of its keys.

INPUT   ~/Zotero/zotero.sqlite, read through 0270's guarded copy; the table (or a copy of it,
        --table); scripts/README.md; data/zotero_library_triage.csv
OUTPUT  counts on stdout, then each group not settled and each merge not carried out
        as its row says, by item key. Exits 1 while there is either, 2 on a table it refuses. --detail prints every group's records as JSON, titles included: terminal only.
---------------------------------------------------------------------------
"""
import argparse, csv, importlib.util, itertools, json, os, re, sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.normpath(os.path.join(HERE, ".."))
_spec = importlib.util.spec_from_file_location("triage", os.path.join(HERE, "zotero_library_triage.py"))
t = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(t)          # loads 0270 as t.z, with no Web API call
TABLE = os.path.join(ROOT, "data", "zotero_duplicate_groups.csv")
COLS = ["items", "verdict", "kept", "reason"]
VERDICTS = {"merge", "different", "left"}
RID = t.z.z.RID_RE                   # 0153's reader of an EcoCat report id


def field(con, lib, name):
    return dict(con.execute("""
        SELECT i.key, v.value FROM items i JOIN itemData d ON d.itemID = i.itemID
        JOIN itemDataValues v ON v.valueID = d.valueID JOIN fields f ON f.fieldID = d.fieldID
        WHERE i.libraryID = ? AND f.fieldName = ?""", (lib, name)))


def stores():
    """collection key -> the stores built from it, from the build lines of scripts/README.md."""
    out = {}
    with open(os.path.join(ROOT, "scripts", "README.md"), encoding="utf-8") as f:
        for name, colls in re.findall(r'^0150\s+ACTION=build STORE=(\w+) COLLECTIONS="?([A-Z0-9,]+)', f.read(), re.M):
            for c in colls.split(","):
                out.setdefault(c, set()).add(name)
    if not out:
        sys.exit("scripts/README.md holds no `0150 ACTION=build` line")
    return out


def groups(recs):
    """Connected components of the records sharing a DOI, a title and year, or a PDF's bytes."""
    parent = {r["key"]: r["key"] for r in recs}

    def root(k):
        while parent[k] != k:
            k = parent[k]
        return k
    seen = {}
    for r in recs:
        ev = [("md5", h) for h in r["pdf"]]
        ev += [("doi", r["doi"])] if r["doi"] else []
        ev += [("title", t.norm(r["title"]), r["year"])] if t.norm(r["title"]) else []
        for e in ev:
            parent[root(r["key"])] = root(seen.setdefault(e, r["key"]))
    out = {}
    for r in recs:
        out.setdefault(root(r["key"]), []).append(r)
    return sorted((g for g in out.values() if len(g) > 1), key=lambda g: g[0]["key"])


def read_table(path):
    with open(path, newline="", encoding="utf-8") as f:
        rd = csv.DictReader(f)
        rows = list(rd)
    errs = [] if rd.fieldnames == COLS else [f"columns are {rd.fieldnames}, not {COLS}"]
    for r in rows:
        r["keys"] = r["items"].split(";")
        if r["verdict"] not in VERDICTS or len(set(r["keys"])) < 2 or not r["reason"].strip():
            errs.append(f"{r['items']}: needs two or more items, a verdict in {sorted(VERDICTS)} and a reason")
        if (r["verdict"] == "merge") != (r["kept"] in r["keys"]):
            errs.append(f"{r['items']}: `kept` names one of the items on a merge row, and only there")
    gone = [k for r in rows if r["verdict"] == "merge" for k in r["keys"] if k != r["kept"]]
    errs += [f"{k}: merged away in two rows" for k in sorted({k for k in gone if gone.count(k) > 1})]
    errs += [f"{r['kept']}: kept in one row and merged away in another" for r in rows if r["kept"] in gone]
    if errs:
        print("\n".join(errs), file=sys.stderr)
        sys.exit(2)
    return rows


def main():
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[3])
    ap.add_argument("--detail", action="store_true", help="print every group's records as JSON (terminal only)")
    ap.add_argument("--table", default=TABLE, help="read the verdicts from this file (default: the tracked table)")
    a = ap.parse_args()
    rows = read_table(a.table)
    con = t.z.db()
    lib = con.execute("SELECT libraryID FROM groups WHERE groupID = ?", (t.CENTRAL,)).fetchone()
    if not lib:
        sys.exit(f"group {t.CENTRAL} is not in this Zotero database")
    lib = lib[0]
    recs = [r for r in t.items(con, lib) if r["type"] != "attachment"]
    f = {n: field(con, lib, n) for n in ("date", "url", "extra", "citationKey")}
    colls = {}
    for k, c in con.execute("""SELECT i.key, c.key FROM collectionItems ci JOIN items i ON i.itemID = ci.itemID
                               JOIN collections c ON c.collectionID = ci.collectionID
                               LEFT JOIN deletedCollections d ON d.collectionID = c.collectionID
                               WHERE i.libraryID = ? AND d.collectionID IS NULL""", (lib,)):
        colls.setdefault(k, []).append(c)
    built = stores()
    for r in recs:
        k = r["key"]
        m = re.match(r"\d{4}", f["date"].get(k, ""))
        r.update(year=m.group(0) if m else "", collections=sorted(colls.get(k, [])),
                 citation_key=f["citationKey"].get(k, ""),
                 stores=sorted({s for c in colls.get(k, []) for s in built.get(c, ())}),
                 report_ids=sorted(set(RID.findall(f["extra"].get(k, "") + " " + f["url"].get(k, "")))))
    gs = groups(recs)
    read = [g for g in gs if any(r["stores"] for r in g)]
    print(f"{len(recs)} live records; {len(gs)} groups of {sum(map(len, gs))} records; a store reads {len(read)} of them; "
          f"{len(rows)} verdict rows", file=sys.stderr if a.detail else sys.stdout)
    if a.detail:
        with open(t.OUT, newline="") as fh:
            tri = list(csv.DictReader(fh))
        for g in gs:
            for r in g:
                iid = con.execute("SELECT itemID FROM items WHERE key = ? AND libraryID = ?", (r["key"], lib)).fetchone()[0]
                r["attachments"] = [dict(key=k, file=(p or "").replace("storage:", ""), type=c, md5=h) for k, p, c, h in
                                    con.execute("""SELECT i.key, a.path, a.contentType, a.storageHash
                                        FROM itemAttachments a JOIN items i ON i.itemID = a.itemID
                                        LEFT JOIN deletedItems d ON d.itemID = i.itemID
                                        WHERE a.parentItemID = ? AND d.itemID IS NULL""", (iid,))]
                r["notes"] = con.execute("""SELECT count(*) FROM itemNotes n LEFT JOIN deletedItems d ON d.itemID = n.itemID
                    WHERE n.parentItemID = ? AND d.itemID IS NULL""", (iid,)).fetchone()[0]
                r["highlights"] = con.execute("""SELECT count(*) FROM itemAnnotations n
                    JOIN itemAttachments a ON a.itemID = n.parentItemID WHERE a.parentItemID = ?""", (iid,)).fetchone()[0]
                r["triage"] = [f"{x['group_id']} {x['item_key']} {x['decided_by']} {x['verdict']} {x['match_kind']} "
                               f"{x['central_file']}" for x in tri if x["library9_key"] == r["key"]]
        print(json.dumps([dict(store_reads=g in read, records=g) for g in gs], indent=1, ensure_ascii=False))
        return
    into = {k: r["kept"] for r in rows if r["verdict"] == "merge" for k in r["keys"]}
    pairs = {frozenset(p) for r in rows for p in itertools.combinations({into.get(k, k) for k in r["keys"]}, 2)}
    left = [g for g in gs if any(frozenset(p) not in pairs for p in
                                    itertools.combinations({into.get(r["key"], r["key"]) for r in g}, 2))]
    live = {r["key"] for r in recs}
    todo = [r for r in rows if r["verdict"] == "merge" and live & set(r["keys"]) != {r["kept"]}]
    for g in left:
        print("no verdict:       " + ";".join(r["key"] for r in g))
    for r in todo:
        print(f"merge not as said: {r['items']} -> {r['kept']}; live: {';'.join(sorted(live & set(r['keys']))) or 'none'}")
    n = {v: sum(r["verdict"] == v for r in rows) for v in sorted(VERDICTS)}
    print(f"{len(gs) - len(left)} of {len(gs)} groups settled; {len(todo)} merges not carried out; "
          + ", ".join(f"{c} {v}" for v, c in n.items()))
    sys.exit(1 if left or todo else 0)


if __name__ == "__main__":
    main()
