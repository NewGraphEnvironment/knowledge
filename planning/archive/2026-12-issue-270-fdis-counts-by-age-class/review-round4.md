# Code-check round 4 (#270, branch review): enumeration

## Checklist read

- code-check-python.md: read in full. The diff has no Python, so no rule applies.
- code-check-r.md, by heading, 2 read: "CSV whitespace: `trim_ws` and `strip.white` do not do what the name suggests"
  and "`match()` treats NA as a matchable VALUE, so two unknowns join to each other". Round 3's other two headings
  ("Read-back shape must match write-back shape", "`nzchar(NA)` is TRUE") were taken from round 3's read and not
  re-read. About 140 headings were not read, because the diff uses no tool, shape or pattern they name.
- code-check-shell.md: no heading read. The diff has no shell.
- code-check-spatial.md: no heading read. The diff touches no spatial code.
- code-check.md: the opening prose of all 14 H3s under `## Mechanisms`, skipping the `|` rows. No other heading.

Probes ran read-only against `data/fdis/build/` and `data/fdis/derived/`, with scratch files in `/tmp` only. The
probes used R 4.x, arrow 25.0.1, readr and duckdb.

## Enumeration 1 (the 22 properties at HEAD)

| # | Property | Guard at HEAD (file:line) | Verdict |
|---|---|---|---|
| 1 | Age table summed over ages per visit (pass) × species = sibling `n_counted` (NA where NA) | `.knw_age_sum_check()` R/fdis_age_catch.R:101-124, called at scripts/0230-fdis-load.R:530-532 and scripts/0240-fdis-evidence.R:93-95 | held |
| 2 | Sentinel flags agree; a flagged sibling row has age rows | R/fdis_age_catch.R:113 (`flag & !on_age`, `flag_age != flag`); sibling flags are never NA (0230:286 `coalesce`; and NA would make `any(bad_on)` NA, so the `if` at :115 errors, closed) | held; a sentinel row dropped from a group that keeps another flagged row is the accepted residual |
| 3 | Only `fish`-class codes are counted | R/fdis_age_catch.R:70; `catch` excludes `zero_catch` and `not_fish` (0230:270) and unclassified codes stop both (R:59); a class mismatch shows in the sum check | held |
| 4 | Only kept visits and their passes | R:69-70, 0230:457, `bad_off` R:114 | held |
| 5 | `pass_catch_age.site_visit` is its KEY's | 0240:98-99 `identical()`; a row with an unmatched KEY and NA `site_visit` passes this clause, but the pass sum check (0240:95, `bad_off`) refuses it | held |
| 6 | No duplicate (visit/pass, species, code) rows | `group_by` R:83, R:86; a doubled table fails R:111 or R:120 | held |
| 7 | Age tables come from this build | 0230:546-551 `identical(readRDS(), x)`; 0240:88-104 sum check against `catch.rds` and `pass_catch.rds` | held |
| 8 | Age CSVs never sit beside another build's pass CSVs | 0240:72-75, 82, 101, 113: written or removed with the passes | held |
| 9 | Every code in counts has a reading | R:63 (refusal in the load); 0299:205-211 (coverage at publish); data-raw:59-60 | held in R. The Parquet null for no code is documented (0299:133, 0299:135, data/fdis_README.md:45-47) and accepted by the owner's decision. A code written with edge whitespace in the codes table passes all three guards: finding 1 |
| 10 | Codes are as recorded | `rd()` 0230:149-151 trims and maps blank, NA and a lone space to NA (the build has 0 codes with edge whitespace, probed) | held for the age tables. The codes table is read through the same trimming, though it is published untrimmed: finding 1 |
| 11 | Codes table: one row per code, one no-code row, vocabularies, min/max fit status | `.knw_age_codes_check()` R:130-156, called at 0230:104, 0299:202-203 and data-raw/fdis_age_codes.R:40; tests at tests/testthat/test-fdis_age_catch.R:165-190 (the tracked-table test skips under R CMD check, but 0230 and 0299 run the check) | held (round 3's gap closed), except whitespace (finding 1) |
| 12 | Length envelope | construction only (R:77-80) | accepted residual |
| 13 | Codes not relabelled with unchanged sums | construction; 0230:549 keep-check | accepted residual |
| 14 | Parquet values = CSV | R/publish.R:133 and :237-253 (`""` and `"NA"` each equal a null). No age code is the string `"NA"` (0, probed). `"N/A"` (5 visit rows) stays a string under arrow (probed); were it nulled, :250 would refuse | held |
| 15 | `age_code` published as a string | arrow inference. On the proof build, `age_code` is a string in all three CSVs (probed `read_csv_arrow` schemas) and no code matches the leading-zero pattern at publish.R:96. A wrong guess stops loudly | held |
| 16 | Receipt fingerprints the three tables | inst/receipt/fdis.yaml:36-38; tests/testthat/test-receipt.R:135 (16 tables) | held |
| 17 | 0299 pass-table description ("summed over ages it is fdis_pass_catch's n_counted") | sum check 0230:532, 0240:95 | held |
| 18 | 0299 visit-table description | sum check 0230:530, 0240:93 | held |
| 19 | `pass_age` in the order of `passes` | R:88 | held |
| 20 | A revised reading never moves the age tables | the load reads the codes table only at R:63 (refusal) and 0230:104 (rules) | held |
| 21 | Research and NEWS numbers | unchanged by round 3. The 0230 log's `Age:` line (245,745 of 978,820 counted fish with a code) supports "most counted fish carry none" (data/fdis_README.md:46) | held |
| 22 | `0+-8+` note | codes table row 16 | held |

## Enumeration 2 (every NA-capable comparison the branch's guards make)

| Where | Comparison | How "no value" is read | Verdict |
|---|---|---|---|
| R/fdis_age_catch.R:58 | `anyDuplicated(passes$KEY)` | two NA KEYs count as a duplicate; the build has 0 NA KEYs | held |
| R:59 | `setdiff(species_code, codes$code)` | an NA species is listed as unread, so it is refused | held |
| R:63 | `setdiff(age_code, ages$age_code)` | NA meets the codes table's NA row: intended in R; the Parquet null is documented. Both sides are trimmed by readr | **finding 1** (whitespace) |
| R:69, :70, :86 | `%in%` on `keep`, fish codes, `p$KEY` | NA is FALSE, so the row is dropped; the build has no NA (probed), and R:59 refuses an NA species first | held |
| R:74, :83, :86 | `group_by` with an NA `age_code` | NA forms its own group | intended |
| R:75-76 | `all(is.na(n))`, `any(flag)` | the flag is never NA (`is_sentinel()` 0230:110 is `!is.na(x) & ...`) | held |
| R:81 | `is.na(n_counted) \| n_counted != 0` | keeps NA groups | held |
| R:84, :88 | radix `order`, NA last | deterministic | held |
| R:87, :88 | `match(pass_age$KEY, p$KEY)` | filtered to `p$KEY` at R:86, so no NA | held |
| R:102 | `key()` = `paste(..., sep = "\r")` | NA becomes the string `"NA"`, which matches only a literal `"NA"`. That is consistent with `full_join`'s NA-matches-NA at R:107. The build has 0 NA in `site_visit`, `KEY` or `species_code` (probed) | held |
| R:107-109 | `full_join`, key `%in%` | NA matches NA on both sides alike | held |
| R:110 | `coalesce(n_counted == 0, FALSE)` | NA is not 0 | held |
| R:111-112 | `same`, or both NA | "no age group" (NA from the join) is read as equal to "a sibling n_counted that is NA". A dropped age group whose counts were all blank, not sentinel, would pass. The build has 0 such groups (0 visit or pass age rows with NA `n_counted` and no flag, probed), and only a code change could drop one (0230:549 keep-check) | accepted residual, same class as the sentinel one |
| R:113 | `flag & !on_age`, `flag_age != flag` | NA flags make `bad_on` NA, so the `if` at :115 errors | closed |
| R:114 | `is.na(n_age) \| n_age != 0` | an NA group off the sibling counts as a difference | held |
| R:120 | `all.equal(sum(na.rm), sum(na.rm))` | covers the non-NA totals; NA groups are checked per row | held |
| R:133 | `anyDuplicated(age_code)` | two NA rows are refused. Case-distinct codes (`J`/`j`, `Unknown`/`unknown`) stay distinct, as in every join. The caller's readr read trims whitespace | **finding 1** |
| R:137 | `sum(is.na(age_code)) != 1` | a code read as `""` (a reader with no `na`) or a written `NA` gives no NA row, so it is refused | held |
| R:138-139 | `setdiff` status, `na.omit` stage | an NA status is refused; an NA stage is allowed (intended) | held |
| R:143-144 | `is.na(as.numeric(x)) != is.na(x)`; `round` | text that is not a number is refused. `"Inf"` would pass, but that is not a plausible hand entry | held |
| R:148-151 | nested `ifelse` | an NA status cannot reach it (refused at :138); `ok` is never NA | held |
| 0230:104 | the codes table read with readr (`trim_ws` TRUE by default) | trims what arrow publishes untrimmed | **finding 1** |
| 0230:457, :530 | `%in%` on `dropped`, on `sites$site_visit` | no NA in `site_visit` | held |
| 0230:549 | `identical(readRDS(), x)` | strict; NA equals NA only in the same position | held |
| 0240:93 | `catch_tab$site_visit %in% site_visits` | as above | held |
| 0240:98-99 | `match()` then `identical(pass_sv, site_visit)` | an unmatched KEY's NA agrees with an NA `site_visit`, but 0240:95 refuses that row | held (by :95) |
| 0240:99-100 | `nzchar(ok)` | `ok` is `""` or a message, never NA | held |
| 0299:201 | `"fdis_age_codes" %in% tables$table` | v2 has no age tables | held |
| 0299:202-203 | the codes rules on a readr read | trimmed | **finding 1** |
| 0299:204-207 | `setdiff()` of the readr-read age codes | NA meets NA (R only; the Parquet null is documented). Whitespace is trimmed on both sides, unlike the arrow read that publishes | **finding 1** |
| R/publish.R:96-100 | leading-zero rescue | no age code matches (probed) | held |
| R/publish.R:246-250 | `a %in% c("", "NA")` against a Parquet null | no age code is `"NA"` (probed); `"N/A"` stays a string | held |

## Round 3's fix reviewed

- `.knw_age_codes_check()` (R:130-156): the logic matches the four rules the hand-run script held before, plus a
  whole-number check. Its tests (tests/testthat/test-fdis_age_catch.R:165-184) hit each rule. The tracked-table test
  (:186-190) reads with `read.csv()`, which does not trim, so it is stricter than 0230 and 0299 for a status or stage
  with edge whitespace. It never compares `age_code` with the age tables, though.
- The 0299 block (0299:198-212) runs the rules before coverage. That is correct, except that both read through readr
  (finding 1).
- The null wording: 0299:133 and 0299:135 are accurate. Probed: arrow 25.0.1's dplyr join in R matches NA keys, and a
  dbplyr join on duckdb does not, which the sentence covers by naming duckdb. data/fdis_README.md:45 opens with a
  phrase that reads as its opposite (finding 2).

## Findings

- **[severity: fragile]** scripts/0230-fdis-load.R:104, scripts/0299-fdis-publish.R:202-207 (also
  data-raw/fdis_age_codes.R:35). Every guard reads `data/fdis_age_codes.csv` with `readr::read_csv()`, whose default
  `trim_ws = TRUE` strips leading and trailing whitespace, quoted fields included. `knw_publish()` publishes the same
  file through `arrow::read_csv_arrow()` (R/publish.R:94), which keeps the whitespace. Probed: for a row whose code is
  `1+ ` or `" 2+"`, readr returns `1+` and `2+`, while arrow and `read.csv()` return them unchanged.
  - **How it goes wrong:** a hand edit that leaves a space on a code, for example the major code `1+`, passes all
    three guards:
    - the load's refusal (R:63), because counts' `1+` meets the trimmed `1+`;
    - `.knw_age_codes_check()`, which sees no duplicate or unread code;
    - 0299's coverage check.
    `.knw_values_differ()` then compares the untrimmed text with the untrimmed Parquet and passes too. The published
    `fdis_age_codes` holds `1+ `, so every age-table row on `1+` gets no reading in any reader's join, R included.
  - **Scope:** today's table has 0 such codes (probed), so this is a hole, not a wrong table.
  - **Possible fix:** read the codes table with `trim_ws = FALSE` in 0230 and 0299 (and the script), so the load
    refuses the code as unread. Alternatively, refuse edge whitespace on the raw text.
  - **Rule:** code-check-r.md "CSV whitespace: `trim_ws` and `strip.white` do not do what the name suggests"
- **[severity: fragile]** data/fdis_README.md:45. The README publishes as `fdis/README.md`. "No age code is a null in
  all three" says, read literally, that no code is null, which is the opposite of the fact it introduces: the absence
  of a code is stored as a null. The rest of the sentence implies the intended meaning, but a reader who stops at the
  first clause is told there are no nulls to handle. 0299's descriptions say it unambiguously ("its age_code null").
  Wording such as "A missing age code is a null in all three" would match them.
  - **Rule:** none

index, diff and changed files read from file
