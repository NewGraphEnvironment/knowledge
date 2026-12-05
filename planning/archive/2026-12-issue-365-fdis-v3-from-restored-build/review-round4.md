# Code-check round 4 (branch review of #365)

## Checklist read

- `code-check-python.md`: in full (the diff has no Python).
- `code-check-r.md`: by heading. Read 5: "`paste()` with a zero-length argument returns length ONE, not zero",
  "`identical()` on two reader results tests the reader, not the file", "`[[` on a named ATOMIC vector with an absent
  key is an error, not `NULL`", "`match()` treats NA as a matchable VALUE, so two unknowns join to each other",
  "Inside a dplyr verb, a column named like a local variable wins". The rest not read.
- `code-check-shell.md`: by heading. 0 read: the diff adds no shell.
- `code-check-spatial.md`: by heading. 0 read: the diff has no spatial code.
- `code-check.md`: the prose of every H3 under `## Mechanisms` (opening paragraphs, table rows skipped). Of the
  standalone headings, "Documentation Staleness" read.

Index, diff and changed files read from file.

## Round-3 fix (commit 0566d297)

The fix holds. In `scripts/0299-fdis-publish.R:240-247`, the three visit tables in `dir_in` (`visits_link`,
`visits_species`, `walks`) must equal the single `evidence_md5` that every grade record in `data/tune` names. 0320
writes those three md5s in the same order. The check runs before `.knw_evidence_schema()`, before
`.knw_fdis_evidence_input()` (and so before both the receipt path and the md5 fallback) and before `knw_publish()`.
Nothing has been written at that point.

- **Probe, read-only, against the scratchpad and the code at HEAD.** I evaluated lines 240-253 with `dir_in` pointing
  to a directory holding the restored build's tables. It passed. I then evaluated them against a copy with `walks.csv`
  changed and an `evidence_receipt.json` added. It stopped at the md5 check, so a build with a receipt that is not the
  graded build no longer gets through.
- **Zero records.** `vapply(list(), …, character(1))` is `character(0)`, and `identical(character(0), "<md5s>")` is
  FALSE, so the check stops, as the link-run check did before the fix. The message ends "name ()". That is unclear,
  but it is still a refusal.
- **Records that disagree, or an empty `evidence_md5`.** Two or more unique values, or `NA` (the record is read with
  `na.strings = ""`), are not identical to one string, so the check stops.
- **Missing visit tables.** Line 199 has already stopped the run, because all three are in v3's `tables$source`.
- **Directories read.** `list.files("data/tune", …)` does not recurse, so the records under `grad_ext/`, `dev/`,
  `flow_window/` and the candidates are not read, as in 0325.
- **Other callers.** `.knw_fdis_evidence_input()` has no caller besides 0299 and the tests, so there is no sibling
  caller to fix.
- **The live checkout.** The restored build matches the records (`TRUE`). Its schema reads `fresh_default_minimal` on
  run `20261102_203300-60ab009d`, which is the records' run. It has no receipt, and the fallback returns the md5s as
  `version_id`.
- **Tests.** `NOT_CRAN=true` `test_file` on `test-receipt.R` (108 passed), `test-archive.R` (165),
  `test-run_ledger.R` (30) and `test-evidence_receipt.R` (40): 0 failed, 0 errors, 0 skipped. The tree was clean
  before and after.

The fix adds one place the table lacked: row 20 below.

## Enumeration re-walk (row, held to, holds?)

Code changed since round 3 only in `scripts/0299-fdis-publish.R` (`git diff --stat 591ab8c0 HEAD`). Every other row is
re-read at HEAD.

Columns: **P** is the published build from before receipts; **R** is a build from #160 on, with a receipt; **T** is a
tagged EVIDENCE_DIR build; **G** is a later regrade.

