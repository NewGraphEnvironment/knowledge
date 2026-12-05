# Task: Backlog sweep 2026-12-04 (#354)

**If we do it:** this repo's `planning/backlog.md` places every open issue in a move again, so the next move can be
started. **If we never do:** the issues filed since the last sweep stay in no move, and nothing starts them.

Sweep: 2 moves, 4 batches, 0 closures, 88/88 placed

This plan is the sweep's report: `/backlog-sweep` steps 0 to 4, run 2026-12-04 against `origin/main` 09fd5291, with
the draft rebuilt on 3f725956. That commit made only the baselines track's `#281 done` edit, which this pass also
made. The owner's yes to the report is the go. The build then runs steps 5 to 8 on this branch and opens one PR.

## Decided at the gate

There was no plan gate in this pane. A coordinator dispatched this run, and the owner's yes at the coordinator's plan
gate is the go. These mechanism choices were made while drafting, each with why. A Plan review ran before the baseline
(`review-plan.md`), and its corrections are folded in.

- **#346 joins batch 45 (move 32), which opens move 32.**
  - Move 32 waited on #346's code fix, and #333's body names that fix as its first task. With the fix inside the move,
    the wait names nothing outside the backlog.
  - The fix alone moves no published number. The evidence rebuild it leads to is a new evidence recipe, and it rides
    move 8's retune.
  - The review offered #346 as a small move of its own, free now. Declined: no evidence build carries the fix until
    move 8 runs, so shipping the code sooner changes no number sooner, and a separate move costs one more umbrella.
- **#348 and #349 join move 8 as batch 46, not a new move.**
  - Each is a full regrade and a promotion, which is what move 8's cargo (batches 13 and 23) waits to ride. One regrade
    and one promotion carry all three.
  - Move 8 also waits on move 32, so one evidence build carries #346's fix. That is an order, not a shared file.
  - Whether move 8 opens now was the owner's call: open, after moves 13 and 27 (below).
- **#353, #352 and #318 make one new move (33), not part of move 23 or move 28.**
  - #353 and #352 were split from #304 (move 23), so by the backlog's rule they join a move other than 23.
  - Move 28's batch 40 shares their cost (a Zotero sitting with a person present) and their file (the verdicts table),
    so the skill's rule would put them there. They are kept apart because move 28 waits on ten moves: move 33 waits on
    one, and move 28 waits on move 33.
  - #318 needs nothing of move 23, and waits only because it rides the same sitting.
- **#337, #334 and #338 make one new move (34), in two batches.** All three were split from move 22. #334's re-file fix
  is the filing #338 runs if the harvest reports go into Zotero first, so batch 48 goes before batch 49.
- **#339 stays on the habitat-map track, reworded as a restore check.** The archive's batch of 2026-11-29 (`archive/knowledge/` evidence
  `cf4f0020…`) already holds `fdis_sites.csv` at `081ef5be…`, the copy the methodology bundle pins. So #339's first two
  asks look done, and only "check that a fresh `PULL=TRUE` restore gives that md5" is open. One open ask keeps it
  placed rather than closed.
- **#351 goes on the access track.** It appends evidence rows and a reading to `research/access_gradients.md`, so it is
  ordered against no move.
- **One research issue is proposed: the fold of `research/grayling_habitat.md`.**
  - It is 3,985 prose words. #280 took it past 3,000 (3,305) and #281 added the rest.
  - The next pass places it, since the sweep places no issue it files itself.
  - Its home comes after move 32, whose batch 45 edits the same file.
- **Batch 48 names the instructions file's guarded-copy paragraph in words, not as a backticked path.** The backlog's
  track paragraph leaves a line edit of that file unordered, but for a track item or single only. Applying it to a
  move's batch extends that rule, and the batch says so.
