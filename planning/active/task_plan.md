# Task: Backlog sweep 2026-12-14 (#416)

**If we do it:** this repo's `planning/backlog.md` places every open issue in a move again, so the next move can be
started. **If we never do:** the issues filed since the last sweep stay in no move, and nothing starts them.

A backlog sweep, run as planned work. This plan is the sweep's report (steps 0 to 4); the owner's yes to it is the go,
and the build below writes it.

Sweep: 4 moves, 4 batches, 0 closures, 89/89 placed

## Decided at the gate

No plan gate in this pane: the coordinator dispatched this session after the owner's yes, and the owner's answer to
this report is the go. Mechanism decided in the plan, each with why:

- **Each new move is its own umbrella** (one issue, no umbrella filed), as moves 41, 42, 44 and 45 were: each holds one
  issue, so an umbrella would only list it.
- **#417 joins batch 58 (move 39)**, not a move of its own: it edits the same `data/zotero_attachment_verdicts.csv`
  in the same `0275` sitting (dry, live, no-op dry) and comes before the same `peace` update, which then records the
  patched items. It was split from move 35, so it may not rejoin move 35.
- **No `CLAUDE.md`, research README or `scripts/README.md` path in a Touches line**: the file's own rule orders a line
  edit to those against nothing.

## The report

### Proposed closures

None. Each new issue's premise holds against `origin/main` d18f13c3 (findings, "Measurements"), and none is done or
superseded.

### Moves and batches

| move | issue | batch | model, and the rubric clause | lane | waits on | headless |
|---|---|---|---|---|---|---|
| 46 | #413 | 65: generated research pages for the six other fitted keys | opus: multi-file work with real choices (two files' fate, the split by key) | E | — | — |
| 47 | #412 | 66: `research/flow_requirements.md` re-verified | sonnet: a documentation re-read with its sources in hand | AA | — | likely |
| 48 | #411 | 67: the public sweep's tree hits triaged | sonnet: a small fix with the scan as its test | AB | — | — |
| 49 | #414 | 68: one data bundle per key, a readiness test, example groups ranked from the data | fable then opus: the plan (where bundles live, the test, the split into up to three PRs) is the hard part | E | 8, 27, 38, 44, 46 | — |
| 39 | #395 | 58 gains #417: the Peace reports' items from their citation files | sonnet, unchanged | W | 35 | — |

