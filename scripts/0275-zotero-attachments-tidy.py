#!/usr/bin/env python3
"""
scripts/0275-zotero-attachments-tidy.py
---------------------------------------------------------------------------
Put the group library's attachments right, one decided row at a time, so each
item carries the one document it cites (#126) and the sturgeon items carry what
their sources say (#151).

WHY: a Zotero item with several PDFs is read by whichever one Zotero ranks first:
cred's citation audit takes the URL-matched or oldest PDF, which for
finsconsultingltd_2001Reconnaissance1 is a map sheet, and a store holds the
report and its appendices as separate documents. Each row of the verdicts file
records what was decided for one item, and this script carries it out through
the Web API. The verdicts are the record: re-running it changes nothing that is
already as decided.

ACTIONS (data/zotero_attachment_verdicts.csv, applied in file order)
  merge        `attachments` in reading order -> one PDF named `file` on `item`
               (each part downloaded and checked against its md5, joined with
               qpdf --deterministic-id), then the parts trashed
  keep         the first of `attachments` stays, the rest are trashed
  split        the one attachment in `attachments` moves to a new item made from
               `fields` (JSON: itemType, title, creators "Last, First; ...",
               creatorType when not author, date and any other field), in `item`'s
               collections
  relabel      PATCH `fields` (JSON) onto the one attachment in `attachments`
  patch        PATCH `fields` (JSON) onto `item`
  replace      upload the local file `file` (path from the repo root) to `item`,
               then trash the one attachment in `attachments`. A replaced scan that
               an evidence row quotes needs a `0280` run next: the new file has other
               bytes, and an `ocr` row's text is the OCR of its PDF, keyed to the md5
  merge-items  `item` takes the place of the first of `attachments` (an item or a
               standalone attachment): any further keys are that item's attachments,
               moved onto `item` first (another document of the same EcoCat report,
               #372); then `item` joins the other's collections, records
               dc:replaces, and the other is trashed, only while `item` holds a
               stored PDF. Done when the other is trashed, its collections and
               dc:replaces are on `item`, and each named attachment's parent is `item`

DONE means the end state holds, not that the row ran: a merge is done when every
part is trashed and `item` has one live attachment named `file`, so a re-run
after a crash between upload and trash finishes the row rather than uploading
again. A trashed attachment with a file on the server stays recoverable from the
Zotero trash until the trash is emptied.

INPUT   data/zotero_attachment_verdicts.csv
        ZOTERO_API_KEY, or the file ZOTERO_API_KEY_FILE names (0153's api_key()); group 4733734
        qpdf on PATH for merge
OUTPUT  Zotero writes only; one status line per row, and the attachment keys
        added, trashed and moved (for finding the stores to update, 0150 ACTION=update).
        --dry-run does every read and no write.
---------------------------------------------------------------------------
"""
import argparse, csv, hashlib, importlib.util, json, mimetypes, os, subprocess, sys, tempfile, urllib.parse, urllib.request

HERE = os.path.dirname(os.path.abspath(__file__))
_spec = importlib.util.spec_from_file_location("z0153", os.path.join(HERE, "0153-reports-to-zotero.py"))
z = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(z)          # 0153 has a __main__ guard; this only defines helpers

ROOT = os.path.normpath(os.path.join(HERE, ".."))
ACTIONS = {"merge", "keep", "split", "relabel", "patch", "replace", "merge-items"}
URI = f"http://zotero.org/groups/{z.GROUP}/items/"
added, trashed, moved = [], [], []
pending = set()   # dry run: items an earlier merge-items row would move a stored PDF onto


def get(key):
    st, bd = z.api("GET", f"{z.BASE}/items/{key}?format=json&include=data")
    if st != 200:
        raise RuntimeError(f"GET {key} -> {st} {bd[:200]!r}")
    return json.loads(bd)["data"]


def children(key):
    st, bd = z.api("GET", f"{z.BASE}/items/{key}/children?format=json&include=data&limit=100")
    if st != 200:
        raise RuntimeError(f"GET {key}/children -> {st} {bd[:200]!r}")
    return [c["data"] for c in json.loads(bd) if c["data"]["itemType"] == "attachment"]


def patch(key, fields):
    d = get(key)
    st, bd = z.api("PATCH", f"{z.BASE}/items/{key}", data=fields,
                   headers={"Content-Type": "application/json", "If-Unmodified-Since-Version": str(d["version"])})
    if st != 204:
        raise RuntimeError(f"PATCH {key} -> {st} {bd[:200]!r}")


def trash(key):
    if not get(key).get("deleted"):
        patch(key, {"deleted": 1})
        trashed.append(key)


def live(key):
    return not get(key).get("deleted")


