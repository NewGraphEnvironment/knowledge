# Code-check round 1 (branch review, #374)

## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of every H3 under `## Mechanisms` (table rows and evidence blocks skipped), and
  "Documentation Staleness"; the other 25 headings not read.
- code-check-r.md, by heading: "`on.exit()` at a script's top level never fires"; "`system2(stdout = TRUE)` warns on a
  non-zero exit instead of raising, so a `tryCatch(error =)` around it never fires"; "`match()` treats NA as a matchable
  VALUE, so two unknowns join to each other"; "Copy a live SQLite database with its `-wal`"; "`dbConnect(SQLite(), path)`
  CREATES the file, so a read has a write side effect"; "`ifelse()` with an all-NA test returns a logical vector,
  whatever `yes` and `no` are"; "Long non-ASCII text makes base R extraction crawl"; "Cross-function consistency for
  label/string normalization"; "`identical()` on two reader results tests the reader, not the file"; "A `data-raw/`
  script must load the source tree, not the installed package". About 150 other headings not read.
- code-check-shell.md and code-check-spatial.md: no heading read (the diff has no shell or spatial code; its git call
  is R's `system2()`, covered above). All of their headings not read.

index, diff and changed files read from file.

## The two tokens: what each is computed from, against what the guarded code reads

### `store_md5` (written by `data-raw/store_key_map.R`, checked by `scripts/0154-corpus-tag.R`)

Computed from: `tools::md5sum()` of the main store file `<RAG_DIR>/<store>.duckdb`, taken before the store is opened.

| Input the guarded code (0154) reads through the map or beside it | Covered by `store_md5`? |
|---|---|
| `documents.origin` and `documents.text` of the store | yes (same main-file bytes) |
| `cred_items.origin_id` | yes |
| a `<store>.duckdb.wal` sidecar, which a read-only DuckDB open replays | **no**: the md5 is of the main file only. Only a crashed writer leaves one, and cred's manifest md5 makes the same assumption, so not raised as a finding |
| the map's `item_key`, `citation_key`, `report_id`, `watershed_group_code`: read at map-writing time from the Zotero snapshot (collection membership, Extra/url, citation key) and from 0153's `COLLECTIONS` | **no**: a Zotero edit (an item moved between extent collections, a report id edited, an attachment re-parented) with no store change leaves the map stale and 0154 accepts it. This is the map's design (a tracked record so 0154 runs with no Zotero), and the README's rerun trigger names only store builds and updates. Noted, not raised |
| `data/priority_farmed_all.csv` (the `farmed` join) | no, and needs none: an independent input |

### The one-to-one check (`documents` against `cred_items`, in both scripts)

Computed from: the set of `origin_id`s parsed out of `documents.origin` by `RE_STORAGE`, and `cred_items.origin_id`
(no NA, no duplicate on either side, set-equal).

| What the guarded code reads | Covered? |
|---|---|
| one `cred_items` row per document | yes |
| `cred_items.item_key` per document (store_key_map.R) | not by the check; an NA or blank key falls to the later liveness check (`match()` into live parents, then stop), so covered downstream |
| the item's library (`cred_items` records it; store_key_map.R resolves `item_key` in the group only) | no; a document from another library stops at the liveness check unless its 8-character key collides in the group. Negligible |
| in 0154, nothing beyond `origin_id` (the rest comes from the map, covered by `store_md5`) | yes |

## Findings

- **[severity: fragile]** CLAUDE.md "Reconcile per crossing, not per report" (the changed sentence "a farm target names
  one (the report's group in `data/corpus_tags.csv`)") and scripts/0161-priority-farm-reconcile.R:9-10 ("a farm
  target names ONE group (its `code`, the report's watershed group in data/corpus_tags.csv)") — the branch now tells the
  reader to take a farm target's `code` from `corpus_tags.csv`, and the same branch changed what that column holds:
  `data/corpus_tags.csv` now carries `fraser` on 24 rows and `;`-joined codes (`BOWR;TABR`, `BOWR;TABR;WILL`,
  `BOWR;WILL`, `MCGR;WILL`) on 6, so 30 of 255 rows name no single group. 0161 compares the code with single upper-case
  group codes (`choose()`: `code %in% cand$wsg`), so the tie-break never fires for those values, and an unmatched row
  keeps the code as its `watershed_group_code` (`coalesce(get("wsg"), code)`, line ~124), so `fraser` or `BOWR;TABR`
  is written to `data/priority_farmed_all.csv`. 0162 then places unmatched rows by querying FWA with
  `watershed_group_code IN (...)` (scripts/0162 lines ~126-162), which matches neither value, so those rows fail to snap
  with no error. `wf_farm_priority.js`'s compact target also builds `${harvest_dir}/${code}__${report_id}.pdf`, a path
  no harvest writes for such a code. The prose ("names ONE group") is contradicted by the data it points to; either
  the target's code must be stated as a single group chosen from the map's value (and 0161 should refuse a code that
  is not a single group), or the prose should not route targets through `corpus_tags.csv`'s group.
  - **Rule:** none

No other issue found. Checked and holding: the map's 255 rows all carry `store_md5` 3436cf01…, equal to the local
`data/rag/fraser.duckdb` and the pushed manifest; `crd_zot_snapshot()` (cred 0.17.0) always returns a copy in a fresh
temp directory, so `unlink(dirname(snap), recursive = TRUE)` cannot reach `~/Zotero`; the 33 farmed report ids that left
`corpus_tags.csv` all belong to the 60 items whose harvest documents were textless (NEWS's claim); every harvest
document without a rebuilt counterpart (65) is textless (NEWS's "every harvest document with text has a rebuilt
counterpart"); no harvest-named attachment's report id or extent disagrees with the map's `report_id` and group; the
`rag_fraser` archive row is not reachable by `knw_archive_pull()` (no grade record, no evidence id), and a restore would
refuse to overwrite the live store anyway (md5 differs); no tracked code or test still references `0152`, `0156`,
`--from-store`, `ids_from_store` or `twin_same`; #437 exists and is the OCR of the 68 skipped PDFs.
