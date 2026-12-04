## Outcome

Batch 32 of backlog move 22 (#306): #130, #290 and #14; batch 31 is #335's. `scripts/0150-store.R` reads Zotero
through cred's guarded copy of the database and its `-wal` (`crd_zot_snapshot()`, cred 0.12.0): `collection_keys()`
calls it up to 6 times 15 s apart, and `0150`'s own `snapshot()` and its `-wal` warning are gone. Every action needs
cred 0.13.0, which records each document's parent item, library, attachment and version beside its attachment path, and
a new `ACTION=check` runs `crd_store_check()`. #290 needed no code: cred 0.9.0's push prints only the pushed store's
entry, so the floor settles it. `data-raw/zotero_copy_check.R` now tests cred's snapshot and read path beside `0280`'s
and `0270`'s guards (`research/zotero_database.md`). The ten cred-built stores were rebuilt on cred 0.17.0 and
pushed. Split off: `0280`'s move to cred's guard (#337) and #14's remaining asks, the harvest stores, `peace` and a key
map written by script (#338). What was learned: cred's guard passes the same fixtures, interference and stress the
scripts' guards pass; cred's build, update and check take the snapshot, but the keys `crd_search()` names fall back to
the live file when the copy is refused; and a fact stated in several places (here, cred's read and the push output)
was corrected in some copies first, which the review's enumeration of 49 sentences and copies ended.

## Measurement

- Copy check, cred 0.17.0, 90 s of stress: cred's snapshot accepted 650 of 653 copies (3 gave up on 3 tries), its
  read path 653 of 653, `0280` and `0270` 653 each, none an uncommitted state; every guard refused both mid-copy writes
  and read the later state after a checkpoint between tries; live, every guard read the pair's 7,552 items.
- The rebuild: coho 53, sturgeon 84, westslope_cutthroat 84, bull_trout 173, bull_trout_grayling 208, temperature 55,
  flow 43, fish_passage 25, statistics 68, habitat_modelling 465 documents, the same count before and after, none
  dropped, every one `ok` under `ACTION=check`; queries return `item_key`, `library` and pages, which the pulled stores
  did not. Every push log holds one `"repo":` line, its own store's. The bucket manifest's md5 for each store equals
  the local file's, and each entry names this branch.

## Evidence

`scripts/logs/rag/20261203_zotero_copy_check.txt`, `scripts/logs/rag/20261204_*`

## Owed

- Mark move 22 done in `planning/backlog.md` with the PR link once merged (the move's row and its state cell).

Closed by: the pull request for branch 306-batch-32-0150-cred-item-record
