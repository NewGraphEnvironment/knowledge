# Task: Backlog sweep 2026-12-12 (#408)

**If we do it:** this repo's `planning/backlog.md` places every open issue in a move again, so the next move can be
started. **If we never do:** the issues filed since the last sweep stay in no move, and nothing starts them.

A backlog sweep, run as planned work (`/backlog-sweep`, "At scale the sweep is planned work"). Its plan session runs the
sweep's steps 0 to 4 and parks the report as its plan. The report goes to the owner, whose yes is the go. The build then
writes `planning/backlog.md`, files the research issue, and opens one pull request that closes this issue when it merges.
A no closes this issue, with the owner's words as its comment, and the next sweep reads them.

Sweep: 1 moves, 1 batches, 0 closures, 87/87 placed

## Decided at the gate

No plan gate in this pane: a coordinator dispatched this park (`GATE=coordinator`), so the owner's yes to this report,
put to them by the coordinator, is the go. Decided here, as mechanism, and shown in the report for the owner to overrule:

- #407 is a move of its own (move 45, batch 64), not a member of move 36 or 28: it was split from move 42, so it joins
  a move other than move 42, and of the open moves that edit `0153`, move 36 waits on move 35 and move 28 on fifteen
  moves, while #407 needs only move 42's fix. Its own umbrella, as move 42 is: one issue, no umbrella filed.
- Moves 36 and 28 wait on move 45, not move 45 on them. This departs from the sweep's default (the open move keeps its
  place and the new one waits). It follows the 2026-12-07 pass's order for move 42 on the same file, which the owner
  accepted.
- The one comment since the last pass that changes a batch (#348, 2026-12-11) goes into batch 46 and move 8's state
  cell. It adds #348's wait on a link bundle and a gate question: which method table the retune reads.

## The report

### Proposed closures

None. #407 is open work, split from move 42 at its gate, with its asks all still open: the count, the attach pass and
the `.xlsm` decision. Move 42's pull request (PR #409) closes #399 only, and its body says it attaches nothing to a
filed report.

### The moves and their batches

**Move 45, #407 (its own umbrella), batch 64: already-filed reports get their missing data files.** Model `sonnet`, by
the rubric's first clause: well-specified work with tests in place (`data-raw/zotero_upload_check.py`'s fake group
library, and move 42's `data-raw/ecocat_links_check.py`). State `open`, lane W, waits on 42. Headless: `—` (it has a
gate).

- Members: #407.
- Why here: one count of what each filed report's EcoCat page lists against what its parent holds, then one attach
  pass in a sitting with the Web API key. It comes after move 42's fix and before moves 36 and 28 edit `0153`.
- Touches: `scripts/0153-reports-to-zotero.py`, `data-raw/zotero_upload_check.py` and `data-raw/ecocat_links_check.py`
  (on move 42's branch until it merges). In words: the lines of `CLAUDE.md` and `scripts/README.md` on what `0153`
  attaches, and new run logs. Moves 13, 25 to 28, 35 and 36 also edit those two files, which `lanes` cannot see; a line
  edit there is ordered against nothing, whichever merges second merging `main` in.
- Move 35 is not waited on: its merges of twice-filed reports are already live in the group library, so this move
  attaches to settled parents. Move 36's rebuild ingests only PDFs, so the attached spreadsheets do not change its
  counts.
- Gate: whether the live pass that attaches the missing files to the group library runs in this move or waits; whether
  `.xlsm` (report 49120 lists one) joins the extensions `0153` reads.

**Move 8, #177, batch 46, updated in place.** A comment on #348 (2026-12-11) says no link bundle yet reads wet's
discharge with the main-stem fill on the minimal network, which #348's run needs. It also says wet's annual pick now
joins link's minimal segments by their Atlas line; wet's issue asking for that closed the same day. And wet's blended
build, merged and not yet uploaded, moves the annual pick at 10,656 segments, so floors tuned before its upload are rerun
after it. The batch's prose (which still listed that wet issue as open) and move 8's
state cell name the wait. Its gate gains a question: which method table #348's retune reads, `default`'s (every group
on channel width) or `default_tuned`'s (every group on MAD), since the fill reaches only groups whose classification
reads discharge. Its waits on, lane and model are unchanged.

No other batch changes, and no new issue joins an existing move.

### Ranked top three

