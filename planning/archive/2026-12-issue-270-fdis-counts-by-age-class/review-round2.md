# Code-check round 2 (#270): branch diff origin/main...HEAD, round 1's fix e644ad71..HEAD

## Checklist read

- code-check-python.md: in full (no Python in the diff).
- code-check-r.md, by heading: "CSV whitespace: `trim_ws` and `strip.white` do not do what the name suggests",
  "Serialization"-adjacent readr/NA handling via the index; the rest (about 150 headings) not read, as the diff uses
  none of their tools or shapes beyond dplyr summarise/filter and readr, whose index lines were checked.
- code-check-shell.md, code-check-spatial.md: no heading read (no shell, git or spatial code in the diff).
- code-check.md: the prose of every H3 under `## Mechanisms` (opening paragraphs, table rows skipped); no
  "Rules that stand alone" heading read in full.

Index, diff and changed files read from file.

## What the sum check tests, against what readers assume

`.knw_age_sum_check()` (0230 on the tables it builds, 0240 on the files it is about to write) holds, per visit (pass) x
species, the sum over ages of `n_counted` to the sibling's `n_counted`, plus the grand total, plus (0240 only) each
`pass_catch_age` row's `site_visit` to its `KEY`'s. Probed on the proof build in `data/fdis/build/` (read only, in
memory):

| Case a reader of v3 would be hurt by | Caught? |
|---|---|
| age table emptied, doubled, or a row's count changed | yes |
| age table from a run with another kept-visit set (rows on visits not kept, with fish) | yes |
| pass row whose `site_visit` is not its `KEY`'s, or a `KEY` not in passes | yes (0240) |
| age groups whose counts are all sentinel (`n_counted` NA) dropped or added | **no** (finding 2) |
| age table on a visit outside the kept set holding only sentinel counts | **no** (finding 2) |
| age codes relabelled with sums unchanged (probe: every code collapsed to NA passes) | no; needs a code change in 0230, which `PLACE=FALSE`'s `identical()` refuses where the old table is present; not reported as a finding |
| length envelope or `flag_count_sentinel` wrong | no; same, not reported |
| published `fdis_age_codes` lacks a code the age tables carry | **no** (finding 1) |
| `0+-8+` note and research sentence (one survey under three collection ids, kept once) | checked: counts.csv has the count on 50072_4_1, 50092_4_1 and 50112_4_1; the first two are `dropped` to 50112_4_1 in `data/fdis_repeat_surveys.csv`; catch_age holds one row of 11 |
| research: the 885 have no `visits.csv` row | checked: `no_pass` is all catch not in `pass_catch`, `catch_no_site` is catch not in `sites` (built from visits.csv), a subset of it; both 885, so equal |
| Parquet round trip of the three tables (codes like `N/A`, `-`, `0`) | checked: all three read as string `age_code`, `.knw_values_differ()` empty |

## Findings

- **[severity: fragile]** scripts/0299-fdis-publish.R:128-131 — `fdis_age_codes` is published from the tracked
  `data/fdis_age_codes.csv` as it stands at publish time, and nothing at publish (or in 0240) holds it to the codes the
  age CSVs carry. The only refusals of a code the table lacks are `knw_fdis_age_catch()` (at 0230's build) and
  `data-raw/fdis_age_codes.R` (run by hand, checking the export, not the built tables); `.knw_age_sum_check()` never
  reads `age_code`. The file is advertised (0299's description, CLAUDE.md, research) as hand-maintained and revisable
  apart from the tables, so a revision that respells or merges a code row after the build (folding `Unknown`, `unknown`,
  `UNK` into one, or `j` into `J`) publishes a v3 whose join leaves those age rows with no reading, silently NA, while
  the age tables still carry the old spelling. Today every code in both built tables is in the file (probed). Remedy:
  0299 refuses any `age_code` in `fdis_catch_age.csv` / `fdis_pass_catch_age.csv` absent from the codes table it
  publishes (blank against the empty row).
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** R/fdis_age_catch.R:107-110 — the check reads a coarser grain than "this age table is this
  build's": where the sibling's `n_counted` is NA, an age group that is absent gives `n_age` NA and passes as equal, and
  `bad_off` coalesces an NA group to 0, so a group off the sibling with only sentinel counts passes too. Probe: dropping
  all 60 sentinel-only rows from `catch_age.rds` passes the visit check against catch.rds on kept visits (returns 0), and
  the same for the 60 in `pass_catch_age.rds`; the totals use `na.rm`, so they agree. The regression that produces it is
  the rule the guard exists to hold: `by_age()`'s `filter(is.na(n_counted) | n_counted != 0)` written as
  `filter(n_counted != 0)` drops exactly these rows, and v3 would publish without the sentinel rows the description
  promises ("the row NA where every count in it is"). A sibling NA does not imply age rows (catch has 310 NA pairs on
  kept visits with no sentinel, measured fish only), but both siblings carry `flag_count_sentinel`, and on this build
  every flagged pair is an NA pair (60 of 60 in catch on kept visits, 60 in pass_catch). Remedy: also require, per group,
  `any(age$flag_count_sentinel)` to equal the sibling's `flag_count_sentinel`, and treat an off-sibling NA group as a
  difference. The 0240 comment (lines 298-303) and NEWS ("stops unless each sums to its sibling's counted number") are
  otherwise accurate.
  - **Rule:** code-check.md "A proxy is not the property"

No other issue found in round 1's fix (e644ad71..HEAD): the 0240 check now runs the shared function on both tables
before any CSV is written, removes only the age CSVs on failure, and 0299 then refuses a v3 with them missing; the
`0+-8+` wording matches the data.
