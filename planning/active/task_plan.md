# Task: Backlog move 34: Zotero tooling after move 22, every store document joined to its Zotero item (#358)

**If we do it:** `0280` reads Zotero through cred's guarded copy, as `0150` does, a report whose upload failed is filed
again onto the item already filed, and every document in every ragnar store joins its Zotero item, the harvest stores'
included. **If we never do:** the repo keeps two copies of the Zotero guard, a failed upload stays filed with no file,
the harvest-named documents in `fraser` and `pine` join only through a 49-row hand map, and 11 documents named by
filename join nothing.

Two batches, one phase each, one PR (the move's body): batch 48 (#337, #334) and batch 49 (#338). Move 23 (#307), which
the move waited on, merged in PR #363 on 2026-12-06. The Plan review ran before this baseline
(`planning/active/review-plan.md`); each phase says what it changed.

## Decided at the gate

No plan gate in this pane: dispatched by the coordinator, so the coordinator's plan gate decides this plan, and the
owner answers what is under `## Open decisions`. Decided while planning (mechanism, one line of why each):

- **`0280`'s cred floor is 0.13.0**, the floor `0150` checks (the backlog's batch 48 text: one floor across the repo's
  cred readers), not the 0.12.0 #337 asked for, which is only what `crd_zot_snapshot()` needs.
- **`0280`'s retry is `0150`'s**: `crd_zot_snapshot(tries = 6)` called up to 6 times, 15 s apart, while it raises
  `cred_zot_snapshot_unstable`. The snapshot's directory is unlinked explicitly after `dbDisconnect()`: `on.exit()` does
  nothing at a script's top level. One retry rule for both readers.
- **Behaviour is held by comparing `0280`'s logs before and after**, on one Zotero state: a run from a worktree of
  `origin/main` and one from the branch, each with `LOG=` in the scratchpad, the three logs diffed, and the live
  `zotero.sqlite` and `-wal` mtimes recorded around each run (rerun the baseline if they moved; other sessions write
  the library).
- **The worktree gets a real `data/rag/`**, with the main checkout's `ocr/` (3.4 MB) copied in, never a symlink: a
  symlink is not matched by `.gitignore`'s `data/rag/` (review finding 5, `git check-ignore` exits 1, probed
  2026-12-06), and `0280` writes OCR sidecars and a verified store connect replaces files, which through a symlink would
  land in the main checkout. The baseline worktree gets its own copy, by absolute path. Stores are read in place from
  the main checkout, read-only (`duckdb` `read_only = TRUE`, `0153 --from-store <absolute path>`).
- **A report id is read in either form `0153` and the library use**: `reportId[=:]?\s*(\d+)` over `extra` and `url`, on
  parent items only (no `parentItem`). The `EcoCat reportId:` form alone missed 172 items written
  `EcoCat reportId NNNN; extent X` (review finding 1); counted both ways all 255 of `fraser`'s harvest reports are filed
  (probed 2026-12-06).
- **A filed report means a parent item holding at least one live attachment with a stored file (`md5`)** (#334's plan).
  A report with some of its documents attached still reads as filed: telling partial from whole needs each report's
  EcoCat page, a read per report this fix does not add. The docstring says so instead of promising it.
- **`0153` sorts each target report into one of three sets**: new (no parent), re-file onto `<key>` (one parent with no
  stored file), ambiguous (two or more parents: printed with their keys, skipped, never guessed). The dry run prints
  each set and each re-file's parent key.
- **A re-file reads `/items/<parent>/children` just before attaching** and attaches only chosen documents whose name
  (`0153`'s own `unquote(...)[:120]`) no live attachment holding a file carries, so a file that landed since the listing
  is never duplicated; a live empty attachment of the same name is trashed with `trash(key, empty_only=True)` once the
  new file lands.
- **The collection listing is probed, read-only, before it is relied on**: `/collections/<key>/items` on a collection
  holding one of the items measured on 2026-12-03 whose `numChildren` (2, 3) exceeds its live children (1 each), found
  by listing; record whether child attachments are listed and trashed ones omitted. If children are not listed, the
  fallback is `/items/<parent>/children` per parent with no stored file in `/items/top`'s `meta` (still no read for a
  parent already holding files). `/items?itemKey=` is no fallback: it returns the named items, not their children.
- **The map is mechanism, decided here** (review finding 24: only `0154` and `0156` read it): `data/zotero_key_map.csv`
  is rewritten in place by `data-raw/store_key_map.R`, one row per store document, columns
  `store, file, origin_kind, item_key, citation_key, report_id, join`; `file` and `report_id` keep their names, so the
  readers' joins do not move; `join` says how the row was joined (`report_id`, `attachment_key`, `listed`, `ambiguous`,
  `none`). The hand columns `title` and `note` go; the hand map's 20 rows that name no store document (the twins
  `0156` removed) are named in `findings.md` and drop out.
