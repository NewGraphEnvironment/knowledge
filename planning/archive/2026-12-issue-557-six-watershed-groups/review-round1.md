## Checklist read

- code-check-python.md: in full (the diff holds no Python).
- code-check-r.md: 23 headings, 119 not read: "Moving prose into a code chunk...", "A `data-raw/` script must load the source tree...", "Regenerated binaries churn git...", "Tests that silently do not run", "A `skip_if_not()` skips only its own...", "A duplicate knitr chunk label...", "`$` on a list partial-matches...", "`identical()` on two reader results...", "Under `R CMD check`, tests run from a temp dir...", "CSV whitespace...", "`sort()` and `order()` collate...", "`vapply(..., USE.NAMES = FALSE)`...", "`kable()` with no `format`...", "`stats::aggregate()`...", "`match()` treats NA...", "`expect_false(identical(x, y))`...", "`tolerance` in testthat is RELATIVE...", "`summarise()` and `mutate()` evaluate in order...", "Inside a dplyr verb, a column named like a local variable wins", "`system2(stdout = TRUE)` warns...", "`c(name = x)` keeps `x`'s own name...", "`ifelse()` with an all-NA test...", "knitr and pandoc rewrite a caption...".
- code-check-shell.md: index only, no heading names something this diff uses (79 sections not read).
- code-check-spatial.md: index only, no heading names something this diff uses (103 sections not read).
- code-check.md: the prose of all 14 H3s under Mechanisms, table rows skipped, and "Documentation Staleness", "A link to a repo-hosted artifact must be *tracked*, not merely present", "An assertion that matches an interpolated value cannot see the claim around it"; the other 22 headings not read.
- index, diff and changed files read from file

## The access-gate token, against what the guarded code reads

The guard (`data-raw/vignette_method.R:617`, repeated at `tests/testthat/test-vignette-data.R:230`) uses #131's readings while `wct_tune_run.csv`'s `evidence_md5` and `tune_run_published` equal the published run's.

| what the guarded code reads or rests on | covered by the token? |
|---|---|
| the visit, species and walk tables (evidence) | yes, `evidence_md5` |
| the published run, so its pick and `default` | yes, `tune_run_published`; `wct_pick$rule` is also looked up in `wct_rules.csv`, and a miss stops |
| the ungated reading's visits and catches | yes, checked again against the summary |
| the gate table the readings were scored on (`wct_gate.csv`: link's lifts, the fish records, the package's gate code) | **no**. The record carries `gate_md5`, and nothing compares it (finding 4) |
| `wct_readings.csv` and `wct_rules.csv` themselves | **no**. The record holds no md5 of them. `data-raw/access_gate_tune.R` writes both before the record, so a run that stops between them leaves new readings under an old record. The bundle's `meta$md5` pins them only after it is built |
| link's thresholds, for `default`'s place in each reading (`link_sha`) | not compared, but fixed by the published run's ledger; no separate risk found |
| settings (seed, folds, prior, mgcv version, commit) | not compared; recorded only |

## Findings

- **[severity: bug]** vignettes/tuning-outcomes.Rmd:322 and :333-337 — "The table counts sites on stream lines with no natural barrier to the species downstream" and "The tuning leaves out sites above a natural barrier" are false for the very visits the section turns on. Joining the 1,238 scored visits to `data/tune/access_gate/wct_gate.csv` gives four with `why = "blocked"` (`access_wct` is 0 in the evidence too): `37443_38_1`, `71675_17_1`, `38143_28_1` and `74559_26_1`. `access_gate/checks.csv` has `shut_no_barrier` 0 for the species, so each has a barrier below it that the tuning's `barrier_dnstr_wct` filter misses (`research/access_gate.md`: the filter misses barriers with no watershed codes, #491). A fifth, `88609_2_1`, sits above a lifted barrier. Three of the five visits over 20 % are blocked. So are two of the three between 20 and 25 %, **including the only catch**. "That difference rests on 3 visits, 1 of them with a catch" therefore rests on ground `link` says the species cannot reach, and the reader is told the opposite. `research/access_gate.md`'s own table shows it: over 20 % below every barrier, 2 visits and no catch, against 5 and 1 here. Say that the filter lets a few through, and that the one catch between 20 and 25 % is among them. No guard reads this.
  - **Rule:** code-check.md "A proxy is not the property"
