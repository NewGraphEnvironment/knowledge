# Task: Backlog sweep 2026-12-27 (#539)

**If we do it:** this repo's `planning/backlog.md` places every open issue in a move again, so the next move can be
started. **If we never do:** the issues filed since the last sweep stay in no move, and nothing starts them.

A backlog sweep, run as planned work: this plan is the sweep's report (`/backlog-sweep` steps 0 to 4). The owner's yes, or
the coordinator's plan gate where the report counts no closure, is the go; the build then writes `planning/backlog.md` and
opens one pull request that closes this issue.

Sweep: 3 moves, 3 batches, 0 closures, 55/55 placed

## Decided at the gate

Drafted with no plan gate in this pane (parked for the coordinator's plan gate, 2026-12-27). Mechanism decided in the plan,
each with its reason:

- **Three one-issue moves, each its own umbrella.** #530, #531 and #537 share no file, build or decision, so one move over them
  would only list them. No umbrella issue is filed. All three can run at once.
- **None joins an open move.** The four open moves all wait on something, and these three can start now.
- **#520 leaves move 65.** The owner closed it on 2026-12-26, minutes before the last pass merged with it as a member. What it
  measured stays in the batch's text.
- **`research/fdis_export.md` is folded now**, not after the two issues that still add to it (#322 and move 65): neither has
  started, and neither has a date.
- **Move 65's Touches line gains eight files** that its own umbrella's steps edit: five it names, and three that state the
  evidence version (Plan review).
- **#531 takes the connectivity call too.** The issue asks to check whether fresh's export fits; it does, since the internal
  only passes its arguments on. The build installs fresh in a library of its own, never the shared one: fresh 0.67.0 breaks
  the older link release a shared library can hold (Plan review).
- **The pass's edits are a script**, `planning/active/backlog_edits.py`, so they survive `main` moving before the go.

## The report

### Proposed closures

None.

### Moves and batches

| move | umbrella | batch | members | gate | model, and why |
|---|---|---|---|---|---|
| 75 | #537 | 94: the public sweep's tree mode passes again | #537 | — | sonnet: one allowance, with a stated proof |
| 76 | #531 | 95: the comparison calls fresh's exported functions | #531 | — | sonnet: two calls swapped for their exports, with a stated proof |
| 77 | #530 | 96: `research/fdis_export.md` consolidated again | #530 | — | sonnet: a document fold |
| 65 (waiting) | #491 | 46: the retune | loses #520 | unchanged | unchanged |

**Why 94:** `data-raw/public_sweep.py tree` exits 1 on `main`, on three lines of `.gitleaks.toml` (rerun 2026-12-27). Until it
passes, every branch's sweep fails and a real hit goes unread. The allowance has to be the whole run of characters around
the match, not the matched scheme, which would also pass a real reference in that file.

**Why 95:** fresh 0.67.0 keeps `.frs_near_river_specs()` only because this repo takes it by name. Its next fold would stop
`knw_compare_rules()`, which the waiting retune's comparison runs.

**Why 96:** 3,472 prose words against 3,000, the third time over (#266, then #431).

**Touches, 94:** `data-raw/public_sweep.py`

**Touches, 95:** `R/compare_rules.R`, `man/knw_compare_rules.Rd`, `tests/testthat/test-compare_rules.R`, `DESCRIPTION`,
`CLAUDE.md`, `research/database_builds.md`, a new `scripts/logs/habitat/20261227_compare_fresh_check.txt`

**Touches, 96:** `research/fdis_export.md`, `research/README.md`

The `## Order` table's `headless` cell reads `likely` for all three.

### Ranked top three

1. **Move 75 (#537):** the check that nothing private is published fails for everyone, on every branch, so it warns of nothing.
2. **Move 76 (#531):** small, and best done before the retune's comparison runs.
3. **#162, on the provenance track:** not a move, but the one thing in this repo the waiting retune (move 65) still needs.

Move 77 is the one recurrence: the same file, over the same limit, for the third time. It ranks below because an overlong
research file misleads nobody.

### The waits

- **Move 11:** the owner's word (parked 2026-09-04; the row has waited since 2026-11-09). Left alone.
- **Move 44:** #429 is open, waiting since 2026-12-17.
- **Move 65:** since 2026-12-21. link's move for the province-wide builds waits on the operator's word there, and #162 is open.
- **Move 49:** open, behind moves 44 and 65.
- **Single #239:** the database holding the published build has no `discharge.wet_load` (`to_regclass` returns NULL).
- **Single #329:** #320 and #322 are open. **Single #505:** the 2026 eDNA results are not in.

### What claimed branches already build

No move is claimed, and no pull request is open.

### Lanes the pass makes

One new `CLASH`, between moves 65 and 77, on `research/fdis_export.md`, `UNORDERED`. It is no wait: move 77 can run now, and
move 65 adds to the folded file, as batch 46's text now says (Plan review). The pass makes it by naming that file on move 65's Touches line. The three new moves are
`FREE` against each other and every other open move. No `UNKNOWN`. No `waits on` cell changes.

### Orders outside the moves

#322 (gradient track) also edits `research/fdis_export.md`: move 77 first, written into both issues' bodies. #322 also edits
`CLAUDE.md`, as move 76 does, on other lines. #101 (speed track, parked) also edits `R/compare_rules.R`, as move 76 does:
whichever merges second brings `main` in (Plan review).

### Tracks, and what each has next

Baselines (#139): every filed member is closed; bull trout rearing's baseline is next to file. Timing (#243): #241. Gradient (#70):
#320. Tuning pages (#413): #426. Access (#132): #238. Habitat map (#301): link's habitat layers for the review groups. No
issue joins or leaves a track.

### Research issues

None to file. Six files are flagged and all are carried: `research/fdis_export.md` by #530, `research/field_gradient.md` by #329,
and the coho, grayling, steelhead and westslope cutthroat `_tuned` files by #426 to #429.

### Umbrella drafts

None: each new move is its own umbrella.

### Placed count

55 frozen, 55 placed: 13 singles, 14 in moves, 25 on tracks, 2 (#64, #90) through open batches 63 and 68, which carry part of
what is left of them, and #539, this pass's own issue. None had been left open in a ticked batch.

public repo: the file and the issue bodies will be scanned before writing.

## Phase 1: Write the pass

- [x] Merge `origin/main` into the branch first: each move that merges ticks `planning/backlog.md` there
- [x] `/backlog-sweep` step 0 again; write `findings.md`'s `## Frozen set` to the git directory's frozen list every time,
  replacing whatever is there, and refuse when that section is missing or empty
- [x] `/backlog-sweep` step 5, with this issue exempt (539): `planning/active/backlog_edits.py` makes the draft from `main`'s
  file. Apply each line the go prints as step 5 says, and read again whatever the pass states as of its date (#429, #162,
  claimed moves, open pull requests, fresh's version). Make each fix in `backlog_edits.py`, not in the draft, which a
  restarted build makes again (Plan review). Then the draft is the file, and the coverage check passes
- [x] Step 6: the scan over the file. No umbrella body is drafted (`UMBRELLAS=0`)
- [x] Step 7: nothing to file and no closure to comment. The tick check on a copy, the lanes check, the model check
- [x] Step 7's body block for move 65 (#491), so its members table loses #520 and its Touches line matches. Its batch section
  also holds text the file does not: "The FDIS build it reads" with three unticked steps, and "Decided". Move both under
  headings of their own first, word for word, and take out the paragraph on #520, which the file now carries. The block
  adds a line on what the move waits on, so trim the opening paragraph's older account of the waits (Plan review)
- [x] Edit six issue bodies, each scanned first: #537 (move 75; the allowance is the whole run of characters), #531 (move 76; the
  connectivity call is in, and why; the fresh issue it names has closed, so name the open one that waits on it), #530 (move
  77; before #322 and move 65), #322 (its order line names move 77 in place of the merged moves), #70 (its #322 row, the
  same) and #303 (its item on #520, which has closed) (Plan review)
- [x] `/code-check branch` after the last edit to `planning/backlog.md`: before each round, merge `origin/main` and run step 8's
  re-read (`MODE=round`), applying each new line before the round reads
- [x] Step 8 on this branch, never the default branch: open any move whose pull request has merged, then commit
  `planning/backlog.md` ("Backlog pass: 3 moves, 3 batches, 0 closures"); the re-read with `MODE=push` before each push
- [x] `/planning-archive`, then the push re-read over the archived `findings.md`, then `/gh-pr-push`, the PR body carrying
  `Closes #539` outside any code span

## Validation

- [x] Tests pass (no code changes; the coverage, tick, lanes and model checks of steps 5 and 7 are the tests)
- [x] `/code-check` clean (once over the branch with `/code-check branch`)
- [x] PWF checkboxes match landed work
- [x] `/planning-archive` on completion

Verification: the coverage check prints `COVERAGE: all 55 frozen issues placed`; the tick check passes for every open move;
`lanes` prints no `UNKNOWN` and no new `CLASH` but the one between moves 65 and 77; the scan prints `SCAN: clean`; the
free list names moves 75, 76 and 77; #491's body agrees with the file.