- **A report id on two parents gets a deterministic rule in the map**: prefer the one parent in the extent's
  `COLLECTIONS` collection holding a stored file; with none or several, an `ambiguous` row listing the keys. The
  script never refuses on it. The duplicates themselves (29 report ids on more than one live parent, 20 of them
  `fraser`'s, probed 2026-12-06) are filed as their own issue (Phase 2).
- **Filename-named documents join through a list in `data-raw/store_key_map.R`** (file name to citation key), each
  checked against the group library (one live item with a PDF, its title printed), and an entry added only once the
  document's text is read: `0.pdf` (`harvest_ufra/0.pdf`) has no identity yet, and `guppy_2006_peace_crossing_inventory.pdf`
  fits two group items. A document not yet identified is a `none` row.
- **`data-raw/store_key_map.R` refuses to run with its own code uncommitted**, not its output (as `data-raw/vignette_method.R`'s
  lines 81-83 do), so a rerun before a commit still works.
- **No `NEWS.md` bullet in the PR**: `/gh-pr-merge` writes NEWS from the PR's summary (PR #363 did not touch it). Backlog
  ticks land as "Tick move" commits on `main` after the merge (`366c9b8d`), so the branch does not tick move 34.

## Open decisions

The owner's, for the coordinator's plan gate to put to them. Batch 48 needs neither; batch 49's core (the map, the
readers) needs neither.

1. **What happens to `fraser`'s 17 key-named documents that the map joins to a report `fraser` also holds as a harvest
   document?** The key join gives 19 of the 26 key-named hand-map files marked "no reportId" (probed 2026-12-06; the review counted 20) the report id their parent item carries (for
   example `5B4FTHGM`, parent `HMR5NEN5`, `EcoCat reportId 10110; extent MCGR`); 17 of those report ids are harvest
   documents in `fraser` too (`WILL__10110`, `MCGR__10632`, `BOWR__11418`, ...). `0156` as written would drop the 17
   key-named copies, but an EcoCat report is 3 to 19 documents and the harvest took only the first PDF, so a key-named
   copy may be another document's text. (a) **Recommended:** in this PR, compare each of the 17 with its harvest twin's
   text and list which are the same document; `0156` drops only a document the map marks the same (a column the script
   writes from that comparison), and the dedup run, with the store's push, is its own issue naming move 34. (b) `0156`
   drops all 17 now, by its rule as written, and `fraser` is pushed in this PR. (c) Keep all 17: `0156` dedups only by
   report ids read from a harvest name.
