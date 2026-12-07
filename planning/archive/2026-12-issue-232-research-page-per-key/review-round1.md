# Code-check round 1 (#232)

## Checklist read

- code-check-python.md: in full (no Python in the diff).
- code-check-r.md: read by heading: "`$` on a list partial-matches, so a longer sibling key answers for a missing one", "`[[` on a named ATOMIC vector with an absent key is an error, not `NULL`", "`paste()` with a zero-length argument returns length ONE, not zero", "`nzchar(NA)` is TRUE — non-empty checks silently pass NA", "`sort()` and `order()` collate by `LC_COLLATE`, so a canonical form is locale-dependent", "Regenerated binaries churn git even when nothing changed", "Tests that silently do not run", "A `skip_if_not()` skips only its own `test_that()` block", "Under `R CMD check`, tests run from a temp dir against the INSTALLED package", "A `data-raw/` script must load the source tree, not the installed package", "`on.exit()` at a script's top level never fires", "`tempfile()` lives in the session tempdir, so a path printed in an error names a file R is about to delete", "R's `yaml` returns a mixed int/float sequence as a list, not a numeric vector", "CSV whitespace: `trim_ws` and `strip.white` do not do what the name suggests", "`ifelse()` with an all-NA test returns a logical vector, whatever `yes` and `no` are", "`file(open = \"wb\", encoding = )` does not re-encode on write" (16 read; the rest, about 125, not read: no DBI, spatial, arrow, plotting or HTTP in the diff).
- code-check-shell.md: by heading: none read (the diff adds no shell); all not read.
- code-check-spatial.md: by heading: none read (no spatial code); all not read.
- code-check.md: Mechanisms prose read for "A guard that fails toward pass", "A fixture that cannot reach the failure mode", "A proxy is not the property", "Verification that reads its own output" and "A guard's scope, escape hatches, and remedies"; the other nine mechanisms and the standalone rules by index line only.
- Index, diff and changed files read from file.

## What the pins cover (asked first)

The page's pins table (`.knw_report_pins`, R/tuning_report.R:314-343) set against everything the page's generator reads
(`.knw_report_facts`, `.knw_report_render`, `.knw_checks_eval`):

