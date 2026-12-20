# Plan review of #452 (move 53: batches 72 and 73), 2026-12-18

Blockers raised: 2
Owner forks: 2

Reviewer: a fresh Plan agent, reading the plan against the issue, its members #440 and #437, the code and move 39's archive.
Each finding was probed against the files before it was folded.

## Findings

- **Blocker, stop rule unsafe (folded).** A live PDF row can have no file that never arrives: a stub left by a failed
  upload (`0280` and `0270`'s rule: no `storageHash`), a duplicate item holding the PDF, a Zotero set not to download
  group files. Probed: `scripts/0280-literature-verify.R` lines 170-184 say it. Folded: a hashed absence stops, a stub
  names and goes on, and `ALLOW_MISSING_FILES=TRUE` ships regardless (read through `.knw_env_flag()`); the measurement
  records `storageHash` and `syncState` and checks whether #374's row had a hash.
- **Blocker, the `file` cell of the verdict rows (folded).** A scratch path would land in a public CSV, and a second
  `ocrmypdf` run writes other bytes that `0275` refuses. Folded: outputs kept once in ignored `data/rag/pdf/ocr437/`,
  repo-relative path in the row.
- **Gap, "same rows cred ingests" (folded).** `collection_keys()` hands cred keys, not attachments; the function must
  filter on the library and list `linkMode IN (0, 1)`, `path LIKE 'storage:%'`, as `0280` does. Folded, with a test row
  for another library's same key and for a linked file. The installed cred's behaviour is a Phase 1 measurement (the cred
  checkout here is 0.1.0).
- **Gap, guard proof had no way onto a scratch Zotero directory (folded).** `ZOTERO_DIR` added; a symlink tree, not a
  copy; the proof log prints `storage/<key>/<file>` (#419).
- **Gap, package files (folded).** RSQLite in `Suggests`; `0150` sources single `R/` files, so the function is sourced
  and depends on DBI and RSQLite only.
- **Gap, the guard does not cover the #217 risk (folded).** After `0275` the new row may not have synced while the old
  scan is live with its file present. Added a snapshot check that each added key is live with its file and each trashed
  key is in `deletedItems`.
- **Gap, move 39's route steps dropped (folded).** Commit and push the branch before store pushes (#223); pull and
  compare each store's md5 with the manifest before updating; origin sets before and after; `chunks` for each new
  origin; embedder; public sweep before and after.
- **Gap, counts and `0154` (folded, one claim corrected).** `0154` is run as `STORE=fraser Rscript
  scripts/0154-corpus-tag.R` after `data-raw/store_key_map.R` (the plan's `--collection` was wrong); the key map and
  tags are one row per document (68 rows, 62 items). `CLAUDE.md` quotes no 255 or 68; the places are `scripts/README.md`
  line 220 and the `0150` header line 59 (probed), and `NEWS.md`'s 255 is a past event. Expected `fraser` 255 to 323.
- **Gap, storage quota (folded).** OCR output is larger and trashed files stay; check the group's quota before the live run.
- **Ordering, NEWS (folded).** The top heading is the released 0.16.0 (probed), so a development heading is added.
- **Acceptance (folded).** Phase 2 accepts on the added-origin set equal to the OCRed attachments, chunks, no new
  `attachment_gone`/`trashed`/`missing`, and the diff of the key map and tags being the added rows.
- **Scope (folded).** Move 28 waits on this move because both write `data/zotero_attachment_verdicts.csv`; noted for the PR body.
- **Owner fork, stop versus sentence only.** The issue and backlog row 72 name it as the batch's decision; it changes
  every future build. Written as open decision 1 with (a) recommended and an `If not answered`.
- **Owner fork, updating and pushing other stores.** A production write to the bucket the issue does not name; the
  stores are unknown until `0275` prints its keys. Written as open decision 2, and Phase 2 carries stop lines before the
  live `0275` and each push.
- **Accepted as drafted.** A PDF OCR leaves without text is listed in #437, not retried.
- **Probe 5, public text.** The plan names no private repository, host, port or home path; cred's open issue on a skipped PDF
  is public. The risk is in what Phase 2 writes, so each log and verdict row is read before each commit.

## Files the plan names

scripts/0150-store.R
scripts/README.md
scripts/0153-reports-to-zotero.py
scripts/0275-zotero-attachments-tidy.py
scripts/0154-corpus-tag.R
scripts/0280-literature-verify.R
CLAUDE.md
NEWS.md
DESCRIPTION
planning/backlog.md
research/zotero_database.md
data/zotero_attachment_verdicts.csv
data/zotero_key_map.csv
data/corpus_tags.csv
data/literature_evidence.csv
data-raw/store_rebuild_compare.R
data-raw/store_key_map.R
data-raw/public_sweep.py
R/env_flag.R
R/run_ledger.R