def download(att):
    """The attachment's file, checked against the md5 the server holds for it."""
    d = get(att)
    if not d.get("md5"):
        raise RuntimeError(f"{att} has no file on the server")
    req = urllib.request.Request(f"{z.BASE}/items/{att}/file", headers={"Zotero-API-Key": z.API})
    data = urllib.request.urlopen(req, timeout=900).read()
    if hashlib.md5(data).hexdigest() != d["md5"]:
        raise RuntimeError(f"{att}: the download's md5 is not the server's")
    return data


def upload(item, data, fname):
    # A replacement that is not a PDF (a Word file) keeps its own type, not application/octet-stream.
    st = z.upload(item, data, fname, mimetypes.guess_type(fname)[0])
    if st not in ("uploaded", "exists"):
        raise RuntimeError(f"upload of {fname} to {item}: {st}")
    new = [c["key"] for c in children(item) if c.get("filename") == fname and not c.get("deleted")]
    added.extend(new)
    return st


def creators(s, role="author"):
    """"Last, First; ..." to Zotero creators. A name with no comma, or one in braces
    ("{Ministry of Forests, Lands, ...}"), is an organization's, held in one field."""
    out = []
    for name in filter(None, (x.strip() for x in s.split(";"))):
        if name.startswith("{") and name.endswith("}"):
            out.append({"creatorType": role, "name": name[1:-1].strip()})
        elif "," in name:
            last, first = (p.strip() for p in name.split(",", 1))
            out.append({"creatorType": role, "lastName": last, "firstName": first})
        else:
            out.append({"creatorType": role, "name": name})
    return out


def stored(item, fname, exclude=()):
    """The live attachments of `item` named `fname`, other than the row's own `exclude` keys (a
    part or an original can carry the name the new file is given). One with no file on the server
    is an upload that stopped after 0153's upload() created its item, so it is refused: counting it
    as the merged or replacement file would trash the originals with no copy left."""
    named = [c for c in children(item) if c.get("filename") == fname and not c.get("deleted")
             and c["key"] not in exclude]
    empty = [c["key"] for c in named if not c.get("md5")]
    if empty:
        raise RuntimeError(f"{', '.join(empty)} is named {fname} but holds no file (an upload that stopped): "
                           "trash it and re-run")
    return named


def own(item, keys):
    """Refuse a row naming an attachment that is not this item's child (a key typed from another
    item): checked in dry runs too, so a typo shows before anything is written."""
    for k in keys:
        if get(k).get("parentItem") != item:
            raise RuntimeError(f"{k} is not an attachment of {item}")


def trash_all(item, keys, survivor, md5=None):
    """Trash `keys`, the item's own attachments, only while `survivor` stays: outside the trash
    set, a live child of the item with a stored file, and, where the bytes were just made, holding
    them. Every action that trashes a copy goes through here (merge-items trashes an item, and
    checks its own)."""
    own(item, keys)
    s = get(survivor)
    if survivor in keys or s.get("parentItem") != item or s.get("deleted") or not s.get("md5"):
        raise RuntimeError(f"{survivor} is not a stored copy of {item} that outlives trashing {', '.join(keys)}")
    if md5 and s["md5"] != md5:
        raise RuntimeError(f"{survivor} holds md5 {s['md5']}, not the {md5} just made")
    for k in keys:
        trash(k)


def npages(path):
    return int(subprocess.run(["qpdf", "--show-npages", path], check=True, capture_output=True,
                              text=True).stdout.strip())


def do_merge(row, parts, dry):
    own(row["item"], parts)
    named = stored(row["item"], row["file"], exclude=parts)
    left = [a for a in parts if live(a)]
    if len(named) == 1 and not left:
        return "done"
    if len(named) > 1:
        raise RuntimeError(f"{len(named)} live attachments named {row['file']}: trash all but one by hand")
    if dry:
        return (f"would merge {len(parts)} parts into {row['file']}" if not named
                else f"would trash {len(left)} parts (merged file present)")
    made = None
    if not named:
        with tempfile.TemporaryDirectory() as td:
            paths = []
            for i, a in enumerate(parts):
                p = os.path.join(td, f"{i:02d}.pdf")
                with open(p, "wb") as f:
                    f.write(download(a))
                paths.append(p)
            out = os.path.join(td, "merged.pdf")
            subprocess.run(["qpdf", "--deterministic-id", "--empty", "--pages", *paths, "--", out], check=True)
            # the merged file becomes the item's only copy once the parts are trashed
            subprocess.run(["qpdf", "--check", out], check=True, capture_output=True)
            want = sum(npages(p) for p in paths)
            if npages(out) != want:
                raise RuntimeError(f"merged {npages(out)} pages, the parts hold {want}")
            with open(out, "rb") as f:
                data = f.read()
            made = hashlib.md5(data).hexdigest()
            upload(row["item"], data, row["file"])
        named = stored(row["item"], row["file"], exclude=parts)
        if len(named) != 1:
            raise RuntimeError(f"{len(named)} live attachments named {row['file']} after the upload")
    trash_all(row["item"], left, named[0]["key"], made)
    return f"merged {len(parts)} parts into {row['file']}"


