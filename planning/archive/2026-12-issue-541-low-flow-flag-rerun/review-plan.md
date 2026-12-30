# Plan review — #541, rerun the low-flow flag on wet's new segment flow (2026-12-29)

Blockers raised: 2
Owner forks: 0

A `Plan` agent reviewed the drafted `task_plan.md`. The claims were probed by running the unchanged script in a
throwaway worktree on wet 0.15.0 and the published flow of 2026-12-27, by comparing that log with the tracked one, and
by reading the files named.

1. **Blocker: the run stops on HYDAT, and the plan did not say a right copy exists.** Accepted. Checked: tidyhydat's
   default is release 2025-10-14 and a 2026-10-19 copy is on disk. Phase 1 now says so and forbids a download. The
   path stays in machine-local memory, out of this public repository.
2. **Blocker: Phase 2 missed the size-class paragraph, which the rerun makes false.** Accepted. Checked: the paragraph
   says the reach table is byte-identical to the 2026-12-25 run's. Phase 2 now has its own task for it.
3. **Acceptance: two expected numbers were off by 0.001 and `class_changes_upstream` was missing.** Accepted and
   confirmed by the probe run: 85.738 and 0.825, changes 10 to 6, four rows move. Phase 1 now tables them.
4. **Acceptance: nothing checked that the new wet or the expected build was used.** Accepted. Phase 1 now holds the run
   record to the tag's commit (checked) and the flow build and digest.
5. **Acceptance: the public sweep skips `scripts/logs/`, and no test reads these files.** Accepted. Checked in
   `public_sweep.py`. Phase 1 now reads the log by eye, and the Validation note says what the tests show.
6. **Gap: Phase 2 did not say what to write about the km, the PCIC-outlet exception, quotation marks or the log name's
   extension.** Accepted.
7. **Gap: the one-off read of published rows could go wrong (parts are by drainage; `wet_segment_monthly()` drops
   `area_source`; no per-segment flow in tracked files).** Accepted.
8. **Ordering: rerun rules were missing.** Accepted. Checked: `R/run_ledger.R` refuses to overwrite a log.
9. **Assumption: the wet install changes a shared library.** Accepted: the install step checks for running jobs first.
10. **Gap, minor: `NEWS.md` has no development heading** (accepted, checked); the `### Resume` block and the untracked
    planning files are the park's own next steps (declined); the database setup detail stays out of the repo
    (declined).

Not covered by the review or the probe: the run under wet 0.17.3 itself, whose changed gauge snap Phase 1's checks
would show.

## Files the plan names

data-raw/segment_low_flow_flag.R
data-raw/public_sweep.py
data/segment_low_flow_run.csv
data/segment_low_flow_gauges.csv
data/segment_low_flow_reach.csv
data/window_low_flow_run.csv
data/window_low_flow_gauges.csv
scripts/logs/flow_window/20261226_segment_low_flow_flag.txt
scripts/0280-literature-verify.R
R/run_ledger.R
research/segment_low_flow.md
research/README.md
NEWS.md
