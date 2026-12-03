# Task: Backlog move 22: `0270`'s uploads and entities, `0150` on cred's item record and WAL read (#306)

**If we do it:** `0270` leaves one attachment per PDF after a failed upload and files journal names as printed; `0150`
builds on cred's WAL-aware read, its stores carry cred's item record, and a push log commits as printed. **If we never
do:** failed uploads leave empty attachments, `&amp;` reaches every bibliography, builds can miss what Zotero has not
checkpointed, a store cannot say which item a document came from, and a push on an older cred still prints every
repository's entry.

Batches 31 (#286, #278) and 32 (#130, #290, #14) of `planning/backlog.md`. Waits on moves 20 and 24: both done.

## Decided at the gate

There was no plan gate in this pane: a coordinator dispatched the park, and its plan gate reads this plan at the
resume. These are mechanism choices made while planning, each with why. The Plan review before the baseline
(`planning/active/review-plan.md`) corrected several; each phase says what it changed.

- **Batch 31's gate, the held `&amp;` item, is settled by reading `0270`.** Its comparison sites are `group_copy()`
  (title, first creator, year, DOI), `apply_override()` (only the fields a row's `override` names) and the abstract
  check in `do_addition()`; none reads `publicationTitle` unless an override names it (the eleven-site enumeration in
  `planning/archive/2026-11-issue-216-statistics-detection-store/enumeration_round3.md` agrees). So a re-run patches
  nothing whether or not an additions row holds the item; Phase 1 checks the held item's DOI against `data/*.csv` once
  it is measured. The held item is corrected the way the library records a one-off field fix: a `patch` row in
  `data/zotero_attachment_verdicts.csv`, applied by `0275 --only <item>`.
- **`0153`'s `upload()` keeps returning a status string**, and on a failure after it created its attachment it reads
  that attachment once: an `md5` equal to the bytes' means the upload landed (a retried 503 reads 412 though the first
  call succeeded, since `api()` retries with `If-None-Match: *`), so it returns `uploaded` and trashes nothing; no
  `md5` means it trashes the attachment. Every step after the attachment is created runs inside one `try`, since a
  dropped S3 connection or timeout raises (`URLError`) today and leaves #286's empty attachment. The trash never
  raises. So `0275` and `0276`, which compare the return to `"uploaded"` and `"exists"`, need no change, and their
  refusals of an empty attachment (`stored()`, `held()`) stop meeting one after a failed upload. The issue's note that
  move 28 waits on this move because `upload()` might return a key no longer applies (Phase 3 drops that wait).
- **`0270`'s `ensure()` trashes empty PDF attachments after its own upload succeeds**, rather than uploading into one:
  that needs no second upload path, and one left by a run before this change, or by a crash, is cleaned at the next
  run.
- **The Python checks are a stdlib script under `data-raw/`** (no pytest in this repo), loading `0270` as a module the
  way `0276` does and patching `m270.z.api` and `m270.z.fetch` (the `0153` module `0270` holds), with
  `urllib.request.urlopen` stubbed to raise on any URL the fake does not expect.
- **`0150` gains `ACTION=check`**, which runs cred's `crd_store_check()` on a local store, so #14's resolve check is a
  documented step, not a one-off.
- **`0280` follows cred's guarded copy, filed as its own issue naming move 22** (it is R, and can call
  `crd_zot_snapshot()`); **`0270` keeps its own `db()`**, since cred is an R package and `0270` is Python. Recorded in
  `research/zotero_database.md`.
- **#290 needs no code of its own**: cred 0.9.0's dry run prints only the pushed store's manifest entry (and the names
  of every store), and a real push prints only the store names (cred 0.17.0's `crd_store_push()`, confirmed by the
  review). The cred floor on `ACTION=push` settles it.
