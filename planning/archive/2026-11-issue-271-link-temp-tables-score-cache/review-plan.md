# Plan review for #271 (Plan agent, 2026-11-28; findings probed against R/tune_run.R and scripts/0322)

Blockers raised: 0
Owner forks: 0

- Gap 1, the no-spec branch serves a cache of unknown reading (`R/tune_run.R:235-240`): confirmed by reading it. Folded:
  that branch requires `mad_pick` and `pick`.
- Gap 2, a spec lacking `cols`/`src` already rescores through the final `else if`: confirmed (the pre-#92 test uses the
  same path). Folded: no new branch, a test deletes the fields.
- Gap 3, store `cols[c("grad","width","mad")]` in fixed order, `chk_string(src)`: folded.
- Gap 4, no other reader of `spec`; `scripts/0322` uses `data/tune/grad_ext` and rescores once: folded (Owed, Phase 2).
- Gap 5, docs (`CLAUDE.md` ~562, `man/`, `scripts/0320` comment): folded.
- Gap 6, other temp-table writers: declined as scope, listed in `findings.md`.
- Assumption 7 and 8, the rescore may move a rounded pick and costs about 50 min: folded into Owed.
- Assumption 9, no database in a dispatched pane: folded as a precondition in Phase 1.
- Ordering 10, `ANALYZE` after the `on.exit` line: folded. ANALYZE per helper (11): flow and width yes, regulated and
  barrier only where the timing shows it: folded.
- Test shape 13 and 16: mocked call-order test and the two-reading test failing on `main`: folded.
- Scope 14, 15 and bookkeeping 17: folded.

## Files the plan names
R/link_flow.R
R/link_width.R
R/link_regulated.R
R/link_barrier_dnstr.R
R/tune_run.R
R/tune_score.R
tests/testthat/test-link_flow.R
tests/testthat/test-tune_run.R
CLAUDE.md
data-raw/chinook_window_tune.R
scripts/0320-tune-run.R
scripts/0322-tune-grad-extend.R
NEWS.md
