## Checklist read

- code-check-python.md: in full.
- code-check-r.md: read "A `data-raw/` script must load the source tree, not the installed package", "`lintr` also resolves against the installed package, not the source tree", "Tests that silently do not run", "testthat counts an uncaught error under `error`, not `failed`", "A `skip_if_not()` skips only its own `test_that()` block", "Reproducibility", "Under `R CMD check`, tests run from a temp dir against the INSTALLED package", "Two repos pinning the same remote at different tags is an unsolvable install", "Cross-function consistency for label/string normalization", "`package_version()` errors on a pre-release version string", "A `pkg::` call in a test passes `devtools::test()` and fails `R CMD check` if `pkg` is undeclared", "`load_all()` refuses an installed dependency below the `Imports:` floor", "A `function(...)` mock hides arguments the real callee no longer accepts", "`system2(stdout = TRUE)` warns on a non-zero exit instead of raising". 125 headings not read.
- code-check-shell.md: read "Git plumbing calls whose default answers a different question". 77 headings not read.
- code-check-spatial.md: none read (no spatial code in the diff). 103 headings not read.
- code-check.md: the prose of all 14 H3 under "Mechanisms" (table rows and evidence blocks skipped), "Documentation Staleness", "An assertion that matches an interpolated value cannot see the claim around it". 23 headings not read.

index, diff and changed files read from file

## Clean

No issues found in this diff.

## The mechanism behind round 2, and where it reaches

**Mechanism.** A condition that fails the whole run was held only inside the callee, while the caller's order of work (remove, then call) assumed every such condition had been met by then. The two had happened to agree: the callee's one environment check was "is fresh installed", and `scripts/0330-compare.R` reads `packageVersion("fresh")` for a log line (line 243) before it removes anything, so a missing fresh already stopped the script. A version floor is something that line reads and does not test, so the agreement broke. `.knw_fresh_check()` at line 106 restores it, with the same function the callee runs, so the two cannot drift.

**Reach of the fresh floor (all of it):**

1. `scripts/0330-compare.R`, full comparison: closed by line 106, which precedes every write and removal.
2. `scripts/0330-compare.R`, `STAGE=floodplain` and `STAGE=gpkg`: never call the comparison, and are correctly not held to the floor.
3. `scripts/0322-tune-grad-extend.R`, `STAGE=compare`: grades each pending candidate first (lines 279-289) and only then meets the refusal in its workers. Nothing is removed; an old fresh costs the grading time. The note in `progress.md` that what it writes before is tracked does not hold for the `_grades.rds` files, which `.gitignore` excludes; they belong to pending candidates, which a rerun grades again, so no result is lost.
4. `data-raw/compare_fresh_check.R`, `compare_structures_check.R`, `compare_parallel_check.R`: call the comparison before writing any output and remove nothing.

**Same mechanism, older than this branch (not raised against this diff):** `WORKERS` (0330 line 87) and `TUNED_AS` (line 90) are checked only inside `knw_compare_rules()`, after line 341 removes each key's tables and line 508 the combined ones. A mistyped value (`WORKERS=six` or `0`, `TUNED_AS=doors`) fails every job after an earlier pass's candidate tables are gone. The two checks that raise were run on their own, not through the script. A check beside lines 101-106 would cover them if wanted.

## Also checked, nothing found

- `tests/testthat/test-compare_rules.R`, run from a scratch copy of HEAD on fresh 0.62.0 and on 0.67.0: 69 expectations each, no failures, errors or skips.
- The exports the branch calls are present in fresh's `NAMESPACE` at v0.62.0 and v0.67.0.
- `data-raw/public_sweep.py` in `tree` and `commits` modes: no hits. No home paths or host names in the diff's added lines.
