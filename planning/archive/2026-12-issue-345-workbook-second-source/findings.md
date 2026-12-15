# Findings — Backlog move 32: the workbook second source (#345)

## Issue context

**If we do it:** each Fish Data Submission workbook site × species × date is classed against bcfishobs (in the FDIS export, in bcfishobs only, or new), so the workbook years and methods the export lacks bring their catch, effort and fished span. **If we never do:** those records join bcfishobs as presence only, with no count, effort or span.

Backlog move 32 in `planning/backlog.md`. It waits on move 29, which folds `research/fdis_export.md`, on move 23 (#307), which edits `CLAUDE.md` and `scripts/README.md`, and on move 30 (#344), whose folds edit `research/README.md`, which batch 51 also edits (the owner's word at #368's gate, 2026-12-06); moves 23 and 29 merged in PRs #363 and #364, and move 18 (#270), which edited `CLAUDE.md`, `_pkgdown.yml` and `NAMESPACE`, in PR #336. Run `/planning-init <this issue>` once move 30 has merged: one phase per batch, one PR. When the plan finds that a batch, or one of its members, is more than one PR's work, it carries the first piece and files each other piece as its own issue naming move 32.

## Batch 45: The workbook second source, its effort read

**Why here:** split from #245 at move 18's gate (2026-12-03); it reads the workbooks and the database's bcfishobs snapshot in one sitting on the database's host. #346's effort read is #333's first task (filed 2026-12-04 from #281's code review): `knw_fiss_visits()` reads effort from every Step 2 row `0250` calls electrofishing, through one shared function, and takes each pass's seconds once. The fix moves the evidence recipe, and the evidence rebuild rides move 8's retune (batch 46), not this move.

**Touches:** `R/fiss_visits.R`, `man/knw_fiss_visits.Rd`, `tests/testthat/test-fiss_visits.R`, `research/grayling_habitat.md`, `data/gr_use_workbook.csv`, `data-raw/grayling_workbook_use.R`, `R/bcfishobs_match.R`, a new `tests/testthat/test-bcfishobs_match.R`, `scripts/0250-fiss-evidence.R`, `scripts/0310-evidence-build.R`, `research/fdis_export.md`, a new `data-raw/workbook_bcfishobs_class.R`, `data-raw/fdis_downstream_end_check.R`, `data-raw/README.md`, `NAMESPACE`, `_pkgdown.yml`, `NEWS.md`, `scripts/README.md`, `CLAUDE.md` (move 18's half of #245 edited the last three). `knw_bcfishobs_match()` matches by the FDIS collection id a workbook record lacks, so the workbook class needs a new match by species, date and distance on `bcfishobs.observations`; `scripts/0310-evidence-build.R` and `data-raw/fdis_downstream_end_check.R` (behind "The site span" in `research/fdis_export.md`) call the matcher, so a change to its signature reaches both. Counts per class by year and species, deduped against FDIS as `0250` does. The workbooks are ignored and held on one machine. The gradient track's #322 also adds to `research/fdis_export.md`, so it and this move run one after the other. The baselines track's #281, which also edited `0250`, landed in PR #347, and this move takes `0250` as it stands; link's open work on a table of its own fish observations (records the provincial database lacks) could take class-3 records, so the class table names each record's source. Move 27 (#312), whose batch 38 edits `_pkgdown.yml`, waits on this move, and so do moves 13, 25, 26 and 28 (`CLAUDE.md`, `scripts/README.md`).

**Decided at the gate:** a PR of its own, split from #245 (the owner, 2026-12-03). To decide: the date and distance tolerances of the match; whether the classes are a tracked table or a research file only; which new bcfishobs load the class-3 rate is read against; whether boat electrofishing's effort is comparable.

| issue | title |
|---|---|
| #346 | knw_fiss_visits(): workbook effort read only from EF-coded rows, and seconds summed over species rows |
| #333 | Fish Data Submission workbooks as a second source beside bcfishobs (split from #245) |

## Batch 51: `research/grayling_habitat.md` folded (added 2026-12-05)

**Why here:** #346 (batch 45) rewrites the file's workbook-effort sentences, so the fold comes after it in the same PR; one read of the file serves both. The fold keeps the path and every heading another file cites (`research/README.md`, `research/baseline_anchoring.md`, `CLAUDE.md`, `data-raw/README.md`, `inst/NOTICE.md`, `NEWS.md`), and `research/README.md`'s row says what the file now covers.

**Touches:** `research/grayling_habitat.md`, `research/README.md`.

| issue | title |
|---|---|
| #359 | research/grayling_habitat.md: fold into one topic statement under the research-file check's limits |


## Measured while planning (2026-12-06)

- The database's `bcfishobs.observations`: 375,959 records (375,962 on 2026-11-20 in `research/fdis_export.md`, "The
  site span", on a database neither record names, so possibly another copy rather than a change), newest `observation_date` 9999-11-01 (a placeholder date; the log must
  read the newest real date), no table comment naming a load. Columns include `acat_report_url`, `source`, `source_ref`,
  UTM and `geom`.
- Every one of the 84 workbook report ids in `data/fiss_evidence.csv` appears as `reportId=` in `acat_report_url`, on
  19,671 bcfishobs records, all FDIS-keyed (`source` starts `FDIS Database`). 157,688 of all records carry a URL.
- The per-group Step 1, Step 2 and Step 3 CSVs under `data/<wsg>/` are tracked; the raw workbooks are needed only to
  rerun `0220`. The main checkout holds `data/fdis/build/{sites,fish}.rds` for `0250`.
- `scripts/0320` and the package's tuning code read no workbook table, so #346's fix moves no published number.
- `knw_fiss_nfc()` (`R/fiss_nfc.R:67-68`) sums `ef_seconds` and `ef_length_m` over every Step 2 row as well, into the
  tracked `fiss_sites_<wsg>_all.csv` (a sibling of #346's defect, filed separately in Phase 1).
- Stale first-party installs (`check_pkg_stale.sh`): link 0.78.1, fresh 0.57.1, wet 0.4.39 among others, held at the
  published build's versions.

## Plan review

`review-plan.md`: 3 blockers (batch 51 missing, move 30 not merged, classes that cannot partition every unit), all
confirmed and folded, with the gaps, ordering and acceptance findings.

## Errors Encountered

| Error | Resolution |
|-------|------------|

## Step 2 effort rows, measured before the seconds fix (2026-12-06, Phase 1)

Over the five groups' tracked `fiss_step2_fishcoll_<wsg>.csv`, bound as `0310` binds them (no owner group):

- 39,581 rows; 16 reports parsed in two groups repeat 6,940 rows (32,641 distinct ignoring the group); every repeated
  report parses to the same row count in each group.
- Electrofishing by `knw_fiss_method()` (`EF` 12,767 rows, `electrofishing` 3,435, `Electrofishing` 3; distinct rows):
  16,205 rows on 4,759 sites, 4,586 with seconds above 0. 9,193 rows on 2,251 sites carry no pass number and 11,387 no
  `method_number`. 5,956 site × `method_number` × pass keys; 222 record two different seconds (177 of them with no pass
  number), on 200 sites. 54 sites carry two `method_number`s.
- The conflicts look like separate efforts written under one key, not typos: site 19729:10 records 1,242 s over
  1,000 m and 445 s over 1,092 m with no pass number; 17042:55's pass 3 records 151 s over 16.1 m and 195 s over 13.1 m.
  So a site with a conflicting pass reads no seconds (its area still reads), and a missing pass or method number is a
  key value of its own (its rows repeat one seconds in 1,986 of the 2,251 such keys, 88 record none).
- Boat electrofishing: 7,978 rows on 1,771 sites (1,770 with seconds); presence-only by gate answer 1.

## Workbook units against bcfishobs, measured before the classes (2026-12-06, Phase 2)

On the database's `bcfishobs.observations` (375,959 records, newest real `observation_date` 2026-10-10), keyed by the
record's EcoCat report (`acat_report_url`'s `reportId`):

- `data/fiss_site_species.csv` (0250's new table): 26,703 site × species × method rows over 213 reports; 26,493
  placeable and dated. All 213 reports carry bcfishobs records, 25,005 of them, every one FDIS-keyed; 13,539 from a
  collection in the export (14 only through `data/fdis_repeat_surveys.csv`). The rest are FDIS collections the
  electrofishing-only export lacks, so class 2 is mostly other methods.
- Of the 23,512 records with a same-report, same-species, same-date unit, the nearest sits at 0 m for 61.9 %, within
  10 m for 75.1 %, 50 m 93.1 %, 100 m 96.6 %, 250 m 97.7 % (99th percentile 5.1 km).
- Rows matched (site × species × method, before collapsing methods into units): same day 50 m 22,155; ±1 day 50 m 22,287; same day
  100 m 22,988; ±1 day 100 m 23,136; same day 250 m 23,404; ±1 day 250 m 23,559. Char pooled (BT, DV and hybrids)
  gives the same counts at every setting. The owner chose the same day and 100 m.
- At the default, the unmatched rows' nearest same-report, same-species, same-date record sits a median 746 m away
  (10th percentile 128 m): other sites, not a tolerance edge. 1,333 unmatched rows have no record of their report and
  species at all. 483 carry a species label the codes table does not read; of those labels only `ACT` and `TP` are
  bcfishobs codes (`WSC`, `PMC`, `YSU`, `NFP` are not), so a unit whose species bcfishobs never codes is set apart as
  unmatchable, not counted as new.
