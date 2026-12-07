# Code-check round 2 of #232 (HEAD 279dbba1)

## Checklist read

- `code-check-python.md`: in full (the diff has no Python; read as required).
- `code-check.md`: the prose of all fourteen H3s under `## Mechanisms`, table rows skipped.
- `code-check-r.md`, by heading (17 read): "Read-back shape must match write-back shape"; "Tests that silently do not run"; "testthat counts an uncaught error under `error`, not `failed`"; "A `skip_if_not()` skips only its own `test_that()` block"; "`$` on a list partial-matches, so a longer sibling key answers for a missing one"; "`nzchar(NA)` is TRUE — non-empty checks silently pass NA"; "`paste()` with a zero-length argument returns length ONE, not zero"; "`strsplit()` drops a trailing empty field, so a trailing separator vanishes"; "`identical()` on two reader results tests the reader, not the file"; "Under `R CMD check`, tests run from a temp dir against the INSTALLED package"; "CSV whitespace: `trim_ws` and `strip.white` do not do what the name suggests"; "`sort()` and `order()` collate by `LC_COLLATE`, so a canonical form is locale-dependent"; "A scalar helper called from `glue()` or `mutate()` recycles instead of erroring"; "`deparse(body(f))` excludes formal defaults, so a body scan cannot see a default"; "`match()` treats NA as a matchable VALUE, so two unknowns join to each other"; "R's `yaml` returns a mixed int/float sequence as a list, not a numeric vector"; "`ifelse()` with an all-NA test returns a logical vector, whatever `yes` and `no` are". The rest, about 130, were not read: they cover tools this diff does not use.
- `code-check-shell.md`: no heading read (the diff has no shell code), about 85 not read.
- `code-check-spatial.md`: no heading read (the diff has no spatial code), about 120 not read.

Index, diff and changed files read from file.

## What the pins cover

Every input the generator reads for a page (`.knw_report_facts()`, `.knw_report_render()`, `.knw_checks_eval()` and the block), set against the pins table that `.knw_report_pins()` writes:

| input the page reads | read by | pinned |
|---|---|---|
| `data/tune/<key>_{summary,tune,honest,grades_record}.csv` | facts, render, checks | yes, whole file |
| `data/tune/<key>_smoke.csv` | checks (`smoke`) | yes, whole file |
| `data/compare/<key>_{compare,change,checks}.csv` | facts, checks | yes, whole file |
| `data/thresholds.csv`, the key's rows | facts | yes, its rows (`.knw_rows_md5`) |
| `inst/method/baselines.csv`, the key's rows | facts | yes, its lines, or the header alone (fix 2) |
| `data/life_history_timing.csv`, the species' rows | facts | yes, its lines |
| `data/literature_evidence.csv`, the cited rows | block | yes, those lines |
| `data/compare/floodplain.csv` (the key's rows' `tune_run`) | facts | yes, whole file (fix 1) |
| `vignettes/tuning-<page>.Rmd`, whether it exists | render | yes, `exists` yes/no (fix 1) |
| `inst/method/checks.csv`, `inst/method/settings.csv` | checks, render | yes, whole file |
| the block's `sources` (`ch_rear_verdict.csv`, `chinook_rearing.rds`) | block | yes, whole file |
| `research/tuning/blocks/<page>.yml` | block | yes, whole file (path built from parts, fix 9) |
| `R/tuning_report.R`, `R/checks_register.R` | the generator's code | yes, whole file (fix 1) |
| **`R/rows_md5.R`** (`.knw_rows_md5()`, which computes the thresholds pin) | the generator's code | **no** |
| the installed `yaml` package and R's `format()`, `formatC()` and `signif()` | how the block is parsed and numbers printed | no (no package or R version on the page) |
| `data-raw/tuning_reports.R` | the runner only: it picks the keys and copies the files | no; it adds no content |
| `data/tune/<key>_seeds.csv` | nothing the generator reads | pinned, though not read (an extra pin; harmless) |

The README's inputs (`data/compare/compare.csv`, every summary, the tuned keys' grade records and check tables, `blocks/_opening.md`) are unpinned, as accepted. The only file the page's code runs that the pins leave out is `R/rows_md5.R`. Any change to it that changes its output changes the thresholds pin printed on the page, so the regenerate test still catches it; the page can never be stale because of it. The gap is in what CLAUDE.md and the page claim the pins hold (finding 3), not in staleness.

