## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of every heading under Mechanisms (tables and evidence blocks skipped; some lines over 400 characters were cut), and 7 of the headings outside it (Documentation Staleness; "Public bucket" ≠ listable; An ordered dispatch; An assertion that matches an interpolated value; A preview flag; Do not edit files a long test run is reading; Do not write to an artifact a human is testing on). The other headings there not read.
- `code-check-r.md`: 24 of 138 headings (evidence blocks skipped, long lines cut): database driver values, arrow, CSV whitespace, `sprintf("%g")`, `system2()`, Postgres row order, `nzchar(NA)`, `match()`, `paste()`, `sort()`, lintr, `data-raw/`, `tryCatch(warning)`, `expect_false(identical())`, `tolerance`, `function(...)` mocks, `pkg::` in tests, float formatting, `c(name = x)`, `data.frame()`, `[[` on atomic, `ifelse()`, jsonlite empty name, `::text`. 114 not read.
- `code-check-shell.md`: 4 of 77 headings (`aws s3 cp`, Git plumbing, A verification command, S3 multipart ETag). 73 not read.
- `code-check-spatial.md`: 4 of 103 headings (FWA measures, FWA main flow, FWA lookup area, A coordinate stored as an attribute). 99 not read.
- index, diff and changed files read from file (the index as printed headings; the changed files in the repo).

## What each token covers

| token, and where it is compared | computed from | what the guarded code reads that it does not cover |
|---|---|---|
| curve record fields, `.knw_review_curve_check()` | the key, rule, link run, evidence md5s, gradient name, edge types, river size, prior, the no-rule deviance, the withheld flag | **the fitted model, its reference values (`curve$ref`), its data levels and `dist_cap_m`**, all of which set the grade (finding 1) |
| `grades_md5` in `grade_reference.csv` | the published grade table's bytes | the `reference` value beside it: `test-grade_reference.R` holds it to its own interval and quantile columns, `0326` to nothing |
| `rule`, `data/thresholds.csv` against the records | the rule text | `value`, `near_river_scope` and `status`, which the key table reads. The file is tracked and written by one script; no fault found in the current one |
| `link_sha`, `link_dirty` | link's checkout | the fresh that cut and classified the segments (finding 3) |
| `config_hash` | link's config files along the `extends` chain | the minimal build the parent gradients came from. link's own config says so, and says the log row's notes name it. The set's provenance does not carry it; `run_uid` leads to it while the schema stands |
| `run_uid`, the group sets | `log_recompute`, `log`, `streams` | `streams_access` and the habitat table, joined by a left join: a group missing there reads as `not_accessible`. `STAGE=export` compares `accessible`, so it would show there |
| the flow load (table comment) | wet's load of the historical scenario | nothing found that the grade reads of the flows |
| `walk_md5` | the walk's SQL file | the R around it and the Atlas tables. `STAGE=known` covers both, except where its walks come from the cache |

## Findings

- **[severity: fragile]** R/review_grade.R:319 (`.knw_review_curve_check()`), scripts/0326-review-grade.R:23 — the check passes a curve whose model is not the published one. The header and the function's comment say a curve that is not its record's is refused, but nothing compared depends on the fitted model: `null_heldout_curve` is the deviance of no rule at all on the curve's visits. Reproduced on the five real curves: with every model coefficient halved and `dist_cap_m` set to 1, all five still return `TRUE`, and `0326` would grade with them. The tracked `data/archive_index.csv` already holds each curve file's md5 for tuning run `20261103_0838`, and all five files here match it, so holding the file to that md5 closes the gap. `STAGE=known` would catch a wrong model, but it is a separate run that `0326` does not require.
  - **Rule:** code-check.md "A proxy is not the property"

- **[severity: fragile]** scripts/0326-review-grade.R:197 and :224, with :38-39, scripts/README.md (the 0326 entry) and CLAUDE.md ("holds a run to known answers before its upload") — the set that is uploaded is never the set that was checked. `PUBLISH=TRUE` is a whole new run: it reads the database again, deletes `data/publish/review_grade/` (the checked copy), writes a new set and uploads it in the same call. `STAGE=published` and `STAGE=export` therefore pass on a set that no longer exists, nothing in `0326` asks whether they ran, and `STAGE=readback` compares the bucket only with the new local copy. If the schema, access tables or flows change between the two runs without changing a token above, unchecked grades replace the published ones. Either upload the checked directory, or have the `PUBLISH` run compare its parts with the checked manifest first. The CLAUDE.md phrase is also wrong by itself: `STAGE=known` checks the code on the published build, not a run of `0326`.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** R/review_grade.R:271 (`.knw_review_build_check()`), scripts/0326-review-grade.R:115 — a build made with an uncommitted fresh, or with different fresh commits across groups, passes as "one run at one clean commit". link's `log` carries `fresh_sha` and `fresh_dirty` beside `link_sha` and `link_dirty` (link `ec033c70`, `R/lnk_log.R`), and fresh cuts and classifies the segments, but `cols_run` does not select them and the set's provenance does not record them. What limits this: link's publisher refuses an export whose runs have `fresh_dirty`, so `STAGE=export` cannot normally pass on such a build. `0326` does not require that stage.
  - **Rule:** code-check.md "A proxy is not the property"

- **[severity: fragile]** CLAUDE.md:769, "A few groups are graded on the published reference, never on their own" — "link's `default` sizes some groups by channel width" understates it. At the build's link commit (`ec033c70`), `default`'s `parameters_habitat_method.csv` lists 188 groups and every one is `cw`; none is `mad`. As written, a reader infers that `default` sizes other groups by flow, where a key on `default`'s thresholds would draw `default`'s own lines. No listed group is like that.
  - **Rule:** code-check.md "Documentation Staleness"

- **[severity: fragile]** planning/active/progress.md:8 — a scripted edit joined two lines. The line now reads "paste the block under ## Phase 1, 2026-12-26", so the Phase 1 entry has no heading and its bullets sit under the 2026-12-25 session. In the baseline commit (`f383049b`) the line ended "under ### Resume into a fresh session". Line 23 now holds that phrase as an empty heading above "### Resume".
  - **Rule:** code-check.md "A wrapper's exit is not the work"

## Checked, with no finding

- The key table, run with the real `data/thresholds.csv`, grade records and link's bundles at `ec033c70`: 14 rows; bull trout rearing is the only one of the six tuned keys drawn as published; the upper limits are 100, 40 and 60 m³/s; bull trout spawning is 5.49 % against 25 %. `default` sizes all four target groups by channel width and the tuned build by flow, as the script header says.
- `grade_reference.csv`: five keys, the same five the records do not withhold; 1,074,054 and 469,172 graded rows, as the plan says; the five grade tables come to 8.5 GB, as "8 GB" says. The intervals are 4 to 9 parts in 100 million wide and the rows read run from 0.44 to 1.8 million, which "a few" and "about a million" cover loosely.
- `test-review_grade.R`, `test-grade_reference.R`, `test-grade_species.R` and `test-receipt.R` ran: 35 tests, none failed, errored or skipped. The rehearsal's own figures in `findings.md` and the count of 36 guards were not re-derived: they need the database, or were not recorded in the tree.
- Private text in the added lines, by kind: home paths, local addresses and ports, passwords, machine names, tunnels. Nothing found.
