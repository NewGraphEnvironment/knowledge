# Plan review of #425 (backlog sweep 2026-12-15), before the baseline

Blockers raised: 0
Owner forks: 0

A `Plan` reviewer read `task_plan.md` and `findings.md` against #419, #420, `planning/backlog.md`, move 39's pull
request (#424) and the backlog-sweep procedure. Each finding was probed before it was folded in.

## Findings and verdicts

- **G1, Gap: the umbrella body and the draft gave different Touches lines.** The umbrella listed `CLAUDE.md` and
  `scripts/README.md` in backticks, which `lanes` reads as paths (clashing with moves 25 to 28); the batch section names
  them in words. Confirmed. Folded: the umbrella's line matches the batch section's.
- **G2, Gap: the helper a shared filter would add was not on Touches.** Confirmed: `.knw_path_rel()` is at
  `R/run_ledger.R:63`, and the three scripts write no log of their own. Folded: Touches gains `R/run_ledger.R` and
  `tests/testthat/test-run_ledger.R`; `lanes` on the redrafted file prints no new clash for them.
- **G3, Gap: "moves 35 and 39 each read and sanitized their logs by hand" was half wrong.** Confirmed: each of move 39's
  twelve committed store logs carries duckdb's tempdir notice (an 8-line block, 8, 16 or 56 lines
  a log; corrected in code-check round 1); it sanitized them by hand but kept the notice
  (wording corrected in code-check round 2).
  Folded in the report, the umbrella body, the batch section and the ranking, as the recurrence's evidence.
- **G4, Gap: move 46 "unblocks moves 44 and 49" overstated it.** Confirmed from the Moves table (44 waits on 13, 27,
  46; 49 on 8, 27, 38, 44, 46). Folded: it removes one wait from each.
- **Assumption: the grouping deviates from step 3's "add a move only when no open one fits".** Agreed; the decision now
  rests on move 36's wait on move 45 and its design gate, with "its own umbrella" called secondary.
- **Ordering: `waits on 39` has further reasons** (PR #424 edits `scripts/README.md`; it left `peace`'s build list as it was, corrected in code-check round 3).
  Folded into the batch section's why-here.
- **Minor: batch 54 gained no sentence saying why move 36 waits on move 50.** Folded: one sentence added in the draft,
  as earlier passes did.
- **Assumption: the `**Verified:**` date.** Folded: the build stamps it at the write, in UTC.
- **A1, Acceptance: no comparison of the rebuilt stores with the stores they replace.** Folded: document counts and
  texts compared, as batches 53 and 54 do.
- **A2, Acceptance: #419's only test was a person reading logs.** Folded: a unit test holds the filter.
- Confirmed clean: the counts (80 frozen; 44 batched, 13 single, 22 on a track, plus #425), no closures due, the
  draft's table shapes, the public text.

## Files the plan names

planning/backlog.md
planning/active/findings.md
scripts/0150-store.R
scripts/0156-rag-dedup.R
data-raw/store_key_map.R
R/run_ledger.R
tests/testthat/test-run_ledger.R
