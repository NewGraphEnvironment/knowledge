# Code-check round 3 (#270, branch review)

## Checklist read

- code-check-python.md: in full.
- code-check-r.md, by heading: "Read-back shape must match write-back shape", "CSV whitespace: `trim_ws` and `strip.white` do not do what the name suggests", "`nzchar(NA)` is TRUE — non-empty checks silently pass NA", "`match()` treats NA as a matchable VALUE, so two unknowns join to each other" (4 read; the rest, about 140, not read: no other tool, shape or pattern in the diff that they name).
- code-check-shell.md: no heading read (the diff has no shell).
- code-check-spatial.md: no heading read (the diff touches no spatial code).
- code-check.md: the opening paragraphs of every H3 under `## Mechanisms` (14), not each section in full; no other heading.

## Mechanism

Every finding so far is one shape: a guard's equality relation was looser than the property it holds, and the looseness
sat on how "no value" is read. R1's subset test let an absent row count as agreement; R2's sum check let an NA meet an
NA, and an absent group count as 0. R2's fix to `0299` repeats it a layer out: `setdiff()` treats `NA` as a value, so
the no-code `NA` in the age tables is "covered" by the no-code `NA` in `fdis_age_codes`. That holds in R, where joins
match `NA` to `NA`. The published Parquet stores that code as a null, which SQL, duckdb and polars joins never match.
The guards check the tables as R reads them, and the property readers depend on is how the published Parquet joins.

The candidate set this implies: every place where an absent row, an `NA`, a 0 or an empty string is compared or
handed on, from `counts.csv` through the published Parquet, and every hand-kept table whose invariants only a script
run by hand checks.

## Enumeration (the table)

| # | Property a reader relies on | Guard that holds it | Verdict |
|---|---|---|---|
| 1 | Each age table, summed over ages per visit (pass) × species, equals its sibling's `n_counted` (NA where NA) | `.knw_age_sum_check()` in `0230` (built tables) and in `0240`'s `write_passes()` (files to be written) | held |
| 2 | A sibling row flagged for a sentinel has age rows with the flag; flags agree | same check (`flag_age != flag_count_sentinel`, flagged sibling with no age rows) | held; dropping a sentinel row from a group that keeps another flagged row is the accepted residual |
| 3 | Only `fish`-class codes are counted | `knw_fdis_age_catch()` filter; `catch` and `pass_catch` use the same class set, so the sum check would see a difference | held |
| 4 | Only kept visits and their passes | `keep` filter (and `counts` already filtered at `0230:457`); `bad_off` refuses a non-zero or NA group with no sibling row | held |
| 5 | `pass_catch_age.site_visit` is its KEY's | `0240`'s `identical(pass_sv, ...)` | held |
| 6 | No duplicate (visit/pass, species, code) rows | `group_by` by construction; a doubled table fails the sum check (a doubled all-NA row would not, but only a code change makes one) | held |
| 7 | Age tables are this build's, not another run's | `PLACE=FALSE`'s `identical()` keep-check; `0240`'s sum check against `catch.rds` / `pass_catch.rds` | held |
| 8 | Age CSVs never sit beside pass CSVs or `fdis_sites.csv` of another build | `write_passes()` writes or removes the age CSVs with the passes, first on both `0240` paths | held |
| 9 | Every code in counts has a reading | `0230`'s refusal in `knw_fdis_age_catch()`; `data-raw/fdis_age_codes.R`; `0299`'s coverage check | held in R; **the no-code row is not joinable in the published Parquet** (finding 1) |
| 10 | Codes are "as recorded" | `rd()` trims whitespace and maps blank, `NA` and a lone space to one NA, both in `0230` and `data-raw`; the codes table's no-code row says so | held (documented) |
| 11 | `fdis_age_codes` has one row per code, one no-code row, a vocabulary-valid status and stage, and `age_min`/`age_max` that fit the status | `data-raw/fdis_age_codes.R` only, run by hand; no test; `0230` reads it only through `setdiff()`; `0299` checks coverage only | **gap** (finding 2) |
| 12 | Length envelope = smallest min and largest max of the rows | none beyond construction | accepted residual |
| 13 | Codes not relabelled with unchanged sums | none beyond construction and `PLACE=FALSE`'s keep-check | accepted residual; I do not see a concrete way it bites without a code change in `0230` |
| 14 | Parquet values equal the CSVs | `knw_publish()`'s `.knw_values_differ()` (an empty field and `NA` both equal a null) | held, but the empty-to-null conversion it allows is what finding 1 turns on |
| 15 | `age_code` is published as a string | arrow's guess; every block holds non-numeric codes, and a block that guessed a number would make arrow stop rather than coerce | held (fails loudly) |
| 16 | Receipt fingerprints the three tables | `inst/receipt/fdis.yaml`; `test-receipt.R` (16 tables) | held |
| 17 | 0299 description: "summed over ages it is fdis_pass_catch's n_counted" | sum check; a measured-only pass row (no counts row, `n_counted` NA) has no age rows, which reads consistently | held |
| 18 | 0299 description: visit table "summed over ages ... gives the counted number the visit tables' catch starts from" | sum check against `catch` on kept visits | held |
| 19 | Roxygen: `pass_age` in the order of `passes` | `order(match(KEY, p$KEY), ...)` | held |
| 20 | "A revised reading never moves the age tables" | `0230` reads the codes table only to refuse a missing code | held |
| 21 | Research, NEWS numbers (66,015 / 75,273 rows; 126 codes; 25.1 / 7.0 / 18.1 / 74.9 %; decade and species shares; size-class tables; screen counts; 885 rows with no pass row being the 885 on site visits with no `visits.csv` row) | checked against `scripts/logs/fdis/20261204_*`; the 885 claim holds because `no_pass` is taken over all of `catch`, a superset of `catch_no_site`, and the counts are equal; "ages 9 to 25 ... 226 of 267" recomputed from the 2022 fish files (267 fish; suckers 146, MW 64, BT and DV 16; WP and GE 34; medians 392 to 552 mm) | held |
| 22 | `0+-8+` note (one survey under three collection ids, kept once) | R1 fix; codes table row 16 | held |

