# Findings — Backlog move 38: workbook catch and effort read again, the class-3 rate on a fresh bcfishobs load (#394)

## Issue context

**If we do it:** the workbook tables count fish caught, effort as fished and area over the passes the catch covers, every
species label the code table holds reads as its code, and the class-3 rate is read against a fresh bcfishobs load as well
as the database's snapshot. **If we never do:** report 17042's estimates stay counted as catch, multi-species sites keep
their effort multiplied, multi-pass sites keep one pass's area under the whole catch, and "not in bcfishobs" cannot be
told from "not yet loaded".

A backlog move: `planning/backlog.md` orders it (move 38). Start it with `/planning-init <this issue>`, one phase per
batch, one pull request. When the plan finds that a batch, or one of its members, is more than one PR's work, it carries
the first piece and files each other piece as its own issue naming move 38, and places it nowhere in the backlog file.

## Batch 56: workbook catch and effort read again

Why here: one rerun of `0220`, `0225`, `0250` and `data-raw/workbook_bcfishobs_class.R`, in that order, on the machine
holding the workbooks and a database with bcfishobs. `scripts/0310-evidence-build.R` reads `knw_fiss_visits()` on
`data/fiss_evidence.csv`, so #386's area changes the evidence, and move 8's evidence rebuild waits on this move and
carries it; #391's estimates are all in species `0250` leaves out of that table.

Touches: `R/fiss_nfc.R`, `tests/testthat/test-fiss_nfc.R`, `R/fiss_visits.R`, `man/knw_fiss_visits.Rd`,
`tests/testthat/test-fiss_visits.R`, `scripts/0250-fiss-evidence.R`, `data/fiss_evidence.csv`,
`data/fiss_site_species.csv`, `data/fiss_bcfishobs_class.csv`, `data/nfc.gpkg`, `data/nfc_coverage.gpkg`,
`research/fdis_export.md`, `man/knw_fiss_nfc.Rd`, `data-raw/grayling_workbook_use.R`, `data/gr_use_workbook.csv`,
`research/grayling_habitat.md`, `data-raw/fiss_visits_effort_check.R`, and each group's workbook site tables.

Decided at the gate: (to be set at this move's plan gate) whether a fractional or estimated total is withheld from
`n_caught`, kept in its own column, or rounded; whether the site tables' effort columns become per method or
electrofishing only; whether `fished_length_m` sums over passes or takes the longest.

| issue | title |
|---|---|
| #381 | knw_fiss_nfc(): workbook site effort summed over species rows (sibling of #346) |
| #386 | knw_fiss_visits(): workbook area from one pass while seconds sum over passes |
| #387 | 0250: workbook species labels 'Trout Perch' and 'Peamouth' miss their codes |
| #391 | 0250: report 17042's Step 2 totals are fractional estimates counted as fish caught |

## Batch 57: the class-3 rate on a fresh bcfishobs load

Why here: the same class script and sitting, after batch 56 settles the units the rate is read over. Decided at move 32's
gate (the owner, 2026-12-06): a fresh load into `bcfishobs_<yyyymmdd>`, `bcfishobs` left as link reads it. fresh's loader
cannot load bcfishobs from a current checkout until its open fix lands.

Touches: `research/fdis_export.md`, `data-raw/workbook_bcfishobs_class.R`, `data/fiss_bcfishobs_class.csv`,
`data-raw/README.md`, and a new tracked log of the run.

Decided at the gate: (to be set at this move's plan gate) how the fresh load is made and into which database; whether
the second reading is a table of its own.

| issue | title |
|---|---|
| #384 | Workbook class-3 rate against a fresh bcfishobs load (bcfishobs_<yyyymmdd>) |


## Measured while planning (2026-12-06, m4, tracked Step 2 forms of cotr, lnth, pine, unth and upce)

- Step 2 rows: 39,581 over 209 reports. Fractional `total_number` only in report 17042: 120 rows (LNC 29, LSU 29,
  RSC 30, LKC 23, NSC 9), at 34 of its 86 sites; the report's comment: "Total numbers of fish were estimated from
  subsample at sites with high abundance". 24 whole-number rows (308 fish) sit at those 34 sites.
- No other comment in the forms names a count as estimated; site 51767:8 reads "Observed 7 rainbow trout,
  approximately 90-160mm FL. Not captured or measured." and its 7 count as caught.
- Seconds by method (rows with a value): electrofishing 15,859, boat electrofishing 7,975, minnow trapping 10, visual
  observation 1, no method 14. 1,779 sites carry seconds on a method other than electrofishing; 4 on both (the Plan
  review, de-duplicated across groups: 1,770 boat sites, electrofishing seconds at 4,586 of 4,759 sites, none carrying
  both, the 4 being electrofishing beside minnow-trap, visual or blank-method seconds).
- Electrofishing sites 4,759; multi-pass 448; multi-pass with more than one distinct length 25.
- FDIS visits (`scripts/0230-fdis-load.R:191-192`): area summed over passes, `fished_length_m` the longest.
- `nfc.gpkg` is the no-fish rows of each group's site GeoPackage with every column, so `total_ef_secs` reaches it;
  `0225` stamps `knowledge_commit` on both GeoPackages.
- Upstream bcfishobs publishes its processed `observations.parquet` publicly on the Province's object storage
  (`bchamp/bcfishobs/`), last modified 2026-12-01 05:49 UTC, 375,959 features, BC Albers, the same 34 columns as
  `bcfishobs.observations` here; this machine's `bcfishobs.observations` also holds 375,959 rows, newest real date
  2026-10-10, no table comment. fresh's own loader still fails at its bcfishobs stage (an open fix in fresh).
- The matcher reads `observation_key`, `fish_observation_point_id`, `species_code`, `observation_date`, `source`,
  `utm_zone`, `utm_easting`, `utm_northing` and `acat_report_url`, not the geometry (`R/bcfishobs_match_workbook.R:57-59`;
  corrected by the Plan review).
- Stale first-party installs listed by soul's check (fresh 0.57.1, link 0.78.1, wet 0.4.39 among them): none read by
  this move's scripts, which load the source tree.
- Workbooks: the main checkout on m4 holds `data/<wsg>/fiss_xls/` for all five groups (141 to 379 MB each).

## Errors Encountered

| Error | Resolution |
|-------|------------|
