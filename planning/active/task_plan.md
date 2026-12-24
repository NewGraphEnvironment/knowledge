# Task: Backlog sweep 2026-12-24 (#515)

**If we do it:** this repo's `planning/backlog.md` places every open issue in a move again, so the next move can be
started. **If we never do:** the issues filed since the last sweep stay in no move, and nothing starts them.

A backlog sweep, run as planned work: this plan is the sweep's report (`/backlog-sweep` steps 0 to 4). The owner's yes,
or the coordinator's plan gate where the report counts no closure, is the go; the build then writes
`planning/backlog.md` and opens one pull request that closes this issue.

Sweep: 1 moves, 1 batches, 0 closures, 73/73 placed

## Decided at the gate

Drafted with no plan gate in this pane (parked for the coordinator's plan gate, 2026-12-24). Mechanism decided in the
plan, each with its reason:

- **#509 is a move of its own (72), not a single.** Nothing holds it back: wet 0.14.0, released 2026-12-23, has
  the three replacements it names. A single is never offered as the next move.
- **It joins no open move.** None touches its files, and moves 66, 67, 68, 70 and 71 are claimed, two of them with open
  pull requests (#517, #516).
- **The single #239 does not join it.** It also reads wet, but waits on a database wet has reloaded, and the one holding
  the published build still has no `discharge.wet_load` (read 2026-12-24).
- **Move 69 opens.** It waited on the `knowledge/fdis/v3` upload; that went up on 2026-12-23 and its manifest answers
  without credentials. The upload's own pull request (#514) is still open and leaves the waiting mark to this pass.
- **The script checks wet's version itself; `DESCRIPTION`'s floor stays.** Only this script needs 0.14.0, and an edit
  there would share a file with move 70's open pull request.
- **No umbrella is filed.** #509 is its own, as #496, #500 and #506 are.
- **Four places that still call the upload pending are left to PR #514,** which rewrites all four: the habitat-map
  track's paragraph, batch 46's `## Order` row and section, and batch 18's text on the per-pass tables. Until it merges they
  contradict move 69's opened row, so the build says so in its PR body if #514 is still open (Plan review).
- **The pass's edits are a script**, `planning/active/backlog_pass.py`, which wrote the draft the lanes check read and
  refuses if any text it edits has moved.

## The report

### Proposed closures

None.

### Moves and batches

| move | umbrella | batch | members | gate | model, and why |
|---|---|---|---|---|---|
| 72 | #509 | 91: the low-flow script on wet's exported catalogue functions | #509 | — | sonnet: a well-specified small fix whose proof is a rerun |

**Why here:** `data-raw/segment_low_flow_flag.R` makes the repo's only five calls into wet's internals. Both published
trees it reads are still the ones its last run read (built 2026-12-04 and 2026-12-05), so a rerun now must give the two
digests already in `data/segment_low_flow_run.csv` and byte-identical gauge and reach tables. Once wet republishes, that
proof is gone: the old and new calls are then compared on one tree, and the three tracked tables stay as they are
(Plan review: the script always rewrites them).

**Touches:** `data-raw/segment_low_flow_flag.R`, `research/segment_low_flow.md`, `data/segment_low_flow_run.csv`,
a new `scripts/logs/flow_window/20261224_segment_low_flow_flag.txt` (Plan review: the research file cites its run's log).

The `## Order` table's `headless` cell reads `likely`.

**Tracks:** no issue joins or leaves one.

### Ranked top three

1. **Move 69 (#512):** free with this pass, and the retune (move 65) waits on it.
2. **Move 72 (#509):** small, and its exact proof lasts only until wet republishes.
3. **#162, on the provenance track:** not a move, but the other thing in this repo the retune waits on.

No recurrence was found. Moves 66, 67, 68, 70 and 71 are already claimed, so they are not ranked.

### The waits

- **Move 69:** met, opened by this pass. Reading: `curl` of `knowledge/fdis/v3/manifest.json` in the public bucket
  answers 200 and names `knowledge/fdis/v3` (2026-12-24).
- **Move 11:** the owner's word, since 2026-11-09. Left alone.
- **Move 44:** #429 is open (`gh issue view 429 --json state`), waiting since 2026-12-17.
- **Move 65:** since 2026-12-21. link's move for the province-wide builds is still listed as waiting in link's own
  backlog, and #162 is open. Its other two waits, moves 68 and 69, are not merged.

### What claimed branches already build

Moves 66, 67, 68, 70 and 71 each have a pushed branch. None names #509 or changes a file batch 91 touches.

### Lanes the pass makes

No new `CLASH` and no `UNKNOWN`: move 72 is `FREE` against every open move, in a lane of its own (AG). No `waits on` cell
changes and no older Touches line is narrowed. `lanes` cannot see one shared file: PR #514, track work, edits
`research/fdis_export.md`, which move 69 also edits, so batch 88 now says whichever merges second brings `main` in.

### Research issues

None: the research-file check flagged two files, both carried (`research/field_gradient.md` by #329,
`research/grayling_rearing_tuned.md` by #427).

### Umbrella drafts

None to file. Two bodies are edited instead (Phase 1): #509's gains its move and the released version, #512's title and
body lose the waiting mark.

### Placed count

73 frozen, 73 placed: 13 singles, 27 on tracks, 30 in moves (25 members and 5 umbrellas that are not members), 2 (#64,
#90) placed through open batches 63 and 68, which carry part of what is left of them, and #515, this pass's own issue,
which its pull request closes. No issue was left open in a ticked batch.

public repo: the file and the umbrella bodies will be scanned before writing.

## Phase 1: Write the pass

- [x] Merge `origin/main` into the branch first: each move that merges ticks `planning/backlog.md` there, and the script
  edits the file as it stands
- [x] `/backlog-sweep` step 0 again (`NWO`, `VIS`, `T`); write `findings.md`'s `## Frozen set` to
  `$GD/backlog_frozen.txt` every time, replacing whatever file is there, and refuse when that section is missing or
  empty
- [x] `/backlog-sweep` step 5: its re-list and go stamp, then
  `python3 planning/active/backlog_pass.py planning/backlog.md planning/backlog.md`; a `GO-CLOSED` or `GO-MERGED` line is
  applied by hand as step 5 says, a `GO-NEW` issue is left for the next pass and named in the report, and an edit the
  script refuses is made by hand to the same text; then its coverage block with `SWEEP_ISSUE=515`. Read again whatever
  the pass states as of its date (wet's two manifests, #429, #162) and correct a sentence that no longer holds
- [x] `/backlog-sweep` step 6 with `UMBRELLAS=0`, then the scan over the file
- [x] Step 7: no umbrella to file and no closure to comment; the tick check on a copy, the lanes check, the model check
- [x] Edit two issues. After step 6's count, draft the bodies as `umbrella_509.md` and `umbrella_512.md` in the git dir and
  rerun only step 6's scan block, then remove both (Plan review: the count refuses them beside `UMBRELLAS=0`). #509 names move 72 of the backlog and
  wet 0.14.0 as the release that exports the functions; #512's title loses "(waiting)" and its second paragraph says the
  move is open since the upload of 2026-12-23
- [x] Step 8 on this branch, never the default branch: `prwaits` and `unwait`, then commit `planning/backlog.md`
  ("Backlog pass: 1 move, 1 batch, 0 closures"); the push is the branch's, through `/gh-pr-push`. If PR #514 is still open,
  the PR body says which text it corrects
- [x] `/code-check` after the last edit to `planning/backlog.md`
- [ ] `/planning-archive`, then `/gh-pr-push`, the PR body carrying `Closes #515`, outside any code span

## Validation

- [x] Tests pass (no code changes; the coverage, tick, lanes and model checks of steps 5 and 7 are the tests)
- [x] `/code-check` clean (once over the branch with `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

Verification: step 5's coverage block prints `COVERAGE: all 73 frozen issues placed` (#515 exempt); step 7's tick check
prints `TICK: every open move ticks cleanly on a copy`; `lanes` prints no `UNKNOWN` and no `CLASH` that is not in today's
file; the scan prints `SCAN: clean`; the move-order parser's `free` lists moves 69 and 72.