- **Batch 65 (#413).** A hand-written block and a generated page for each of BT rearing and spawning, CO, GR, ST and
  WCT rearing; each replaced `*_tuned.md` a one-line pointer, every reference updated in one pass. Carries two of the
  research check's flags (`research/bull_trout_tuned.md`, `research/grayling_rearing_tuned.md`). Gate: how
  `research/bull_trout_tuned.md` points at both bull trout pages and where `research/bt_spawning.md` is linked from;
  whether `research/rainbow_rearing_tuned.md` and `research/habitat_thresholds_tuned.md` stay, move to the archive with
  a pointer, or fold into `research/tuning/README.md`; one plan or one per key. Why here: one template and one
  generator write every page. A pointer stays at each old path whatever the gate chooses, so the bundle script and the
  test that name `research/habitat_thresholds_tuned.md` (move 8's files) do not change here. Once it lands, move 8's
  promotion regenerates seven pages, not one.
- **Batch 66 (#412).** Re-read against the 38 evidence rows filed since 2026-10-09, the flow collection, the `flow`
  store and the latest `0280` log; a current date. No gate. Why here: no open move edits the file. Move 26 edits no
  line of it, but its #227 flags segments against the thresholds it states, so **move 26 waits on move 47** (a change
  to an existing row; move 26 already waits on move 25, and move 47 is free).
- **Batch 67 (#411).** Each of the scan's 51 tree hits (17 files) a narrowed pattern, an allowance or a removal; the
  9 in the generated conventions fixed at their source in the skills repository. A removal from a data table, if one
  is needed, edits a file moves 25, 38 and 43 also edit, and is ordered at its gate. Gate: whether the sweep stays in the archive
  or moves to a tracked tool path; for a real identifier, if one is found, whether history is rewritten.
- **Batch 68 (#414).** One bundle script for every fitted key in place of `data-raw/vignette_chinook.R` (chinook's
  bundle rebuilt `identical()`), a readiness test read from `inst/method/checks.csv`, and example groups ranked from the
  data. Gate: where the bundles live and how `test-vignette-data.R` pins them; whether the pages read the bundle in
  this move; the split. It waits on move 8 (the chinook bundle script and every bundle), move 27 (the settings register
  and the bundle test), move 38 (`data-raw/README.md`, whose lines name the bundle script), move 44 (the generator)
  and move 46 (the pages). Move 8 waits on the owner's word and on link, so this move inherits those waits.
- **Batch 58 gains #417.** One `patch` row per Peace report item in the attachment verdicts table, keys unchanged,
  each item's relations and fields read first, run in the batch's one `0275` sitting before the `peace` update. The
  batch's gate is unchanged. The batch is renamed "…, the Peace reports' items from their citation files" in its
  Moves row, `## Order` row and `### 58.` heading.

### Ranked top three

1. **Move 48 (#411)**, by the recurrence rule: the scan reported the same hits again at this pass, and a public repo's
   scan that never reads clean hides the next real hit. Sonnet, small, free now.
2. **Move 46 (#413)**: six keys' write-ups quote numbers a promotion moves until their pages are generated; free now,
   and it clears two research-check flags.
3. **Move 38 (#394)**: free now, and move 43 and move 8's retune wait on it.

### The lanes the pass makes

- 44–46 (`research/tuning/`): **move 44 waits on move 46.** One line, since it changes a row the owner has: move 46
  ranks above move 44, and move 44 already waits on move 27 while move 46 waits on nothing; move 44's figures then
  cover seven pages.
- 47–26 (no shared file; #227 reads the file move 47 re-verifies): **move 26 waits on move 47.** One line, since it
  changes a row the owner has.
- 8–49, 27–49, 38–49, 44–49, 46–49: move 49 waits on each. Move 44 keeps its order and shows no map for keys without a
  bundle, as its gate allows; were maps for every key wanted at move 44, the order would turn over (move 44 waits on
  move 49), which is the owner's to say.
- No older batch's Touches line narrowed; no `UNKNOWN`.

### Research issues

None new: the four flagged files are carried by #413 (two), #412 and #329.

### Umbrella bodies

No umbrella filed. Four existing bodies change, each shown here as it will be written:

- **#395** (move 39). Title: `Backlog move 39: habitat_modelling and peace scans OCRed, the catalogue captures merged,
  the Peace reports' items from their citation files`. Its `## Batch 58:` heading takes the same name. Its **If we do
  it** line gains, before its last full stop: `, and the group items of our four Peace fish-passage reports carry the
  title, authors and date their report repositories publish`. Its members table gains the row
  `| #417 | Align the four Peace fish passage reports' group items with their CITATION.cff |`, and its batch text the
  sentence: `#417 (split from move 35, so it joins this move) patches four Peace report items from their report
  repositories' citation files, one patch row each in the attachment verdicts table, in the same 0275 sitting and
  before the peace update.` Its "one `0275` run over every `replace` row" reads "every `replace` and `patch` row".
- **#398** (move 44). Its tasks gain, beside the existing blocked-by lines: `- [ ] Blocked by backlog move 46 (#413),
  whose six generated pages this move's figures also draw on; added by the 2026-12-14 pass (#416).`
- **#310** (move 26). Its tasks gain: `- [ ] Blocked by backlog move 47 (#412), which re-verifies
  research/flow_requirements.md, the thresholds #227's flags read; added by the 2026-12-14 pass (#416).`
- **#414** (move 49). Its body gains: `Blocked by backlog moves 8, 27, 38, 44 and 46, which edit the bundle script, the
  settings register and bundle test, data-raw/README.md, the generator and the pages; added by the 2026-12-14 pass
  (#416).`

### Placed

89 of 89 frozen: 63 named in a batch's `## Order` row, 13 singles, 12 on a track only, and #416, this pass's own issue,
on the `**Verified:**` line. None was left open in a ticked batch.

Public repo: the file and the four revised bodies will be scanned before writing.

## Phase 1: Write the pass

- [x] `git fetch -q origin && git merge origin/main`: a move that merged since the park (move 35's PR is in flight)
  ticks its row on `main`, which the draft's patch must sit on
- [x] `/backlog-sweep` step 0 again (`NWO`, `VIS`, `T`); write `findings.md`'s `## Frozen set` to
  `$GD/backlog_frozen.txt` every time, replacing whatever file is there, and refuse when that section is missing or
  empty
- [x] `/backlog-sweep` step 5: the re-list against the frozen set (each `GO-CLOSED`, `GO-NEW` and `GO-MERGED` applied
  as that step says), then `planning/backlog.md` from `findings.md`'s `## Draft diff` (`patch`), any hunk that no
  longer applies resolved by hand to the same text; the coverage check with `SWEEP_ISSUE=416`
- [x] `/backlog-sweep` step 6: the four revised bodies (#395, #398, #310, #414) drafted as `umbrella_<N>.md` under
  the git dir after the go and counted (`UMBRELLAS=4`), then the scan of the file and those drafts

## Phase 2: File and record

- [x] `/backlog-sweep` step 7: no umbrella to file; #395's title and body, and #398's, #310's and #414's bodies,
  edited to the scanned drafts, as the report shows them; no closure to comment;
  the tick check on a copy, `lanes` on the file (it must print the six clashes the report names and no other new one),
  and the model check
- [x] `/backlog-sweep` step 8 on this branch, never the default branch: `prwaits` and `unwait` for any merged PR, the
  commit, no push to `main`
- [ ] `/code-check` after the last edit to `planning/backlog.md`

## Phase 3: Archive and PR

- [ ] `/planning-archive`, then `/gh-pr-push`, the PR body carrying `Closes #416` outside any code span (no agreed
  closures)

## Validation

- [ ] Tests pass (no code changes: the file's own checks, step 5's coverage, step 7's tick, lanes and model checks)
- [ ] `/code-check` clean (once over the branch with `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

Verification: step 5's coverage check reads every frozen issue placed but #416; step 7's tick check ticks every open
move on a copy; `lanes` prints the six new clashes and each is ordered as the report says; the scan reads the file
and #395's draft clean.