## Findings

- **[severity: fragile]** scripts/0299-fdis-publish.R:135, :201-208 — The no-code row is described as "an empty code for none" (also `data-raw/fdis_age_codes.R:9`), and the R2 coverage check counts it as covered because `setdiff()` matches `NA` to `NA`. But `knw_publish()` reads the CSVs with `arrow::read_csv_arrow()`, which turns the empty field into a **null** in every one of the three Parquet tables. I confirmed this with arrow on a four-row CSV. A reader who follows the description and filters `age_code = ''` gets nothing. A reader who joins the age tables to `fdis_age_codes` in duckdb, SQL or polars gets no reading for the no-code rows, because a null key never matches. I confirmed this in duckdb: the null row came back with `age_status` NULL. Those rows carry most of the counted fish: 742,486 of the export's counted fish sit on no code (`scripts/logs/fdis/20261204_fdis_age_codes.txt`), so a duckdb tally by `age_status` misses about three-quarters of the fish it should call `unknown`. R readers (`dplyr` joins, where NA matches NA) are unaffected. A fix could do either of two things. It could state in the three descriptions (and `data/fdis_README.md`) that no code is a null, and that a join must match nulls (`IS NOT DISTINCT FROM`). Or it could publish the no-code value as a non-null token. That second route changes a stored value, so it is a plan-gate choice.
  - **Rule:** code-check-r.md "`match()` treats NA as a matchable VALUE, so two unknowns join to each other" (the guard's NA-on-NA match is R's, not the reader's); also code-check.md "Serialization loses meaning silently"

- **[severity: fragile]** scripts/0299-fdis-publish.R:198-208 — `0299` publishes `data/fdis_age_codes.csv` as `fdis_age_codes` and checks only that it covers the age tables' codes. Only `data-raw/fdis_age_codes.R` holds the table's other invariants (unique `age_code`, exactly one no-code row, status and stage in the vocabularies, `age_min`/`age_max` fitting the status), and it is run by hand. No test reads the table (`grep` of `tests/` finds none), and `0230` reads it only through `setdiff()`, which a duplicate passes. The table is hand-maintained and meant to be revised ("a reading can be revised without touching the age tables"). So a revision that repeats a code, for example a second row added for a re-read code instead of an edit to the first, publishes a table whose join doubles every count on that code. A `known` row with `age_min != age_max`, or a misspelt status, would also publish unchecked. Running the same four checks in `0299` (or in a testthat test on the tracked CSV) would close it.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" (the guard that holds the invariant is not on the publish path)

index, diff and changed files read from file
