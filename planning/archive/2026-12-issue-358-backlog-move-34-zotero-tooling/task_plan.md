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
owner answers what is under `### Answered at the plan gate, 2026-12-06 (issue body)

- **Decision 1, `fraser`'s 17 key-named documents with a harvest twin: (a).** Compare each with its harvest twin's
  text in this PR; `0156` drops only a document the map marks the same (a column the script writes from that
  comparison); the dedup run and the store's push are their own issue naming move 34.
- **Decision 2, store rebuilds: (a).** Not in this PR; one rebuild issue per store (`fraser`, `pine`, `peace`), each
  naming move 34, filed now; the map script rerun after each.

## Phase 1: Batch 48: Zotero tooling after move 22 (#337, #334)

The review changed: the real `data/rag/` (not a symlink), both report-id forms, the three sets and the re-file's
re-read, the probe's target, the fake's routes, the red check against `main`'s whole `0153`, and the docs the batch
missed (`scripts/README.md`'s `0153` section, `research/README.md`, the copy check's stale comments).

- [x] Before building: `bash "$T/skills/_shared/members_check.sh" <origin> 358 358-backlog-move-34-zotero-tooling-after-mov --batch 48`
  (T from `soul_published_tree`). On a non-zero exit, or any line but `FREE`, build nothing of this batch: write the
  line under `## Open decisions` and stop.
- [x] `mkdir -p data/rag` and copy the main checkout's `data/rag/ocr/` into it; `git check-ignore -v data/rag/ocr`
  matches `.gitignore`'s `data/rag/`.
- [x] Baseline: `git worktree add --detach <scratchpad>/main origin/main`, its own `data/rag/ocr` copied in; record
  `~/Zotero/zotero.sqlite` and `-wal` mtimes; run `0280` there with `LOG=<scratchpad>/main.csv`; record its summary
  line and exit status.
- [x] #337: `scripts/0280-literature-verify.R` checks `packageVersion("cred") >= "0.13.0"` (`0150`'s message shape),
  reads through `cred::crd_zot_snapshot()` with `0150`'s retry, opens the folded copy `SQLITE_RO`, and after
  `dbDisconnect()` unlinks the snapshot's directory; drops `snapshot()` and its comment block (keeping the WAL reason in
  one line pointing to `research/zotero_database.md`); header `INPUT` and `NEEDS` name cred 0.13.0.
- [x] Rerun `0280` on the branch with `LOG=<scratchpad>/branch.csv`; mtimes unchanged across both runs (else rerun the
  baseline); diff the three logs (`.csv`, `_ip_registry`, `_research`): no difference. Record both summaries in
  `findings.md`; `git worktree remove` the baseline.
