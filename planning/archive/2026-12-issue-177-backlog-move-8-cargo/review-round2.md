# Code-check round 2 (#177, backlog move 8)

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all 14 H3s under `## Mechanisms` (tables and evidence blocks skipped), and "Documentation Staleness"; the other 31 headings not read.
- `code-check-r.md`: 32 headings read ("Read-back shape must match write-back shape", "`on.exit()` at a script's top level never fires", "A `data-raw/` script must load the source tree, not the installed package", "Tests that silently do not run", "testthat counts an uncaught error under `error`, not `failed`", "A `skip_if_not()` skips only its own `test_that()` block", "`expect_gt()` and friends take no `info` argument", "`$` on a list partial-matches, so a longer sibling key answers for a missing one", "`modifyList()` can ignore an unnamed or empty list", "`paste()` with a zero-length argument returns length ONE, not zero", "`identical()` on two reader results tests the reader, not the file", "Under `R CMD check`, tests run from a temp dir against the INSTALLED package", "CSV whitespace: `trim_ws` and `strip.white` do not do what the name suggests", "`sort()` and `order()` collate by `LC_COLLATE`, so a canonical form is locale-dependent", "`match()` treats NA as a matchable VALUE, so two unknowns join to each other", "`expect_false(identical(x, y))` cannot fail when the two are different types", "`unlist()` prefixes a `split()` group's name, so reassembling by name silently yields all-NA", "`tolerance` in testthat is RELATIVE, so it pins a published figure far more loosely than it looks", "`[[` on a named ATOMIC vector with an absent key is an error, not `NULL`", "`tempfile()` lives in the session tempdir, so a path printed in an error names a file R is about to delete", "Postgres row order is never fixed unless the query fixes it, so a pick, a float sum and a presence check can each depend on it", "Rscript reads a script as it runs, so never edit a script while a run of it is in flight", "A `pkg::` call in a test passes `devtools::test()` and fails `R CMD check` if `pkg` is undeclared", "Inside a dplyr verb, a column named like a local variable wins", "testthat 3e `expect_message()` returns the condition, not the expression's value", "`system2(stdout = TRUE)` warns on a non-zero exit instead of raising, so a `tryCatch(error =)` around it never fires", "`clusterApply()` returns `NULL` for no tasks, not an empty list", "`c(name = x)` keeps `x`'s own name, so a value from a named vector becomes `name.X`", "`Rscript -e` supplies `--args` itself, so adding your own shifts every argument by one", "A `function(...)` mock hides arguments the real callee no longer accepts", "`tryCatch()` nests its handlers, so a `stop()` in one is caught by a later one", "`ifelse()` with an all-NA test returns a logical vector, whatever `yes` and `no` are"); 104 not read.
- `code-check-shell.md`: 2 headings read ("Paths", "Git plumbing calls whose default answers a different question"); the rest not read.
- `code-check-spatial.md`: no heading's tool, shape or pattern is used by the diff beyond a `SELECT * … LIMIT 0` column probe; none read.

## Guard tokens: what each is computed from against what the guarded code reads

**The score cache's `spec`** (R/tune_run.R:235, R/tune_score.R:168), compared by `.tune_spec_norm(sc$spec[names(spec)])` at R/tune_run.R:258.

