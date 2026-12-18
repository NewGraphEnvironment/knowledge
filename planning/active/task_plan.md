# Task: Backlog move 53: a build checks an upload's file is on disk; fraser's 68 scans OCRed (#452)

**If we do it:** a store build after a Web API upload waits for each uploaded attachment's file, not only its item, and
the 68 scanned PDFs of `fraser`'s build list join the store as text, so 62 reports become searchable. **If we never
do:** a build run between an upload's metadata sync and its file's download can drop a PDF with no line naming it, and
those 62 reports stay out of every search of `fraser`.

Move 53 of `planning/backlog.md`: batch 72 (#440, a build checks an upload's file is on disk) then batch 73 (#437,
`fraser`'s 68 scans OCRed). One phase per batch, one pull request. Batch 72 edits `scripts/0150-store.R` on move 50's
edit of it, which has merged. Parked: no plan gate in this pane; the review ran before the baseline (`review-plan.md`).

## Decided at the gate

No owner was at this pane; these are mechanism choices made when the plan was drafted (2026-12-18) and folded after the
Plan review (`review-plan.md`). Two forks the owner must answer are under `## Open decisions` below.

- **The check sits in a function under `R/`** (`knw_` style, one function one file, one test file), because `0150` is a
  script nothing tests; `0150` loads it with `source(file.path("R", ...))` as it loads `R/run_ledger.R`, so it
  depends only on DBI and RSQLite (RSQLite joins `Suggests`, the test skips without it).
- **The rows it reads are the rows `0280` already reads as stored files:** live (item and attachment not in
  `deletedItems`) PDF attachments, `linkMode IN (0, 1)`, `path LIKE 'storage:%'`, in the group's library
  (`libraryID`, never across libraries: a citation key is not unique across libraries), of the build-list keys. The
  expected file is `~/Zotero/storage/<attachment key>/<file>`. A linked file (`linkMode` 2) is out of scope and the
  function's header says so.
- **A row with a hash and no file is "not yet here"; a row with no hash is a stub** (`0280`'s and `0270`'s rule: a stub is
  a failed upload and waiting never clears it, as Opperman et al. 2010 sat). Phase 1 records `storageHash` and
  `syncState` of every absent row, and first checks whether #374's row had a hash before its file arrived; if it had
  none, the two cannot be told apart and the override is the only way past.
- **The override ships regardless:** `ALLOW_MISSING_FILES=TRUE`, read through `.knw_env_flag()` (`R/env_flag.R`), and
  its message says what the build then leaves out. It is no longer conditional on the measurement.
- **The guard proof reads a scratch Zotero directory**, a tree of symlinks to the live files with one attachment's
  link removed, passed through a new `ZOTERO_DIR` environment variable that `0150` hands `collection_keys()`'s
  `zotero_dir`; a copy of the storage tree is gigabytes. The proof log prints `storage/<key>/<file>`, never an
  absolute scratch path (`R/run_ledger.R` refuses a log carrying a per-user temp path, #419).
- **Phase 2's OCR outputs are kept** in the ignored `data/rag/pdf/ocr437/` of the worktree and never OCRed twice: a
  second `ocrmypdf` run writes other bytes, which `0275` refuses as an md5 mismatch. The verdict rows' `file` cell is a
  path from the repo root under that directory, never a scratch or home path.
- **The guard does not see an upload that has not synced at all:** right after `0275`, the new attachment row may be
  absent while the old scan is live with its file present, and a build takes the old scan with no sign (#217). So
  Phase 2 confirms from a fresh snapshot that every added key is a live row with its file on disk and every trashed key
  is in `deletedItems`, counted against the rows, before the update.
- **A PDF OCR leaves without text** is listed in #437 with its reason and stays out of the store; it is not retried with
  other settings in this move.

## Open decisions

1. **Should a store build stop when a PDF it would ingest has no file on this machine, or only say so in a sentence?**
   Today a build leaves such a PDF out and prints nothing (cred's own issue asking it to name it is open, no date).
   - (a) Recommended: the build stops and names each one (attachment key, citation key, file name), except a row Zotero
     holds no file hash for, which it names and goes on; `ALLOW_MISSING_FILES=TRUE` goes past a stop. A build after an
     upload then cannot silently leave a PDF out; a person with a machine that never downloads some files sets the flag.
   - (b) only the sentence changes: `0153` is added to the "build only once Zotero has synced it" line and the file is
     named. Builds stay as they are, and the next dropped PDF is found by comparing a store to its build list, as #374's was.
   If not answered: the build builds (a), since it changes only whether a build starts and the flag lifts it.
2. **After `0275` replaces the scans, should the run also update and push every other store whose build list holds a
   replaced scan?** Move 39's run did so for `coho`, `bull_trout_grayling` and `habitat_modelling`; the stores are not
   known until `0275` prints its attachment keys.
   - (a) Recommended: update `fraser` first, and before any other store show the person present each store, whether its
     build list holds a replaced attachment, and its md5 against the bucket manifest; then update and push the ones
     they name. Stores that hold a scan then agree with `fraser`; each push replaces the bucket's copy and is undone
     only by restoring the previous object.
   - (b) update and push `fraser` only. Another store keeps the old scan next to `fraser` holding its text, and its
     next update picks the new file up.
   If not answered: (a), and each push waits for the person present, as Phase 2's stop lines say.

## Phase 1: Batch 72, a build checks an upload's file is on disk (#440)

- [ ] Before building: `bash "$T/skills/_shared/members_check.sh" origin 452 452-backlog-move-53-a-build-checks-an-upload --batch 72` (T from `soul_published_tree`; read `FREE #440` on 2026-12-18); on any other line or a non-zero exit, build nothing of this batch and write the line under `## Open decisions`. Read #440's comments again too. Open decision 1 is answered before the stop is built.
- [ ] Measure first, on this machine and from a cred snapshot: for each store's build list (`fraser`, `pine`, `peace`, `habitat_modelling`, `coho`, `bull_trout_grayling`, `bull_trout`, `sturgeon`, `westslope_cutthroat`, `sockeye_kokanee`, `temperature`, `flow`, `fish_passage`, `statistics`; the collections are in `scripts/README.md`) the rows the function will list, each with `storageHash` and `syncState`, and how many carry no hash. Confirm against the installed cred (0.17.0) that cred ingests every live PDF of a key (the checkout of cred here is a stale 0.1.0). Record the counts and keys in `findings.md`.
- [ ] Failing test first, `tests/testthat/test-<function>.R`: a made-up SQLite (`skip_if_not_installed("RSQLite")`; RSQLite to `Suggests`) with a present file, an absent file with a hash, an absent stub with no hash, a trashed attachment, a linked file, a non-PDF, an attachment of another library with the same citation key, and a key outside the build list; only the first two absences are listed, the stub flagged as a stub.
- [ ] The function (`R/`, one file; `NAMESPACE` and `man/` only if exported), `source`d by `0150`; `collection_keys()` calls it after the members-left-out listing on `build` and `update`, prints `<n> build-list PDF(s) whose file is not on disk:` with one line each, and stops with "let Zotero finish syncing, then run it again" on a hashed row, and with `ALLOW_MISSING_FILES=TRUE` goes on (a stub only names). `ZOTERO_DIR` is added to the script's header and handed to `collection_keys()`.
- [ ] Prove the guard fires, end to end, three cases each with a log under `scripts/logs/rag/` written through `LOG=`: a hashed attachment's file absent in the scratch tree (stops), the file present (passes), a stub (names and goes on). Read each log for a home path, host or temp path before it is committed.
- [ ] Say where else the sentence lives and bring each to the code: `CLAUDE.md` ("After a Web API write (`0275`, `0270`), build only once Zotero has synced it", and the `0280` line about `0270`'s writes), `scripts/README.md` (line 678, "check that the files are on disk, before building", and the `0150` lines), the `0150` header, `research/zotero_database.md`; add `0153`, the stop, the stub rule and the flag, and say cred's open issue on a skipped PDF asks the same of cred.
- [ ] `NEWS.md`: its top heading is the released `knowledge 0.16.0`, so add a development heading above it with the bullet; `Bump: patch` in the PR body.
- [ ] `/code-check` on the diff.

## Phase 2: Batch 73, fraser's 68 scans OCRed (#437)

This phase writes to the live group library and pushes stores, so it needs a person present at the Web API key and at each push, as move 39's did. **Stop lines:** do not run `0275` live until the person present has read its dry run, and do not run any `ACTION=push` until they have read that store's check.

- [ ] Before building: `bash "$T/skills/_shared/members_check.sh" origin 452 452-backlog-move-53-a-build-checks-an-upload --batch 73` (read `FREE #437` on 2026-12-18), same rule as Phase 1; read #437 and its comments again, and re-measure the list: the build list's live PDFs that `fraser`'s item record lacks (`data-raw/store_rebuild_compare.R`'s skipped set). The table in the issue is of 2026-12-15; the rows still absent are the work. State the expected count: if all 68 succeed, `fraser` goes from 255 to 323 documents (62 items, 68 documents).
- [ ] Check the group library's storage quota before the live run: OCR output is larger than the scan, and a trashed attachment keeps its file until the trash is emptied (`0275`'s header).
- [ ] Confirm the embedder answers; commit and push the branch before any store push, because a manifest entry records `branch` and `head_sha` (#223); run `data-raw/public_sweep.py` before and after.
- [ ] Pull `fraser` (`ACTION=query STORE=fraser VERIFY=TRUE`), compare its md5 with the bucket manifest (`scripts/README.md`'s read-only manifest command), and save its set of `documents.origin` to a scratch file.
- [ ] Copy each attachment's file from `~/Zotero/storage/<key>/` to `data/rag/pdf/ocr437/<attachment key>.pdf` (ignored; never OCRed in place) and OCR it once with `ocrmypdf --deskew --language eng`. Check each output's page count equals its source's and its word count; pages with under 8 words are looked at; any PDF OCR leaves without text goes in #437 with its reason and out of the verdict rows.
- [ ] Write `replace` rows into `data/zotero_attachment_verdicts.csv` (one decided row per attachment; `file` is the repo-relative `data/rag/pdf/ocr437/...` path; `why` names the word count), `0275 --dry-run`, show it to the person present (**stop line**), then run it live and read its added and trashed attachment keys; a second run is a no-op.
- [ ] Wait for Zotero to sync, then from a fresh cred snapshot confirm every added key is a live row with its file on disk and every trashed key is in `deletedItems`, counted against the rows (#217).
- [ ] `UV_CONSTRAINT="$PWD/scripts/uv_constraints.txt" ACTION=update STORE=fraser` with its whole build list (`scripts/README.md`), through `LOG=`, with Phase 1's check holding. Save the origin set again: the added origins equal the OCRed attachments as a set (not only a count), 0 dropped; query `chunks` for each new origin and show it holds text; for stores that keep a replaced item's attachment, its file name is unchanged.
- [ ] `ACTION=check STORE=fraser`: no new `attachment_gone`, `trashed` or `missing`; `changed` is read as move 39's was (kept documents whose items were edited after their record).
- [ ] Open decision 2: read the stores whose build lists hold a replaced attachment (the keys `0275` printed against each store's collections), show each with its md5 against the manifest (**stop line**), and update, check and pull-before-update each one the person names.
- [ ] `ACTION=push CONFIRM=TRUE` for each updated store after its check (**stop line**), reading each push's result before any verified connect (CLAUDE.md, "a push that failed partway").
- [ ] `data-raw/store_key_map.R` (`LOG=`) then `STORE=fraser Rscript scripts/0154-corpus-tag.R` (`0154` refuses a store whose md5 differs from the key map's `store_md5`): the diff of `data/zotero_key_map.csv` and `data/corpus_tags.csv` is the 68 added documents' rows (one row per document) and nothing else changes; the 62 items and the 33 farmed ones are counted from it.
- [ ] Quote check: grep `research/` and `data/literature_evidence.csv` for a citation key of a replaced attachment; any an evidence row quotes needs `0280`'s run, since the new file has other bytes.
- [ ] Bring each place that quotes the skipped scans to the new store: `scripts/README.md` (the `fraser` line, "its 68 scans ... are skipped until they are OCRed, #437") and the `0150` header ("their OCR is #437"); `NEWS.md`'s 255 is a past event and stays.
- [ ] Read each new log and the verdict rows for a host or home path before each commit, as move 39 did, not only at the end.
- [ ] `NEWS.md` bullet; `/code-check` on the diff. Move 28 waits on this move because both write `data/zotero_attachment_verdicts.csv`: say so in the PR body.

## Owed at the end (reported, done after merge)

- [ ] Tick move 53 and batches 72 and 73 in `planning/backlog.md`, with the PR link
- [ ] Mark the member rows of #440 and #437 done by hand once the PR has merged

## Validation

- [ ] Tests pass (`devtools::test()`, with the new function's test, and the tracked-source tests for the data files
  touched)
- [ ] `/code-check` clean (each commit, or once over the branch with `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion
- [ ] The public sweep (`data-raw/public_sweep.py`) over the branch's text finds nothing: logs carry no home path, no
  host and no per-user temp directory
- [ ] The guard's proof (Phase 1) shows the stop with a file absent and the pass with it present, and the run's `fraser`
  update shows 0 dropped