- [x] `data-raw/zotero_copy_check.R`: drop `r_guard()` and `fn_from()` (only `r_guard()` uses it; `interfere()` stays,
  cred's guard uses it) and the `0280 snapshot()` entry; fix the stale text: header lines 29-31 and 41-42 (the
  scripts' 500 tries become `0270`'s), line 128 ("taken from its script by parse()"), line 230 ("as r_guard() counts
  file.copy() calls"). Run it: `PASS`, log to `scripts/logs/rag/<yyyymmdd>_zotero_copy_check.txt`.
- [x] `research/zotero_database.md`: "Where the guard lives" says `0280` reads through `crd_zot_snapshot()` (#337);
  "What a guarded copy needs" says its measurements were taken on the three scripts' guards as they stood on
  2026-10-31 (`0270`'s `db()`, `0280`'s `snapshot()`, `0150`'s copy), of which only `0270`'s remains; header
  `**Verified:**`, `**Issues:**` and the producing log updated. `research/README.md` line 12 likewise.
- [x] CLAUDE.md, "Read `zotero.sqlite` from a guarded copy" (a line edit): `0280` reads through cred's snapshot with
  `0150` (#337); `0270`'s `db()` alone keeps its own guard; lines 302-303's "measured by removing it from the scripts'
  guards" gets the 2026-10-31 qualifier. Grep CLAUDE.md and `scripts/README.md` for `snapshot()` and fix each copy.
- [x] #334 probe (read-only, through `0153`'s `api()`): find a collection holding an item whose `meta.numChildren`
  exceeds its `/children` count; `GET /collections/<key>/items` on it; record in `findings.md` whether child
  attachments are listed (with `parentItem`, `md5`) and trashed children omitted; choose the listing per the decision
  above.
- [x] #334: `existing_report_ids()` (renamed for what it now returns) reads report ids in both forms from parent items
  only, and returns per report id the parent keys and whether each holds a live attachment with an `md5`. The main loop
  builds the three sets; the dry run prints them with parent keys. `file_report()` takes an optional parent: given one,
  it creates no item, re-reads the parent's children, attaches only the chosen documents not already held, and trashes
  a same-named live empty attachment once the new file lands. The header's `IDEMPOTENT` paragraph and the docstrings
  say what "filed" means, partial reports included.
- [x] #334: `data-raw/zotero_upload_check.py`: the fake gains a collection route honouring `start`/`limit` (paged,
  trashed children omitted), and `z.report_page` and EcoCat document fetches are stubbed. Cases: a parent whose only
  child is trashed is re-filed onto itself, no new parent; one holding a live attachment with a file is skipped; one
  holding only a live empty attachment is re-filed and the empty one trashed once the file lands; a report id on two
  parents writes nothing and is printed; a report id written `EcoCat reportId NNNN; extent X` reads as filed; a child
  carrying "reportId" text is not read as a parent; a re-file onto a parent that gained one chosen file since the
  listing attaches only the others; a listing over 100 items reads every page. The docstring's case list updated.
  Every case passes, old and new; the new cases fail against `main`'s whole `0153` (a scratch copy), logged as
  `scripts/logs/rag/<yyyymmdd>_zotero_upload_check{,_red}.txt`.
- [x] `scripts/README.md`'s `0153` section (lines 257-265: the `numChildren` bug, "reports already in the collection
  are skipped") says what a re-run now does.
- [x] #334, live: `0153 --dry-run --from-store <main checkout>/data/rag/fraser.duckdb` (reads only). Expected from
  the local database (2026-12-06): no new report; FRAN 59949 to be re-filed onto `B69BRMZQ`; `fraser`'s 20 report ids
  on two or more parents printed as ambiguous; record any difference before going on. (`main` already re-files
  `B69BRMZQ`, which has no child at all, so only the landing tests new behaviour; the trashed-child case is the fake's.)
  Read report 59949's EcoCat page (documents, sizes) first; then file it (`--reports FRAN:59949`) and confirm in the
  Web API that its documents landed on `B69BRMZQ` and no second parent exists. Log under `scripts/logs/rag/`.
- [x] `/code-check` on the batch's diff (batch 48: round 1; batch 49: rounds 2-7, over the whole branch).

## Phase 2: Batch 49: Every store document joined to its Zotero item (#338)

The review changed: the map's join reads both report-id forms and has a rule for duplicate parents; the corpus-tags
and dedup checks expect the rows the key join moves instead of "nothing changes"; `0.pdf` and one `pine` file need
reading before they are listed; the hand map's 20 storeless rows are named; the batch carries the map and its readers,
and files the rest (#358's rule for a batch that is more than one PR).

- [x] Before building: `bash "$T/skills/_shared/members_check.sh" <origin> 358 358-backlog-move-34-zotero-tooling-after-mov --batch 49`.
  On a non-zero exit, or any line but `FREE`, build nothing of this batch: write the line under `## Open decisions` and
  stop.
- [x] Read the owner's answers in the issue body's last `### Answered at the plan gate` subsection; record them under
  "Decided at the gate" and remove them from `## Open decisions` (the last one out takes the heading). Ask what is left
  before the box that needs it.
- [x] Measure every document of `fraser`, `pine` and `peace` by naming kind, from the main checkout's copies opened
  `read_only` (check each md5 against the bucket's `log.json` entry first), into `findings.md`. Read 2026-12-05:
  `fraser` 283 (255 harvest-named, 27 key-named, `0.pdf`), `pine` 5 (all filename-named; the issue's "fraser and pine
  hold harvest documents" is false for `pine`), `peace` 117 (113 key-named, 4 `MACK__*.pdf`). #14 (2026-09-12) counted
  the same 405 documents as 139 key-named, 255 harvest-named and 11 by filename; today's split is 140 / 259 / 6, most
  likely #14's filename count taking `peace`'s 4 `MACK` files and one key-named file. Write prose counts from today's.
- [x] Read `0.pdf`'s text and `guppy_2006_peace_crossing_inventory.pdf`'s, and find each one's group item (or none).
- [x] `data-raw/store_key_map.R` (new): reads each store's origins and the group library through
  `cred::crd_zot_snapshot()` (the retry above) and writes `data/zotero_key_map.csv` in the shape decided above: a
  harvest-named document joins by its report id (both forms, parent items only, the duplicate rule above), a key-named
  one by its attachment key to the parent item and that item's report id (both forms), a filename-named one through
  the script's checked list; a document that joins nothing is a `none` row, listed on stdout. Refuses with its own code
  uncommitted.
- [x] Name, in `findings.md`, each of the 49 hand rows against the script's output: reproduced, changed (the 19 key
  rows that gain a report id, each with its parent), or dropped (the 20 rows naming no store document, the twins `0156`
  removed).
- [x] Per the answer to decision 1: compare the 17 key-named documents with their harvest twins (by `0156`'s
  report id) and record which are the same document; and per that answer, the map gains the column `0156` reads, or
  `0156` reads only harvest-name report ids.
- [x] `scripts/0154-corpus-tag.R`: `origin_kind` from the file name's pattern (`harvest`, `zotero-key`, `filename`), not
  from whether the map matched; `report_id` from the map. `scripts/0156-rag-dedup.R`: reads its store's map rows, per
  decision 1. Both headers say what the map is and which script writes it.
- [x] Regenerate `data/corpus_tags.csv` (`STORE=fraser 0154`, the store read from the main checkout's copy): the diff
  against `main`'s must be only the 26 key-named rows and `0.pdf` changing `origin_kind`, and the rows the key join gives
  a report id changing `report_id`, `n_priority_rows` and `farmed`; list them in `findings.md`. `0156 DRY_RUN=1` on
  `fraser` drops exactly what decision 1's answer says, listed.
- [x] `scripts/0150-store.R`'s comment on the key map (line 48), `scripts/README.md` (`0154`, `0156`, the store section,
  and the run order: rerun `data-raw/store_key_map.R` after any ingest, before `0156`) and CLAUDE.md's two mentions of
  `data/zotero_key_map.csv` say the map covers every store document and which script writes it.
- [x] File, each naming move 34 (#358) and placed nowhere in `planning/backlog.md`: the duplicate parents in the group
  library (29 report ids on more than one live parent, 20 of them `fraser`'s, with the keys); and per the owner's
  answers, the `fraser` dedup run and push (decision 1) and each store rebuild (decision 2). Name them in the PR body.
- [x] `/code-check` on the batch's diff (batch 48: round 1; batch 49: rounds 2-7, over the whole branch).

## Phase 3: Wrap-up

- [x] `devtools::test()` passes (the package tests do not read these scripts; the batch checks above carry the weight).
- [x] `/code-check branch` over the whole branch, three-round floor.
- [x] `/planning-archive`, then `/gh-pr-push` with `Bump: patch` and `Closes #337`, `Closes #334`, `Closes #338` and
  `Closes #358` in the body.

## Validation

- [x] Tests pass
- [x] `/code-check` clean (each batch, then once over the branch with `/code-check branch`)
- [x] PWF checkboxes match landed work
- [x] `/planning-archive` on completion

How each change is proved:

- `0280`: the before/after log diff on one Zotero state is empty; the copy check passes with the guards that remain.
- `0153`: every upload-check case passes and the new ones fail against `main`'s whole `0153`; the live dry run's three
  sets match the local database's prediction; report 59949's re-file lands on `B69BRMZQ` with no second parent.
- The map: each of the 49 hand rows is accounted for; `corpus_tags.csv`'s diff is exactly the predicted rows; `0156`'s
  dry run drops exactly what decision 1 says.
