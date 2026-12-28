## Outcome

`knw_compare_rules()` now takes its near-river pairs from `fresh::frs_near_river_specs()` and runs the connectivity
pass through `fresh::frs_habitat_connect()`, in place of two internals of fresh, and stops on a fresh older than 0.62.0
by version (#531). A fixture copied from link's `default` pins the pair chinook resolves under each size model, so a
swapped model fails a test. The branch review found the one thing the plan had missed: `scripts/0330-compare.R` removes
a candidate run's earlier tables before it calls the function, so the new refusal would have come too late there; the
script now checks the same floor first. The review also noted, older than this branch and left as it is, that a
mistyped `WORKERS` or `TUNED_AS` is refused only after those tables are gone (`findings.md`).

## Measurement

On the published build, chinook rearing on `VICT` and `LKEL`, on fresh 0.62.0 and again on 0.67.0:

- `default` 134.4697 and 200.2542 km, tuned 29.7610 and 218.0350 km: equal to the tracked rows (relative 1e-9)
- the connectivity pass, now called through the export, dropped 38.2 km of rearing under `default` and 15.1 km under
  the tuned rule
- coverage of the channel-width pair: a throwaway run that walked the discharge pair under `cw` moved `LKEL`'s
  `default` rearing by -0.77 km, so the check does exercise it (`VICT` and the tuned km did not move)

The test suite on fresh 0.67.0: 4,095 expectations, 0 failed, 4 skipped for data or a schema not present.

## Evidence

`scripts/logs/habitat/20261228_compare_fresh_check*.txt` (UTC date)

## Owed

- The shared R library the comparison runs on gets a fresh in that range before the next comparison there; this
  work reports the need and installs nothing in it. The range is fresh 0.62.0 to 0.66.0, or 0.67.0 with link 0.115.1
  or later.

Closed by: the pull request for branch 531-call-fresh-frs-near-river-specs-instead
