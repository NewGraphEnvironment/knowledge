# Task: Backlog sweep 2026-12-30 (#560)

**If we do it:** this repo's `planning/backlog.md` places every open issue in a move again, so the next move can be started.
**If we never do:** the issues filed since the last sweep stay in no move, and nothing starts them.

A backlog sweep, run as planned work: this plan is the sweep's report (`/backlog-sweep` steps 0 to 4). The owner's yes, or
the coordinator's plan gate where the report counts no closure, is the go; the build then writes `planning/backlog.md` and
opens one pull request that closes this issue.

Sweep: 2 moves, 2 batches, 0 closures, 57/57 placed

## What moved between the park and the go (2026-12-30)

The re-read at the go is in `findings.md`, "At the go". Where this section and the report below differ, this one holds:

- **Moves 78 and 79 merged** (#541 in PR #561, #547 in PR #562), so move 81 is free now. Its file grew to 3,832 words, 1,249 and
  1,436 of them in the two baseline sections, and batch 100 says so.
- **#557 closed** when PR #563 merged, during review round 2. #491's body has what is known of the promotion's work on that
  article, and says the whole section is read again; the batch points there (round 3).
- **If #558's gate rides the retune** (review round 2), move 65's state cell names #558, since a wait on an issue does nothing in the
  `waits on` cell. #558 then lands code alone, and what needs the new build or describes the published run passes to #491 (round 3).
- **#564 was filed after the freeze** and is claimed on the habitat-map track's branch. It is left for the next pass.
- **Batch 46's Touches gain three scripts** (review round 1): `data-raw/vignette_method.R`, `data-raw/access_gate_build.R` and
  `data-raw/access_gate_tune.R`, which #491's list for the promotion can edit.

## Decided at the gate

Drafted with no plan gate in this pane (parked for the coordinator's plan gate, 2026-12-30). Mechanism decided in the plan,
each with its reason:

- **Two one-issue moves, each its own umbrella.** #553 and #554 are one research file each and share only the research index.
  #553 waits on move 79, which adds to its file; #554 waits on nothing, so one move for both would hold #554 back for no gain.
  No umbrella issue is filed.
- **Neither joins an open move.** Moves 78 and 79 are claimed, and moves 11, 44, 49 and 65 wait.
- **#557 and #558 stay on their tracks**, whose umbrellas list them. #557 is claimed on a branch of its own.
- **#558 is not folded into the retune (move 65).** Whether its access gate rides that retune is the issue's own first
  question and the owner's to answer. Batch 46's gate now asks it, so it is asked before the evidence build whichever of the two
  is planned first.
- **Batch 46 takes the fix #131 left in #491's body** (`knw_link_barrier_dnstr()` misses barriers with no watershed codes):
  the body carried the task and the batch's Touches line did not name the file.
- **Batch 46's sentence on the old flow load is brought up to the owner's answer of 2026-12-28** (kept whole, renamed aside).
  #348 and #491 record it, and the backlog file still called it open.
- **The pass's edits are a script**, `planning/active/backlog_edits.py`, so they survive `main` moving before the go.

## The report

### Proposed closures

None.

### Moves and batches

| move | umbrella | batch | members | gate | model, and why |
|---|---|---|---|---|---|
| 80 | #554 | 99: `research/modelled_discharge.md` re-verified | #554 | — | sonnet: one file read against stated sources, as moves 47 and 51 were |
| 81 | #553 | 100: `research/habitat_literature.md` consolidated | #553 | — | sonnet: one file folded, as moves 62 and 77 were |
| 65 (waiting) | #491 | 46: the retune | unchanged | gains #558's question | unchanged |

**Why 99:** the file describes wet's flow build of 2026-10-19, and the live one was built 2026-12-27. Read at wet 0.17.3: routed
flow's mean absolute error at the 290 gauges is 23.1 %, where the file says 24.2 %; routed is the default on 3,219,925 segments
and the balance on 1,312,918, where it says 3,154,131 and 1,378,712. What it says of the months describes a method wet replaced in
its 0.4.15 (review).

**Why 100:** 3,459 prose words against the 3,000 limit, 2,316 of them in the chinook and bull trout baseline sections.

**Touches, 99:** `research/modelled_discharge.md`, `research/README.md`

**Touches, 100:** `research/habitat_literature.md`, `research/README.md`

**Touches, 46, added:** `R/link_barrier_dnstr.R`, a new `tests/testthat/test-link_barrier_dnstr.R`,
`research/access_gate.md` (review)

The `## Order` table's `headless` cell reads `likely` for both new batches, since neither has a gate.

### Ranked top three

1. **#426, the tuning pages track's next page (coho rearing):** the figures (move 44) and then the data bundles (move 49) wait
   on that track's last page.
2. **Move 80 (#554):** the file a reader is sent to for choosing a flow gives figures wet has since revised. It can start now.
3. **Move 81 (#553):** best done as soon as move 79 merges, before another species' baselines are added to the file.

No issue names a failure that has happened again.

### The waits

- **Move 11:** the owner's word (parked 2026-09-04; the row has waited since 2026-11-09). Left alone.
- **Move 44:** #429 is open; waiting since 2026-12-17.
- **Move 65:** since 2026-12-21. link's move for the province-wide builds is still listed as waiting there, and #162 is open.
- **Move 49:** open, behind moves 44 and 65.
- **Single #239:** the database holding the published build still holds wet's load of 2026-10-24 and has no `discharge.wet_load`
  (read 2026-12-30); the flow reload writes it.
- **Single #329:** #320 and #322 are open. **Single #505:** the 2026 eDNA results are not in. **Single #209:** the report owners.

### What claimed branches already build

- Move 78, on its branch: a parked plan, no code yet. It names none of the unplaced issues.
- Move 79, on its branch: a parked plan whose gate has passed, so its build is under way. It names #553 as the work that follows it,
  revises `research/habitat_literature.md` in place, and owes #553's body an edit once it merges.
- #557, on its branch: a parked plan with one question for the owner. It edits the two articles and the methodology bundle, files
  batch 46 also names; move 65 is waiting, so #557 comes first.
- #301, claimed on a new branch: a parked plan that would extend `research/large_rivers.md` to cutthroat and bull trout, under
  an issue it has yet to file. It edits no file a new move names but the research index.

### Lanes the pass makes

One new clash, moves 79 and 81 on `research/habitat_literature.md`, ordered: 81 waits on 79, since folding the file before
that move adds to it would mean folding it twice. Moves 80 and 81 are `FREE` against every other open move. No `UNKNOWN`. No
existing row's `waits on` changes, and no older Touches line is narrowed.

### Documents several moves add to

None needs a section per move. Moves 79 and 81 both edit `research/habitat_literature.md`, one after the other.

### Orders outside the moves

- #557, then move 65: both edit the outcomes and methodology articles and the methodology bundle. Batch 46 says so (review).
- #558 and move 65: the owner's answer to #558's first question sets the order, before the evidence build. If the gate rides,
  move 65 waits on #558's code; if it follows, #558 waits on move 65's promotion. Batch 46 says both (review).
- No open pull request (read 2026-12-30).

### Tracks, and what each has next

Habitat map (#301): #557; #303 waits on link. Access (#132): #131 is done, #558 joins, and #238 and #351 can start. Tuning pages (#413): #426.
Timing (#243): #241. Gradient (#70): #320. Baselines (#139): every listed member is closed.

### Research issues

None. Seven files are flagged and all are carried: `research/habitat_literature.md` by #553, `research/modelled_discharge.md` by
#554, `research/field_gradient.md` by #329, and the coho, grayling, steelhead and westslope cutthroat `_tuned` files by #426 to #429.

### Umbrella drafts

None: each new move is its own umbrella.

### Placed count

57 frozen, 57 placed: 15 in moves, 13 singles, 26 on tracks, 2 (#64, #90) through open batches 63 and 68, which carry part of
what is left of them, and #560, this pass's own issue. None had been left open in a ticked batch.

public repo: the file and the issue bodies will be scanned before writing.

## Phase 1: Write the pass

- [x] Merge `origin/main` into the branch first: each move that merges ticks `planning/backlog.md` there
- [x] `/backlog-sweep` step 0 again; write `findings.md`'s `## Frozen set` to the git directory's frozen list every time,
  replacing whatever is there, and refuse when that section is missing or empty
- [x] `/backlog-sweep` step 5, with this issue exempt (560): `planning/active/backlog_edits.py` makes the draft from `main`'s
  file. Apply each line the go prints as step 5 says, and read again what the pass states as of its date (#429, #162, the claims
  on moves 78 and 79, wet's release and flow build). If move 79 has merged, measure `research/habitat_literature.md` again and
  reword batch 100's counts and its sentence on the wait; its `waits on` cell stays, since a ticked wait frees it. The script was
  tried over a file with move 79 ticked and applies (review). Make each fix in `backlog_edits.py`, not in the draft. Then the draft is the file, and
  the coverage check passes
- [x] Step 6: the scan over the file. No umbrella body is drafted (`UMBRELLAS=0`)
- [x] Step 7: nothing to file and no closure to comment. The tick check on a copy, the lanes check, the model check
- [x] Step 7's body block for moves 65, 80 and 81. For move 65 it was tried on 2026-12-30: the two pieces it reports as lost are the
  old-load sentence and the Touches line, both rewritten in the file, so nothing needs carrying. #553's and #554's bodies are
  the issues' own and hold no batch section: where the block would add one, or reports text it would lose, leave the body and
  edit it as the next task says
- [x] Edit these issue bodies, each scanned first:
  - #553 and #554: "The next `/backlog-sweep` places it" becomes the move that carries it, and how to start it
  - #554: the figures read on 2026-12-30 that no longer hold, the monthly ones first, from batch 99
  - #558: its first question is also in the retune's gate (#491), and is asked by whichever is planned first, before the
    evidence build; the order each answer sets, as batch 46 has it; and link 0.93.0 or later, not 0.84.0, for its evidence
  - #132: the rows for #131 (done in PR #559) and #558

## Phase 2: Review and land

- [x] `/code-check branch` after the last edit to `planning/backlog.md`: before each round, merge `origin/main` and run step 8's
  re-read with `MODE=round`, applying each new line before the round reads
- [ ] Step 8 on this branch, never the default branch, with the re-read in `MODE=push` before each push
- [ ] `/planning-archive`, then `/gh-pr-push`, with the push re-read between them over the archived `findings.md`; the PR body
  carries `Closes #560` outside any code span, and `Bump: none`

## Validation

- [x] Coverage check: every issue of the frozen set is placed
- [x] Every open move ticks cleanly on a copy
- [x] `/code-check` clean over the branch with `/code-check branch`
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

How the change is proved: `backlog_edits.py` run over a copy of `main`'s file gives the draft this report was read from, and a
second run refuses; the coverage, tick and lanes checks pass on the result; each sentence of the added text was read against its
source at planning (`findings.md`) and again by the Plan review. No file outside `planning/` changes.
