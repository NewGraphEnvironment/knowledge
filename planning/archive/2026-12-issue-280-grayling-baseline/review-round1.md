# Code-check round 1 (#280), branch 280-grayling-propose-link-s-default-from-the against origin/main 62c33fd1

## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of all fourteen H3s under `## Mechanisms`, without their table rows. None of the standalone rules read.
- code-check-r.md: read 8 headings: "`system2(stdout = TRUE)` warns on a non-zero exit instead of raising, so a
  `tryCatch(error =)` around it never fires"; "`strsplit()` drops a trailing empty field, so a trailing separator
  vanishes"; "Tests that silently do not run"; "A `skip_if_not()` skips only its own `test_that()` block"; "Under `R CMD
  check`, tests run from a temp dir against the INSTALLED package"; "A `data-raw/` script must load the source tree, not
  the installed package"; "CSV whitespace: `trim_ws` and `strip.white` do not do what the name suggests"; "`on.exit()`
  at a script's top level never fires". The other 128 were not read.
- code-check-shell.md, code-check-spatial.md: no heading read. The diff runs no shell script and no spatial code.

## The guards' tokens: what each is computed from, against what the guarded code reads

| token / check | computed from | what the guarded code reads | input it does not cover |
|---|---|---|---|
| register md5 in the 0320 log | the bytes of `inst/method/baselines.csv` (relative to the repo root), read just after `.knw_baselines_read()` reads the same path | the register rows, filtered to `SPECIES`; link's `default` and `default_tuned` at `link_sha`; `knw_tune_grid()`'s formal ladders; the package code | the `SPECIES` filter (the log names the species); link's thresholds (the log names `link_sha`, and each replaced value as `old -> new`); the ladders and code (the DEV log records no knowledge commit, which was already so before this branch; the anchoring logs name 5a376654). Each uncovered input has its own record or comes from code, so this is not a defect |
| grid rule-set equality (`setequal(rule)` and `nrow`) standing for "the scores are the published start's" | `knw_tune_grid(pro, stage, extra = thx, <key's ladders>)` against `knw_tune_grid(cur, stage, extra = thx)` with the formal ladders, where `thx` is `default_tuned`'s row, picked as `knw_tune_run()` picks it | scoring builds `knw_tune_grid(thr_row = pro, stage, extra = thx, ga)` with `ga` = shared (empty in 0320) plus the key's entries, so it is the same call as `g_pro`. The population (`.tune_population()`) does not read the thresholds. Evidence, seed, folds and prior are the run's own | (a) the rule string writes `size_min` and `grad_max` with `%g`, six significant digits, so two values that differ only past that collide. The `nrow` arm catches it, because `cur`'s value is added as a ladder step. (b) Row order is not compared, but `knw_tune_grid()` sorts its ladders, so equal sets give equal order. (c) It assumes the published run used the formal ladders with no `grid_args`. It did: 0320 passed none before this branch, and the control compare shows 0 difference. Probed: no uncovered input changes a score |

## Findings

- **[severity: bug]** inst/method/baselines.csv:2 and research/grayling_habitat.md:78 say "reviews call grayling
  rearing habitat low gradient (rows 1193-1197)". Data row 1193 (file line 1194 of `data/literature_evidence.csv`)
  quotes "Small (~10 m wide), medium gradient tributary streams", and its note says "'Medium gradient', no value". So one
  of the five cited rows says medium, not low. The register note carries the claim into the public register beside its
  checker, which tests only that each row's species, stage and parameter match (`.knw_baselines_check()`), not its
  meaning. Fix: cite rows 1194-1197 for "low" and give 1193 as "medium", as the spawning row already does for 1190.
  - **Rule:** code-check.md "A proxy is not the property"

- **[severity: bug]** research/grayling_habitat.md:66 says "The proposed start moves the gradient to where every pick
  already was". The same file's table (lines 89-92) and `scripts/logs/habitat/20261204_baseline_repick-GR_rear.txt`
  ("the picks, at 1 and 1.96 SE") show that from link's start on the published tables both 1.96-SE picks are
  `g<=0.0349` (`width>=1.5|g<=0.0349|none`, `mad>=0.021|g<=0.0349|none`). The quantifier holds only for the one-SE
  picks. Related: research/baseline_anchoring.md:119 says "The start now sits where the picks already were", right
  after saying that on #92's tables the pick is one part (the size) from the new start. Fix: scope both sentences to
  the gradient of the one-SE picks.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** R/baselines_register.R:20 and :26. `.knw_link_default_at()` passes `link_repo` to
  `system2()` unquoted. A link checkout whose path holds a space makes `git -C` fail: probed, the call returns 128 at
  such a path and 0 with `shQuote()`. The function then returns NULL as if the tag were absent. Two things follow.
  `test-baselines-register.R`'s two link tests skip ("the link checkout lacks tag(s)") instead of checking.
  `.knw_baselines_check(link_repo =)` reports "link has no tag v…", which names the wrong cause. So the check that
  every non-proposed value is link's `default` passes by skipping on such a machine (the package is public). Fix:
  `shQuote(link_repo)` in both calls. 0320's existing `read_thr()` has the same shape but predates this branch.
  - **Rule:** code-check-r.md "`system2(stdout = TRUE)` warns on a non-zero exit instead of raising, so a
    `tryCatch(error =)` around it never fires" ; code-check.md "A guard that fails toward pass"

## Checked and found sound

- The numbers in research/grayling_habitat.md's retune table and its "How it was run" section, research/baseline_anchoring.md's
  "after" and NEWS: all held against `20261204_baseline_repick-GR_rear.txt`, the two `tune_anchor_check` logs, both
  `tune_table_compare` logs and the DEV log's START lines. The register md5 in the DEV log, 60375cc1…, equals the committed file's.
- The register's other row claims held against data rows 1263, 1272, 1215, 1190-1192, 1255, 1203, 1223-1225,
  `data/gr_use.csv` and `20261126_grayling_segments.txt` (99.7 % of spawning km at or under 2.49 %).
- link's `default` holds GR 0.0249, 4, 0.2, 0.0349, 1.5 and 0.021 at both v0.104.0 and the build's 193cb8aa.
- `test-baselines-register.R` run in a scratch worktree with LINK_REPO set: 6 blocks, 24 expectations, 0 failed,
  0 skipped, 0 errors.

Index, diff and changed files read from file.
