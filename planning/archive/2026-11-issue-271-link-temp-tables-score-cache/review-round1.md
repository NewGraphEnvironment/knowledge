## Checklist read
code-check-r.md (DBI/driver values, identical() on list comparison, testthat mocks, roxygen) and code-check.md Mechanisms (written data outlives the fix, a guard that fails toward pass), read against the diff.

## Clean

Checked: names and attributes of cols survive saveRDS/readRDS and .tune_spec_norm (character kept as is, names kept); cols[c(grad,width,mad)] drops extras and a different order of the same columns in cols is normalised by the fixed subset; a record lacking cols or src gives a NA-named NULL element, not identical, so it rescores (no spurious hit); no reader of spec outside tune_run.R is affected (knw_grade_receipt_write reads named fields only; 0320 reads d_floor); the mocked-DBI test records write, ANALYZE and query in call order so it proves ordering.