def do_keep(row, atts, dry):
    if atts[0] in atts[1:]:
        raise RuntimeError(f"{atts[0]} is both the copy to keep and one to trash")
    own(row["item"], atts)
    gone = [a for a in atts[1:] if live(a)]
    kept = get(atts[0])
    if kept.get("deleted"):
        raise RuntimeError(f"the copy to keep, {atts[0]}, is in the trash")
    if not kept.get("md5"):
        raise RuntimeError(f"the copy to keep, {atts[0]}, holds no file on the server: keeping it would trash "
                           "the only stored copy (are the row's keys in the wrong order?)")
    if not gone:
        return "done"
    if dry:
        return f"would keep {atts[0]} and trash {', '.join(gone)}"
    trash_all(row["item"], gone, atts[0])
    return f"kept {atts[0]}, trashed {', '.join(gone)}"


def do_split(row, atts, fields, dry):
    att = get(atts[0])
    if att.get("parentItem") and att["parentItem"] != row["item"]:
        return "done"
    if dry:
        return f"would move {atts[0]} to a new {fields.get('itemType')} '{fields.get('title', '')[:50]}'"
    parent = get(row["item"])
    marker = f"Split from {row['item']}, attachment {atts[0]} (0275, #126)"
    body = dict(fields)
    body["creators"] = creators(body.get("creators", ""), body.pop("creatorType", "author"))
    body["collections"] = parent.get("collections", [])
    body["extra"] = "\n".join(filter(None, [body.get("extra", ""), marker]))
    # a new item from an earlier run that stopped before the move
    st, bd = z.api("GET", f"{z.BASE}/items?q={urllib.parse.quote(fields['title'][:60])}&format=json&include=data")
    found = [h["key"] for h in json.loads(bd)
             if st == 200 and marker in h["data"].get("extra", "") and not h["data"].get("deleted")]
    if found:
        new = found[0]
    else:
        st, bd = z.api("POST", f"{z.BASE}/items", data=[body],
                       headers={"Content-Type": "application/json", "Zotero-Write-Token": z.tok()})
        try:
            new = json.loads(bd)["successful"]["0"]["key"]
        except Exception:
            raise RuntimeError(f"creating the item for {atts[0]} -> {st} {bd[:300]!r}")
    patch(atts[0], {"parentItem": new})
    return f"moved {atts[0]} to new item {new}"


def do_relabel(row, atts, fields, dry):
    att = get(atts[0])
    if all(att.get(k) == v for k, v in fields.items()):
        return "done"
    if dry:
        return f"would set {fields} on {atts[0]}"
    patch(atts[0], fields)
    return f"set {fields} on {atts[0]}"


def do_patch(row, fields, dry):
    item = get(row["item"])
    if all(item.get(k) == v for k, v in fields.items()):
        return "done"
    if dry:
        return "would set " + "; ".join(f"{k}: {item.get(k)!r} -> {v!r}" for k, v in fields.items())
    patch(row["item"], fields)
    return f"set {', '.join(fields)}"


def do_replace(row, atts, dry):
    own(row["item"], atts)
    fname = os.path.basename(row["file"])
    named = stored(row["item"], fname, exclude=atts)
    path = os.path.join(ROOT, row["file"])
    local = None
    if os.path.isfile(path):
        with open(path, "rb") as f:
            local = hashlib.md5(f.read()).hexdigest()
    if named and local and named[0]["md5"] != local:
        raise RuntimeError(f"{named[0]['key']} is named {fname} but is not {row['file']} (md5 differs)")
    if named and not live(atts[0]):
        return "done"
    # the record was merged into another since, with the replacement moved to it (#482)
    if not named and not live(atts[0]) and get(row["item"]).get("deleted"):
        return "done"
    if not named and not local:
        raise RuntimeError(f"{row['file']} is not here to upload")
    if dry:
        return f"would upload {row['file']} and trash {atts[0]}" if not named else f"would trash {atts[0]}"
    if not named:
        with open(path, "rb") as f:
            upload(row["item"], f.read(), fname)
        named = stored(row["item"], fname, exclude=atts)
        if len(named) != 1:
            raise RuntimeError(f"{len(named)} live attachments named {fname} after the upload")
    trash_all(row["item"], [atts[0]], named[0]["key"], local)
    return f"replaced {atts[0]} with {fname}"


def is_stored_pdf(a):
    return bool(a.get("md5")) and a.get("contentType") == "application/pdf" and not a.get("deleted")


