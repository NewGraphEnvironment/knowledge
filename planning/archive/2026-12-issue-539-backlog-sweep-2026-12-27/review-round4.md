## Checklist read

- code-check-python.md: in full (11 headings).
- code-check.md: the prose of all 14 H3 under "## Mechanisms" (table rows skipped), "Documentation Staleness", "Secrets in
  Committed Files", "Gitleaks pre-commit hook", "An assertion that matches an interpolated value cannot see the claim around it".
  21 of the 39 H3 not read.
- code-check-r.md: "Tests that silently do not run", "A `pkg::` call in a test passes `devtools::test()`…", "`load_all()` refuses an
  installed dependency below the `Imports:` floor…", "A `data-raw/` script must load the source tree…" (in part), "A `function(...)`
  mock hides arguments…". 134 of 139 not read.
- code-check-shell.md: "A failed `git fetch` leaves the comparison…", "A second `trap … EXIT` replaces the first". 76 of 78 not read.
- code-check-spatial.md: none of its 103; the diff uses no spatial tool.

index, diff and changed files read from file

## Findings

- **[severity: fragile]** planning/backlog.md, batch 95's proof ("chinook's channel width 15 and discharge 3, each within 1,000 m, on a
  fixture copied from link's `default` rules"), its source in planning/active/backlog_edits.py, and the second checkbox of #531. This is
  INSIDE round 3's fix. The numbers the test is to pin are not in link's `default` rules. At the link commit the comparison reads,
  `rules.yaml` carries only `near_river: false` lines for chinook; the pair (15, 3, 1,000, measured by `model`) is chinook's row of
  `parameters_habitat_thresholds.csv`, which the rules without a pair of their own inherit. Run on fresh 0.67.0:
  - that `rules.yaml` with fresh's bundled thresholds: no pair for chinook, under `"cw"` or `"mad"`;
  - the same with the pair written on a chinook rearing rule, the way the near-river test already in
    `tests/testthat/test-compare_rules.R` does it: discharge 3 under both models, so a swapped model would pass;
  - `rules.yaml` and link's thresholds CSV together: channel width 15 under `"cw"`, discharge 3 under `"mad"`, each within 1,000 m.

  So the test is buildable and can fail, but only on a fixture holding both. As written, the first attempt returns no rows, and the
  nearest repair to hand gives a fixture on which the two models are the same. Say that the fixture is chinook's rules and its row of
  `parameters_habitat_thresholds.csv`, with the pair inherited from that row and never written on a rule, in the batch, the edit
  script and #531.
  - **Rule:** code-check.md "A fixture that cannot reach the failure mode"

## Checked and holding

- Batch 95, the rest of round 3's fix: no group is on `"mad"` at that commit (188 on `"cw"`). The export checks `models` and calls the
  internal at 0.62.0, 0.66.0 and 0.67.0. The last check's log has `default` reading the near-river table, so the `"cw"` pair is in its
  path. The script, not rerun here, writes scratch schemas. The two calls in `R/compare_rules.R`, the frozen script's and
  `data-raw/walk_bank_check.R`'s are the only ones that take a fresh internal; the other files that name one are on the Touches line.
- Batch 46, round 3's fix: three error messages give `HAULS=recorded` for the published build (two in `scripts/0230-fdis-load.R`, one in
  `data-raw/fdis_downstream_end_check.R`). `scripts/0240-fdis-evidence.R`'s four messages give it only for a build from before #499 and
  stay true; its header comments do not. The search returns the five files named, and what else it returns (`R/archive.R`,
  `scripts/0336-archive.R`, `NEWS.md`, one line of `CLAUDE.md`) is about older builds or dated. The Touches line gained eleven files.
- Batch 46's other owed steps, against the code: `0310` refuses the default evidence directory with another `BUILD_DIR`; `0299` takes only v2
  and v3, reads one folder, and refuses a build the grade records do not name; `scripts/0325-publish.R` line 53 is the constant. Every other
  live file that states the evidence version or says the published build predates the hauls is on the Touches line, or is an example,
  a test literal or a frozen analysis. Every paragraph of the batch is in #491's live body.
- Batch 96 and #530: the two headings are the only ones other files cite, from the four files named; the sentence it keeps is there. #322,
  #70 and #303 agree with the file on the order and on #520.
- Batch 94 and #537: `tree` reports the three known lines and nothing else, `commits` nothing.
- The edit script, run on `main`'s file, gives the committed file byte for byte with 10 edits. 55 issues are open, `main` has not moved, and
  the seven issues are open and #520 closed. fresh's open issue on the fold names #531 as its wait.
- progress.md's Build section agrees with the five commits, the three round files and the counts in the file.
- The diff and the seven issue bodies were searched for home paths, host names, database ports and credential references, and nothing was
  found.
