# Plan review of #441 (backlog sweep 2026-12-15, second pass)

Blockers raised: 0
Owner forks: 0

A `Plan` agent read the plan, findings and draft against the nine issues' bodies, #413, #430, #412, #398, #313 and the
open PRs #439 and #366 (2026-12-15). It labelled two findings owner forks (scope 2, scope 3); neither is written under
`## Open decisions`, since both are groupings this report proposes and the owner's yes to the whole report decides them
(the coordinator's plan gate never passes a sweep plan), so the count above is 0. Each finding was probed before it was
folded; the probes are in `findings.md`, "Probed after the Plan review".

## Confirmed true by the reviewer

The diff applies (8 hunks); the frozen set equals today's open list; the research check flags the six files named;
#433's and #440's premises hold; PR #436 merged and its branch is gone; cred's issue exists and the diff names it in
words; no private name in the plan files or the diff.

## Gap

1. **The track cannot be read for its next member** (`umbrella.sh next 413` prints `TOFILE 1`). Probed: confirmed.
   Folded: a build step rewrites #413's Members table with the issue first, row 1 naming PR #436, then checks `next`.
2. **Nothing reopens move 44** (`unwait` reads only `**waiting** on PR #N`; `prwaits` over the draft lists nothing).
   Probed: confirmed. Folded: the state cell says the next pass opens it once #429 closes; batch 63's prose says so too.
3. **#398's and #313's bodies lack their new waits.** Probed: #398 still reads "Blocked by backlog move 46 (#413)".
   Folded: a build step adds a blocked-by line to #398 and a sentence to #313.
4. **"#322 and #277 after the fold" was only in the new batch's prose.** Probed: the gradient track text and #277's
   single line name moves 38 and 43 only. Folded: both now name move 52.
5. **PR #366 and move 50 both edit `R/run_ledger.R` and its test.** Probed: confirmed, PR #366 reads `dirty`. Folded:
   the habitat-map track text says the two land one after the other, the second merging `main` in and running the test.
6. **Touches.** Batch 73 gains `NEWS.md` (and `fraser`'s counts in the instructions file and `scripts/README.md`, in
   words). Batch 69's stale `scripts/0156-rag-dedup.R`: declined, this pass does not touch batch 69, and #430's body
   already records the retirement.

## Ordering

1. GO facts before the patch: folded; the patch is applied first, then the re-list's facts.
2. The claim release uses `gh_claim_release`, before the `umbrella.sh next` check: folded.
3. The waits as written: confirmed right by the reviewer; no change.

## Assumption

1. #431 allows the headings to stay or move: folded; batch 71 says this pass keeps them and a plan that moves one adds
   the citers.
2. Batch 72's check may land under `R/` with a test: folded into its prose and its umbrella's Touches.
3. Batch 73 headless `likely` despite live library writes: folded; its gate cell names the person present, as batch 58
   had, and its headless cell is `—`.

## Scope

1. Ticking move 46 and releasing the claim: confirmed right; no change.
2. Batch 71 (the re-verifies) waited on move 43 for no shared cost: folded; the re-verifies are move 51, free now, and
   the fold is move 52 (#431 its own umbrella), waiting on move 43. Moves are 51 to 53.
3. #440 and #437 in a new move rather than move 50: the reviewer agreed with the stated reason; no change.

## Acceptance

1. Internal consistency: confirmed by the reviewer; re-run on the rebuilt draft (lanes rc 0, `unplaced` reads #441
   only, the diff round-trips).
2. Validation gains `umbrella.sh next 413` and the track and single lines: folded.

## Files the plan names

```
planning/backlog.md
planning/active/findings.md
planning/active/task_plan.md
planning/active/progress.md
```