def do_merge_items(row, atts, dry):
    """`atts` is the other copy, then any of its attachments to move onto `item` first (another document of
    the same EcoCat report, #372): each is re-parented, then the PDF check runs, then the other is trashed."""
    other_key, moves = atts[0], atts[1:]
    keep, other = get(row["item"]), get(other_key)
    if other.get("parentItem"):   # a standalone attachment has no parentItem; a child attachment is not a copy
        raise RuntimeError(f"{other_key} is an attachment of {other['parentItem']}, not a copy of the work")
    to_move = []
    for m in moves:
        parent = get(m).get("parentItem")
        if parent == other_key:
            to_move.append(m)
        elif parent != row["item"]:
            raise RuntimeError(f"{m} is not an attachment of {other_key} or {row['item']}")
    rel = keep.get("relations", {}) or {}
    replaces = rel.get("dc:replaces", [])
    replaces = [replaces] if isinstance(replaces, str) else list(replaces)
    colls = sorted(set(keep.get("collections", [])) | set(other.get("collections", [])))
    need_rel, need_coll = URI + other_key not in replaces, colls != sorted(keep.get("collections", []))
    if not need_rel and not need_coll and other.get("deleted") and not to_move:
        return "done"
    # The duplicate goes to the trash only into an item that holds a stored PDF of its own, counting the PDFs
    # this row moves onto it (checked again after the move) and, in a dry run, those an earlier row would move.
    moving_pdf = [m for m in to_move if is_stored_pdf(get(m))]
    if not (any(is_stored_pdf(c) for c in children(row["item"])) or moving_pdf or (dry and row["item"] in pending)):
        raise RuntimeError(f"{row['item']} holds no stored PDF: trashing {other_key} could leave the work with none")
    if dry:
        if moving_pdf:
            pending.add(row["item"])
        return ((f"would move {len(to_move)} attachment(s) ({', '.join(to_move)}), " if to_move else "would ") +
                f"add {row['item']} to {sorted(set(colls) - set(keep.get('collections', [])))}, record "
                f"dc:replaces {other_key} and trash it")
    for m in to_move:
        patch(m, {"parentItem": row["item"]})
        moved.append(m)
    if to_move and not any(is_stored_pdf(c) for c in children(row["item"])):
        raise RuntimeError(f"{row['item']} holds no stored PDF after the move: {other_key} is not trashed")
    if need_rel or need_coll:
        patch(row["item"], {"collections": colls,
                            "relations": {**rel, "dc:replaces": sorted(set(replaces) | {URI + other_key})}})
    trash(other_key)
    return f"{row['item']} replaces {other_key}" + (f", moved {', '.join(to_move)}" if to_move else "")


def main():
    p = argparse.ArgumentParser()
    p.add_argument("--verdicts", default=os.path.join(ROOT, "data", "zotero_attachment_verdicts.csv"))
    p.add_argument("--only", help="comma-separated item keys: act on these rows alone")
    p.add_argument("--dry-run", action="store_true")
    a = p.parse_args()
    with open(a.verdicts, newline="", encoding="utf-8") as f:
        rows = list(csv.DictReader(f))
    bad = [r["item"] for r in rows if r["action"] not in ACTIONS]
    if bad:
        sys.exit(f"unknown action on rows for {', '.join(bad)}")
    only = set(a.only.split(",")) if a.only else None
    todo, failed = 0, 0
    for r in rows:
        if only and r["item"] not in only:
            continue
        atts = [x for x in r["attachments"].split(";") if x]
        fields = json.loads(r["fields"]) if r["fields"].strip() else {}
        try:
            act = r["action"]
            st = (do_merge(r, atts, a.dry_run) if act == "merge" else
                  do_keep(r, atts, a.dry_run) if act == "keep" else
                  do_split(r, atts, fields, a.dry_run) if act == "split" else
                  do_relabel(r, atts, fields, a.dry_run) if act == "relabel" else
                  do_patch(r, fields, a.dry_run) if act == "patch" else
                  do_replace(r, atts, a.dry_run) if act == "replace" else
                  do_merge_items(r, atts, a.dry_run))
        except Exception as e:
            st, failed = f"FAILED: {e}", failed + 1
        todo += st != "done"
        print(f"{r['item']} {r['citation_key']:<50} {r['action']:<11} {st}", flush=True)
    print(f"\n{len(rows) if not only else len(only)} rows; {todo} not done{' (dry run)' if a.dry_run else ''}; "
          f"{failed} failed")
    if added or trashed or moved:
        print("attachments added:   " + " ".join(added))
        print("attachments trashed: " + " ".join(trashed))
        print("attachments moved:   " + " ".join(moved))
    sys.exit(1 if failed else 0)


if __name__ == "__main__":
    main()