2. **Are the three stores rebuilt so they carry cred's record?** Every `fraser` harvest report is already filed (254
   of 255 with a file); all 5 `pine` documents are group items with PDFs; `peace` still holds Stuart & Chislett 1979's
   textless scan, and a rebuild renames all 117 documents, and its 4 `MACK__*.pdf` are NGE's own reports, which reach
   Zotero from the report repos, not from EcoCat (CLAUDE.md). (a) **Recommended:** not in this PR; one issue per store
   rebuild, each naming move 34, filed now (`fraser` after the duplicate parents are merged; `pine` from its 5 keys;
   `peace` with the OCRed PDF and the `MACK` reports' items), the map script rerun after each. (b) Rebuild in this PR
   and push. (c) No rebuilds: the map is the join for these three stores.

## Phase 1: Batch 48: Zotero tooling after move 22 (#337, #334)

The review changed: the real `data/rag/` (not a symlink), both report-id forms, the three sets and the re-file's
re-read, the probe's target, the fake's routes, the red check against `main`'s whole `0153`, and the docs the batch
missed (`scripts/README.md`'s `0153` section, `research/README.md`, the copy check's stale comments).

- [ ] Before building: `bash "$T/skills/_shared/members_check.sh" <origin> 358 358-backlog-move-34-zotero-tooling-after-mov --batch 48`
  (T from `soul_published_tree`). On a non-zero exit, or any line but `FREE`, build nothing of this batch: write the
  line under `## Open decisions` and stop.
- [ ] `mkdir -p data/rag` and copy the main checkout's `data/rag/ocr/` into it; `git check-ignore -v data/rag/ocr`
  matches `.gitignore`'s `data/rag/`.
- [ ] Baseline: `git worktree add --detach <scratchpad>/main origin/main`, its own `data/rag/ocr` copied in; record
  `~/Zotero/zotero.sqlite` and `-wal` mtimes; run `0280` there with `LOG=<scratchpad>/main.csv`; record its summary
  line and exit status.
- [ ] #337: `scripts/0280-literature-verify.R` checks `packageVersion("cred") >= "0.13.0"` (`0150`'s message shape),
  reads through `cred::crd_zot_snapshot()` with `0150`'s retry, opens the folded copy `SQLITE_RO`, and after
  `dbDisconnect()` unlinks the snapshot's directory; drops `snapshot()` and its comment block (keeping the WAL reason in
  one line pointing to `research/zotero_database.md`); header `INPUT` and `NEEDS` name cred 0.13.0.
- [ ] Rerun `0280` on the branch with `LOG=<scratchpad>/branch.csv`; mtimes unchanged across both runs (else rerun the
  baseline); diff the three logs (`.csv`, `_ip_registry`, `_research`): no difference. Record both summaries in
  `findings.md`; `git worktree remove` the baseline.
