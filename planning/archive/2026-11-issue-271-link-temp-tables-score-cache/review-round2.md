## Checklist read
Read /tmp/k271/diff in full, R/tune_run.R cache branch (lines 215-265, .tune_spec_norm), R/link_flow.R (incl. the existing ANALYZE in the window variant), R/link_width.R, R/grade_receipt.R spec use. Grepped R/, scripts/, data-raw/, tests/ for every knw_tune_run caller (0320 x2, 0322, chinook_window_tune.R, snap_limit_sensitivity, tests), every `$spec` consumer, every knw_link_flow/knw_link_width caller, and transaction use. Skimmed code-check.md mechanisms (fixture reach, written data outlives the fix) and code-check-r.md (identical() type strictness).

## Findings
Clean.

Notes checked, none a bug:
- All callers pass `src` as a string (default "pick"; chinook_window_tune.R readings are "pick" or win_run$src_river), so chk_string cannot newly error. 0320 passes cols with names grad/width/mad; 0322 uses defaults mad_pick/pick, so its no-spec branch matches.
- Only 0320 line 587 reads `$spec` (grade receipt, named fields fit..grad only); d_floor_of is unaffected. No keep-check compares spec; added fields do not enter receipts.
- Old caches with a spec but no cols/src: `sc$spec[names(spec)]` yields NA-named NULL entries, so identical() fails and the cache is rescored, as NEWS/CLAUDE.md state. 0322's regression reference reads data/tune/CH_rear_score.rds directly, not through knw_tune_run, so it is not rescored.
- ANALYZE is legal inside a transaction, no code here uses dbWithTransaction, and temp-table creation already needs a writable primary, so a replica was never supported. A sibling ANALYZE already exists at R/link_flow.R:140.
