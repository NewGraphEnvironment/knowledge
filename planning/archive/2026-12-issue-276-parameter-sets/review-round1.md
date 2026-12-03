# Code-check round 1 — branch review (#276)

## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of all 14 H3s under `## Mechanisms` (table rows and evidence blocks skipped); the other 25 H3s (stand-alone, Security, Spreadsheets and PDFs) not read.
- code-check-r.md: 14 headings read ("`download.file(quiet = TRUE)` never tells you the HTTP status — read it from `curl`"; "A `data-raw/` script must load the source tree, not the installed package"; "`$` on a list partial-matches, so a longer sibling key answers for a missing one"; "`nzchar(NA)` is TRUE — non-empty checks silently pass NA"; "`stats::aggregate()` has three separate silent behaviours, and each fails in a different direction"; "`match()` treats NA as a matchable VALUE, so two unknowns join to each other"; "`tolerance` in testthat is RELATIVE, so it pins a published figure far more loosely than it looks"; "`[[` on a named ATOMIC vector with an absent key is an error, not `NULL`"; "`system2(stdout = TRUE)` warns on a non-zero exit instead of raising, so a `tryCatch(error =)` around it never fires"; "`c(name = x)` keeps `x`'s own name, so a value from a named vector becomes `name.X`"; "`ifelse()` with an all-NA test returns a logical vector, whatever `yes` and `no` are"; "Numeric routines that err at their edge, and `round()`"; "`vapply(..., USE.NAMES = FALSE)` strips ALL dimnames, row names included"; "`identical()` on two reader results tests the reader, not the file"); 122 not read.
- code-check-shell.md: 1 heading read ("Git plumbing calls whose default answers a different question"); 76 not read.
- code-check-spatial.md: 0 read (the diff has no spatial code); 101 not read.
- Index, diff and changed files read from file.

## What each token covers against what the guarded code reads

Measured in a detached worktree of HEAD (since removed): the verdict-rule guard passes at HEAD and its block equals the block at b942fe64; `test-set_rule_in.R`, `test-tune_score.R` and `test-tune_run.R` pass (0 failed, 0 errors); bcfishpass's CH SQL and LICENSE fetched at the pinned commit and read against the rendering and NOTICE.

| token | computed from | guarded code also reads | covered? |
|---|---|---|---|
| (a) `git status --porcelain` clean | `research/parameter_sets.md`, `data-raw/parameter_sets_score.R`, `R/`, `DESCRIPTION`, `ch_sets.csv`, `ch_set_methods.csv` | `data/tune/CH_rear_{summary,tune,groups,honest}.csv` | no. `tune`, `groups`, `honest` and the summary's honest/seeds/boot numbers are backstopped by the control; the summary's `evidence_md5` (token (c)'s reference), `tune_run` and `evidence_ledger` are not (finding 2) |
| | | `NAMESPACE` (read by `load_all()`) | no; no effect on the numbers found |
| | | untracked `R/*.R` | yes while `status.showUntrackedFiles` is unset (it is unset here) |
| | | installed packages (stats, readr, chk), R version | no; the control is the backstop |
| (b) verdict-rule block unchanged since first commit | `### The verdict rule` to the line before the next H2/H3, trailing blanks trimmed, against the oldest `-S` commit found with `--follow` | `### What is scored` (the readings: MAD sources, the all-MAD row, the width column) | no. Unchanged between 6464baa6 and HEAD (diffed), so the research header's "readings ... committed at 6464baa6" holds today, but nothing enforces it |
| | | the code that applies the rule (`verdict()`, `pair()`, the cw/MAD reading, `row_def`) | via (a) only; the guard cannot tie its commit time to the rule's (accepted design) |
| (c) evidence md5s | `visits_link`, `visits_species`, `walks` in `EVIDENCE_DIR` against the summary's `evidence_md5` | nothing else in `EVIDENCE_DIR` | yes, but the reference side is the summary, which (a) does not cover |
| control | rules, `dev_heldout` (6 dp), pick, recommended, region, `n_in`, `n_detect_in`, converged, folds, population, honest sum, seed count, boot share of the recommended | `se_diff`, `ddev_best`, other rules' `boot_region_share`, raw rates | partly; the unchecked fields are derived from the checked ones or not used by the readings |

`WORKERS` does not reach the numbers: `rule_in` runs in the main process and the bootstrap's `set.seed()` runs there too.

## Findings

- **[severity: security]** planning/active/findings.md:46 — names one of our machines (a host name, as the subject of where the published evidence lives, not of a measurement) in a public repo's committed `planning/`. The repo's CLAUDE.md and the global rule keep host names out of tracked files from 2026-10-16. Restate as "a checkout holding the published evidence" and keep the host in memory.
  - **Rule:** none

- **[severity: fragile]** data-raw/parameter_sets_score.R:58-62 — the clean-tree check that the refusal message justifies with "so the run record's HEAD reproduces the run" omits the four tracked tables the script reads, `data/tune/CH_rear_{summary,tune,groups,honest}.csv`. Token (c) compares the evidence with `CH_rear_summary.csv`'s `evidence_md5`, so the reference the evidence guard reads is itself outside every guard, and the summary's `tune_run` and `rule_recommended` are written into `ch_rear_run.csv` without a check. The control backstops the numbers (scores, folds, honest, seeds, boot share), so the realistic failure is a record naming a `tune_run` or HEAD that does not reproduce rather than wrong scores. Add the four files to the `git status` paths.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: bug]** research/parameter_sets.md:59, research/README.md:27, NEWS.md:3 — "they reduce to four chinook rearing rules on the 45 watershed groups (`ch_sets.csv`, `rear_rule_id`)" and "reduces them to four rearing rules on the 45 groups" are not what the cited column holds: `rear_rule_id` has five distinct values among the bcfishpass folders (R1 `example_cwf`, R2 `example_fptwg`, R3 `example_newgraph`, R4 `example_psf_fraser`, R5 `example_testing`), by the read script's own definition (same thresholds and same method in each of the 45 groups). The research file's own table and its Short answer ("Five sets give chinook rearing thresholds, and four of their rules cover enough of the 45 groups to score") say five rules, four scoreable. Reword the three sentences to the Short answer's form.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" (a restatement naming its population by count)

- **[severity: fragile]** research/parameter_sets.md:199 — "No single group's difference passes 12 units." holds on wet's MAD only (largest 11.93 in `ch_rear_by_group.csv`'s `cw_minus_mad_wet`); on fwapg's MAD one group's difference is 22.67 (`cw_minus_mad_fwapg`). The sentence follows a table carrying both sources, so it reads as a claim about both. Scope it ("on wet's MAD, no single group's ...").
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

Everything else checked against the tables and log holds: every number in the research file's Short answer, set table, fold table, `example_psf_fraser` paragraph, agreement table and caveats (including 2,318 field-measured widths, which recounted at 2,318 of 4,858 on the population built from the published evidence); the width-against-MAD split by `example_cwf`'s method (+28.28, 17/12; +0.78, 9/7); the 16 no-fwapg groups being exactly `example_cwf`'s width groups and `example_psf_fraser`'s unlisted ones; `.set_rule_in()` against the SQL's rearing predicate; the NOTICE licence sentence against bcfishpass's LICENSE.
