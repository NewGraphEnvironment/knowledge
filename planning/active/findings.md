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

## Errors Encountered

| Error | Resolution |
|-------|------------|
