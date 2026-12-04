# Findings — Backlog move 18: FDIS counts by age class and the workbook second source (#270)

## Issue context

**If we do it:** each FDIS visit carries its catch by age class, and the Fish Data Submission workbooks add the catch, effort and fished span of the sites the export lacks, each classed against bcfishobs. **If we never do:** counts stay summed over ages, and the workbook years and methods the export lacks join bcfishobs records with no count, effort or span.

Backlog move 18 in `planning/backlog.md` (batch 27). Run `/planning-init 270`.

When the plan finds that a batch, or one of its members, is more than one PR's work, it carries the first piece and files each other piece as its own issue naming move 18, for the next `/backlog-sweep` to place in another move.

## 27. FDIS counts by age class, and the workbook second source

**Why here:** #245 was split from move 7's gate (#176) to follow its tested `knw_fiss_*` parser, which has merged (PR #249). Both halves read the FISS and FDIS loads; its own gate decides one PR or two.

**Touches:** `scripts/0230-fdis-load.R`, `R/fdis_passes.R`, `scripts/0220-fiss-xls-parse-nfc.R`, `scripts/0250-fiss-evidence.R`, `research/fdis_export.md`

**Decide at the gate:** one PR or two (the age classes touch the FDIS load, the workbook source the FISS scripts); the age tables rebuilt through `PLACE=FALSE 0230`, which reads no database, never a full rerun, whose placement does not reproduce (#246); whether the age tables join `knowledge/fdis/v3` before its first upload (#219).

| issue | title |
|---|---|
| #245 | FDIS counts by age class, and the Fish Data Submission workbooks as a second source beside bcfishobs |

## Member #245 (the batch's one issue), as read at planning

Its two asks: keep `counts.csv`'s age split per visit (or pass), species and age code, with the same sentinel and
missing-count handling, and say how the age codes map to the size classes `0240` assigns; and class each workbook site ×
species × date against bcfishobs (in the export; in bcfishobs only; new), with counts per class by year and species.

## Planning measurements (2026-12-03, raw export, before the repeat drop)

- `counts.csv`: 114,217 rows on 100,644 KEY × species pairs. My first read called the 10,559 multi-row pairs "the age
  split"; the Plan review measured, through `0230`'s reader, that of 10,292 fish-code pairs with several rows only 1,685
  hold more than one age: most extra rows are length bins (8,650 KEY × species × age groups repeat, 5,641 with differing
  bounds).
- `AGE` values: 15,331 rows (13 %) carry any non-blank code; whole-year codes (`N` or `N+`) are 6.0 % of rows and 7.0 %
  of fish counted with sentinels excluded (review A4). Blank `AGE` carries 742,682 of 990,606 fish counted (fish codes,
  sentinels excluded); my first figure, 5.77 M, included the 99999 and 9999 sentinels. Codes span whole years, ranges,
  sets (`1+,2+`), open bounds (`>2`), letters (`YOY`, `J`, `A`, `F`, `M`, `P`) and typos; the 2022 fish files add about 57
  more (scale-reading marks such as `REGEN`, `NO SCAL`; `PARR`, `ADULT`; values 27 to 59). These are raw-export figures,
  before the repeat drop: the research section re-measures on the kept visits.
- `0230`'s reader (`rd()`) folds a blank, a written `NA` and a lone space into one `NA` and trims whitespace.
- 257 fish-code count rows (2,189 fish) sit on a `KEY` with no `visits.csv` row, on visits that exist: `catch` counts
  them and `knw_fdis_passes()` does not (885 visit × species with no pass row in the published build's log).
- The main checkout's `data/fdis/build/` holds no `passes.rds` or `pass_catch.rds`; the `knowledge-231` worktree's build
  holds both (checked 2026-12-03). `MANIFEST.md5` lists 26 files, all md5-checked by `0230`.
- `0230` drops `AGE` when it reads `counts` (it reads `KEY`, `SPECIES_CODE`, `NUMBER_CAUGHT`, the length bounds), so
  the sum over age rows happens in `catch`'s and `knw_fdis_passes()`'s group-by.
- `fish.rds` keeps each measured fish's `age` already.

## What planning found on the workbook half

- `knw_fiss_visits()` (R/fiss_visits.R) already builds workbook sites as site × species × method rows with step-2 effort.
- `0250` dedupes workbook fish against the export (same date and zone, 50 m, a shared species and length) and reads no
  bcfishobs.
- `knw_bcfishobs_match()` joins by the FDIS collection id in bcfishobs' `source`; a workbook record has none, so the
  workbook class needs a new match by species, date and distance, against the database's `bcfishobs.observations`.
- The workbooks under `data/<wsg>/fiss_xls/` are ignored and held on one machine (and a worktree copy).

## Phase 2 (2026-12-04, the proof build)

- The planning finding "257 fish-code count rows (2,189 fish) sit on a KEY with no `visits.csv` row, on visits that
  exist" was wrong on its last clause: every one of the 885 visit × species `catch` rows with no pass row is on a site
  visit with no `visits.csv` row at all (the 885 `catch` rows whose `site_visit` is not in `sites` are the same 885),
  2,189 fish counted. They are in `catch.rds` and in neither age table, which cover the kept visits (`sites`). So on
  the export no count sits on a kept visit's non-pass `KEY`: the function's visit/pass grain difference holds in
  code and fixtures but moves no row here. `0230`'s check compares `catch_age` to `catch` on kept visits and logs the
  885.
- The age reading: ages 9 to 25 in the fish files sit on suckers, char and whitefish (median lengths 392 to 552 mm by
  age), so they read as ages; 27 to 30, 58 and 59 sit on sculpins, a small whitefish and rainbow trout and do not.
  `0+-8+` is one count of 11 bull trout at 60 to 510 mm (three copies of one survey in the raw export; round 1 corrected "three counts"): a real mixed-age range (0 to 8), not the implausible
  code the plan guessed. 126 distinct codes; `UR` needed a rule the draft lacked.
- Proof: `PLACE=FALSE 0230` wrote `catch_age.rds` (66,015 rows) and `pass_catch_age.rds` (75,273 rows), kept the four
  existing files by md5; a second run wrote nothing (`scripts/logs/fdis/20261204_fdis_load-place-false.log`). Fish
  counted with an age code on kept visits: 245,745 of 978,820.

## Errors Encountered

| Error | Resolution |
|-------|------------|
| Plan built the visit age table from the passes, which cannot sum to `catch` (review B1) | Each table built from `counts` at its own grain |
| `0230`'s age check stopped on 209 `catch` rows with no age row | They are on site visits with no `visits.csv` row (not kept); compare `catch` on kept visits, log the rest |
| `0240`'s age check was a subset test, so an emptied or doubled age table passed (code-check round 1) | `.knw_age_sum_check()` in the package, run by `0230` and by `0240` against `catch.rds` and `pass_catch.rds`; reproduction refused |
| The sum check passed an age table missing its sentinel-only rows, and `0299` published a codes table read apart from the tables (code-check round 2) | The check also matches sentinel flags and treats an NA group with no sibling as a difference; `0299` refuses an age code the codes table lacks |
| No age code is a null in Parquet, which SQL/duckdb/polars joins never match, and `0299` published the codes table checking only coverage (code-check round 3) | Descriptions and `data/fdis_README.md` say joins must match nulls (the stored null stays, as decided at the gate; a non-null token is offered in the PR); `.knw_age_codes_check()` runs in `0230`, `0299` and the data-raw script, with tests |
| Every read of the codes table trimmed whitespace, which the publish keeps (code-check round 4) | Read with `trim_ws = FALSE`; `.knw_age_codes_check()` refuses a padded code |
| A literal `NA` code reads as a code under readr and as a null under arrow (code-check round 5) | `.knw_age_codes_check()` refuses an `age_code` written NA |
| A stray `git add -A && git commit -o … ; git reset --soft HEAD~1` line staged everything | HEAD checked intact; the index was only staged |