| # | Place | Held to (at HEAD) | P | R | T | G |
|---|---|---|---|---|---|---|
| 1 | `knw_archive_plan()` extras check per ledger (R/archive.R:294-297) | the ledger the records name. The records are held to the build by `evidence_md5` (`ev_md5`), and the ledger by the build's `md5_sites` and `md5_fish`. The extras are held to the ledger by the counts per class (accepted) and the link run; for R, the receipt's sha256 also holds them | yes (accepted) | yes | yes | yes |
| 2 | the same: a ledger that names a receipt requires the extras | the ledger's `evidence_receipt` step | yes | yes | yes | yes |
| 3 | refusal to archive again without the extras (R/archive.R:303-319) | the three visit tables' md5s against the index's evidence rows; an empty index gives no ids, so it passes with a message | yes | yes | yes | yes |
| 4 | `evidence_only`: the build a restore takes (R/archive.R:235-243) | `.knw_archive_batch_rows()` with the same local narrowing as `knw_archive_pull()`; pull takes evidence rows by `evidence_id`, the newest per object, so the extras added under the same id are restored | yes | yes | yes | yes |
| 5 | `knw_archive_put()`: evidence alone needs a run archived on `ev_id` | index rows for the `evidence_id` with a key | yes | yes | yes | yes |
| 6 | `knw_archive_put()`: an extra table with other bytes is refused | object path (holds `ev_id`) and its `source_md5` | yes | yes | yes | yes |
| 7 | `knw_archive_pull()`: a local extra table is refused where the archived build has none | the archived build's object list | yes | yes | yes | yes |
| 8 | `.knw_evidence_schema()`: the run | `access_check.csv` beside the visit tables; in 0299 also held to the records' run, and now (row 20) to the records' visit tables | yes | yes | yes | yes |
| 9 | `.knw_evidence_schema()`: the schema | the ledger's `build_record` line, `settle_schema` only where a ledger has no such line, exactly one name per run. Live: `fresh_default_minimal` | yes | yes | yes | yes |
| 10 | 0294: the barrier schema in the database | `.knw_schema_run()`: `log_recompute`'s run equals the build's, `.knw_build_log_runs()` refuses a later writer, and the identifier is checked before `sprintf`; an empty `SCHEMA=` fails the check | yes | yes | n/a (reads `data/fdis/derived`) | yes |
| 11 | 0294 ledger `barrier_schema` | the values row 10 checked | yes | yes | n/a | yes |
| 12 | 0296 `barrier_schema` column | row 9, from the directory `visits_link` is read from | yes | yes | n/a | yes |
| 13 | `.knw_fdis_evidence_input()` fallback | one `evidence_md5` and one ledger; the md5 held by `.knw_receipt_evidence()`; the ledger names no receipt; the extras held to it. Live: returns the three md5s | yes | n/a | n/a | yes |
| 14 | `.knw_fdis_evidence_input()` receipt path | the receipt's sha256 of every evidence table published | n/a | yes | n/a | yes |
| 15 | 0299 v3 text and stop messages ("the build the published tuning reads") | **now** the three visit tables' md5s against the records' single `evidence_md5` (row 20), and the link run, on both paths. Round 3's gap is closed, as the probe above shows | yes | **yes** | n/a (`dir_in` fixed) | yes |
| 16 | 0299 `_minimal$` | the schema of row 9 for the run the records name | yes | yes | n/a | yes |
| 17 | 0299 species-table text | not checked in 0299 (accepted, WHY note); 0294 and 0296 check it themselves (rows 10, 12) | accepted | accepted | n/a | accepted |
| 18 | CLAUDE.md, NEWS and research: `cf4f0020…`, `fresh_default_minimal` | measured (row 4's resolution; row 9's schema re-run live here) | yes | n/a | n/a | n/a |
| 19 | 0336 "already archived" markers and the "new" byte count | the index's `(object, source_md5)`; display only | yes | yes | yes | yes |
| 20 | **new, round-3 fix:** 0299:240-247, the md5 check | the build in `dir_in` is the one every published grade record was graded on: its three visit tables' md5s, the bytes 0320 hashed, against the records' `evidence_md5` | yes | yes | n/a | yes (a promotion onto a new build moves the records and the tables together; records on two builds refuse) |

Every row holds, or sits under an accepted tradeoff.

## Findings

- **[severity: fragile]** man/knw_archive_plan.Rd:43. The generated Rd is stale against its roxygen source.
  - The `@param index` text in R/archive.R:181-185 was widened in commit 47b6a8dc, the round-1 fix. It now reads
    "Read when `evidence_only`, and where the build has no `bcfishobs_fdis_match.csv` and `access_check.csv` …".
  - The Rd still says only "the index path, read when `evidence_only`".
  - `roxygen2::roxygenise()` in a detached worktree of HEAD modifies `man/knw_archive_plan.Rd` and no other file.
  - So the pkgdown reference understates when the plan reads the index. That is when it refuses to archive a build
    again without the two tables. The next `devtools::document()` will also carry this change into an unrelated
    commit.
  - Fix: run `devtools::document()` and commit the Rd.
  - **Rule:** code-check.md "A shared working tree, and what generators leave in it" (a generator not rerun leaves the
    repo's artifact stale)
  - **Inside the round-3 fix?** no

No other defect in the full branch diff.

## Verdicts (session, 2026-12-05)

- The Rd finding **fixed**: `devtools::document()` rewrote `man/knw_archive_plan.Rd` alone.
- The zero-records message (noted, not a finding) now refuses with its own message before the md5 comparison.
- The enumeration (20 rows) holds at the round-3 fix; with no defect inside that fix, the loop ends on the enumeration.
  The two changes above are reviewed in round 5, as the verdict's sha requires.
