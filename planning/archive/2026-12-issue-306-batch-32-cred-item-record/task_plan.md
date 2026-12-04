# Task: Backlog move 22, batch 32: `0150` on cred's item record and WAL read (#306)

**If we do it:** `0270` leaves one attachment per PDF after a failed upload and files journal names as printed; `0150`
builds on cred's WAL-aware read, its stores carry cred's item record, and a push log commits as printed. **If we never
do:** failed uploads leave empty attachments, `&amp;` reaches every bibliography, builds can miss what Zotero has not
checkpointed, a store cannot say which item a document came from, and a push on an older cred still prints every
repository's entry.

Batches 31 (#286, #278) and 32 (#130, #290, #14) of `planning/backlog.md`. Waits on moves 20 and 24: both done.

Batch 31 (#286, #278) is done and in its own pull request, #335, from branch
`306-backlog-move-22-0270-s-uploads-and-entit` (decision 3); its record is
`planning/archive/2026-12-issue-306-batch-31-uploads-entities/`. This branch is cut from it and carries batch 32
(#130, #290, #14) and the rest of Phase 3. Phase 0 (cred 0.17.0 on m4 and m1) and Phase 1 are done there.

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
- **Answered at the plan gate (issue body, 2026-12-03), decision 1, which stores are rebuilt: (a)**, all ten
  cred-built stores (`habitat_modelling`, `bull_trout_grayling`, `bull_trout`, `sturgeon`, `westslope_cutthroat`,
  `coho`, `temperature`, `flow`, `fish_passage`, `statistics`) with `ACTION=build OVERWRITE=TRUE`, so each carries
  cred's item record and page ranges.
- **Decision 2, the harvest documents in `fraser` and `pine`, the key-named `peace`, and how #14 closes: (a)**, none
  of them in this move; one new issue naming move 22 carries #14's remaining asks (the key map over every store
  document without relabelling `0154`'s `origin_kind`, a script that writes it, whether the unfiled harvest reports go
  into Zotero first, `peace` rebuilt from the OCRed Stuart & Chislett 1979), and #14 closes here with a note that cred
  keeps the attachment path as a document's identity and records the parent item beside it.
- **Decision 3, one pull request or two: (a)**, batch 31 goes to a pull request of its own from this branch once
  Phase 1 and its share of Phase 3 are done; batch 32 continues on a second branch cut from this one.

## Phase 2: Batch 32, `0150` on cred's item record and WAL read (#130, #290, #14)

- [x] Before building: `bash "$T/skills/_shared/members_check.sh" "$(git remote get-url origin)" 306 306-backlog-move-22-0270-s-uploads-and-entit --batch 32` (`T` from soul's `soul_published_tree`). On a non-zero exit or any line but `FREE`, build nothing of this batch: write the line under `## Open decisions` and stop.
- [x] `scripts/0150-store.R`: one cred floor, 0.13.0, checked before every action, push included, replacing the three
  per-action checks; the message names what 0.13.0 brings (the item record) and what 0.12.0 brought (the WAL read).
  The header's floor notes and its note that cred opens the live file immutable are rewritten to match.
- [x] `collection_keys()` reads `crd_zot_snapshot(tries = 6)`'s copy (its directory removed on exit), retrying on a
  `cred_zot_snapshot_unstable` error, called up to 6 times 15 s apart, which keeps `snapshot()`'s tolerance for a sync in
  progress; `0150`'s `snapshot()` and the `-wal` warning before a build are deleted.
- [x] `ACTION=check STORE=<name>`: `crd_store_check()` on the local store; prints counts by `status` and every row
  that is not `ok`.
- [x] `data-raw/zotero_copy_check.R`: the guards it runs become cred's `crd_zot_snapshot()`, cred's own read path
  (`.crd_zot_connect()`, which reads the live file immutable when the `-wal` is empty), `0280`'s `snapshot()` and
  `0270`'s `db()`; the check that `0150`'s and `0280`'s copies agree byte for byte goes. For cred: refusals are read
  by condition class (`cred_zot_snapshot_unstable`), not message; the interference hook replaces cred's copy seam
  (`.crd_zot_copy_files`) in a copy of `crd_zot_snapshot` whose environment is a child of cred's namespace, as
  `r_guard()` does for the scripts' guards, copying the two files itself so a write can land between them, and fires
  on the first try (cred copies both files in one call per try); the stress loop gives cred a small `tries`, since
  cred sleeps 0.5 s between tries and has no `wait`. Run it (fixtures, interference, `STRESS_SECS=90`, live) and log
  it. If cred's guard fails a case, file the reprex as an issue in cred, keep `snapshot()` for `collection_keys()`
  until it ships, and say so in the research file.
- [x] `research/zotero_database.md`: where the guard lives now (cred, `0280`, `0270`), that `0150`'s builds read
  through cred's, the stress figures for cred's guard, that cred has no open-journal or `quick_check` piece (safe
  while Zotero keeps WAL mode), the tries and waits beside `0150`'s old ones, and why `0270` keeps its own. Then
  `research/README.md`'s row for it. File `0280`'s switch to `crd_zot_snapshot()` as its own issue naming move 22.
- [x] Commit and push the branch, and run every rebuild from a checkout of this branch on the store build host (the
  manifest entry records the branch and head sha read from the store file's directory); Phase 1's live Zotero writes
  must have synced there first, or `ACTION=check` reads those items `changed`.
- [x] Rebuild the stores decision 1 chose, each: pull it first (`ACTION=query VERIFY=TRUE`, so the rebuild prints what
  it dropped); `ACTION=build OVERWRITE=TRUE` (or `update`) with its whole build list from `scripts/README.md`; stop
  before the push if the rebuild dropped any document, and report it; `ACTION=check` (pass on every row `ok`, with
  any `changed` row explained; amended in review round 1, which found the earlier wording passed `no_library`); one `ACTION=query`;
  `ACTION=push` dry run, then `CONFIRM=TRUE`, reading each push's result before any verified connect. Logs under
  `scripts/logs/rag/` with the date.
- [x] The #290 check on the committed push logs: each dry-run log holds exactly one `"repo":` line, reading
  `NewGraphEnvironment/knowledge`; the `CONFIRM` log holds no manifest entry. (Measured: `0150`'s `CONFIRM` run prints
  its dry run first, so each `CONFIRM` log holds that one entry, its own store's, and then cred's "Manifest updated --
  now holds" line of names: every push log, dry or real, holds exactly one `"repo":` line.)

## Phase 3: Docs, issues and close-out

- [x] `CLAUDE.md`: "Ragnar stores live in S3" (the sentence that keying on the parent item is #14's, which now reads
  that cred records the parent item beside the path); "Read `zotero.sqlite` from a guarded copy" (the guard's
  locations, the caveat that cred reads immutable, the instruction to quit Zotero and build only on a 0-byte `-wal`
  after a Web API write, which becomes "wait for Zotero to sync", and the push sentence about the whole merged
  manifest); "Zotero access is local" (the build's cred reads and `0150`'s `-wal` warning); the cred floors paragraph
  becomes one floor (0.13.0) for every action and names `ACTION=check`.
- [x] `scripts/README.md`: the run table's `update` row (`>= 0.8.1`), the `0150` bullets (floor, `check`, the
  rebuild), and `0270`'s caveat about cred's reads.
- [x] `NEWS.md`: the development heading batch 31 added gains batch 32's bullet.
- [x] `planning/backlog.md`: drop move 28's wait on move 22 where it rests on `upload()`'s return (Decided at the
  gate); leave its other waits. (Done with batch 31.)
- [x] Issue bodies: tick the boxes this branch did in #130, #290 and #14 (#286 and #278 were done with batch 31);
  file the pieces the plan split off (`0280`'s switch; #14's remaining asks, per decision 2), each naming move 22.
- [x] `/code-check branch` (three-round floor).
- [ ] `/planning-archive`, then `/gh-pr-push` with `Closes #306`, `Closes #130`, `Closes #290`, and `Closes #14`
  where decision 2 moved its open asks to the filed issue (#286 and #278 close with #335).

## Owed at the end (reported, done after merge)

- [ ] Mark move 22 done in `planning/backlog.md` with the PR link once merged (the move's row and its state cell).

## Validation

- [x] Tests pass
- [x] `/code-check` clean (each commit, or once over the branch with `/code-check branch`)
- [x] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

How each change is proved: `data-raw/zotero_upload_check.py` red then green on (a)-(j); `0275`'s live log shows the
patch and a re-run reads `done`; `0270`'s dry runs before and after differ only in step names, and its live run's log
says what it wrote; `data-raw/zotero_copy_check.R` passes with cred's guard under fixtures, interference and stress;
every rebuilt store's `ACTION=check` passes as Phase 2 defines; every dry-run push log holds one `"repo":` line;
`devtools::test()` and `lintr` unchanged on the R package (no `R/` change expected).