- **Move 8 opens now, and stays after moves 13 and 27 (option a; the owner, in #354's body, "Answered at the plan
  gate, 2026-12-05").** The owner's ask at link's plan gate is also the word for the next full retune. Move 8's state
  reads `open`, naming that #349's run waits on link's re-model of its full build and that the promotion still waits on
  the owner's word after the candidates. Its `waits on` stays 12, 13, 19, 27, 32. Batch 46's gate loses its first
  question, and #177's state paragraph and batch 46 section say the same.
- **#339 closes with this pass's PR (the owner, 2026-12-05, asked after code-check round 4 found its restore check
  already run per #219).** Its comment states the reason; the PR body closes it beside #354.
- **Batch 48's cred floor is `0150`'s, 0.13.0.** #337 asked for 0.12.0, which is what `crd_zot_snapshot()` needs. One
  floor across the repo's cred readers is simpler.

## The report

### Proposed closures

None. Each of the ten new issues has an ask still open against `origin/main`:

- `R/fiss_visits.R:49` keeps only rows coded `EF`, and `:63` sums seconds over every Step 2 row (#346).
- `scripts/0280-literature-verify.R:148` keeps its own `snapshot()` (#337).
- `scripts/0153-reports-to-zotero.py:189` reads `numChildren` (#334).
- `data/zotero_key_map.csv` holds 49 rows, and 11 documents join nothing (#338).
- #339's restore check has not run. Its other two asks look done in the archive's batch of 2026-11-29. (Code-check round
  4: #219's body records that check as run and passed on 2026-12-04, so every ask looks met. #339 was filed from the
  owner's account, so it closes only on the owner's word, asked at the PR.)
- #348, #349, #351, #352 and #353 ask for work not started.

None of the older issues was re-read for closure on this pass.

### Moves and batches

Changes to existing moves:

- **Move 8 (#177): adds batch 46, retunes on wet's discharge and link's full network (#348, #349).**
  - Both were filed at the owner's ask at the plan gate of link's move that reads this repo's published thresholds
    (2026-12-04).
  - #348 retunes the keys whose rule reads discharge on a link run that reads wet's discharge, on the minimal network.
    The evidence's own flows already come from wet's table: `v0.7.0`'s fwapg reading is link's build token
    (`q-fwapg`). So `knw_link_flow()` changes only if the evidence must apply link's main-stem fill itself.
  - #349 tunes every key on link's full build, once link has re-modelled it.
  - Each publishes a new tag if any pick moves.
  - State: `open` (the owner answered (a), 2026-12-05), naming link's re-model, which #349 waits on, and the promotion's wait on the owner's word.
  - Waits on 12, 13, 19, 27, 32. Moves 13 and 32 are added: 13 by the lanes below, 32 by hand, so one evidence build
    carries #346.
  - Model, a change to an existing row's cell: `opus` → `fable then opus`, by "a plan for ambiguous or high-stakes
    work". Two network choices and a published-table decision sit in the plan, and the build is routine.
  - Gate:
    - whether it opens, and if so a state naming link's re-model, which #349 waits on;
    - one candidate run or two, and whether #349's run also reads wet's discharge;
    - whether the published table moves to the full network.
  - Touches: `R/link_flow.R`, `tests/testthat/test-link_flow.R`, `scripts/0320-tune-run.R`, `data/archive_index.csv`,
    `data/thresholds.csv`, `data/thresholds_groups.csv`, `data/tune/`, `data/compare/`, `inst/vignette-data/`,
    `inst/method/settings.csv`.
  - wet's open work: an issue asking for mean annual discharge on link's minimal network, so that thresholds are tuned on the discharge link classifies on (it takes this repo's tuning to read fwapg's discharge, which the evidence build does not), and its republish of its balance, in flight, which changes the segment flows the evidence build reads.
  - link's open work on this subject: its own retune of the GR, RB and KO MAD minima on wet's discharge, and its
    province-wide parent-gradient build.
- **Move 32 (#345): batch 45 gains #346, and the move opens.**
  - #346: `knw_fiss_visits()` reads effort from every Step 2 row `0250` calls electrofishing, through one shared
    function, and takes each pass's seconds once. It counts the sites and species rows that newly score, and brings
    current the counts #281 recorded under the old read.
  - State: `**waiting** on #346's code fix` → `open`, waiting on moves 23 and 29.
  - Gate gains: whether boat electrofishing's effort is comparable.
  - Touches gains `R/fiss_visits.R`, `man/knw_fiss_visits.Rd`, `tests/testthat/test-fiss_visits.R`,
    `research/grayling_habitat.md`, `data/gr_use_workbook.csv` and `data-raw/grayling_workbook_use.R`.
  - Model `opus`, unchanged.

New moves:

- **Move 33: kokanee and sockeye items, duplicates merged and scans OCRed.** Batch 47: #353, #352, #318.
  - One sitting with Zotero and the Web API key, a person present.
  - Then one sync, and one `0150 ACTION=update` and push of each store whose build list held a dropped copy or a scan.
  - Waits on move 23, which builds and pushes `sockeye_kokanee`.
  - Gate: which item each merge keeps; whether the two Fraser sockeye maps are worth a document each; which of #318's
    six catalogue captures is kept.
  - Touches: `data/zotero_attachment_verdicts.csv`, `data/habitat_modelling_members.csv`, `data/flow_members.csv`.
  - Model `sonnet`, by "well-specified work": each issue's plan is a procedure the instructions file already describes.
- **Move 34: Zotero tooling after move 22, and every store document joined to its Zotero item.**
  - Batch 48: #337 (`0280` reads through cred's `crd_zot_snapshot()`) and #334 (`0153` counts live attachments holding
    a file, and re-files onto the item already filed). Gate: none.
  - Batch 49: #338 (one scripted map over every store document; `peace` rebuilt with the OCRed scan). Gate: whether the
    unfiled harvest reports go into Zotero first, through batch 48's fix; whether `peace` is rebuilt, renaming every
    document.
  - Waits on move 23, in flight, whose branch edits `scripts/0280-literature-verify.R`, which batch 48's #337 rewrites, and the instructions file (code-check round 5: move 23's branch leaves `scripts/0150-store.R` alone). Batch 49 changes that file's comments on the key
    map and the harvest stores.
  - cred and wet have no open work on these subjects.
  - Model `opus`, by "multi-file code with real design choices": #338's gate decides a store's identity.

In the `## Order` table's `headless` column, batch 48 is `likely` and batches 46, 47 and 49 are `—`.

The full draft of `planning/backlog.md` is `planning/active/backlog_draft.md`: 143 changed lines against 3f725956's file,
with stand-ins `#9001` (move 33) and `#9002` (move 34).

Tracks:

- Access: #351 added, ordered against nothing.
- Habitat-map: #339 added, as a restore check.

`## Closed and transferred` gains #281 (closed 2026-12-04, PR #347).

### Ranked top three

1. **Move 34 (#9002), once move 23 merges.** #334 is a live defect: a report whose only upload failed reads as filed
   and is never filed again.
2. **Move 32 (#345), now open, once moves 23 and 29 merge.** #346 is a defect in the evidence build's workbook tables.
   About 1,270 sites never score, and a site that caught several species reads several times its fishing time. Every
   later evidence build carries it until it is fixed, so move 8's retune waits on it.
3. **Move 29 (#343), once move 31 merges.** Moves 13, 25, 26, 27, 30 and 32 wait on it.

No new issue names a failure that has recurred since it was filed, so the recurrence rule moves nothing. Free now:
only moves 23 and 31, both in flight.

### The lanes this pass makes

`backlog_moves.sh lanes` over the draft prints seven `CLASH` lines that `main`'s file does not, six new pairs (8 and 27 already clashed on `main`; this pass
adds paths to that line):

- **8 and 13** (`inst/method/settings.csv`) and **8 and 27** (the method register, the methodology article,
  `inst/vignette-data/`): move 8 waits on 13 (added) and already waits on 27, as the owner chose (option a, "Decided at the gate").
- **11 and 34** (`scripts/0154-corpus-tag.R`): this changes a row the owner already has. Move 11 waits on move 34,
  because move 11 has been parked on the owner's word since 2026-09-04, and a new move waiting on a parked one would
  never start.
- **23 and 34** (`scripts/0150-store.R`): move 34 waits on move 23, which is in flight.
- **25 and 34** (`scripts/0280-literature-verify.R`): move 25 waits on move 34. This departs from the default, under
  which the new move waits on the open one, because move 25 already waits on nine moves and move 34 on one.
- **28 and 33** (the verdicts table) and **28 and 34** (`scripts/0153-reports-to-zotero.py`): move 28 waits on both,
  for the same reason. It already waits on eight moves.

Move 8's wait on 32 is an order, not a file clash. No Touches line was narrowed, and no `UNKNOWN` was printed. Move 33
is lane `V`, move 34 lane `W`.

### Umbrella bodies this pass edits (filed in Phase 3)

The members are read from each umbrella's body (`members_check.sh`), so move 8 and move 32 need their bodies edited
with the file.

**#177 (move 8)**: append after batch 23's table, before the `---` line:

```markdown
## Batch 46: Retunes on wet's discharge and link's full network (added 2026-12-04)

**Why here:** each is a full regrade and a promotion, which batches 13 and 23 ride: one regrade and one promotion carry all three. #348 retunes the keys whose rule reads discharge on a link run on wet's discharge, on the minimal network; #349 tunes every key on link's full build once link has re-modelled it. Both were filed at the owner's ask at the plan gate of link's move that reads this repo's thresholds (2026-12-04). It waits on move 32, whose fix to the workbook effort (#346) the retune's evidence build carries, and on move 13.

**Touches:** `R/link_flow.R`, `tests/testthat/test-link_flow.R`, `scripts/0320-tune-run.R`, `data/archive_index.csv`, `data/thresholds.csv`, `data/thresholds_groups.csv`, `data/tune/`, `data/compare/`, `inst/vignette-data/`, `inst/method/settings.csv`.

**Gate:** whether the owner's ask is also the word for the next full retune; one candidate run or two, and whether #349's run also reads wet's discharge; whether the published table moves to the full network.

| issue | title |
|---|---|
| #348 | Retune the published flow thresholds on wet's discharge, on the minimal network |
| #349 | Tune the published rules on link's full network |
```

The state paragraph's "**Waiting** on Al's word for the next full retune" becomes open, by the owner's answer (a), and the batch 46 section's gate loses its first question.

**#345 (move 32)**: the second paragraph's first sentence becomes "Backlog move 32 in `planning/backlog.md`. It waits
on move 29, which folds `research/fdis_export.md`, and on move 23 (#307), which edits `CLAUDE.md` and
`scripts/README.md`; move 18 (#270), which edited it, `_pkgdown.yml` and `NAMESPACE`, merged in PR #336. Run
`/planning-init <this issue>` once both moves have merged". The rest of that paragraph stays. In batch 45:

- Why here gains "#346's effort read is #333's first task (filed 2026-12-04 from #281's code review)".
- Touches gains `R/fiss_visits.R`, `man/knw_fiss_visits.Rd`, `tests/testthat/test-fiss_visits.R`,
  `research/grayling_habitat.md`, `data/gr_use_workbook.csv` and `data-raw/grayling_workbook_use.R`.
- The sentence on #281 reads "The baselines track's #281, which also edited `0250`, landed in PR #347".
- The gate's "To decide" gains "whether boat electrofishing's effort is comparable".
- The table gains the row `| #346 | knw_fiss_visits(): workbook effort read only from EF-coded rows, and seconds summed over species rows |`,
  above #333.

### Research issue (filed by step 7, placed by the next pass)

Title: `research/grayling_habitat.md: fold into one topic statement under the research-file check's limits`

Body:

> `research/grayling_habitat.md` is 3,985 prose words against the research-file check's 3,000 (`research_check.sh`,
> 2026-12-04). #280's proposed baseline and retune took it past the limit (PR #341), and #281's reading of the FISS
> workbook records added the rest (PR #347). The fold keeps the path, and every heading another file cites
> (`research/README.md`, `research/baseline_anchoring.md`, `CLAUDE.md`, `data-raw/README.md`, `inst/NOTICE.md` and
> `NEWS.md` name it). It leads with what is now known, and drops sections stacked by the issue that added them. Backlog
> move 32's #346 rewrites the file's workbook-effort sentences, so the fold comes after it. The next `/backlog-sweep`
> places it.

A duplicate search found none: no open or closed issue names `grayling_habitat`. The other thirteen flagged files are
carried as before:

- five folds in moves 29 and 30;
- four re-verifies in move 31;
- `research/field_gradient.md` as single #329;
- three `research/*_tuned.md` files by #211's generated pages.

### New umbrella issues (filed by step 7, as written here)

**Move 33.** Title: `Backlog move 33: kokanee and sockeye items, duplicates merged and scans OCRed`

```markdown
**If we do it:** each kokanee and sockeye work the group library holds more than once, and the Site Card Field Guide, is one item with one citation key, and seven scanned kokanee and sockeye reports join the `sockeye_kokanee` and `habitat_modelling` stores as text. **If we never do:** two keys stay in circulation for one work, a store built from both collections indexes the same PDF twice, and every build skips the seven scans as no text.

Backlog move 33 in `planning/backlog.md`. It waits on move 23 (#307), which builds and pushes `sockeye_kokanee`. Run `/planning-init <this issue>` once move 23 has merged: one phase per batch, one PR. When the plan finds that a batch, or one of its members, is more than one PR's work, it carries the first piece and files each other piece as its own issue naming move 33, and places it nowhere in the backlog file.

## Batch 47: Kokanee and sockeye items: duplicates merged, scans OCRed

**Why here:** one sitting with Zotero and the Web API key, a person present; one sync; one `0150 ACTION=update` with the whole build list of each store whose list held a dropped copy or a scan (`sockeye_kokanee` and `habitat_modelling` at least), each pushed and its push read before any verified connect. #353 and #352 were split from #304 in move 23, so they join this move rather than going back into move 23. #318 was a single that rides any Zotero sitting. Move 28 (#313) is also a Zotero sitting with a person present, and waits on this move.

**Touches:** `data/zotero_attachment_verdicts.csv` (#352's `replace` rows, through `0275`), and `data/habitat_modelling_members.csv` and `data/flow_members.csv` where a merge changes a kept key. The merges are Web API writes, each after a grep of the repositories for both keys.

**Gate:** which item each merge keeps (the keyed one with a PDF, and the one a committed document cites); whether the two Fraser sockeye maps are worth a document each; for #318, which of the six repeated catalogue captures is kept.

| issue | title |
|---|---|
| #353 | Merge the duplicate kokanee and sockeye items in the group library |
| #352 | OCR the seven sockeye_kokanee scans every store skips as no text |
| #318 | Merge the duplicate Site Card Field Guide items in the group library |
```

**Move 34.** Title: `Backlog move 34: Zotero tooling after move 22, every store document joined to its Zotero item`

```markdown
**If we do it:** `0280` reads Zotero through cred's guarded copy, as `0150` does, a report whose upload failed is filed again onto the item already filed, and every document in every ragnar store joins its Zotero item, the harvest stores' included. **If we never do:** the repo keeps two copies of the Zotero guard, a failed upload stays filed with no file, the harvest-named documents in `fraser` and `pine` join only through a 49-row hand map, and 11 documents named by filename join nothing.

Backlog move 34 in `planning/backlog.md`. It waits on move 23 (#307), which edits `scripts/0150-store.R`; moves 11, 25 and 28 wait on it. Run `/planning-init <this issue>` once move 23 has merged: one phase per batch, one PR. When the plan finds that a batch, or one of its members, is more than one PR's work, it carries the first piece and files each other piece as its own issue naming move 34, and places it nowhere in the backlog file.

## Batch 48: Zotero tooling after move 22

**Why here:** both split from move 22 (#306, PR #340); one review of the repo's Zotero read and write code. #334's re-file is the filing batch 49 runs if the harvest reports go into Zotero first, so this batch goes first. `0280` takes `0150`'s cred floor, 0.13.0, so the repo's cred readers hold one floor.

**Touches:** `scripts/0280-literature-verify.R`, `data-raw/zotero_copy_check.R`, `research/zotero_database.md`, `scripts/0153-reports-to-zotero.py`, `data-raw/zotero_upload_check.py`, and the instructions file's guarded-copy paragraph (a line edit).

**Gate:** none.

| issue | title |
|---|---|
| #337 | 0280: read Zotero through cred's crd_zot_snapshot(), as 0150 does |
| #334 | 0153: a report whose only upload failed reads as filed and is never re-filed |

## Batch 49: Every store document joined to its Zotero item

**Why here:** split from #14 by move 22; the three stores cred did not build carry no item record. After batch 48.

**Touches:** `data/zotero_key_map.csv`, `scripts/0150-store.R` (its comments on the key map and the harvest stores, if the harvest reports go into Zotero first), `scripts/0154-corpus-tag.R`, `scripts/0156-rag-dedup.R`, `data/corpus_tags.csv`, a new `data-raw/store_key_map.R`. `0154` is also in move 11 (#180), which waits on this move: move 11 has waited on the owner's word to resume the report-priority work since 2026-09-04.

**Gate:** whether the harvest reports not yet filed go into Zotero first (`0153`), so `fraser` and `pine` are rebuilt from Zotero and carry cred's record, or stay harvest stores with a map; whether `peace` is rebuilt, renaming every document.

| issue | title |
|---|---|
| #338 | Join every store document to its Zotero item: the harvest stores, peace and the key map |
```

### Placed count

The frozen set is 88 open issues (`findings.md`, `## Frozen set`). `88/88 placed` counts #354, the pass's own issue,
which the coverage check exempts by number. It is named only on the `**Verified:**` line.

| placement | issues |
|---|---:|
| in an open move's batch | 40 |
| move umbrellas | 12 |
| singles | 12 |
| on a track | 23 |
| this pass's own issue (#354) | 1 |

The 23 on a track include #85 and #162, which batch 13 also names, and #322, which batch 42 names. No issue was left
open in a ticked batch, and none was closed or transferred. `backlog_moves.sh unplaced` over the draft names only
#354.

public repo: the file and the umbrella bodies will be scanned before writing.

## Phase 1: Write the pass (`/backlog-sweep` step 0 again, then step 5)

- [x] Step 0 again (`NWO`, `VIS`, `T`). Write `findings.md`'s `## Frozen set` to `$GD/backlog_frozen.txt` every
  time, replacing whatever file is there, and refuse when that section is missing or empty
- [x] Read the owner's answers first, in the issue body's last `### Answered at the plan gate` subsection. Record them
  under "Decided at the gate", move them out of `## Open decisions` (the last one out takes the heading with it), and
  apply the move-8 answer to the draft's move 8, 13 and 27 rows, and to #177's body draft
- [x] Step 5's re-list (the go stamp), applying each `GO-CLOSED`, `GO-NEW` and `GO-MERGED` as step 5 says
- [x] `git merge origin/main`, then copy `planning/active/backlog_draft.md` to `planning/backlog.md`, re-reading it
  against what step 5's re-list moved and anything merged since 3f725956
- [x] Coverage check, `SWEEP_ISSUE=354`

## Phase 2: Scan (`/backlog-sweep` step 6)

- [x] Draft the two new umbrella bodies to `$GD/umbrella_33.md` and `$GD/umbrella_34.md` after the go stamp, with
  `UMBRELLAS=2`. Scan the research issue's body and #177's and #345's edited bodies beside them, through
  `public_leak_scan`
- [x] Scan `planning/backlog.md` and the drafts. Any body the scan makes you rewrite is shown to the owner again
  before it is filed

## Phase 3: File (`/backlog-sweep` step 7)

- [x] File the two new umbrellas and the research issue through `--body-file`. Write the umbrella numbers in place of
  `#9001` and `#9002` in the Moves table, the Order table and batch sections 47 to 49
- [x] Edit #177's and #345's bodies as "Umbrella bodies this pass edits" says (`gh issue view --json body` into a
  file, revise, `gh issue edit --body-file`). Then run `members_check.sh --list` on each, which must list #348 and
  #349 under batch 46 and #346 under batch 45
- [x] Tick check on a copy, then `lanes` again: each new row's `lane` and `waits on` match this report's lanes
- [x] Model check
- [x] One agreed closure after the code check, #339: its reason commented, the PR body closes it

## Phase 4: Commit (`/backlog-sweep` step 8)

- [x] `prwaits`/`unwait` on the branch's file, then commit `planning/backlog.md` on this branch, never `main`:
  "Backlog pass: 2 moves, 4 batches, 0 closures"
- [x] `/code-check` after the last edit to `planning/backlog.md`

## Phase 5: Archive and PR

- [x] `/planning-archive`
- [ ] `/gh-pr-push`; the PR body carries `Closes #354` outside any code span, and no other close, since the pass
  agreed no closures

## Validation

- [x] Coverage check names nothing but #354
- [x] Tick check: every open move ticks cleanly on a copy
- [x] `lanes` on the committed file prints no `CLASH` this report did not name, and no `UNKNOWN`
- [x] `members_check.sh --list` on #177, #345 and both new umbrellas lists each batch's members as the file does
- [x] Public scan clean on the file and every body filed or edited
- [x] `/code-check` clean
- [x] PWF checkboxes match landed work
- [x] `/planning-archive` on completion