1. Move 42 (#399): PR #409 is open. Its merge frees move 45 and clears one of the waits of moves 36 and 28.
2. Move 38 (#394), in flight: move 43 and move 8's evidence rebuild wait on it.
3. Move 13 (#232), in flight: moves 25 to 28, 44 and move 8 wait on it.

No issue filed or commented on since the 2026-12-07 pass names a failure that has happened again, so no recurrence
moves the order.

### The lanes the pass makes

`backlog_moves.sh lanes` over the draft prints three clashes the current file lacks, all on `0153`:

- `CLASH 42 45` (`scripts/0153-reports-to-zotero.py`, `data-raw/zotero_upload_check.py`): move 45 waits on move 42.
- `CLASH 36 45` and `CLASH 28 45` (`scripts/0153-reports-to-zotero.py`): moves 36 and 28 wait on move 45. Their
  `waits on` cells gain `45`: move 36's reads `35, 40, 42, 45`, move 28's ends `40, 42, 45`. This changes rows the owner
  already has: by the default, move 45 would wait on both, and so on move 28's fifteen moves.

No Touches line of an older batch is narrowed. No `UNKNOWN`.

### Research issue (filed on the go, placed by the next pass)

The research-file check flags five files. Four are carried as before: three by #211 (batch 20) and
`research/field_gradient.md` by #329. One is new: `research/flow_requirements.md`, verified 2026-10-09 and flagged for
age. No open issue proposes re-verifying it.

Title: `research/flow_requirements.md: re-verify against its sources`

> **If we do it:** `research/flow_requirements.md` says what the evidence table and the group's flow sources hold as of a
> current date, so a reader can rely on it. **If we never do:** the file keeps a `**Verified:**` date of 2026-10-09,
> its grayling depth and velocity cells name the sources and row counts of that date while the evidence table now holds
> 33 more such rows, and the research-file check flags it at every pass.
>
> `research/flow_requirements.md` (2,226 prose words, under the length limit) was last verified on 2026-10-09, and the
> research-file check flags it for age (`research_check.sh`, 2026-12-12). Its header names data rows 687–1070 and seven
> earlier rows of `data/literature_evidence.csv`, and the gate log of 2026-10-11. The table now holds 38 more rows whose
> `variable` is `instream_flow`, `depth` or `velocity` (data rows 1146 to 1304): 33 grayling depth and velocity rows
> from 12 sources, and 5 `instream_flow` rows coded `FISH` from two, the Province's 2022 environmental flow standard
> among them, which bears on the generic floor the file takes from Ptolemy's BC standards. The grayling row's depth and
> velocity cells name the sources and counts of 2026-10-09; its statement that grayling has no cited flow need still
> holds (grayling's only `instream_flow` rows are `none` rows). Re-read it against those rows, the group's
> `Fisheries/flow` collection and the `flow` store, and the latest `0280` log. The header gives that collection 40
> items while `data/flow_members.csv` lists 26 rows: say which the collection holds now. Revise what has moved, say which rows each
> statement rests on, and give it a current `**Verified:**` date; its `research/README.md` row says what it covers
> today. The next `/backlog-sweep` places it.

### Umbrella bodies

None to file: move 45 is #407 itself, whose body already carries its problem and plan.

### The placed count

The frozen set holds 87 open issues: 51 in open moves (their umbrellas and members, #407 now among them, in batch
64), 22 on tracks, 13 singles, and this sweep's own issue, #408, named on the new `**Verified:**` line. None is closed
or transferred this pass. No issue sits open in a ticked batch.

public repo: the file and the umbrella bodies will be scanned before writing.

## Phase 1: Write the pass (on the owner's go)

- [x] `/backlog-sweep` step 0 again (`NWO`, `VIS`, `T`); write `findings.md`'s `## Frozen set` to `$GD/backlog_frozen.txt`
  every time, replacing whatever file is there, and refuse when that section is missing or empty
- [x] `git fetch -q origin && git merge origin/main` first, so a tick `/gh-pr-merge` made on `main` (move 42's, if PR #409
  merged) is in the branch before the draft is applied
- [x] `/backlog-sweep` step 5: the re-list against the frozen set, applying each `GO-CLOSED`, `GO-NEW` and `GO-MERGED` as
  a fact. Then write `planning/backlog.md` from `planning/active/backlog_draft.md`: copy it over when the branch's
  `planning/backlog.md` is still blob `8da0e48c` (this plan's base), else re-apply the draft's changes onto the file as
  it now stands. Write the coverage check with `SWEEP_ISSUE=408`. If move 42 has merged by then, move 45's
  `data-raw/ecocat_links_check.py` loses "(on move 42's branch until it merges)", #399 closing that way goes on the new
  `**Verified:**` line ("closed since the report, done in PR #409 (move 42)"), not under `## Closed and transferred`, and
  `CLASH 42 45` leaves `lanes`.
- [x] `/backlog-sweep` step 6: `UMBRELLAS=0`; the scan over `planning/backlog.md` reads clean
- [x] Step 7: no umbrella to file and no closure to comment. Write the research issue's body (as shown) to a file, run
  `public_leak_scan` on it (step 6's scan reads only the backlog and umbrella drafts), then file it through `--body-file`. Run the tick check on a copy, then `lanes` and the model check over `planning/backlog.md`.
- [x] Step 8 on this branch, never the default branch: `prwaits` and `unwait` for any move whose PR merged, then commit
  `Backlog pass: 1 move, 1 batch, 0 closures`. Remove `planning/active/backlog_draft.md` in that commit. Push the branch.
- [ ] `/code-check` after the last edit to `planning/backlog.md`
- [ ] `/planning-archive`, then `/gh-pr-push`, the PR body carrying `Closes #408`, outside any code span

## Validation

- [ ] Tests pass (no code changes: the sweep's own checks, coverage, tick, lanes, model and scan, are the tests)
- [ ] `/code-check` clean (once over the branch with `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

Verification: step 5's coverage check prints `all 87 frozen issues placed`, with #408 exempt. Step 6's scan prints
`SCAN: clean`. Step 7's tick check prints `every open move ticks cleanly on a copy`, and `lanes` prints no clash the
report did not name. The model check names nothing outside the rubric.