| input the page's generator reads | where | pinned? |
|---|---|---|
| `data/tune/<key>_summary.csv`, `_tune.csv`, `_grades_record.csv`, `_honest.csv`, `_smoke.csv` | facts; register | yes, whole file |
| `data/tune/<key>_seeds.csv` | nothing reads it (the register's seeds checks read the summary) | yes (pinned, unread) |
| `data/compare/<key>_compare.csv`, `_change.csv`, `_checks.csv` | facts; register | yes, whole file |
| `inst/method/checks.csv`, `inst/method/settings.csv` | register; render (`setting()`) | yes, whole file |
| `data/thresholds.csv` (key's rows) | facts | yes, rows |
| `inst/method/baselines.csv` (key's rows) | facts | yes, rows (but see finding 2) |
| `data/life_history_timing.csv` (species' rows) | facts | yes, rows |
| `data/literature_evidence.csv` (cited rows) | facts | yes, rows |
| block `sources` (`ch_rear_verdict.csv`, `chinook_rearing.rds`) | facts | yes |
| the block `.yml` | everything | yes |
| `data/compare/floodplain.csv` (existence and header) | facts, `fp_named` (line 268-269); decides a paragraph | **no** |
| `vignettes/tuning-<page>.Rmd` (existence) | render, `has_article` (line 440); decides the figures sentence and its link | **no** |
| `R/tuning_report.R`, `R/checks_register.R`, `R/rows_md5.R` (the formatting, the refusals, the page text itself) | the generator | **no** (no md5 of the code or the knowledge commit) |
| yaml's and R's version (`format()`, `formatC()`) | formatting | no (context) |

The README is generated from inputs no pin names at all: every `data/tune/*_summary.csv`, `data/compare/compare.csv`,
every tuned key's summary/honest/smoke/checks tables (through `.knw_checks_eval`) and `blocks/_opening.md`; it has no
pins table. The regenerate-and-compare test (test-tuning-report.R:194-206) does cover every input, code included, because
it reruns the generator; but it is skipped wherever `research/tuning/README.md` and `data/` are absent, which is every CI
run (R CMD check builds without `data/` and `research/`; pkgdown.yaml runs only test-pkgdown-navbar.R from source), so the
staleness guard fires only on a developer's `devtools::test()`. The pins test (208-225) recomputes the pins with the same
function that wrote them, so it holds the page to `.knw_report_pins`, not to the set of inputs.

## Findings

- **[severity: fragile]** R/tuning_report.R:313-343, research/tuning/blocks/_opening.md:13, CLAUDE.md (new `research/tuning/` bullet, "pins every source's md5") — The pins table is described as "what a page is pinned to" and, in the opening and CLAUDE.md, as "every source's md5", but two inputs that change the page's text are unpinned: `data/compare/floodplain.csv` (its header decides whether the "Floodplain hectares are withheld" paragraph is printed) and the existence of `vignettes/tuning-<page>.Rmd` (decides the "until then they are the article's, <link>" clause), and the generator code itself carries no md5 or commit. A page can change with every pin identical (add a `tune_run` column to floodplain.csv, or rename the vignette), so the pins cannot be read as the page's provenance; only the regenerate test, which never runs on CI, catches it. Either pin them (floodplain.csv's header, the vignette path's presence, the knowledge commit or the generator's md5) or narrow the prose to "every table's md5".
  - **Rule:** code-check.md "A proxy is not the property" ; code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: bug]** R/tuning_report.R:325 with R/rows_md5.R:8 — `.knw_report_pins` pins `inst/method/baselines.csv` through `.knw_rows_md5()`, which stops ("has no <sp> <st> rows") when the key has no baselines rows. Only CH and GR have rows (CH rear/spawn, GR rear/spawn), so the pages the block and CLAUDE.md say come next (BT rear and spawn, CO, ST, WCT) cannot be generated: the generator stops in the pins before rendering, though `.knw_report_render` (lines 475-484) has a branch written for exactly that case ("holds no row for …"), which is therefore unreachable. The timing pin (lines 326-329) handles the empty case through `.knw_lines_md5()` with a header-only hash; baselines needs the same.
  - **Rule:** code-check.md "Zero-length, empty, and unset are three different things"

- **[severity: fragile]** R/tuning_report.R:264-269, 564-567; CLAUDE.md (new `research/tuning/` bullet: "withholds floodplain hectares until `data/compare/floodplain.csv` names a tuning run") — `fp_named` is TRUE when floodplain.csv merely has a `tune_run` column, whatever run it names; and when it is TRUE the page prints nothing about floodplains at all (no hectares, no note, no check that the run is this page's). So the first floodplain table carrying a `tune_run` column, of any run, silently drops the withheld note and the page says nothing, while CLAUDE.md promises the hectares follow once the file names a run. The presence of a column stands in for "names this run".
  - **Rule:** code-check.md "A guard that fails toward pass" ; code-check.md "A proxy is not the property"

- **[severity: fragile]** R/tuning_report.R:277-279 with R/checks_register.R:131-140 — the strict `$` makes a misspelt fact an error, but a fact that is present and NULL is not: `facts$link_tuned`, `facts$flow` and each `facts$without$*` are NULL when the key has no such rule (lines 228-229, 171-176), and `$` on NULL returns NULL without dispatch. So an expectation such as `all(facts$flow$grad_max > x)` returns TRUE vacuously, the exact case the test at test-tuning-report.R:146-150 exists to rule out. Probed: `.knw_report_env(list(flow = NULL, lit = list()))` evaluates `all(facts$flow$grad_max > 99)` to TRUE. Chinook rearing has all of them, so today's page is unaffected; every current fitted key's summary names a `rule_link_tuned` and a `rule_recommended_flow` too, so the live exposure is `facts$without$*`, which the render itself expects can be NULL ("none in the grid", line 516), and any key a later run leaves without a flow pick. Drop NULL facts from `facts` (so `$` on the name stops) or make the strict accessor refuse a NULL value.
  - **Rule:** code-check.md "A guard that fails toward pass" ; code-r: none

- **[severity: bug]** research/tuning/blocks/chinook_rearing.yml:25-32 (page line 21) — the prior says "The gradient limits run from Agrawal's 8 % … through Woll et al.'s 7 % … and the 6.5 % above which Beamer et al. found no juvenile chinook … to Partridge and Platts' 10 %" and concludes "a gradient limit between 7 and 10 %". The range it concludes excludes a value it has just cited (Beamer's 6.5 %, row 45), and the page's own baselines table two paragraphs later grounds `default`'s 5.49 % on rows 12 and 40, 5 % limits from Cooney and Holzer 2006 and from Woll 2015's same juvenile table (row 40, p. 39) that the prior cites for the 0.5 m³/s floor (row 412); row 120/57's "very low IP value > 3.5%" is quoted too. The archived page this replaces said "between 3.5 and 10 %". The 7 is `facts$lit$r37$value_max`, chosen in the block, so the number is "from a table" but the claim is not what the cited rows support.
  - **Rule:** none

- **[severity: bug]** research/tuning/blocks/chinook_rearing.yml:50 (page line 107) and CLAUDE.md (new `research/tuning/` bullet, "the other six fitted keys follow") — "the other six fitted keys' pages follow this one": the summaries hold six fitted keys in all, chinook rearing among them (README: "6 fitted, … 1 underpowered"), so five others are fitted; the sixth page key, WCT_rear, is `underpowered`. The word escapes the digit check because it is spelt out.
  - **Rule:** none

- **[severity: fragile]** R/tuning_report.R:639-672 — the README reads `data/compare/compare.csv`'s `ALL` row and each key's `_checks.csv` with none of the refusals the page applies (lines 194-222): it never compares `compare.csv`'s `tuned_rule` or `config_sha` with the summary's `rule_recommended` or the grade record. A by-key promotion or a stale `compare.csv` would put one rule's words beside another rule's km in the README's row, with the test passing (it regenerates from the same tables). The refusal lives in one of the two readers of the same tables.
  - **Rule:** code-check.md "A fix lands in one of two callers that share a harness"

- **[severity: fragile]** R/tuning_report.R:144-157, 446 — the digit guard stands in for "every number on a page is read from a table" (header comment, lines 3-5) but cannot see two routes: a placeholder holding a literal (`{0.75}` or `{num(0.75)}`) is removed before the scan and printed as a number (probed: `.knw_report_digits()` returns nothing for "It is {0.75} m."), and `title` is printed (`# <title>`) but is neither scanned nor filled. Neither occurs in today's block.
  - **Rule:** code-check.md "A proxy is not the property"

- **[severity: fragile]** R/tuning_report.R:338 — the block's pin path is made by `sub(paste0("^", normalizePath(root), "/"), "", …)`, a regex built from the checkout's absolute path. A path holding `(`, `[`, `+` or `?` does not match itself, so the pin's source becomes the absolute path, home directory included, written into a tracked page of a public repo (the pins test would then fail on the md5 lookup, but `tuning_reports.R` writes it first). Strip the prefix with `startsWith()`/`substring()` or `fixed = TRUE`.
  - **Rule:** none

Checked and holding: the comparison totals come from the `ALL` row; gained − lost = tuned − default (−17,145 km); the change
table's rows sum to the ALL row's gained and lost km; region 102 rules, all MAD with the exception, gradients 7–30 %,
floors 0.1–1 m³/s; the evidence rates (14.1 %/1.1 %, 7.2 %/2.0 %) equal `n_detect_in / n_in` and the complement; the
nested folds won (4 of 5); the bundle's wetland and grade numbers; the seven literature rows' eight fields and quotes;
both new test files pass (69 and 61 expectations, no skips) and a regeneration in a clean worktree is byte-identical.