- **The key-map extension is split off** (the review's first blocker): a harvest-named row added to
  `data/zotero_key_map.csv` would relabel that document `zotero-key` in `0154`'s `data/corpus_tags.csv`
  (`0154-corpus-tag.R` sets `origin_kind` from whether the map matched), the map today points key-named files to
  report ids (the other direction), nothing writes its rows, and `peace` is key-named (CLAUDE.md), not harvest-named.
  #306's body allows a piece that is more than its batch's work to go to its own issue naming move 22; Phase 3 files
  it with #14's remaining asks (decision 2 says how #14 closes).
- **cred is upgraded from 0.10.0 to current on m4 and on the store build host before Phase 1**, which uses
  `crd_zot_snapshot()` (0.12.0). The upgrade brings cred 0.11.0's and 0.14.0's audit-row migrations to any report repo
  on those machines (the first `crd_aud_upd()` after it returns `no`, `corrected` and `context` reviews unreviewed);
  this repo calls no `crd_aud_*`. The final report names it.

## Open decisions

1. **Which stores are rebuilt** (batch 32's gate; stored data). The ten cred-built stores are `habitat_modelling`,
   `bull_trout_grayling`, `bull_trout`, `sturgeon`, `westslope_cutthroat`, `coho`, `temperature`, `flow`,
   `fish_passage` and `statistics` (`scripts/README.md`'s build lines). Options:
   (a) **recommended:** all ten with `ACTION=build OVERWRITE=TRUE`, so each carries cred's item record and page
   ranges; longest run (every PDF read and embedded again on the build host);
   (b) all ten with `ACTION=update`: the item record fills for kept documents, but cred 0.13.0 reads no page range
   without reading the document again, so `crd_search()`'s `page` stays `NA` on them;
   (c) only the stores a report reads now, the rest at their next library change.
2. **The harvest documents in `fraser` and `pine`, the key-named `peace`, and how #14 closes** (batch 32's gate;
   scope). (a) **recommended:** none of them in this move. One new issue naming move 22 carries #14's remaining asks:
   the key map covering every store document (harvest-named, key-named and the 11 filename-named) without relabelling
   `0154`'s `origin_kind`, a script that writes the map, whether the unfiled harvest reports go into Zotero first
   (`0153`), and `peace` rebuilt with Stuart & Chislett 1979's OCRed PDF; #14 closes here with those boxes moved, and
   with a closing note that cred keeps the attachment path as a document's identity and records the parent item
   beside it. (b) #14 stays open on those asks, and no new issue. (c) File the harvest reports and rebuild the three
   stores in this move: several hundred uploads and a renaming of every document in `peace`, more than one PR's work.
3. **One pull request or two** (scope). Batch 31 (Python, one patch row) shares only `scripts/README.md` with batch
   32, which waits on a rebuild of up to ten stores, hours on the build host, and a push to the shared bucket. (a)
   **recommended:** batch 31 goes to a pull request of its own from this branch once Phase 1 and its share of Phase 3
   are done, and batch 32 continues on a second branch cut from this one; (b) one pull request for the move, as
   earlier moves did.

## Phase 0: Read the answers, install cred

- [ ] Read the owner's answers to `## Open decisions` (the issue body's last `### Answered at the plan gate`); record
  them under "Decided at the gate" and take them out of `## Open decisions` (the heading goes with the last). Ask what
  is still listed before the phase that needs it.
- [ ] Install current cred (0.17.0 at planning; at least 0.13.0, which needs ragnar >= 0.4.0) on this machine and on
  the store build host; report the versions (m4 had 0.10.0 on 2026-12-03). (Moved ahead of Phase 1 by the review:
  Phase 1's measurement uses `crd_zot_snapshot()`.)

## Phase 1: Batch 31, `0270`'s failed uploads and CrossRef entities (#286, #278)

- [ ] Before building: `bash "$T/skills/_shared/members_check.sh" "$(git remote get-url origin)" 306 306-backlog-move-22-0270-s-uploads-and-entit --batch 31` (`T` from soul's `soul_published_tree`). On a non-zero exit or any line but `FREE`, build nothing of this batch: write the line under `## Open decisions` and stop.
- [ ] Before any edit: `0270 --dry-run --collection coho --parent 9U54XAND` on the unedited code, logged under
  `scripts/logs/rag/` (coho sits under `species`, so `--parent` is required). (Moved first by the review.)
- [ ] Tests first: `data-raw/zotero_upload_check.py` (stdlib only; `python3 data-raw/zotero_upload_check.py` from the
  repo root). It sets a dummy `ZOTERO_API_KEY` before loading `0270` as a module, patches `m270.z.api` and
  `m270.z.fetch` with an in-memory fake of the group library (children listed with `deleted`, as the Web API returns
  them), stubs `urllib.request.urlopen` for the S3 step and to raise on anything else, and checks: (a) a 500 at the
  file-authorization step, (b) an S3 `HTTPError`, (c) a failed registration and (d) an S3 `URLError` (dropped
  connection) each return a non-success status and leave the attachment `upload()` created trashed; (e) a
  registration that returns 412 while the attachment holds the bytes' `md5` returns `uploaded` and trashes nothing;
  (f) an item holding an empty PDF attachment from an earlier failure ends `ensure()` with exactly one live PDF
  attachment holding an `md5`; (g) a trashed child PDF with an `md5` does not count as a PDF present; (h) the dry-run
  path writes nothing and names the attachment it would trash; (i) a trash that fails gives an upper-case
  `TRASH-FAIL` step; (j) `crossref_item()` on a deposited `container-title` of "Computational Statistics &amp; Data
  Analysis" gives "Computational Statistics & Data Analysis". Show each red against the current code, then green.
- [ ] `scripts/0153-reports-to-zotero.py`: a shared `trash(key)` helper (GET the item, PATCH `deleted: 1` with
  `If-Unmodified-Since-Version`; returns a status, never raises). In `upload()`, everything after the attachment is
  created runs in one `try`/`except Exception`; on any failure it reads the attachment: an `md5` equal to the bytes'
  returns `uploaded`; otherwise it trashes it and returns the failure with `; attachment <key> trashed` or
  `; TRASH-FAIL <key>` appended. Docstring says so; the success strings are unchanged.
- [ ] `0153`'s re-run of a report whose only upload failed: check whether the Web API's `numChildren` counts a trashed
  child (read one item with a trashed attachment). If it does not, `existing_report_ids()` reads the report as unfiled
  and `file_report()` would create a second parent item; then make `0153` find the existing parent by its report id
  and attach to it, and say so in the step. Record the measured answer in `findings.md`.
- [ ] `scripts/0270-habitat-collection-build.py`: one GET of the item's children serves `has_pdf()` and the list of
  live (not `deleted`) imported PDF attachments with no `md5`; `has_pdf()` skips trashed children. After `upload()`
  returns `uploaded` or `exists` and the item holds a stored PDF, `ensure()` trashes each empty one (`trashed empty
  <key>`, or `TRASH-FAIL <key>`, which `main()`'s tally counts as a failure); in a dry run, `would trash empty <key>`.
  An item whose PDF is present and which also holds an empty one gets the same cleanup.
- [ ] `crossref_item()`: `publicationTitle` through `plain()`, as the title is.
- [ ] Measure through `crd_zot_snapshot()` every group item whose `publicationTitle`, `title`, `volume`, `issue` or
  `pages` holds an HTML entity (`&[A-Za-z]+;`, `&#[0-9]+;`, `&#x[0-9A-Fa-f]+;`), with its key, citation key and DOI,
  and the group's live imported PDF attachments with no stored file (`itemAttachments.storageHash` null); grep each
  entity item's DOI in `data/*.csv`. Log under `scripts/logs/rag/`. Report the counts; more than a handful of entity
  items goes under `## Open decisions` before any patch.
- [ ] Append one `patch` row per entity item to `data/zotero_attachment_verdicts.csv` (append, never insert), with its
  citation key and a `why` naming #278; `0275 --dry-run --only <item>` for each, then live; log both. Empty
  attachments found are reported in the log, not trashed here, unless the item also holds a stored PDF (then a `keep`
  row, as `0275` records).
- [ ] `0270 --dry-run --collection coho --parent 9U54XAND` again: the only differences from the first log are the new
  step names; no new creates or uploads. Then one live `0270` run on that collection, logged: where no item holds an
  empty attachment it writes nothing, and the log says so (the trash path is then proved on the fake only).
- [ ] `scripts/README.md`: the `0270` and `0153` sections say what a failed upload leaves (nothing) and that a rerun
  clears an empty PDF attachment.

## Phase 2: Batch 32, `0150` on cred's item record and WAL read (#130, #290, #14)

- [ ] Before building: `bash "$T/skills/_shared/members_check.sh" "$(git remote get-url origin)" 306 306-backlog-move-22-0270-s-uploads-and-entit --batch 32` (`T` from soul's `soul_published_tree`). On a non-zero exit or any line but `FREE`, build nothing of this batch: write the line under `## Open decisions` and stop.
- [ ] `scripts/0150-store.R`: one cred floor, 0.13.0, checked before every action, push included, replacing the three
  per-action checks; the message names what 0.13.0 brings (the item record) and what 0.12.0 brought (the WAL read).
  The header's floor notes and its note that cred opens the live file immutable are rewritten to match.
- [ ] `collection_keys()` reads `crd_zot_snapshot(tries = 6)`'s copy (its directory removed on exit), retrying on a
  `cred_zot_snapshot_unstable` error up to 6 times 15 s apart, which keeps `snapshot()`'s tolerance for a sync in
  progress; `0150`'s `snapshot()` and the `-wal` warning before a build are deleted.
- [ ] `ACTION=check STORE=<name>`: `crd_store_check()` on the local store; prints counts by `status` and every row
  that is not `ok`.
- [ ] `data-raw/zotero_copy_check.R`: the guards it runs become cred's `crd_zot_snapshot()`, cred's own read path
  (`.crd_zot_connect()`, which reads the live file immutable when the `-wal` is empty), `0280`'s `snapshot()` and
  `0270`'s `db()`; the check that `0150`'s and `0280`'s copies agree byte for byte goes. For cred: refusals are read
  by condition class (`cred_zot_snapshot_unstable`), not message; the interference hook replaces cred's copy seam
  (`.crd_zot_copy_files`) in a copy of `crd_zot_snapshot` whose environment is a child of cred's namespace, as
  `r_guard()` does for the scripts' guards, copying the two files itself so a write can land between them, and fires
  on the first try (cred copies both files in one call per try); the stress loop gives cred a small `tries`, since
  cred sleeps 0.5 s between tries and has no `wait`. Run it (fixtures, interference, `STRESS_SECS=90`, live) and log
  it. If cred's guard fails a case, file the reprex as an issue in cred, keep `snapshot()` for `collection_keys()`
  until it ships, and say so in the research file.
- [ ] `research/zotero_database.md`: where the guard lives now (cred, `0280`, `0270`), that `0150`'s builds read
  through cred's, the stress figures for cred's guard, that cred has no open-journal or `quick_check` piece (safe
  while Zotero keeps WAL mode), the tries and waits beside `0150`'s old ones, and why `0270` keeps its own. Then
  `research/README.md`'s row for it. File `0280`'s switch to `crd_zot_snapshot()` as its own issue naming move 22.
- [ ] Commit and push the branch, and run every rebuild from a checkout of this branch on the store build host (the
  manifest entry records the branch and head sha read from the store file's directory); Phase 1's live Zotero writes
  must have synced there first, or `ACTION=check` reads those items `changed`.
- [ ] Rebuild the stores decision 1 chose, each: pull it first (`ACTION=query VERIFY=TRUE`, so the rebuild prints what
  it dropped); `ACTION=build OVERWRITE=TRUE` (or `update`) with its whole build list from `scripts/README.md`; stop
  before the push if the rebuild dropped any document, and report it; `ACTION=check` (pass on no `missing`,
  `trashed`, `attachment_gone` or `not_recorded` row, with any `changed` row explained); one `ACTION=query`;
  `ACTION=push` dry run, then `CONFIRM=TRUE`, reading each push's result before any verified connect. Logs under
  `scripts/logs/rag/` with the date.
- [ ] The #290 check on the committed push logs: each dry-run log holds exactly one `"repo":` line, reading
  `NewGraphEnvironment/knowledge`; the `CONFIRM` log holds no manifest entry.

## Phase 3: Docs, issues and close-out

- [ ] `CLAUDE.md`: "Ragnar stores live in S3" (the sentence that keying on the parent item is #14's, which now reads
  that cred records the parent item beside the path); "Read `zotero.sqlite` from a guarded copy" (the guard's
  locations, the caveat that cred reads immutable, the instruction to quit Zotero and build only on a 0-byte `-wal`
  after a Web API write, which becomes "wait for Zotero to sync", and the push sentence about the whole merged
  manifest); "Zotero access is local" (the build's cred reads and `0150`'s `-wal` warning); the cred floors paragraph
  becomes one floor (0.13.0) for every action and names `ACTION=check`.
- [ ] `scripts/README.md`: the run table's `update` row (`>= 0.8.1`), the `0150` bullets (floor, `check`, the
  rebuild), and `0270`'s caveat about cred's reads.
- [ ] `NEWS.md`: a development heading above 0.6.1 (`# knowledge (development version)`), with one bullet.
- [ ] `planning/backlog.md`: drop move 28's wait on move 22 where it rests on `upload()`'s return (Decided at the
  gate); leave its other waits.
- [ ] Issue bodies: tick the boxes this branch did in #286, #278, #130, #290 and #14; file the pieces the plan split
  off (`0280`'s switch; #14's remaining asks, per decision 2), each naming move 22.
- [ ] `/code-check branch` (three-round floor).
- [ ] `/planning-archive`, then `/gh-pr-push` with `Closes #306`, `Closes #286`, `Closes #278`, `Closes #130`,
  `Closes #290`, and `Closes #14` only where decision 2 moved its open asks to the filed issue (per decision 3, the
  batch 31 pull request names only #286 and #278).

## Owed at the end (reported, done after merge)

- [ ] Mark move 22 done in `planning/backlog.md` with the PR link once merged (the move's row and its state cell).

## Validation

- [ ] Tests pass
- [ ] `/code-check` clean (each commit, or once over the branch with `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

How each change is proved: `data-raw/zotero_upload_check.py` red then green on (a)-(j); `0275`'s live log shows the
patch and a re-run reads `done`; `0270`'s dry runs before and after differ only in step names, and its live run's log
says what it wrote; `data-raw/zotero_copy_check.R` passes with cred's guard under fixtures, interference and stress;
every rebuilt store's `ACTION=check` passes as Phase 2 defines; every dry-run push log holds one `"repo":` line;
`devtools::test()` and `lintr` unchanged on the R package (no `R/` change expected).
