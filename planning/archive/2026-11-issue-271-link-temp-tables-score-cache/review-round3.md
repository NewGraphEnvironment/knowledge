## Checklist read

Read the diff (/tmp/k271/diff), R/tune_run.R's score-cache block, helper-tune_sim.R, planning/active/findings.md (Phase 1 timings). Skimmed code-check-r.md testthat headings and code-check.md "fixture that cannot reach the failure mode" and "restore the bug". Ran both test files on a scratch copy (/tmp/k271r3): 81 and 45 passes, 0 failures. Mutations run there:
- ANALYZE lines removed from both helpers: test-link_flow.R:229 fails (2 failures; both functions covered, no vacuous pass, since the loop's `expect_error(..., "halt")` is reached and the calls vector is asserted).
- no-spec branch reverted to the old grad-only condition: test-tune_run.R:256-257 fail (the `mad_alt` and `src = "alt"` no-spec cases).
- spec `cols` stored unordered (`cols` instead of `cols[c("grad","width","mad")]`): 1 failure (the reordered-cols case).

## Findings

None.

- `expect_error(f(NULL, c(1, 2)), "halt")` holds: write, ANALYZE and the query are all reached before the mocked query stops; an earlier error would fail the `calls[2:3]` expectation, not pass it.
- "records no settings" is only emitted in the `is.null(sc$spec)` message branch, and the preceding branch (rescore) is what the `mad_alt` and `src = "alt"` cases hit; the mutation confirms the split.
- Cache state across steps is not order-dependent in a harmful way: the mocked `knw_tune_score` stops before any `saveRDS`, so the only writes are the test's own explicit `saveRDS` calls, each of which sets the state the following step needs.
- NEWS timings (10 to 14 s -> 2.5 s; 28 to 35 s -> 6 to 8 s) match findings.md (14.3/10.7/10.2 -> 2.7/2.3; 27.6/34.9 -> 5.6/7.9), rounded.
- Roxygen text for cache_dir matches the code (grad, cols, src recorded; old record lacking any is rescored; no record is read back only for fwa_gradient, mad_pick, pick).

## Clean
