# Code-check round 1 (branch 270-backlog-move-18-fdis-counts-by-age-class, merge-base 8bb4b42a)

## Checklist read

- code-check-python.md: in full (no Python in the diff).
- code-check.md: the prose of all 14 H3s under `## Mechanisms` (table rows skipped); none of the "Rules that stand
  alone", Security or Spreadsheets sections read in full (no heading there names a shape this diff uses).
- code-check-r.md: read by heading: "`identical()` on two reader results tests the reader, not the file", "`match()`
  treats NA as a matchable VALUE, so two unknowns join to each other", "CSV whitespace: `trim_ws` and `strip.white` do
  not do what the name suggests", "readr crashes R on a byte its declared encoding does not define", "`ifelse()` with an
  all-NA test returns a logical vector, whatever `yes` and `no` are" (5 read; the other headings not read).
- code-check-shell.md: no heading read (the diff has no shell); all headings not read.
- code-check-spatial.md: no heading read (the diff touches no spatial code); all headings not read.

## The guard's coverage (asked for first)

What each check tests, against what the code after it assumes.

| check | tests | downstream assumes | not covered |
|---|---|---|---|
| `0240` `write_passes()` age check (scripts/0240-fdis-evidence.R:85-96) | both RDS files exist; every `catch_age.rds` `site_visit` is in `sites.rds`; every `pass_catch_age.rds` `KEY` is in `passes.rds` | `0299` publishes the two CSVs with no check of its own (it only refuses a missing input), under descriptions saying a visit's ages sum to the catch's counted number and a pass's to `fdis_pass_catch`'s `n_counted` | (a) a table with fewer visits or passes than the build, including a 0-row one; (b) same ids, other counts or codes (another export, another version of `knw_fdis_age_catch()`); (c) `catch_age.rds` and `pass_catch_age.rds` from two different runs; (d) `pass_catch_age.rds`'s `site_visit` against its `KEY` |
| `0230` `age_vs()` (scripts/0230-fdis-load.R:529-556) | per visit (pass) x species, the age rows sum to the sibling's `n_counted` (NA to NA, 0 where the sibling's 0 row had its ages dropped); groups with no sibling row hold no counted fish; totals agree | tables written beside `catch.rds`/`pass_catch.rds` describe the same build | provenance holds by construction (same run, same `counts`), so nothing is missing for "belongs to this build"; what a sum cannot see (which age a count went to, the length envelope, the flag) is the function's correctness, pinned by test-fdis_age_catch.R |
| `0230` `PLACE=FALSE` `identical()` keep-check (scripts/0230-fdis-load.R:566-570) | each present RDS equals what this export builds | a kept file is this build's | nothing for files present; it never runs on code that predates this branch, which ignores `catch_age.rds` |

## Findings

- **[severity: fragile]** scripts/0240-fdis-evidence.R:89 — the age check is a subset test (`%in%`), so it passes any
  age table whose visits and passes lie inside the build's, whatever its counts. Measured in a detached worktree copy
  with the build's RDS files: a 0-row `catch_age.rds` and a `pass_catch_age.rds` with every count doubled and every code
  rewritten to `0+` passed, and `ONLY=passes` wrote both CSVs (`fdis_catch_age.csv` 0 rows; `fdis_pass_catch_age.csv`
  summing to 1,957,640 against `fdis_pass_catch.csv`'s 978,820) with exit 0. `0299` then publishes them, since it checks
  only that the source exists, under descriptions stating they sum to the visit and pass tables. The way an off-build
  age table gets there is any writer of `passes.rds`/`catch.rds` that does not write the age tables, for example `0230`
  (full or `PLACE=FALSE`) at a commit before this branch: its keep-check never looks at `catch_age.rds`, so the age
  tables of an earlier run stay beside the new passes. With the export fixed that leaves the numbers the same, so the
  risk today is low, but the guard's comment promises "must lie within this build's visits and passes" and it is the
  only check between the build and the publish. `pass_catch_tab` is already in memory there: holding
  `pass_catch_age` summed per `KEY` x `species_code` to its `n_counted` (as `0230`'s `age_vs()` does) closes (a) to (c)
  for the pass table, and the same against `catch.rds` on the kept visits closes them for the visit table.
  - **Rule:** code-check.md "A proxy is not the property" ; code-check.md "A guard that fails toward pass"

- **[severity: bug]** data/fdis_age_codes.csv:16 (and research/fdis_export.md:89, planning/active/findings.md:70) —
  the note on `0+-8+` says "three bull trout counts of 11 fish at 60 to 510 mm". The three `counts.csv` rows are one
  survey loaded under three collection ids: `data/fdis_repeat_surveys.csv` lists `50072_4_1` and `50092_4_1` as dropped
  copies of `50112_4_1`, and `catch_age.rds` holds one `0+-8+` row, 11 fish on `50112_4_1`. The note is published as
  `fdis_age_codes` in v3, so a reader looking for three mixed-age counts (or 33 fish) in `fdis_catch_age` finds one.
  Say one count of 11 bull trout (loaded three times; two copies dropped as repeats).
  - **Rule:** none

Other prose checked against its logs and the export, and found to agree: 126 codes; 66,015 and 75,273 rows; 25.1 %,
7.0 %, 18.1 %, 74.9 % of 978,820; the decade and species shares; every char and chinook size-class figure; the count-row
screen counts; ages 9 to 25 on 267 fish with 226 suckers, mountain whitefish and char (CSU 80, LSU 66, MW 64, BT 15,
DV 1) and the rest walleye, goldeye, CAS and WCT; 19 export rows with a bound at 9999 or above; the 885 catch rows on
visits with no `visits.csv` row (sites are built from `visits.csv` and the repeat drop removes the same visits from
`catch`). `knw_publish()` on the three age tables in a temp directory typed `age_code` as string and kept `N/A` as a
value.

index, diff and changed files read from file
