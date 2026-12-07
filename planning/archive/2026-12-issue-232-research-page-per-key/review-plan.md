# Plan review of #232 (backlog move 13: one research page per key), 2026-12-07

Blockers raised: 3
Owner forks: 1

A read-only Plan reviewer read `task_plan.md` and `findings.md` against #232, #211, #90, #64 and the code the plan
names, and changed no file. Each finding below was probed in the parent session before it was folded or declined;
"probed" names what was run. Counts are of what the review raised, before anything was folded.

## Blockers

1. **`.knw_rows_md5()` cannot pin cited rows.** It hashes every row of one `species_code` and `stage`, and the
   literature, registry and timing tables carry `life_stage`. Probed: read `R/rows_md5.R`; the columns of the three
   tables. **Folded:** Phase 2 names `.knw_lines_md5(path, rows)`, leaves `.knw_rows_md5()` unedited, and says which
   function pins which table.
2. **The season of flow has nothing to read for chinook rearing, and the plan named two sources.** The timing table
   has 14 chinook rows in four groups and no rearing row; the window-flow verdict is in
   `data/tune/flow_window/ch_rear_verdict.csv`, which the facts did not read. Probed: counted the timing rows by
   group and stage; read the verdict table and `research/chinook_window_flow.md`'s status line. **Folded** as a
   decision of the plan: the template prints what the timing table holds, or "no timing row"; the chinook block
   states the window-flow result over the verdict table as a declared source, with an expectation.
3. **A cited literature row's expected content was the five fields that do not identify a row.** Probed: 25 of the
   116 chinook rearing rows sit in 10 groups sharing all five; 4 still share them with the two values and the unit.
   **Folded:** expected content is the eight fields, compared as strings, and the md5 of the row's line; the test
   swaps a cited row for its twin.

## Acceptance

4. **The pins test fails toward pass** (a digit edited in the page, a block changed and not regenerated, a changed
   direction or template leave the pins intact). Inference from the plan's text; accepted. **Folded:** the test
   regenerates every page and the README and compares bytes; the pins gain the block's and the register's md5.
5. **Two runs in one session can hardly differ.** **Folded** into finding 4's test, with determinism rules for the
   renderer (radix sort, sorted non-recursive listings, one number formatter, UTF-8 with `\n`). The claim that it
   runs on CI was dropped: the real-tree test skips there.
6. **Phase 4's closing grep could not return the list expected** (the archived path contains the old name;
   `planning/active/` matches until the archive). **Folded:** the expected hits are listed file by file.
7. **"Change one cell" named no cell and no refusal.** **Folded:** Phase 3 names three mutations and the refusal
   each must trip, and says a changed `accessible_km` is caught by the regenerate-and-compare test, not the
   generator.
8. **The new tests skipped everywhere CI runs.** Probed: `.Rbuildignore` drops `data`, `research`, `scripts`.
   **Folded:** the logic runs on fixtures in a temporary root; only tests of the real tables and pages skip. The
   reason given for open decision 2 was corrected.
9. **The digit rule misses number words, and a predicate over a misspelt fact passes** (`all(x$sumary$a == 2)` is
   `TRUE`). **Folded:** an unknown fact name is an error, a result that is not one `TRUE` refuses, the test has a
   misspelt name, and the plan states the digit rule's limit.

## Gaps

10. **BT spawning has one of the comparison's two checks.** Probed: `data/compare/BT_spawn_checks.csv` holds three
    `bcfishobs_outside` rows only. **Folded:** an absent check is `NA`, printed "not run for this stage"; the
    difference row is read through `tuned_structure`.
11. **`inst/NOTICE.md` names "the maps in `research/fig/`".** Probed: lines 14 and 15. **Folded** into Phase 4.
12. **`data/thresholds.csv` was not a source**, though it publishes the region by component and the 1.96 SE pick.
    Probed: `CH_rear_v1`'s four rows. **Folded:** the facts read it, refuse a `rule` that is not the summary's pick,
    and print it as published.
13. **What a run mismatch can compare was not stated.** **Folded:** the comparisons are listed, and the page says a
    comparison of the same rule on the same link commit from another tuning run cannot be told apart.
14. **The 22 summaries are not one shape.** Probed: 18 files have 48 columns, the four `KO` and `RB` files 69.
    **Folded:** each is read on its own; the status counts are read from the summaries in the test.
15. **Two flow floors for link on one page** (the baseline's 0.5 `proposed`, the run's 0.28). **Folded:** one
    generated line says which link version each value comes from.
