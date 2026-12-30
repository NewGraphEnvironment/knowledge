# Plan review of #557, 2026-12-29

Blockers raised: 1
Owner forks: 1

A fresh reader checked the plan against the issue, the two articles, the bundle script, the tests and the data. Each
finding was probed before it was folded.

1. **Blocker, folded.** The evidence list left out `build/sites.rds`, which the bundle script holds to the ledger and
   reads. Confirmed at `data-raw/vignette_method.R:213`; the right copy exists.
2. **Gap, folded.** The plan did not say where the right `fdis_sites.csv` is. Confirmed by md5.
3. **Gap, folded, for option (b) only.** Exact equality with `honest_dev_default` fails on all seven keys; to 4 decimals it holds.
4. **Gap, folded, for option (b) only.** A pinned one-off log would stop the next promotion's rebuild.
5. **Gap, folded.** #131's slope table cannot replace this one (top class "20+", another population). The published table
   stays; #131's numbers come in as one sentence.
6. **Gap, folded.** Sites above natural barriers are left out, and the reader must be told.
7. **Assumption, folded.** `link`'s 20 % barrier is lifted by a record above it. Confirmed in its parameters and code.
8. **Assumption, folded.** The close calls span 4 to 30 %, the best evidence that the limit is open. Confirmed.
9. **Assumption, folded.** The slopes are `link`'s mapped ones, and one group rests on a single catch. Confirmed.
10. **Assumption, folded.** Half the pooled fall is group mix. Confirmed (42 % expected). Shares blank on tiny classes.
11. **Scope, folded; the owner fork.** The open decision favoured its first option and widened the issue by default. It now
    gives the margins, recommends staying within the issue, and defaults to that.
12. **Gap, folded, for option (b) only.** Two other places would need a pointer to the note.
13. **Acceptance, folded in part.** The heading stays, as the plan format has it, with a line saying no gate has passed yet.

Clean: every count in the issue; the two flipped verdicts; the bundle's tracked sources; commit-then-rebuild; no existing test
pins the prose; no other passage calls the choice untrusted. Not run: the bundle rebuild itself.

## Files the plan names

```
vignettes/tuning-outcomes.Rmd
vignettes/tuning-method.Rmd
vignettes/tuning-bayesian-practice.Rmd
data-raw/vignette_method.R
inst/vignette-data/method.rds
tests/testthat/test-vignette-data.R
R/tune_run.R
inst/method/settings.csv
inst/method/checks.csv
data/tune/WCT_rear_summary.csv
data/tune/WCT_rear_tune.csv
data/tune/WCT_rear_groups.csv
data/tune/access_gate/slope.csv
scripts/0336-archive.R
scripts/logs/habitat/20261103_evidence_build_ledger-derived_minimal.csv
scripts/logs/habitat/20261220_tune_score_nested_check-after.csv
research/westslope_cutthroat_rearing_tuned.md
CLAUDE.md
NEWS.md
```
