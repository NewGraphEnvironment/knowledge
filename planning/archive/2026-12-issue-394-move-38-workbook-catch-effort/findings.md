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

## Measured in the rerun (2026-12-07 UTC, m4, `fwapg` via `PGSERVICE=fresh_local`, published run 20261102_203300-60ab009d)

The baseline log's stamp (`knowledge 46f15dd7`) names the commit before the check script existed: the script ran
untracked and was committed with the log in 854c6483, whose script wrote it (round 3 of the branch review).
Logs: `scripts/logs/fdis/20261214_fiss_effort_area.txt` (rerun, after the lint tidy; the same numbers as the first rerun) and `20261206_fiss_effort_area-baseline.txt`.

- Baseline: `0220` (five groups, about 1 min) and `0250` (11 s) on the code before the fixes reproduce every tracked CSV
  byte for byte and every site GeoPackage by content. Each group's reconcile differs in two rows, not one:
  `clip_polygon_source` (`local_fwapg` → `fwapg`, pine already `fwapg`) and `enumerate_db_source`, whose `expected`
  cell an older 0220 wrote as `tunnel` and today's writes blank. Both are rewritten by the rerun.
- Site tables (de-duplicated across groups): electrofishing seconds at 4,383 sites (sum 3,191,558 s), length at 4,392;
  boat electrofishing seconds at 1,769 sites, length at 1,764; an ambiguous pass leaves 203 electrofishing sites and 1
  boat site with none. Against BASE: `total_ef_secs` moves at 2,453 sites (all fall: 0 rise), 2,634 from 0 to blank and
  1,977 from a value to blank; `total_ef_len_m` moves at 3,559 (3,149 rise, mostly sites with no `ef_length_m` that now
  read `length_m`). Every value equals a distinct-pass reading of the forms written without the package. Site 17042:72
  reads 327 s (1,962 before). `total_fish` moves at report 17042's 34 sites only (to blank).
- `nfc`, `nfc_source`, `any_caught` unchanged at every site (the hold allows only effort columns and `total_fish`).
- `knw_fiss_visits()` on the evidence: seconds move on 1 row, area on 43 rows (38 sites), length on 13 rows (11 sites);
  287 rows score at BASE, 274 now (13 stop, none start, each at a pass that disagrees on length or area); 6 scoring rows
  leave the tuning's area range (29177:48, 52345:1, 52772:43, 52772:44, 52772:52), none enter.
- #391: 144 rows at report 17042's 34 sites, 24,109.4186 fish (the plan's 24,109.42, rounded). No other report
  carries a fractional total.
- #387: the bucket `species_unmapped` falls by 95, not the plan's 114: 114 was the Trout Perch fish across groups;
  over owner groups 100 Trout Perch and 4 Lamprey fish now read, 9 of them at sites with no Step 1 row (bucketed there
  first). At sites 17491:1, 49421:1 and 49421:2 a Step 2 row coded `L` and Step 3 fish labelled `Lamprey` were two
  units, each fish counted twice; they are one now (`fiss_site_species.csv` rows 26,700 → 26,697), and their fish now
  match FDIS by length, so the overlap moves at reports 49421 (109 → 112) and 17491 (27 → 28) beside 52187 (1,481 →
  1,486). The sites judged FDIS surveys stay 2,939, and `data/fiss_evidence.csv` is byte-identical.
- Labels still unread (rows of both forms, distinct across groups): WSC 1,033, Unidentified Species 58, PMC 52, YSU
  33, NFP 24, SC 8, ACT 6, LNS, LSC, MU, RT 1 each.
- Class table: units 26,263 → 26,260 (the three merged Lamprey units); unmatchable 684 → 629 (TP, L and PCC units
  now coded); not_in_bcfishobs 2,953 → 2,969; in_export fish 154,088 → 130,259 (the estimates withheld).
- `data/gr_use_workbook.csv` unchanged.

## Phase 2: the fresh bcfishobs load (2026-12-13 UTC, m4, database `fwapg`)

- Upstream's processed file is rebuilt weekly and served under one name: on 2026-12-13 it was the 2026-12-08 build
  (Last-Modified 2026-12-08 05:43:51 UTC, 41,801,691 bytes, md5 dc5897ea), the 2026-12-01 build decision 4 named being
  gone. Loaded as `bcfishobs_20261208.observations` (the schema named from the build loaded, as #384's
  `bcfishobs_<yyyymmdd>`), `bcfishobs` untouched: `CREATE SCHEMA`, `ogr2ogr ... -lco SCHEMA= -lco FID=ogc_fid -lco
  GEOMETRY_NAME=geom -dim XY` (11 s), primary key on `observation_key` (text keys as the source's).
- 375,963 records (the snapshot 375,959), newest real date 2026-10-10 in both; by key 1,799 added and 1,795 dropped.
- The class run on it gives every unit the class it takes on the snapshot (same counts, same sensitivity table); 196
  matched rows carry a new key (joined on site, species and key; round 4 of the branch review, whose count replaced a
  row-order comparison of 227 and 48), and no unit's matched points differ. Logs
  `scripts/logs/fdis/20261214_workbook_bcfishobs_class.txt` (snapshot) and `-bcfishobs_20261208.txt`.
- The 957 units `0250` judges FDIS surveys that match no record: 658 with no record of their report at the site that
  day, 299 with records of other species there, none of theirs. Identical on both loads.
