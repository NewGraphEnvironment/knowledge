# Plan review for #500, 2026-12-23

Blockers raised: 0
Owner forks: 0

A `Plan` agent read the draft plan against the issue, both articles, the tests and chef's source at 0.4.3. Each finding was
checked before it was folded.

| finding | checked by | verdict |
|---|---|---|
| Gap 1: without `row.names = FALSE` the width minimums land on the wrong columns | `vapply()` over a character vector names its result; both articles pass it today | folded, Phases 2 and 3 |
| Gap 2: the issue column's filter lists raw HTML | opened the filter in the probe page: it lists `<a href=...>` text | folded: plain numbers, gap filed in chef |
| Gap 3: `issue()` writes markdown and `esc()` makes no code | read both helpers and `code_html()` | folded, Phase 3 |
| Gap 4: the shared table-footnote rule in `CLAUDE.md` contradicts the plan | it sits below the generated marker | folded, Phase 5 |
| Gap 5: `NEWS.md` has no development heading | it opens on 0.21.0 | folded, Phase 5 |
| Gap 6: no tool named for the setting column's floor | lt exports `lt_css()`; chef documents piping lt functions | folded, Phase 3 |
| Ordering 1: the "after" build needs the branch installed | pkgdown reads the installed package | folded, Phase 4 |
| Assumption 1: only part of the settings leaves the static page | `detail()` prints each step's settings as HTML | folded, the decision corrected |
| Assumption 2: 13 px is new for two of the three tables | both are plain `kable()` with no size | folded, the decision corrected |
| Assumption 3: no `.lintr` in the repo | no such file | folded, Phase 5 |
| Scope 1: two table styles in one article | planned: the other tables stay, as the backlog says | no change; named in the pull request |
| Acceptance 1: "near 431 px" has no bound | body rows measured alone: 821 px before, 509 px in the probe | folded, 520 px or less |
| Acceptance 2: the whole-page scroll check already passes | page width equals the window before and after | folded: the table's own scroll |
| Acceptance 3: the reading-line guard cannot see a wrong cell | the guard pools every rule | folded: a cell-by-cell comparison |
| Acceptance 4: the kilometre edge is untested | the two wordings differ at 1,000 m | folded, Phase 1 |

## Files the plan names

R/rule_short.R
R/tuning_report.R
tests/testthat/test-rule_short.R
tests/testthat/test-vignette-data.R
tests/testthat/test-tuning-report.R
DESCRIPTION
NEWS.md
CLAUDE.md
_pkgdown.yml
.github/workflows/pkgdown.yaml
vignettes/tuning-outcomes.Rmd
vignettes/tuning-method.Rmd
inst/method/settings.csv
inst/vignette-data/method.rds
