# Findings — Backlog move 22: `0270`'s uploads and entities, `0150` on cred's item record and WAL read (#306)

## Issue context

(The body as filed, with one reference to another repository's issue put in words.)

**If we do it:** `0270` leaves one attachment per PDF after a failed upload and files journal names as printed; `0150` builds on cred's WAL-aware read, its stores carry cred's item record, and a push log commits as printed. **If we never do:** failed uploads leave empty attachments, `&amp;` reaches every bibliography, builds can miss what Zotero has not checkpointed, a store cannot say which item a document came from, and a push on an older cred still prints every repository's entry.

Backlog move 22 in `planning/backlog.md` (batches 31 and 32). Run `/planning-init <this issue>`.

When the plan finds that a batch, or one of its members, is more than one PR's work, it carries the first piece and files each other piece as its own issue naming move 22, for the next `/backlog-sweep` to place in another move.

## 31. `0270`'s failed uploads and CrossRef entities

**Why here:** both edit `0270`'s item and attachment writes; one dry run and one live run test both.

**Touches:** `scripts/0270-habitat-collection-build.py`, `scripts/0153-reports-to-zotero.py`, `scripts/0275-zotero-attachments-tidy.py`, `scripts/0276-zotero-libraries-merge.py`, `scripts/README.md`. If `0153`'s `upload()` comes to return the attachment key it creates, its callers `0275` and `0276` change with it (both compare its return to `"uploaded"` and `"exists"`), so move 28, which edits `0276`, waits on this move.

**Gate:** whether a re-run patches the one held `&amp;` item or a one-off patch does, after reading which of `0270`'s comparison sites would see it as changed.

| issue | title |
|---|---|
| #286 | 0270: a failed PDF upload leaves an empty attachment, and the retry adds a second one |
| #278 | 0270: a journal name from CrossRef keeps its HTML entities (`&amp;`) |

## 32. `0150` on cred's item record and WAL read

**Why here:** one cred floor (0.13.0) on every action, the push's included (this settles #290: cred 0.9.0 already prints only the pushed store's manifest entry, and `0150` checks cred 0.5.0 before a build or update and no version before a push), one change to `0150`'s build (cred's WAL-aware read and guarded copy, shipped in cred 0.12.0, in place of `0150`'s copy of `snapshot()`, and `data-raw/zotero_copy_check.R` with it), one rebuild of each cred-built store so cred's item record fills (cred 0.13.0), `crd_store_check()` run, and `data/zotero_key_map.csv` extended (#14's own work: a document is still identified by its attachment path). Whether `0280` and `0270` follow cred's guarded copy is decided here and filed as its own piece, so `0280` stays out of this move.

**Touches:** `scripts/0150-store.R`, `data-raw/zotero_copy_check.R`, `data/zotero_key_map.csv`, `scripts/README.md`, `CLAUDE.md`, `research/zotero_database.md` (it names `0150`'s copy of the guard; move 24 edits it too, so this move waits on move 24)

**Gate:** which stores are rebuilt, and whether the harvest documents in `fraser`, `peace` and `pine` go into Zotero first.

| issue | title |
|---|---|
| #130 | 0150 build: switch to cred's WAL-aware Zotero read when cred's WAL-read issue ships |
| #290 | 0150 push: print only the pushed store's manifest entry, so a committed log names no other repo |
| #14 | Key the ragnar corpus on stable Zotero identity: parent item key, library, version |

## Read while planning (2026-12-03)

- **cred is ahead of every member's blocker.** Installed on m4: cred 0.10.0; released: 0.17.0 (2026-12-02). cred's
  WAL read shipped in 0.12.0 (`crd_zot_snapshot()` exported; every cred Zotero read takes a consistent copy of the
  database and its `-wal`, folded into one file, when the `-wal` holds commits); the item record and
  `crd_store_check()` in 0.13.0 (`crd_search()` gains `item_key`, `library`, `page`, `page_end`; a store built before
  it reads `not_recorded` until rebuilt; `crd_store_update()` records items of kept documents but reads no page).
  Both upstream issues are closed.
- **cred's push output** (0.17.0's `crd_store_push()`): a dry run prints only the pushed store's entry (since 0.9.0)
  and the names of all stores; a real push prints "Manifest updated -- now holds: <names>", no entries. So #290 is
  settled by a floor on `ACTION=push`; `0150` checks no cred version before a push today.
- **cred's guard against `0150`'s:** cred copies the pair, compares size and mtime before and after (to the
  microsecond), unlinks the try's copies after an unstable try, and folds the `-wal` into the copy
  (`wal_checkpoint(TRUNCATE)`, `journal_mode = DELETE`). It has no `quick_check` and no open-rollback-journal check;
  `research/zotero_database.md` measured the stability check and the clearing of an earlier try's `-wal` as the
  pieces that matter, both of which cred has. `data-raw/zotero_copy_check.R` decides it.
- **`0270`'s comparison sites and `publicationTitle`:** `group_copy()` compares title, first creator, year and DOI;
  `apply_override()` only overridden fields; `do_addition()` the abstract. None reads `publicationTitle` without an
  override, and "Trends in Ecology" is in no `data/*.csv`, so no re-run reaches the held `&amp;` item.
- **`upload()`'s callers:** `0270` `ensure()`, `0153` `attach()`, `0275` `upload()` wrapper (raises on failure),
  `0276` `carry()` (raises on failure). `0275`'s `stored()` and `0276`'s `held()` both refuse an item holding an
  attachment with no `md5` ("an upload that stopped: trash it and re-run"), which a trash on failure prevents.
- **`data/zotero_key_map.csv`:** 49 data rows, read by `0154` and `0156` (and named in `0150`'s header). `0153`
  writes an EcoCat report's `reportId` into the item's url, extra or title (`existing_report_ids()`), which is the join
  for harvest-named documents.
- **The ten cred-built stores** (`scripts/README.md` build lines): `habitat_modelling`, `bull_trout_grayling`,
  `bull_trout`, `sturgeon`, `westslope_cutthroat`, `coho`, `temperature`, `flow`, `fish_passage`, `statistics`.
  `fraser`, `peace` and `pine` are harvest stores, which `0150 ACTION=update` refuses.
- Stale first-party installs on m4 (2026-12-03): cred 0.10.0 (0.17.0 released), among others the work does not use.

## Measured at the resume (2026-12-03, m4)

- **cred 0.17.0 installed on m4 (from 0.10.0) and on m1, the store build host (from 0.8.1)**; ragnar 0.4.0 on both.
- **`0270 --dry-run --collection coho --parent 9U54XAND` before any edit**
  (`scripts/logs/rag/20261203_0270_coho_dryrun_before.log`) is line for line the 2026-11-27 `dryrun2` log: 40 members,
  21 additions, `exists 21 | member 61 | no-pdf 6 | pdf 55`.
- **The Web API's `numChildren` counts trashed children; `/items/<key>/children` omits them unless
  `includeTrashed=1`.** Two group items holding a trashed attachment: 64M3RJ5P reads `numChildren` 2 with one live
  child (two with `includeTrashed=1`, one `deleted`), TPHPJQN7 reads 3 with one live child (three, two `deleted`). So:
  - `0153`'s `existing_report_ids()` reads a report whose only attachment was trashed as filed with attachments, and
    skips it: no second parent item is made (the plan's conditional fix does not apply), but the report stays
    without a file, as it does today with an empty attachment (also counted). The docstring's "items with zero
    attachments are re-filed" holds only for an item that never had a child. A pre-existing gap: filed as its own
    issue naming move 22 (Phase 3), not fixed in this batch.
  - The plan's test (g) assumed the API lists trashed children with `deleted`; it does not by default. `0270`'s PDF
    read still skips a `deleted` child (cheap, and right if a caller ever asks with `includeTrashed`), and the fake
    models the API as measured, so (g) is a check that a trashed attachment does not count, green on the current code
    too (the API's own default does the work), not a red-then-green case.

- **Entity items and empty attachments** (`scripts/logs/rag/20261203_zotero_entity_measure.txt`, through
  `crd_zot_snapshot()`): one group item holds an HTML entity in `publicationTitle`, `title`, `volume`, `issue` or
  `pages`: PCNQD8KE (`william_dugo2023traditionalecological`), "Trends in Ecology &amp; Evolution", with no DOI, and
  its key in no `data/*.csv`, so no `0270` run reaches it. No live imported PDF attachment in the group lacks a stored
  file. Patched by `0275 --only PCNQD8KE` (row appended to `data/zotero_attachment_verdicts.csv`; dry run, live, and a
  re-run reading `done`, logs `20261203_0275_entity_*`).
- **`0270` on coho after the edits**: the dry run and the live run are line for line the "before" dry run, so the live
  run wrote nothing; the trash path is proved on the fake only.

## Errors Encountered

| Error | Resolution |
|-------|------------|
