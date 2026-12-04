# Findings — Backlog move 22, batch 32: `0150` on cred's item record and WAL read (#306)

What was read while planning, and batch 31's measurements, are in
`planning/archive/2026-12-issue-306-batch-31-uploads-entities/findings.md`. Those that bear on batch 32:

- cred 0.17.0 is installed on m4 and on m1, the store build host (from 0.10.0 and 0.8.1), ragnar 0.4.0 on both.
- `crd_zot_snapshot(zotero_dir, dest, tries = 3L)` copies the database and its `-wal` in one `file.copy()` call per
  try (`.crd_zot_copy_files()`), compares both files' size and mtime (to the microsecond) before and after, unlinks
  the try's copies after an unstable try and sleeps 0.5 s between tries, then folds the log into the copy
  (`wal_checkpoint(TRUNCATE)`, `journal_mode = DELETE`). Errors: `cred_zot_snapshot_unstable`,
  `cred_zot_snapshot_copy`, `cred_zot_snapshot_fold`. No `quick_check`, no open-rollback-journal check.
- The ten cred-built stores (decision 1: all ten rebuilt): `habitat_modelling`, `bull_trout_grayling`, `bull_trout`,
  `sturgeon`, `westslope_cutthroat`, `coho`, `temperature`, `flow`, `fish_passage`, `statistics`.
- Batch 31 wrote to the group library on 2026-12-03 (the PCNQD8KE patch); no attachment changed.

## Measured in batch 32 (2026-12-03)

- Batch 32 members check: #130, #290, #14 FREE.
- `collection_keys()` through `crd_zot_snapshot()` on `species/coho` (ZPUIT73I): 55 keys (coho's 40 members and 21
  additions less the six with no PDF), and no snapshot directory left in the session's tempdir.
- `data-raw/zotero_copy_check.R` with cred's guards (`scripts/logs/rag/20261203_zotero_copy_check.txt`, STRESS_SECS=90):
  every guard reads every fixture's rows; cred's `crd_zot_snapshot()` refuses both mid-copy writes and reads the later
  state after a checkpoint between tries; stress 653 calls each, cred's snapshot accepted 650 (3 gave up on 3 tries),
  cred's read path 653, `0280` 653, `0270` 653, none of them an uncommitted state; live, every guard read the pair's
  7,552 items. cred's guard passes, so `collection_keys()` drops `0150`'s `snapshot()` (no cred issue needed).
- `0280`'s switch filed as #337; #14's remaining asks (the harvest stores, `peace`, a key map written by script) as #338.
- The rebuild runs on m1 from a worktree of this branch with its own `data/rag/`, started 2026-12-04T02:01Z:
  per store, pull (`ACTION=query VERIFY=TRUE`), `ACTION=build OVERWRITE=TRUE`, `ACTION=check`, one query, push dry run;
  no real push until each dropped list is read.

## The rebuild (2026-12-04, logs `scripts/logs/rag/20261204_*`)

All ten cred-built stores rebuilt from this branch's worktree on the store build host with `ACTION=build
OVERWRITE=TRUE` (02:01 to 04:46 UTC), then pushed (04:53 UTC done):

| store | documents before = after | dropped | check |
|---|---|---|---|
| coho | 53 | 0 | 53 ok |
| sturgeon | 84 | 0 | 84 ok |
| westslope_cutthroat | 84 | 0 | 84 ok |
| bull_trout | 173 | 0 | 173 ok |
| bull_trout_grayling | 208 | 0 | 208 ok |
| temperature | 55 | 0 | 55 ok |
| flow | 43 | 0 | 43 ok |
| fish_passage | 25 | 0 | 25 ok |
| statistics | 68 | 0 | 68 ok |
| habitat_modelling | 465 | 0 | 465 ok |

- The PDFs skipped as having no text (Stanislawski 1997, Donas & Newman 2007, DFO 1996) were absent from the stores
  before too: the counts match.
- Queries now return `item_key`, `library` and `page`/`page_end` (the pulled stores returned `NA` for all three).
- Every push log, dry run or `CONFIRM`, holds one `"repo":` line, its own store's (#290). The bucket's merged manifest
  names this branch for all ten and its md5 for each equals the local file's.

## Errors Encountered

| Error | Resolution |
|-------|------------|