16. **Parts left for the builder to define.** **Folded:** "the best rule without each part" is defined three ways;
    `table` became `tables`; the README's opening has a home; the seven stems are listed; `d_floor` joined the keys.
17. **Hazards not warned about** (YAML scalars read as logicals, integers and `NULL`; a `#` truncating a line;
    `read.csv` reading a sha as a number; the summary rounded to 4 decimals and the fold tables to 6; blank `pass`
    cells; two-dot `git diff`). **Folded** into Phases 1 and 2 and the validation list.
18. **Two tables across keys will exist.** Probed: `research/habitat_thresholds_tuned.md` line 36. **Folded:** one
    sentence there names the generated table as the one held to the tracked tables.

## Ordering

19. **Phase 2's test needed a block Phase 3 writes.** **Folded:** a fixture block.
20. **The claim walk came after the template was fixed.** **Folded:** the walk opens Phase 2, and a kept claim gets
    a table through the block's declared sources.
21. **The README was written before it was specified, and Phase 5's "test first" could not fail.** **Folded:** the
    table across keys and its test, and the pins, are in Phase 2.
22. **The move and the pointer in one commit break `git log --follow`.** Inference from git's rename detection;
    accepted as cheap. **Folded:** two commits.

## Assumptions

23. **Which way a check points is a verdict, and one is already published.** Probed: the chinook article's
    `other-checks` chunk (lines 360 to 378) prints "Points to" for the seeds and nested selection. **Owner fork:**
    written as open decision 3, with the eleven proposed rows in Phase 1, the article's readings reused, the
    exact-rule seed count and bootstrap share `reported`, and "how firm" a list with no score.
24. **Two decisions change what the issue records.** (a) The whole old file moves, where Al's decision names the
    record from line 232 on. **Kept as decided,** with the reason stated in the plan: lines 1 to 231 give #73's 13 %
    pick and the published run gives 9 %, the move is a superset of the decision, and nothing is deleted. (b) The
    counts only the ignored visit tables hold were dropped. **Folded instead of dropped:** a block may declare the
    chinook bundle as a named, pinned source, which is what #211 asked ("name the source").
25. **The open decisions are nearly settled already.** Probed: #90 records the `<species>_<stage>.md` layout as
    decided on 2026-10-26; #211's finding says "under `inst/method/`". **Folded:** both are written as
    confirmations. They stay open because #232's body leaves them for the gate.

## Scope

26. **The figures split is sound.** No remaining phase reads a figure, and the chinook bundle pins the tables the
    page reads. **Kept,** under the rule in #232's body. **Folded:** the split issue names #64's "one map" and #90
    item 5; #211's "Decided" line gets a dated note; Phase 1 is named as the further cut.

## Checked and true

All 17 stability columns exist in the seven summaries; the settings keys named exist; no new settings row leaves the
methodology bundle, its tests and the alignment check untouched (so `R/tune_run.R`, `R/tune_score.R` and `R/grade.R`
are not edited); the status counts are 6, 1, 8, 4 and 3; the floodplain table has 48 chinook rearing rows and no run
column; the reference list is complete for the file's name; moving the file breaks no reader.

## Files the plan names

inst/method/checks.csv
inst/method/settings.csv
inst/method/baselines.csv
inst/NOTICE.md
R/checks_register.R
R/tuning_report.R
R/rows_md5.R
R/tune_repick.R
R/tune_score.R
R/compare_rules.R
R/thresholds_table.R
scripts/0320-tune-run.R
scripts/0335-promote.R
scripts/0297-ch-rule-tune.R
scripts/0298-ch-rule-compare.R
data-raw/tuning_reports.R
data-raw/README.md
tests/testthat/test-checks-register.R
tests/testthat/test-tuning-report.R
tests/testthat/test-vignette-data.R
tests/testthat/test-settings-register.R
research/tuning
research/chinook_rearing_tuned.md
research/README.md
research/habitat_thresholds_tuned.md
research/ip_models.md
research/chinook_stream_size.md
research/chinook_window_flow.md
research/fig
planning/archive/2026-10-issue-54-chinook-rearing-tuned
data/tune
data/compare
data/thresholds.csv
data/literature_evidence.csv
data/ip_model_registry.csv
data/life_history_timing.csv
inst/vignette-data/chinook_rearing.rds
vignettes/tuning-chinook-rearing.Rmd
CLAUDE.md
NEWS.md
DESCRIPTION
