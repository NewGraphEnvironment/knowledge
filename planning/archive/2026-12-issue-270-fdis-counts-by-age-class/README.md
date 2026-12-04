## Outcome

Backlog move 18 (#270), the age half of #245: the FDIS load now keeps the export's counts by age code. `0230` builds
`catch_age.rds` and `pass_catch_age.rds` through the new `knw_fdis_age_catch()` (counted number per visit or pass,
species and age code as recorded) and holds each to its sibling's counted numbers with `.knw_age_sum_check()`, which
`0240` runs again before it writes the CSVs. The tracked, hand-maintained `data/fdis_age_codes.csv` reads each of the
export's 126 codes, held to its own rules by `.knw_age_codes_check()` at load and publish. The three tables join the
unpublished `knowledge/fdis/v3` (owner's answer at the gate), and #219's owed upload step names them. The owner chose
two PRs, so the workbook second source was filed as #333. What was learned: the 885 visit × species `catch` rows with no
pass row sit on site visits with no `visits.csv` row at all, not on visits that exist (a planning finding corrected);
`0+-8+` is a real mixed-age count, and ages 9 to 25 are real ages on long-lived species. Five `/code-check` rounds,
four of them finding a defect inside the previous fix, all on one mechanism: a guard's "equal" looser than the
property, in how no value is read (a subset test, NA matching NA, readr's trimming against arrow's bytes, a code
written NA). The review ended on an enumeration (`review-verdict.md`). The workbook rows and the published Parquet's
null for no code are documented; a non-null token for no code is an option for the owner before #219's upload.
`research/fdis_export.md`, "Counts by age code", is the durable statement.

## Measurement

- The proof build (the published export's build, `PLACE=FALSE` with no database): 66,015 visit × species × age rows and
  75,273 pass rows; the four existing outputs kept byte-identical (md5) through eight `PLACE=FALSE` runs.
- 978,820 fish counted on kept visits (sentinels excluded): 25.1 % carry an age code, 7.0 % one that reads as an age
  (11.2 % in the 1990s, 4.3 % in the 2010s).
- Size classes against ages: 1,164 of 1,310 aged char in the fry class (under 80 mm) are age 0, 355 of 356 adults are
  3 or older, and the juvenile class spans ages 1 to 3+; only 54 of 4,697 measured chinook carry a single-year age.
- Wrong turn kept: the first `0230` age check stopped on 209 `catch` rows, which turned out to be on visits that are
  not kept; the check compares `catch` on kept visits and logs the 885.

## Evidence

`scripts/logs/fdis/20261204_*`

Closed by: the pull request for branch 270-backlog-move-18-fdis-counts-by-age-class