- [ ] `data-raw/zotero_copy_check.R`: drop `r_guard()` and `fn_from()` (only `r_guard()` uses it; `interfere()` stays,
  cred's guard uses it) and the `0280 snapshot()` entry; fix the stale text: header lines 29-31 and 41-42 (the
  scripts' 500 tries become `0270`'s), line 128 ("taken from its script by parse()"), line 230 ("as r_guard() counts
  file.copy() calls"). Run it: `PASS`, log to `scripts/logs/rag/<yyyymmdd>_zotero_copy_check.txt`.
- [ ] `research/zotero_database.md`: "Where the guard lives" says `0280` reads through `crd_zot_snapshot()` (#337);
  "What a guarded copy needs" says its measurements were taken on the three scripts' guards as they stood on
  2026-10-31 (`0270`'s `db()`, `0280`'s `snapshot()`, `0150`'s copy), of which only `0270`'s remains; header
  `**Verified:**`, `**Issues:**` and the producing log updated. `research/README.md` line 12 likewise.
- [ ] CLAUDE.md, "Read `zotero.sqlite` from a guarded copy" (a line edit): `0280` reads through cred's snapshot with
  `0150` (#337); `0270`'s `db()` alone keeps its own guard; lines 302-303's "measured by removing it from the scripts'
  guards" gets the 2026-10-31 qualifier. Grep CLAUDE.md and `scripts/README.md` for `snapshot()` and fix each copy.
- [ ] #334 probe (read-only, through `0153`'s `api()`): find a collection holding an item whose `meta.numChildren`
  exceeds its `/children` count; `GET /collections/<key>/items` on it; record in `findings.md` whether child
  attachments are listed (with `parentItem`, `md5`) and trashed children omitted; choose the listing per the decision
  above.
- [ ] #334: `existing_report_ids()` (renamed for what it now returns) reads report ids in both forms from parent items
  only, and returns per report id the parent keys and whether each holds a live attachment with an `md5`. The main loop
  builds the three sets; the dry run prints them with parent keys. `file_report()` takes an optional parent: given one,
  it creates no item, re-reads the parent's children, attaches only the chosen documents not already held, and trashes
  a same-named live empty attachment once the new file lands. The header's `IDEMPOTENT` paragraph and the docstrings
  say what "filed" means, partial reports included.
- [ ] #334: `data-raw/zotero_upload_check.py`: the fake gains a collection route honouring `start`/`limit` (paged,
  trashed children omitted), and `z.report_page` and EcoCat document fetches are stubbed. Cases: a parent whose only
  child is trashed is re-filed onto itself, no new parent; one holding a live attachment with a file is skipped; one
  holding only a live empty attachment is re-filed and the empty one trashed once the file lands; a report id on two
  parents writes nothing and is printed; a report id written `EcoCat reportId NNNN; extent X` reads as filed; a child
  carrying "reportId" text is not read as a parent; a re-file onto a parent that gained one chosen file since the
  listing attaches only the others; a listing over 100 items reads every page. The docstring's case list updated.
  Every case passes, old and new; the new cases fail against `main`'s whole `0153` (a scratch copy), logged as
  `scripts/logs/rag/<yyyymmdd>_zotero_upload_check{,_red}.txt`.
- [ ] `scripts/README.md`'s `0153` section (lines 257-265: the `numChildren` bug, "reports already in the collection
  are skipped") says what a re-run now does.
- [ ] #334, live: `0153 --dry-run --from-store <main checkout>/data/rag/fraser.duckdb` (reads only). Expected from
  the local database (2026-12-06): no new report; FRAN 59949 to be re-filed onto `B69BRMZQ`; `fraser`'s 20 report ids
  on two or more parents printed as ambiguous; record any difference before going on. (`main` already re-files
  `B69BRMZQ`, which has no child at all, so only the landing tests new behaviour; the trashed-child case is the fake's.)
  Read report 59949's EcoCat page (documents, sizes) first; then file it (`--reports FRAN:59949`) and confirm in the
  Web API that its documents landed on `B69BRMZQ` and no second parent exists. Log under `scripts/logs/rag/`.
- [ ] `/code-check` on the batch's diff.

## Phase 2: Batch 49: Every store document joined to its Zotero item (#338)

The review changed: the map's join reads both report-id forms and has a rule for duplicate parents; the corpus-tags
and dedup checks expect the rows the key join moves instead of "nothing changes"; `0.pdf` and one `pine` file need
reading before they are listed; the hand map's 20 storeless rows are named; the batch carries the map and its readers,
and files the rest (#358's rule for a batch that is more than one PR).

- [ ] Before building: `bash "$T/skills/_shared/members_check.sh" <origin> 358 358-backlog-move-34-zotero-tooling-after-mov --batch 49`.
  On a non-zero exit, or any line but `FREE`, build nothing of this batch: write the line under `## Open decisions` and
  stop.
- [ ] Read the owner's answers in the issue body's last `### Answered at the plan gate` subsection; record them under
  "Decided at the gate" and remove them from `## Open decisions` (the last one out takes the heading). Ask what is left
  before the box that needs it.
- [ ] Measure every document of `fraser`, `pine` and `peace` by naming kind, from the main checkout's copies opened
  `read_only` (check each md5 against the bucket's `log.json` entry first), into `findings.md`. Read 2026-12-05:
  `fraser` 283 (255 harvest-named, 27 key-named, `0.pdf`), `pine` 5 (all filename-named; the issue's "fraser and pine
  hold harvest documents" is false for `pine`), `peace` 117 (113 key-named, 4 `MACK__*.pdf`). #14 (2026-09-12) counted
  the same 405 documents as 139 key-named, 255 harvest-named and 11 by filename; today's split is 140 / 259 / 6, most
  likely #14's filename count taking `peace`'s 4 `MACK` files and one key-named file. Write prose counts from today's.
- [ ] Read `0.pdf`'s text and `guppy_2006_peace_crossing_inventory.pdf`'s, and find each one's group item (or none).
- [ ] `data-raw/store_key_map.R` (new): reads each store's origins and the group library through
  `cred::crd_zot_snapshot()` (the retry above) and writes `data/zotero_key_map.csv` in the shape decided above: a
  harvest-named document joins by its report id (both forms, parent items only, the duplicate rule above), a key-named
  one by its attachment key to the parent item and that item's report id (both forms), a filename-named one through
  the script's checked list; a document that joins nothing is a `none` row, listed on stdout. Refuses with its own code
  uncommitted.
- [ ] Name, in `findings.md`, each of the 49 hand rows against the script's output: reproduced, changed (the 19 key
  rows that gain a report id, each with its parent), or dropped (the 20 rows naming no store document, the twins `0156`
  removed).
- [ ] Per the answer to decision 1: compare the 17 key-named documents with their harvest twins (by `0156`'s
  report id) and record which are the same document; and per that answer, the map gains the column `0156` reads, or
  `0156` reads only harvest-name report ids.
- [ ] `scripts/0154-corpus-tag.R`: `origin_kind` from the file name's pattern (`harvest`, `zotero-key`, `filename`), not
  from whether the map matched; `report_id` from the map. `scripts/0156-rag-dedup.R`: reads its store's map rows, per
  decision 1. Both headers say what the map is and which script writes it.
- [ ] Regenerate `data/corpus_tags.csv` (`STORE=fraser 0154`, the store read from the main checkout's copy): the diff
  against `main`'s must be only the 26 key-named rows and `0.pdf` changing `origin_kind`, and the rows the key join gives
  a report id changing `report_id`, `n_priority_rows` and `farmed`; list them in `findings.md`. `0156 DRY_RUN=1` on
  `fraser` drops exactly what decision 1's answer says, listed.
- [ ] `scripts/0150-store.R`'s comment on the key map (line 48), `scripts/README.md` (`0154`, `0156`, the store section,
  and the run order: rerun `data-raw/store_key_map.R` after any ingest, before `0156`) and CLAUDE.md's two mentions of
  `data/zotero_key_map.csv` say the map covers every store document and which script writes it.
- [ ] File, each naming move 34 (#358) and placed nowhere in `planning/backlog.md`: the duplicate parents in the group
  library (29 report ids on more than one live parent, 20 of them `fraser`'s, with the keys); and per the owner's
  answers, the `fraser` dedup run and push (decision 1) and each store rebuild (decision 2). Name them in the PR body.
- [ ] `/code-check` on the batch's diff.

## Phase 3: Wrap-up

- [ ] `devtools::test()` passes (the package tests do not read these scripts; the batch checks above carry the weight).
- [ ] `/code-check branch` over the whole branch, three-round floor.
- [ ] `/planning-archive`, then `/gh-pr-push` with `Bump: patch` and `Closes #337`, `Closes #334`, `Closes #338` and
  `Closes #358` in the body.

## Validation

- [ ] Tests pass
- [ ] `/code-check` clean (each batch, then once over the branch with `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

How each change is proved:

- `0280`: the before/after log diff on one Zotero state is empty; the copy check passes with the guards that remain.
- `0153`: every upload-check case passes and the new ones fail against `main`'s whole `0153`; the live dry run's three
  sets match the local database's prediction; report 59949's re-file lands on `B69BRMZQ` with no second parent.
- The map: each of the 49 hand rows is accounted for; `corpus_tags.csv`'s diff is exactly the predicted rows; `0156`'s
  dry run drops exactly what decision 1 says.
