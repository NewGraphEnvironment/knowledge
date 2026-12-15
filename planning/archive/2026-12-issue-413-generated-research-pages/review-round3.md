# Code-check round 3 of #413

## Checklist read

- code-check-python.md: in full (nothing in this diff is Python).
- code-check-r.md, by heading: "A `data-raw/` script must load the source tree, not the installed package"; "Tests that silently do not run"; "testthat counts an uncaught error under `error`, not `failed`"; "A `skip_if_not()` skips only its own `test_that()` block"; "`expect_gt()` and friends take no `info` argument"; "`paste()` with a zero-length argument returns length ONE, not zero"; "`ifelse()` with an all-NA test returns a logical vector, whatever `yes` and `no` are"; "`nzchar(NA)` is TRUE"; "`match()` treats NA as a matchable VALUE"; "`identical()` on two reader results tests the reader, not the file"; "`tolerance` in testthat is RELATIVE"; "Verify a float-formatting fix in its consumer, not through `as.numeric()`"; "R's `yaml` returns a mixed int/float sequence as a list"; "`sort()` and `order()` collate by `LC_COLLATE`"; "CSV whitespace: `trim_ws` and `strip.white`"; "A `for` loop that builds `aes()` captures the loop variable lazily" (for the `for (v in ...)` closure in the test). 16 read; the rest (about 130) not read, none matching a tool or shape in this diff.
- code-check-shell.md, by heading: none read; the diff has no shell code. All about 77 not read.
- code-check-spatial.md, by heading: none read; the diff has no spatial code. All about 100 not read.
- code-check.md: the prose of every H3 under `## Mechanisms` (14); and under the other sections "Documentation Staleness", "An assertion that matches an interpolated value cannot see the claim around it", "A pluralisation marker takes the quantity of whatever was substituted last". 17 read; the rest not read.

Index, diff and changed files read from file.

## The mechanism behind rounds 1 and 2

The block prose and the generator were written for one key, chinook rearing, and carried to bull trout. Each finding so far was a sentence or a code path resting on something true of chinook's data or chinook's cited rows that nobody checked for the new key:

- every group has km under `default`, so `change_pct` is finite;
- every pick carries the allowance;
- three figures print every threshold as held;
- a search row covers every source its paragraph cites;
- electrofishing catches only juveniles.

Where an expectation exists, it tests a narrower proxy than the sentence states. Examples: a row's `bound` or `parameter` where the sentence names "every source", or `ddev > 0` where the sentence says "best". The fix each time was to the one sentence, not to the assumption, so the same assumption remained wherever else it was used.

The places in this diff that assumption reaches, each checked:

| place | verdict |
|---|---|
| rearing walk, "juvenile bull trout were caught" (chinook's template wording) | **fails**, finding 1 |
| rearing prior, "No source sets a floor in mean annual discharge (row 124)" | **fails**, finding 2 (the same as round 2's spawning finding, left in the rearing block) |
| spawning prior, "a search of the bull trout sources found no reach-scale limit (row 70)" | holds as worded. Row 70's list omits Bustard & Schell 2002 (rows 188/189), but the clause before it ("These are gradients where spawning was found, not limits") covers the cited rows, and the expectation tests it on their `bound`. Row 188's quote is a range of "all spawning sites", not a limit |
| spawning prior, "none of the rows cited here sets a value for nearness to a river" | holds. The test reads `parameter`, a proxy. I read all seven rows' quotes: none gives a distance to a river |
| spawning walk, the definition of spawner evidence ("coded spawning or spent, or mature in August to October") | holds against `knw_spawner_evidence()` (SP/ST at any date, M in months 8–10) |
| generator, the spawning Evidence paragraph ("each a visit that caught bull trout and maturity-coded at least one of its fish") | holds against `.tune_population()` and `knw_spawner_evidence()` (`S` is NA unless a fish was coded) |
| `inst/method/checks.csv` `curve_gate`, "the curve fitted at the pick" | holds against `knw_tune_run()`'s documentation and its `knw_tune_curve(d, pick, ...)` call |
| generator, `change_pct` blank/Inf, graded km NA, an allowance gain without an allowance, a blank threshold, blank timing dates, a check value of NA | each refused or worded, and each tested in `test-tuning-report.R` (27 expectations, 0 failures, 0 errors, 0 skips, run in a scratch worktree at HEAD) |
| `.knw_fmt_held` on thresholds and baselines | holds for values read from CSV (`format(digits = 15)` returns what the CSV holds) |
| `research/bt_spawning.md` status, "carry spawner evidence at the rate the rest do … the pick is link's `default` itself" | holds: 21.1 % against 21.0 %, and `rule_196` is `width>=2|g<=0.0549|none` |
| left references to `research/bull_trout_tuned.md` | none outside `planning/` and the pointer itself |

## Findings

- **[severity: bug]** research/tuning/blocks/bull_trout_rearing.yml:14 (printed in research/tuning/bull_trout_rearing.md, "In plain words"). The rearing walk says the tuning predicts "where juvenile bull trout were caught by electrofishing". The response is `U <- as.integer(d$present)` (`R/tune_run.R`, `.tune_population()`), which means any bull trout caught, with no size or maturity filter (`R/fdis_species.R`: present "when a code that counts as it was caught").
  - The wording comes from the chinook block, where it holds: electrofishing catches no adult Pacific salmon (`R/spawner_evidence.R`'s own documentation says so).
  - It does not hold for bull trout. Electrofishing catches adult bull trout: the spawning key's population is 604 visits that caught bull trout and maturity-coded one of its fish, and 111 of them carried spawner evidence (adults coded mature in August–October, or spawning or spent). All of those visits count as catches in the rearing response.
  - So the page claims a juvenile response that the code does not compute, and no expectation tests it. The fix is wording that matches the code ("where bull trout were caught"), or a juvenile filter in the response, which would be a retune.
  - **Rule:** none

- **[severity: bug]** research/tuning/blocks/bull_trout_rearing.yml:35 (printed in research/tuning/bull_trout_rearing.md, "Life history and prior"). "No source sets a floor in mean annual discharge ({lrow(124)})" cites row 124. Row 124 reads "Same search as spawn_mad_min", and row 123 lists that search: mcphail_baxter1996, rieman_mcintyre1993, dunham_chandler2001, isaak_etal2015, the Hagen reports, the BC 2023 plan, porter_etal2008, gill2006 and obrien1999.
  - Two of the sources this same paragraph cites are not in that search: Trotter 2000 (row 98) and Bustard & Schell 2002 (row 190).
  - "No source" therefore claims more than the cited search row read. This is the same defect round 2 fixed in the spawning block's "none gives a limit", left in the rearing block. No expectation tests it.
  - Possible fixes: scope the sentence to the search ("a search of … found no floor"), or extend row 124's search to the cited sources and read them first.
  - **Rule:** none

/Users/airvine/Projects/repo/knowledge-413/planning/active/review-round3.md
