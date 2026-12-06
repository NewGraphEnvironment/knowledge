# Task: Backlog sweep 2026-12-05 (#368)

**If we do it:** this repo's `planning/backlog.md` places every open issue in a move again, so the next move can be
started. **If we never do:** the issues filed since the last sweep stay in no move, and nothing starts them.

A backlog sweep run as planned work: this plan session ran the sweep's steps 0 to 4, and the report below is the plan.
The owner's yes to it is the go; the build then writes `planning/backlog.md`, edits the two umbrellas the new batches
join, files the research issue, and opens one pull request that closes this issue when it merges. A no closes this
issue, with the owner's words as its comment.

## Decided at the gate

No plan gate in this pane: parked for the coordinator's plan gate, which holds a sweep's plan for the owner. These
placements were decided by the session as mechanism (the owner may regroup any of them at the go):

- #355 joins move 8 as its own batch 50, not batch 23: it edits other files (`R/compare_rules.R`), and the move's
  candidate comparison is the first run that needs it (the speed track's #85 runs `0330` only by riding move 8's
  retune; #101 is parked). A unit test checks the fix. It stays there: the owner's answer
  to decision 1 (below).
- #359 joins move 32 as batch 51, after batch 45: move 32 already Touches `research/grayling_habitat.md` and #346
  rewrites the sentences the fold would otherwise fold twice. Not move 30 (it would make move 30 wait on 32) and not a
  new move (one exists whose files match).
- Move 32 now waits on move 30 as well, since batch 51 adds `research/README.md`, which move 30's folds edit: the open
  move 30 keeps its place, and it is small and waits only on move 29.
- #361 is named on the habitat-map track in deleted #76's place, as the 2026-11-30 pass named #76, and the build labels
  it `track:habitat-map`; a removal of any file it lists is its own stored-data decision, a batch at the next pass.
- #101 (speed track, parked) also edits `R/compare_rules.R`: the track line says it comes after batch 50.
- Folded from the Plan review (`review-plan.md`): the test needs a helper, since the compile is a closure; #361's line
  names moves 25 and 26, both of which edit `inst/NOTICE.md`; #365's line names batch 46's "goes up first" route;
  the lanes acceptance allows the 23-against-29 and 23-against-30 pairs the owner set beside each other on 2026-12-04;
  `/code-check` runs before the commit.
- #365 is named on the habitat-map track (its label), before #219's `knowledge/fdis/v3` upload.

- **Answered at the plan gate, 2026-12-06** (#368's body, by the owner): decision 1, where #355 goes: (a), batch 50
  in move 8, as drafted; decision 2, moves 30 and 32 on `research/README.md`: (a), move 32 waits on move 30, as drafted.
- **At the go (re-listed 2026-12-06, 80 open against 87 frozen)**, decided by the build as mechanism: the seven frozen
  issues closed since the report (#263, #266, #267 and #343 by PR #364, move 29; #304 and #307 by PR #363, move 23;
  #331 by PR #367 on the baselines track) go to `## Closed and transferred`, and the baselines track line reads #331
  done; #275, which move 23's gate left unplaced for this pass (and which the coverage check then reads as unplaced,
  its only mention being ticked batch 33), becomes a single (model: opus), since no open move shares its build. The
  report's ranked top three named moves 29 and 23 in flight; both have merged, so move 30 (#344) is now first.
- `main` moved since the park in `planning/backlog.md` (moves 23 and 29 ticked, batch 33 rewritten), `DESCRIPTION`
  (version only, still no `fresh` floor), `inst/NOTICE.md` and `research/README.md` (rows from #307 and #343): the
  drafted edits applied by hand; none changes a batch's Touches.

## The report

Sweep: 0 moves, 2 batches, 0 closures, 87/87 placed

**Read:** 87 open issues (frozen 2026-12-05, `findings.md`), of which the file did not place #355, #359 and #365 (and
this sweep's own #368, named only on the `**Verified:**` line). #361 was named only in passing. Each premise was checked
against `origin/main` 2dfe4d75; `findings.md` has the measurements.

**Proposed closures:** none. Nothing merged since yesterday's pass but PR #362 (#323, already closed and recorded).

**Moves and batches:** no new move. Two batches join open moves:

| batch | move | members | gate | headless | why here |
|---|---|---|---|---|---|
| 50. The comparison on current fresh | 8 (#177) | #355 | — | likely | the move's candidate comparison (`0330`) is the first run that needs it; fresh 0.54.0+ stops it for chinook today; a unit test checks the fix |
| 51. `research/grayling_habitat.md` folded | 32 (#345) | #359 | — | likely | batch 45's #346 rewrites the file's workbook-effort sentences first; one read of the file serves both (so the fold runs in move 32's session, on the machine with the workbooks) |

Models are unchanged: move 8 stays `fable then opus` (its hardest batch is the retune), move 32 `opus` (batch 45's
match decides; the fold is sonnet work riding it).

**Placed on tracks:** #365 (habitat-map, in flight on its own branch, the route batch 46's gate names as going up
first) and #361 (habitat-map, in #76's place, labelled `track:habitat-map` on the go). #101's line on the speed track
gains that it comes after batch 50.

**Ranked top three:**
1. Move 29 (#343), in flight: moves 30, 32, 13, 27 and through them move 8 wait on it.
2. Move 23 (#307), in flight: moves 32, 33, 34 and 25 to 28 wait on it.
3. Move 30 (#344), then move 32 (#345): move 32 unblocks moves 8, 13, 25, 26, 27 and 28, and now waits on move 30.
No recurrence this pass.

**Lanes:** one new pair, move 30 against move 32 (`research/README.md`): move 32 waits on move 30 (decided at the gate, 2026-12-06). The draft's other
`LANES-NEW` lines (moves 13, 23, 25, 26 and 29 against move 32) are pairs `waits on` already orders; they print as new
only because the clash text gains `research/README.md`. No existing row's `waits on` changes but move 32's.

**Research issue (one, filed on the go, placed by the next pass):**

> **Title:** research/parameter_sets.md: fold into one topic statement under the research-file check's limits
>
> `research/parameter_sets.md` is 5,125 prose words against the research-file check's 3,000 (`research_check.sh`,
> 2026-12-05). #276's rearing scores left it at 2,750; #323's chinook spawning sections (PR #362) took it past the
> limit. The fold keeps the path, and every heading another file cites (`CLAUDE.md`, `NEWS.md`, `research/README.md`,
> `scripts/README.md` and the three `data-raw/parameter_sets_*.R` scripts name it). It leads with what is now known for
> rearing and spawning together, and drops the sections stacked by the issue that added them; `research/README.md`'s
> row says what the file now covers. The next `/backlog-sweep` places it.

**Umbrella edits (no new umbrella):**

#177 (move 8) gains, before its closing rule:

> ### Batch 50. The comparison on current fresh (added 2026-12-05)
> - **Why here:** `knw_compare_rules()` passes no `near_river_lfid` to `fresh::frs_habitat_predicates()`, which fresh
>   0.54.0 and later require with a near-river table, so `0330` stops for chinook before it compares anything. The
>   move's candidate comparison is the first run that needs it; a unit test checks the fix.
> - **Touches:** `R/compare_rules.R`, `tests/testthat/test-compare_rules.R`, `DESCRIPTION` (the `fresh` floor).
> - **Decided at the gate:** pass `near_river_lfid` as `frs_habitat_classify()` does; move the predicate compile (a
>   closure today) into a helper in `R/compare_rules.R`, and a test compiles it for a near-river parameter list it
>   builds itself, so it runs without link's configs or the database. fresh's open backlog move on its connectivity step and
>   parameter reads edits `R/frs_habitat_predicates.R`, so the fix is read against fresh as it stands when the move runs.
>
> | issue | title |
> |---|---|
> | #355 | knw_compare_rules() stops on fresh 0.54.0 or later: it passes no near_river_lfid |

and its second paragraph's "It waits on moves 12, 13, 19, 27 and 32" is unchanged.

#345 (move 32) gains, at its end:

> ## Batch 51: `research/grayling_habitat.md` folded (added 2026-12-05)
>
> **Why here:** #346 (batch 45) rewrites the file's workbook-effort sentences, so the fold comes after it in the same
> PR; one read of the file serves both. The fold keeps the path and every heading another file cites
> (`research/README.md`, `research/baseline_anchoring.md`, `CLAUDE.md`, `data-raw/README.md`, `inst/NOTICE.md`,
> `NEWS.md`), and `research/README.md`'s row says what the file now covers.
>
> **Touches:** `research/grayling_habitat.md`, `research/README.md`.
>
> | issue | title |
> |---|---|
> | #359 | research/grayling_habitat.md: fold into one topic statement under the research-file check's limits |

and its waits sentence adds: "and on move 30 (#344), whose folds edit `research/README.md`, which batch 51 also edits".

**Placed count:** 87 frozen: 38 batched (in the 13 open moves' batches, #355 and #359 among them), 13 move umbrellas,
12 singles, 23 on tracks (#365 and #361 among them), 0 closed or transferred this pass, and this sweep's own #368.
None was left open in a ticked batch.

public repo: the file and the umbrella bodies will be scanned before writing.

## Phase 1: Restore the pass's state

- [x] `/backlog-sweep` step 0 again (`NWO`, `VIS`, `T`); write `findings.md`'s `## Frozen set` to
  `$GD/backlog_frozen.txt` every time, replacing whatever file is there, and refuse when that section is missing or
  empty

## Phase 2: Write the pass

- [x] `/backlog-sweep` step 5: its re-list against the frozen set (apply each `GO-CLOSED`; leave `GO-NEW` for the next
  pass), then apply `findings.md`'s draft diff to `planning/backlog.md` (by hand where `main` moved), and the coverage
  check with `SWEEP_ISSUE=368`
- [x] `/backlog-sweep` step 6: `UMBRELLAS=0` (no new umbrella); the public scan of `planning/backlog.md`, then the same
  scan (`public_leak_scan`) over the two umbrella edits and the research issue body, drafted to files under the git dir

## Phase 3: File and edit

- [x] Step 7: file the research issue for `research/parameter_sets.md` as drafted; label #361 `track:habitat-map`;
  apply the owner's answers to the open decisions (both drafted as answered) to the file and the bodies first; edit #177 and #345's bodies as
  drafted (`gh_issue_get` the body, insert, `gh issue edit --body-file`), then
  `members_check.sh --list --repo NewGraphEnvironment/knowledge` on each body shows #355 under batch 50 and #359 under
  batch 51; no closures, so no closing comments
- [x] Step 7's tick check on a copy and `lanes` on the written file (one new pair, 30 against 32, ordered), and the
  model read

## Phase 4: Commit, review, PR

- [x] `/code-check` after the last edit to `planning/backlog.md`, before its commit
- [x] Step 8 on this branch, never `main`: open any row whose PR has merged (`prwaits`), commit
  `planning/backlog.md` ("Backlog pass: 0 moves, 2 batches, 0 closures"), push the branch
- [ ] `/planning-archive`, then `/gh-pr-push`, the PR body carrying `Closes #368` outside any code span (no agreed
  closures)

## Validation

- [x] Tests pass (no code changes: `planning/backlog.md` only)
- [x] `/code-check` clean (once over the branch with `/code-check branch`)
- [x] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

Verification: `backlog_moves.sh unplaced` over the frozen set prints nothing but #368; `lanes` exits 0 or 4 and leaves no new
`CLASH` pair unordered (23 against 29 and 30 stay beside each other, as the owner set them on 2026-12-04); the tick check ticks every open move on a copy; `members_check.sh --list`
reads #355 in batch 50 of #177 and #359 in batch 51 of #345; the public scan is clean.