| input the cached score depends on | in `spec`? |
|---|---|
| fit, prior_sd, seed, folds, d_floor, extra | yes |
| evidence (visit tables' md5s), gradient column, size/width columns, walk source | yes (`evidence`, `grad`, `cols`, `src`) |
| how the nested check is computed (inner folds from the main fold map, #203) | yes, `nested = "inner_folds"`, a hand-kept constant: a later change to the nested algorithm must bump it by hand |
| the fallback guard (stop under a finite prior instead of a dense refit) | not as its own field; every cache written before #203 lacks `nested` and is rescored, so no pre-guard score can be read back (test-tune_run.R:96–102 proves the missing-`nested` case rescored) |
| the grid (every column) and the population's visit count | compared separately (R/tune_run.R:243–245) |
| scorer code, `n_boot`, `seeds_more`, `seed_boot`, spawner evidence | no (accepted, by design) |
| `workers` | no effect on the result |

`nested` is recorded with `extra = FALSE` too, where no nested check is run: such a cache is rescored for nothing. Cost only, not a defect.

**`.knw_grade_edge_ok(h, cv)`** (R/grade_record.R:162–166, the function opening at 162): from `h$ref_edge` (the `;`-joined string 0320 writes, scripts/0320-tune-run.R:734) and `cv$curve$edge_stream`.

| what the readers rely on | covered? |
|---|---|
| the edge types the grade's reference rate was taken over (`knw_grade_species()`: `ref_rows = seg$edge_type %in% ref_edge`, R/grade_species.R:137) | yes, exactly, in 0320's order |
| the edge types the curve was fitted on | yes |
| the visit-side exclusions of the curve's population (`wb_river`, `wb_wetland`, area range in `.tune_base()`) | no; the grade's segment reference does not apply them, and the old `ref_population` literal never covered them either |
| that the curve file is the grade's own run | not by this check: 0325 finds the curve by file name only (0330 holds the pick and evidence separately at scripts/0330-compare.R:317–318). Edge types are all this check claims |
| a curve that records no `edge_stream` | refused (FALSE), where 0320 and `knw_grade_species()` fall back to `knw_tune_run()`'s default. Only curves from before #72 are affected; every published curve records it (scripts/logs/habitat/20261220_grade_edge_check.txt) |
| `ONLY=thresholds` | not applied (by design, announced) |

Neither token has an uncovered input that this branch's code reads. The rest of this file is prose.

## Findings

- **[bug]** vignettes/tuning-method.Rmd:435–437 (not changed by the branch) — the methodology article's `#bayes` paragraph still says, in the present tense, "Two things should change: the check on the choosing does not fully hold its test data out, and the two models the publishing test compares treat a site from an unfamiliar data set or period differently". The Bayesian-practice article it links on the next line now says both are "fixed in the code from knowledge 0.18.0" (vignettes/tuning-bayesian-practice.Rmd:153–156, verdict "fixed for the next retune"). After the merge the two published articles disagree, and the hub's paragraph is the one that is out of date. The plan's batch 23 named `vignettes/tuning-method.Rmd` among the files it touches. Related, lower stakes: research/README.md:61 still indexes `bayesian_alignment.md` as stating "what #203, #70 and #186 should try", though that file now records #203 as done (research/bayesian_alignment.md:320–325) and no choice keeps the verdict "should change". Editing the Rmd prose does not stale `method.rds`, so the fix stays within the branch's constraints.
  - **Rule:** code-check.md "Documentation Staleness" ; code-check.md "A guard's scope, escape hatches, and remedies"

- **[fragile]** research/exception_evidence.md:17–27 and 54–61 (this hits round 1's fixes (a) and (c)) — the statement of how the pick treats the exception leaves out the exception distance floor. `.tune_pick()` (R/tune_score.R:492–497) moves the recommendation off any pick whose exception distance is under `d_floor` (200 m; inst/method/settings.csv row `d_floor`), whatever its departures. So "keeps it where every such rule departs more often or as often and scores worse" is not the whole rule. The omission matters for the section's own example. Bull trout rearing's best rule, `mad>=0.1|g<=0.2|Q20@D100`, carries a 100 m exception, so the method could never recommend it whichever way the departures tie-break went. "The tie-break dropped an exception the best rule carried for … bull trout rearing" credits the tie-break with what the floor also does. Bull trout rearing's grid gap (0.7) is also measured against a rule the method may not recommend: `.knw_exception_gap()` (R/tune_exception.R:10) takes the best over every rule, under-floor and unconverged rules included, and NEWS.md's and 0320's "the best rule" inherit that definition. On the published run the floor moves no pick: every key's `pick` equals its `recommended` (data/tune/*_tune.csv), so no number in the table is wrong. The defect is in what the sentences say the method does.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" (compression drops the condition that made it true)

- **[fragile]** research/exception_evidence.md:10–15 and the bull trout spawning table row (line 49) — the opening sorts bull trout spawning with "no case for it worth a departure from `default`". Yet its grid gap (4.19) exceeds its SE (4.05), so its best exception-free rule `width>=2|g<=0.13|none` lies outside the one-SE region (`in_region` FALSE in data/tune/BT_spawn_tune.csv). Steelhead, whose gap is under one SE (24.5 against 27.6), is said to "lean towards it". By the grid alone, bull trout spawning favours the exception more than steelhead does. The same paragraph says bull trout spawning's region holds one exception-free rule "which departs from `default` as often as the recommended rule and scores worse". That is true, but of a different rule from the one the table's "best with no exception" column names for that row: the region's rule is `width>=1.5|g<=0.13|none` (418.17, 2 departures). A reader pairs the table's rule with its "1 of 97" and reads the gap as within the region.
  - **Rule:** none

- **[fragile]** vignettes/tuning-bayesian-practice.Rmd:391–392 — "it moves that curve's score by about a hundredth". The move is 0.0127 deviance units on a score of 1,546.05, a relative 8 × 10⁻⁶ (data/tune/exception/exception_evidence.csv, westslope cutthroat row). "A hundredth" carries no unit, and a reader of a public article will take it as one percent (about 15 units), roughly a thousand times the real change. research/bayesian_alignment.md:323 says the same thing correctly ("moves by 0.013").
  - **Rule:** none

Index, diff and changed files read from file.
