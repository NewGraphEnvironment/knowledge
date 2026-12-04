# Code-check round 5 (#270): closing round, reader divergence

## Checklist read

- code-check-r.md, read in full by heading, 3 of 136: "CSV whitespace: `trim_ws` and `strip.white` do not do what the
  name suggests", "`match()` treats NA as a matchable VALUE, so two unknowns join to each other", and the readr/arrow
  lines of "Read-back shape must match write-back shape" (from the index line). The other 133 were read only as index
  lines.
- code-check.md, read in full by heading, 2 of 39: "Serialization loses meaning silently" and "A guard that fails
  toward pass" (its first two paragraphs and the remedy). The other 37 were read only as index lines.
- code-check-python.md: the header and 3 of 9 headings in full ("A script named after a stdlib module...", "Proxy
  variables do not take a pystac test offline...", "A conftest guard covers only the invocations that load it"). The
  other 6 were read only as index lines. The diff has no Python.
- code-check-shell.md (77) and code-check-spatial.md (101) were read only as index lines. No shell or spatial code
  changed in the R path under review.
- index, diff and changed files read from file.

Probes (read-only, from /tmp, sourcing R/fdis_age_catch.R into an environment, with no load_all and no writes into
the checkout) used arrow's `read_csv_arrow()` with R's defaults, which null `""` and `"NA"` only: `"N/A"`, `null` and
`NaN` stay strings, and a numeric field's edge space is trimmed.

## Enumeration (reader divergence)

Each row pairs the reader a guard checks with the reader that publishes or consumes the output.

| # | File / output | Guard reader | Published or consumed reader | Divergence axis | Verdict |
|---|---|---|---|---|---|
| 1 | data/fdis_age_codes.csv | 0230:104 readr, all `c`, `na = ""`, `trim_ws = FALSE` → `.knw_age_codes_check()` and `knw_fdis_age_catch()`'s unread refusal | knw_publish R/publish.R:94 arrow, `na = c("", "NA")`, no trim, inferred types | **NA string**: a code written `NA` is a code to readr and a null to arrow | **finding 1** |
| 2 | same | same | same | whitespace | closed by round 4. Probed: `"1+ "` is refused; arrow keeps it |
| 3 | same | same | same | type: `age_min` `"1.0"` or `" 1"` | `" 1"` passes the check, and arrow trims it to int64. `"1.0"` passes and arrow infers the column as double (probed). The values are right and only the schema moves. v3 is unpublished, and the manifest records the schema. Below the bar |
| 4 | same | same | same | quoted fields holding commas (several codes) | readr and arrow agree on all 126 rows, every column (probed) | held |
| 5 | same | same | same | encoding | the file is all ASCII (probed). A non-UTF-8 byte makes arrow stop, which is loud | held |
| 6 | same | 0299:202 readr, same settings | arrow, as row 1 | as rows 1-5 | same verdicts; **finding 1** |
| 7 | same | tests/testthat/test-fdis_age_catch.R:191 `read.csv(na.strings = "", strip.white = FALSE)` | (test only) | NA string (`"NA"` kept as a code); whitespace and quoting match readr's | same blind spot as finding 1 |
| 8 | same | data-raw/fdis_age_codes.R:35 and data-raw/fdis_age_size_check.R:39 readr with `age_min`/`age_max` `"i"` | logs only | a non-integer `age_min` becomes NA with a readr warning, so a status that wants both bounds NA passes | the build and publish gates (0230, 0299) read it as text and refuse it. Not published | held |
| 9 | same | R/publish.R:243 `read.csv(na.strings = character())`: `""` and `"NA"` are each null tokens | the Parquet | it reads `"NA"` as a null token, so a `"NA"` code nulled by arrow compares equal | cannot see finding 1 |
| 10 | fdis_catch_age.csv / fdis_pass_catch_age.csv | 0240:92-95 `.knw_age_sum_check()` on the RDS objects | 0240:113-114 `write_csv(na = "")` → arrow | NA string: `age_code` comes from 0230's `rd()`, which maps `"NA"` to NA (`na = c("", "NA")`), so no age code is ever the string `"NA"` | held. Probed: arrow and readr give the same `age_code` on 66,015 and 75,273 rows, with 53,879 and 60,917 nulls on both sides, and the RDS `age_code` is identical to arrow's |
| 11 | same | same | same | whitespace: `rd()` trims (`trim_ws = TRUE`) before the table is built | held |
| 12 | same | same | same | `n_counted` (a double in RDS, written to 15 significant digits) | integer counts. arrow infers int64, equal to the RDS (probed) | held |
| 13 | same | same | same | `flag_count_sentinel` | written TRUE/FALSE, read as bool. It is never NA (round 4, row 2) | held |
| 14 | same | same | same | `min_length_mm` / `max_length_mm`: NA written as `""` and read as null. Types are inferred from the first block | int64 on the proof build. A fractional length in a later block would stop arrow with a conversion error, which is loud | held |
| 15 | same | same | same | `KEY` / `site_visit` against the leading-zero override (publish.R:96) | strings, inferred as string, so the override is skipped | held |
| 16 | same | 0299:205 readr `age_code` (`na = ""`, `trim_ws = FALSE`), checked by `setdiff` against the codes table | arrow | the readers differ only on `"NA"`, which cannot occur (row 10) | held |
| 17 | same | R/publish.R:243 values check on all columns | the Parquet | the null tokens are symmetric | held |
| 18 | catch_age.rds / pass_catch_age.rds | 0230:549 `identical(readRDS(), x)` (PLACE=FALSE keep-check) | 0240 readRDS | same serializer | held |
| 19 | counts.csv (export) → age tables | 0230:150 `rd()` (latin1, `na = c("", "NA")`, trims) | data-raw/fdis_age_codes.R:32 `rd()`, the same definition | none | held. The raw export holds 26 counts whose AGE is the literal `NA`. `rd()` reads them as no code, as data/fdis_age_codes.csv row 2's note says, so they are documented |

### Enumeration 1 rows touched by round 4's fix

- **Row 9 (every code has a reading).** It holds for whitespace now. A literal `NA` code still breaks the "one row
  for no code" half once it reaches the Parquet: finding 1.
- **Row 10 (codes as recorded).** The codes table is now read untrimmed and a padded code is refused. Held.
- **Row 14 (Parquet = CSV).** Unchanged. It treats `"NA"` as null on both sides by design, so it cannot catch
  finding 1.
- **The fix itself.** `trimws()` covers `[ \t\r\n]`, a superset of what readr trims. A code of spaces only stays
  `"  "` under `na = ""` and is refused. The same `trim_ws = FALSE` read also brings `age_status` and `life_stage`
  under the vocabulary checks untrimmed, closing the same axis on those columns. The new test pins the refusal.
  The README wording is accurate.

## Findings

- **[minor]** R/fdis_age_catch.R:138 (with 0230:104, 0299:202, R/publish.R:94 and :243). `.knw_age_codes_check()`
  holds "one row for no code" on a readr view (`na = ""`), in which a code written `NA` is an ordinary code. The
  publish reads the same file with arrow, which nulls `"NA"`. A codes table holding both the empty row and an `NA`
  row passes every guard and is published with two null `age_code` rows: the 0230 and 0299 readr reads, the test's
  `read.csv`, and the publish's values check (`"NA"` is a null token on both sides).
  - **Who meets it.** A reader who joins the age tables to `fdis_age_codes` matching nulls, as 0299:135's
    description tells them to ("as R's joins do"), gets every no-code count twice, and half of the copies carry the
    `NA` row's reading.
  - **Probe.** The tracked table plus a row `NA,,,unknown,,…`: the check passed under the 0299 reader and under
    the test reader, and `read_csv_arrow()` returned 2 null `age_code` rows of 127.
  - **How it is reached.** By a hand edit. The raw export does carry the literal `NA` as an age (26 counts) and
    `rd()` folds them into no code, so a maintainer reconciling the table against the raw file could add the row.
    Row 2's note ("blank, NA or a lone space ... no age recorded") makes that less likely.
  - **Fix.** Refuse an `age_code` equal to `"NA"` in `.knw_age_codes_check()`: the load can never carry it, and the
    publish would null it. Or refuse any code in arrow's null set for this read. Pin it with a test row.
  - **Rule:** code-check.md "Serialization loses meaning silently" (a no-value token that one reader takes as a
    value), and the round-3 mechanism: the guard's test for "no code" is looser than the property on the publishing
    reader's view.