- **[severity: bug]** NEWS.md:3 and vignettes/tuning-outcomes.Rmd:330-332 — "definitions with limits from 4 to 30 % score alike" is not what the run found. By slope limit, the 104 close calls are 4 % (8), 13 % (32), 15 % (7), 20 % (21), 25 % (24) and 30 % (12). At 5.49, 7, 8.49, 9 and 11 % there are none: all 3,010 definitions at those five limits fall outside, `link`'s own 8.49 % at every size floor among them. The NEWS sentence is false as worded. The article's "have slope limits from 4 to 30 %" is true of the ends, but reads as covering everything between, `link`'s limit included. The guard (`min(...) < lim_link`, `max(...) > lim_tuned`) tests the two ends only, so it cannot see the gap. Name the limits (4 %, and 13 to 30 %) or say that none is at `link`'s 8.49 %.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"
- **[severity: bug]** vignettes/tuning-method.Rmd:190-193 — "each of the 6 species and life stages with records from at least 10 watershed groups where the fish were found at some sites and not at others" now gives a criterion that a seventh meets. Through `.tune_population()` on the published evidence, rainbow trout rearing has 14,511 visits, 3,742 catches and 132 such groups, more than any tuned key, and no definition was tested for it (`outcomes` status `not_modelled`: `link` did not model it in this build). The old "with enough records" was vague; the new wording is checkable and wrong. The guard compares only the `fitted` keys with the ten, and `RB_rear`'s `groups_both` is NA in the bundle. Restrict the sentence to species and stages `link` models with a stream test.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"
- **[severity: fragile]** data-raw/vignette_method.R:617 (and tests/testthat/test-vignette-data.R:230) — the token does not cover the gate. If `data-raw/access_gate_build.R` is rerun on the same evidence and published run (newer link lifts, or a change to the gate code, which `research/access_gate.md` already plans for visits at a barrier's foot), `wct_gate.csv` changes and the readings do not. The guard still passes, and the article keeps printing the old gate's 1,121 catches and 13 groups. The record already holds what is needed: also require `gate_run$gate_md5` to equal the md5 of `data/tune/access_gate/wct_gate.csv` (equal today), and pin that file in `sources`.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"
- **[severity: fragile]** vignettes/tuning-outcomes.Rmd:335-336 — "a barrier to the species unless fish records or confirmed habitat lie above it": only records of westslope cutthroat lift it. `observation_species` is `WCT` in `parameters_fresh.csv` at 193cb8aa, and `R/lnk_barrier_overrides.R` filters records on it. A rainbow or bull trout record above does not. As written, a reader takes any fish to open the stretch. Say "records of the species".
  - **Rule:** none

## Checked and not findings

- Every other number in the section matches the bundle, `WCT_rear_{tune,summary,groups}.csv` and `data/compare/WCT_rear_checks.csv`: 109 of 317, all six groups with one catch in the Kettle River, 48 % and 22 % for the Elk River, the two and four groups, 1.1 on about 1,392, 577 to 1,121, 6 to 13, and the four checks and their directions. The issue's class counts reproduce from the evidence.
- By the tuning's own one-standard-error rule, 20 % at the pick's flow floor is just outside the close calls (1.14 behind, SE 1.06), and the article does not say so. Nothing it says is false.
- A promotion whose cutthroat pick is not 3, 5.49, 8.49, 15, 20 or 25 % stops `data-raw/vignette_method.R` for every key until `wct_edges` is edited. The plan chose that.
- The outcomes article renders from the source tree in a scratch directory with every guard passing. `test-vignette-data.R`: no failures or errors, two opt-in or absent-input skips. No duplicate chunk labels in either article. The methodology article was not rendered.
- No other sentence in the articles, README, research pages or registers calls this choice untrusted.
- Private text: the diff's added lines were searched for home paths, machine names, addresses, ports and credentials; nothing found.