Tests run in a detached worktree at HEAD: `test-tuning-report.R` (16 blocks) and `test-checks-register.R` (6 blocks), no failures, no errors, no skips; so every committed page equals a fresh run, and every pin equals its file.

## Findings

- **[severity: fragile]** R/tuning_report.R:165-184 (`.knw_report_literals()`, fix 8), and CLAUDE.md:113-114 ("A block's prose holds a number only as a placeholder, `{expression}` over the facts") — the fix flags numeric literals inside a placeholder, but a digit typed in a string literal inside a placeholder still passes and is printed as typed. I probed this on the test fixture (`fixture_block(walk = ...)`), and each of these generated a page with no refusal: `{"0.75"}` printed `0.75`; `{paste0("7", " %")}` printed `7 %`; `{rule("mad>=0.5|g<=0.07|none")}` printed `MAD ≥ 0.5 m³/s, gradient ≤ 7 %, no near-a-river allowance`. The last uses the generator's own `rule()` formatter, which takes a rule string by design. A rule string, or any other typed number, can therefore enter a page without a table behind it, which is what round 1's finding 8 set out to close. Here the walker that reads the parse tree is itself the escape: `is.numeric(x)` cannot see a number held in a character constant. To close it, have the walker refuse any character constant containing a digit, outside the arguments of `lrow()` and `yr()`.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" ; code-check.md "A fixture that cannot reach the failure mode"

- **[severity: bug]** CLAUDE.md:117-119 ("…and withholds floodplain hectares until `data/compare/floodplain.csv` names a tuning run") — after fix 3 this sentence is wrong in two ways. First, the condition is now that every one of the key's rows names *this* summary's tuning run, not that the file "names a tuning run". Second, the generator never prints floodplain hectares. When the condition holds, `.knw_report_render()` (R/tuning_report.R:605-607) prints "The rows of `data/compare/floodplain.csv` for this key name this tuning run; this page does not yet print their hectares." So "withholds … until" promises hectares that no code path prints. Round 1's finding 3 flagged this same promise, and fix 3 changed the code without changing the sentence. The page's own sentence (R/tuning_report.R:609-610) says "new rows need a comparison and a promotion", implying that once the rows name the run, the hectares will appear. That is untrue for the same reason. Both sentences should say what the code does: the hectares are not printed, and the page says whether the key's rows are this run's.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" ; code-check.md "Written data outlives the fix"

- **[severity: fragile]** CLAUDE.md:119-120 ("pins the md5 of every file it reads, its generator's code among them"), R/tuning_report.R:346-347 (the comment on `.knw_report_pins()`), and research/tuning/blocks/_opening.md and research/tuning/README.md ("the md5 of every file the page is generated from") — `R/rows_md5.R` is generator code that every page runs (`.knw_rows_md5()` at R/tuning_report.R:358), and it is not pinned. Two script headers also miss inputs that fix 1 added. The `INPUT:` header of data-raw/tuning_reports.R:3-6 does not list `data/compare/floodplain.csv` or the article's existence under `vignettes/`. And the CLAUDE.md sentence names neither of them nor the block's `sources`. None of this can leave a page stale (see "What the pins cover"), but the quantifier is the claim round 1's finding 1 was about, and it is still one file short. Pin `R/rows_md5.R`, or narrow the sentence to name the two R files.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" ; code-check.md "One fact derived twice"

Fixes 2, 4, 5, 6, 7 and 9 were checked and are sound. Fix 2: a key with no baselines rows hashes the header, and the test covers it. Fix 4: a NULL element stops through both `$` and `[[`, and `list(link_tuned = NULL)` keeps the element, so the test reaches it. Fix 5: rows 12 and 40 are CH rearing `rear_gradient_max` `max` 5 %, and their quotes support "no potential" (row 40) and "excluded … based on expert opinion" (row 12). The 5 to 10 % span covers every `bound = max` CH rearing gradient-limit row except row 46 (3.5 %), whose note says it is the sampled range, not a limit. Fix 6: "other tuned keys" now matches the seven keys that have a `_tune.csv`. Fix 7: the README's refusal matches the page's. Fix 9: the block's pin path is built from parts.
