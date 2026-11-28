# Findings — Backlog move 19: link-helper temp tables analysed, the score cache keyed on its reading (#271)

## Issue context

Batch 28 of the backlog. #255: `knw_link_flow(conn, <2 ids>)` took 168 s, 3 s after `ANALYZE` on its temporary table
(measured 2026-11-22), the live tie test 160 s. #260: the score cache's `spec` (fit, prior, seed, folds, `d_floor`,
extra, evidence, grad) lacks `cols[["mad"]]` and `src`.

## Read at planning (2026-11-28)

- `ANALYZE` is already in `knw_link_flow_window()` (`R/link_flow.R:138`) and `knw_link_walks()`; missing from
  `knw_link_flow()` (line 33), `knw_link_width()` (42), `knw_link_barrier_dnstr()` (36) and `knw_link_regulated()`
  (53-54, two tables).
- `R/tune_run.R:221` builds `spec`; the check is `.tune_spec_norm(sc$spec[names(spec)])` at line 241, so a missing
  field in an old record already compares unequal; the new tests pin that.

## Errors Encountered

| Error | Resolution |
|-------|------------|

## Follow-ups not taken (#255 scope, from the plan review)

Temporary tables written with no `ANALYZE`: `R/parent_read.R`, `R/link_place.R`, `R/compare_rules.R`,
`data-raw/chinook_window_flow.R`, `data-raw/link_flow_tie_check.R`, `data-raw/snap_candidate_check.R`,
`scripts/0310-evidence-build.R`. Time each before filing; an evidence build passes tens of thousands of ids, where the
default plan is right.
