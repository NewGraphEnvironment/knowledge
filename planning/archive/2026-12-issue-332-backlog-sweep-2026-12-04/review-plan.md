# Plan review: backlog sweep 2026-12-04 (#332)

Blockers raised: 0
Owner forks: 1

A `Plan` agent reviewed the parked plan against the issue, the eleven members' bodies, move 18's in-flight plan, the
current `planning/backlog.md` and the code, on 2026-12-04 (spawned 01:06 UTC). Each finding below was probed before it was
folded in or declined; the probe is named.

## 1. Touches against the members' bodies

- **Gap: batches 42, 43 and 44 lacked `research/README.md`.** Confirmed: rows 9, 15 and 28 describe the files' sections
  or scope ("CH and BT"), and PR #293 (d08746f7) edited `research/README.md`. Folded: all three batches list it, the new
  moves order among themselves (31, 29, 30), and the clashes with moves 13, 23, 25 and 26 are the open decision.
- **Leaving `CLAUDE.md` out of the folds is sound, on keeping the pinned headings.** Confirmed by PR #293, which left
  `CLAUDE.md` alone. Folded: batch 42's text and umbrella name each pinned heading.
- **Gap: batch 42 lacked `data-raw/bayesian_alignment_check.R`.** Confirmed: `n_quotes <- c(bayesian_alignment.md =
  23L, …)` at line 54, "change a count with its file"; its three tables are found by heading (lines 24-27). Folded.
- **Gap: `research/minimal_network_tuning.md` cites the thresholds file's first results section.** Taken on the review's
  read (line 11); folded into batch 42's Touches.
- **Gap/Assumption: batch 45's Touches was a guess.** Confirmed: `tests/testthat/` has `test-fiss_visits.R` and no
  matcher test; `scripts/0310-evidence-build.R` calls `knw_bcfishobs_match()`. Folded: a new
  `tests/testthat/test-bcfishobs_match.R`, `scripts/0310-evidence-build.R`, `data-raw/README.md`, `NAMESPACE`,
  `_pkgdown.yml`; `R/fiss_visits.R` and `test-fiss_visits.R` dropped. The `_pkgdown.yml` clash with move 27 joins the open
  decision.
- **Assumption: findings' citer list was incomplete.** Confirmed (the first grep counted logs and missed research
  citers, e.g. `research/bull_trout_life_history.md:305` cites the habitat-literature heading). Folded: findings
  rewritten to the pins that matter; batches 43 and 44 keep that heading, so moves 30 and 31 are tied only through
  `research/README.md`.

## 2. Waits-on edges

- **Gap: umbrella 32 and batch 45 said move 18 edits `0250`.** Confirmed: move 18's plan names neither `0250` nor
  `0220`. Folded: the wait on move 18 is through `research/fdis_export.md`, `_pkgdown.yml` and `NAMESPACE`.
- **Gap: batch 27's Touches is stale, so the lanes miss move 18's clashes; its prose still describes #333's half.**
  Confirmed against the plan's file list. Folded: batch 27 gains the split note and the plan's Touches; moves 13, 23, 25,
  26, 27 and 28 gain `18`; 18 and 22 are both in flight and left unordered. The tracks sentence "`CLAUDE.md` in every open
  move but 18" is rewritten.
- **Gap: moves 13 and 29 clash in ways the lanes cannot see** (#211 moves `chinook_rearing_tuned.md`, which
  `habitat_thresholds_tuned.md:45` describes; new settings keys need rows in the alignment file). Confirmed
  (`research/habitat_thresholds_tuned.md:45`). Folded into the open decision: move 13 gains `29`.
- **Assumption: the move-27 decision also orders moves 8 and 29** (batch 23 edits code whose line anchors the alignment
  file cites). Taken on the review's read; written into the open decision's "say no" branch.
- **No other file clashes.** Confirmed by the lanes run over the corrected draft: every `CLASH` is ordered except 18
  and 22.

## 3. Placement

Sound: no change. #329's single gains no edit; its note that `research/fdis_export.md` cites `field_gradient.md` belongs
to #329's own plan.

## 4. Closures

None found (spot checks of #130, #210, #239, #290). No change.

## 5. Umbrella bodies

- **Acceptance: umbrella 32's `0250` claim**: fixed (section 2).
- **Acceptance: umbrella 29 should name the pinned headings and the `n_quotes` pin**: done.
- **Acceptance: umbrella 30's "each citer's check" pointed at no check**: reworded to the quote check and the one pinned
  heading.
- **Scope: "which fresh bcfishobs load" reads as the repo `fresh`**: now "which new bcfishobs load", in the batch, the
  Order row and the umbrella.
- **Public repo: nothing private named.** No change.

## 6. Placed count

Verified (37, 13, 23, 10, and #332: 84). No change.

## 7. Build phases

- **Ordering: no phase folded the review's corrections before step 5.** They are folded at the park; Phase 1 gains a
  checkbox that confirms them against the draft and applies the owner's answer to the open decision.
- **Ordering: `/code-check` ran after the commit.** Phase 3 now runs it on the staged `planning/backlog.md` before the
  commit.

## 8. Found by the planner while folding

- **#76 was deleted** (the review's section 2): confirmed, `gh api …/issues/76` answers 410. The tracks paragraph's two
  mentions are reworded and #76 is recorded under `## Closed and transferred`. `CLAUDE.md` still names it; noted in the
  report, not this pass's edit.

## Files the plan names

planning/backlog.md
planning/active/task_plan.md
planning/active/findings.md
planning/active/progress.md
planning/active/review-plan.md
