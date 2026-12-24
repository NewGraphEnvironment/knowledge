# Plan review: #496, the scorer's parallel workers run the installed package

Blockers raised: 0
Owner forks: 0

A `Plan` agent read the plan against the issue, the backlog's entry and the code, 2026-12-23. Each finding was probed
before it was folded.

1. **Gap: "either gives today's numbers or stops" is false.** Confirmed: a name the installed package lacks is found in the
   worker's global environment, so an install from 2026-10-22 or 10-23 would mix an older group helper in silently. On the
   published records that helper moves bull trout rearing by 151 to 158 and leaves chinook, grayling and steelhead as they
   are. **Folded:** the table by installed version in findings, and proof from the runs' own tables: the main process and
   the workers agree exactly on every rule both scored, at all six commits that hold both.
2. **Gap: "every solver returns the same `fallback`" does not hold for #474's.** Confirmed from the diffs. **Folded:** the
   argument is the diffs between the three earlier versions; #474's could reach only its own runs, whose workers were shown.
3. **Scope: the planned rerun of #203's harness proves nothing the defect would change.** Confirmed: its "before" rows equal
   the published nested check on all seven keys, and `default`'s and no rule's deviances per fold are the published ones in
   both runs. **Folded:** the rerun and the evidence copy are dropped for a check of tracked files.
4. **Gap: past runs missing from the list.** Confirmed. **Folded:** all added. The snap-limit run (#91), which the review
   could not anchor, matches that day's Atlas-gradient tables in pick and in every rule of the region, both keys.
5. **Acceptance: nothing showed the tests failing against an installed package.** **Folded:** a checkbox in Phase 1, with
   the caveat that the old code passes where no copy is installed.
6. **Acceptance: the "every name is sent" test read bodies only.** **Folded:** default arguments too, and the list comes from
   the builder.
7. **Ordering: which cited lines move depends on where the builder sits.** **Folded:** every line the check reports.
8. **Ordering: the open pull request #514 edits two of Phase 4's files.** Confirmed. **Folded:** a checkbox in Phase 4.

The review put two points to the owner. The backlog's gate asks for a decision if a published run's installed version cannot
be shown: it cannot, but what its workers computed is shown to be the checkout's, so there is nothing to rescore. The
snap-limit run is anchored under 4. Neither is left open.

The review found sound: the closure fix and both mocks (run on scratch copies: they fail on the present code and pass with
the fix), Phase 2's four functions, and the readings of the other clusters.

## Files the plan names

```
R/tune_score.R
R/compare_rules.R
R/link_walks.R
R/segment_water.R
tests/testthat/test-tune_score.R
tests/testthat/test-tune_run.R
tests/testthat/test-tune_smoke.R
tests/testthat/test-settings-register.R
tests/testthat/test-compare_rules.R
research/bayesian_alignment.md
data-raw/bayesian_alignment_check.R
data-raw/tune_score_nested_check.R
data-raw/snap_limit_sensitivity.R
data-raw/grayling_use.R
scripts/0320-tune-run.R
scripts/0322-tune-grad-extend.R
scripts/0330-compare.R
scripts/README.md
NEWS.md
data/tune
scripts/logs/fdis/20261027_snap_limit_sensitivity.csv
scripts/logs/habitat/20261220_tune_score_nested_check-before.csv
scripts/logs/habitat/20261220_tune_score_nested_check-after.csv
```
