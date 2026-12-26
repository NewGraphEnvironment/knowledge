# Plan review for #301 (the move builds #302), 2026-12-25

Blockers raised: 0
Owner forks: 1

One Plan reviewer read the plan, the issues, this repo's code and link's build branch. Each finding was checked before
it was folded in or declined.

1. **Acceptance: the "every row reproduced" check fails on rounding.** Confirmed by simulation (51 % of rows miss the
   fifth figure). Folded: a rounding-interval check, and a second one from the definition.
2. **Gap: an overwrite is refused by default, and old parts are never deleted.** Confirmed in `R/publish.R`. Folded:
   `republish = TRUE`, declared types, an emptied directory, readers go by the manifest, and a test.
3. **Gap: copies replaced under a new prefix never expire.** Confirmed against the bucket's rules. Folded: the
   recommended path now sits under a prefix that has the 30-day rule.
4. **Scope: the plan decided the path, which #302 leaves to the gate.** Accepted: the path is open decision 2. The
   section heading stays, because it already says no one approved the plan in the pane. Applying the published curves
   stays a drafting choice, since four groups cannot be tuned.
5. **Gap: what link draws needs more than the thresholds file.** Confirmed: upper flow limits on chinook, coho and
   steelhead rearing, and chinook's near-river scope. Folded into the key table, its tests and decision 1.
6. **Gap: grayling rearing is link's `default`, not part of the published rule.** Confirmed: the rows are identical.
   Folded, with which label wins.
7. **Gap: many drawn lines have no grade for the two keys fitted on width.** Counts confirmed in the published run's
   log. Folded: noted, and the reason for a missing grade is a column.
8. **Gap: #302 asks for a record and receipt per grade table.** Partly folded: a receipt declaration of its own covers
   the reference and key tables. One receipt for the set is kept, and #302 is reworded to say why.
9. **Acceptance: the comparison had no limit that stops the upload.** Folded: limits, and a check on the published build
   that must return the published grades.
10. **Ordering: the comparison needs the grade tables, not only the curves.** Folded.
11. **Gap: "exactly four groups" needs its own check.** Confirmed: `knw_build_record()` returns no groups. Folded.
12. **Assumption: the parents' network is near the fitted one, not the same.** Folded into the wording.
13. **Assumption: the flow load may differ on the build's database.** Folded as a check in Phase 1. The reviewer said no
    database was reachable from this machine; one was, and it holds the 2026-10-24 load, but not link's new build.

The reviewer found sound: applying the curves with no gradient setup, the reference reasoning, the receipt and layout
approach with the changes above, the build record on four groups, the join to link's export, and the phase order.

## Files the plan names

```
R/grade.R
R/grade_species.R
R/build_record.R
R/publish.R
R/receipt.R
R/db_latency.R
R/grade_record.R
inst/method/settings.csv
inst/receipt/habitat_grade.yaml
data/thresholds.csv
data/tune
scripts/0320-tune-run.R
scripts/0325-publish.R
scripts/0336-archive.R
scripts/README.md
_pkgdown.yml
planning/backlog.md
CLAUDE.md
NEWS.md
data-raw/public_sweep.py
tests/testthat/test-grade_species.R
tests/testthat/test-publish.R
```
