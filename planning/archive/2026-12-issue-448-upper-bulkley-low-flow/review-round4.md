# Code-check round 4 (#448): branch review

Diff: `git diff $(git merge-base origin/main HEAD)...HEAD` at 9fe5105 (script unchanged since 52d6e6e, the commit the
run log and run record name).

## Checklist read

- `code-check-python.md`: in full (no Python in the diff).
- `code-check.md`: every H3 under `## Mechanisms` in prose (tables skipped); from "Rules that stand alone", the
  headings by index only, none bearing on this diff beyond "Documentation Staleness" (read). 0 Mechanisms headings
  skipped.
- `code-check-r.md`, read by heading: "A `data-raw/` script must load the source tree, not the installed package";
  "`system2(stdout = TRUE)` warns on a non-zero exit instead of raising..."; "Postgres row order is never fixed unless
  the query fixes it..."; "A database driver's value is not a base R type — and it fails twice"; "`match()` treats NA
  as a matchable VALUE..."; "`sort()` and `order()` collate by `LC_COLLATE`..."; "`nzchar(NA)` is TRUE...". The rest
  (about 150 headings) not read: their tools or shapes are not in the diff.
- `code-check-spatial.md`, read by heading: "A Freshwater Atlas main stem's downstream end lies on the receiving
  river's centreline, not at the confluence"; "FWA `upstream_route_measure` misses the next segment's start"; "FWA main
  flow is not edge type 1000 alone"; "FWA lookup area follows watershed codes, so side channels get the river's"; "A
  relation between FWA watershed codes is not a place". The rest (about 120) not read.
- `code-check-shell.md`: no heading read in full; the diff runs `git status` / `git rev-parse` through `system2()`
  only, covered by the R heading above. About 140 not read.

index, diff and changed files read from file

## Enumeration 1: every input the script reads, against what the run record and log name (18 rows)

Derived from `data-raw/segment_low_flow_flag.R` at HEAD, `data/segment_low_flow_run.csv` and
`scripts/logs/flow_window/20261221_segment_low_flow_flag.txt`.

| # | input (line) | what names or pins it | verdict |
|---|---|---|---|
| 1 | the script itself (whole file) | clean-tree check (71-76) on its path; `knowledge_commit` in run record and log | pinned |
| 2 | `R/` (sourced `R/run_ledger.R` 52; `load_all()` 55) | clean-tree check covers `R`; commit | pinned |
| 3 | `data/window_low_flow_run.csv` (81) | clean-tree check; constants echoed in log and run record (`normal`, `min_normal`, `min_p10`, `min_frac`) | pinned |
| 4 | `data/window_low_flow_gauges.csv` (178, 331) | clean-tree check; commit; known answer (254-268) and six-median guard (339) read it | pinned |
| 5 | HYDAT database (`HYDAT=` or tidyhydat default, 88) | release date from `hy_version()` refused unless it equals run227's (91); `hydat_release` in record and log | pinned by release |
| 6 | daily flows via `wet::wet_station_daily()` (222) | HYDAT release (row 5); non-approved day refused (223) | pinned by release |
| 7 | wet package code | `wet_version`, `wet_commit` (40-hex `RemoteSha` required, 97) in record and log | pinned |
| 8 | monthly-flow manifest (`wet_catalog()`, option `wet.catalog_url`, 105) | URL (`wet_catalog`), `built`, digest of 43 parts' key+md5 in record and log | pinned |
| 9 | catchment-tree manifest (option `wet.traits_catalog_url` or wet's internal URL, 106) | URL, `built`, digest of the BULK part in record and log | pinned |
| 10 | the 43 `segment_monthly` parquet objects (read by `wet_segment_monthly()`, 363) | HEAD size/ETag against manifest md5 before (116-120) and after (367-370) the reads; manifests re-read and digest compared (371-374) | pinned (accepted tradeoff: changed-and-back, and read_parts = parts read) |
| 11 | the BULK `segment_traits` object (`wet_segment_traits(catalog = traits_catalog)`, 202) | same as row 10 | pinned |
| 12 | fwapg `fwa_stream_networks_sp`: the reach (143) and the mouth (157) | not in the commit token (accepted); `reach_segments` 295, `reach_km` 116.598 in record; mouth, contiguity and 105-130 km stops | bounded (accepted) |
| 13 | fwapg tables read by `wet::wet_station_snap()` (186) | snap and lake flags must equal the tracked table's (191-195) | bounded (accepted) |
| 14 | constants `bulkley_blk`, `morice_blk`, `gauge_id`, `need_m3s`, window | in record (`reach_blue_line_key`, `above_blue_line_key`, `gauge`, `need_m3s`, `window`) and commit | pinned |
| 15 | constants `source_years`, `source_count(_11)`, `reach_km_range`, `edge_kind` | code at the commit; source counts printed in log | pinned by commit |
| 16 | `wet_monthly_error_sha` (60), the commit whose figures the log quotes | printed in log; figures re-read at that commit (see enumeration 2, rows 40-42) | pinned |
| 17 | literal six chinook spawning medians (339) | guard against `research/window_low_flow.md`'s table, read from row 4's file; table matches log (26, 61, 71, 34, 56, 62) | holds |
| 18 | environment: `LOG`, `PG*`/`PGSERVICE` | LOG names only the output; database identity is row 12's accepted gap | as accepted |

No input outside these was found: the script calls no knowledge function besides the sourced ledger helpers, so
`load_all()` reads only `R/` (row 2). Round 3's 15 rows plus rows 15, 17 and 18.

## Enumeration 2: every prose sentence with a number or quantifier the diff wrote or changed (52 rows)

Evidence: the log, `data/segment_low_flow_*.csv`, `data/window_low_flow_gauges.csv`, the ignored parquet (read
here), HYDAT 2026-10-19 (September means at 08EE003 recomputed with tidyhydat), the source PDF (Zotero attachment
IQ89I7BK: text extracted and Figure 4's page rendered) and wet's `research/monthly_error.md` at 593877b.

### research/segment_low_flow.md

| # | line(s) | claim | evidence | verdict |
|---|---|---|---|---|
| 1 | 6-8 | knowledge 52d6e6e, wet 0.13.7 at 593877b, catalogue 2026-12-05, tree 2026-12-04, HYDAT 2026-10-19; second run byte-identical tables and record | run csv; both logs identical bar start/finish lines (`cmp` after dropping them), both at 52d6e6e | holds |
| 2 | 10-11 | 20 of 45 Septembers under 1; 7 of 13 in 1986-1998, the source's count | log; HYDAT recompute (1986, 87, 90, 91, 92, 95, 98); PDF p. 7 | holds |
| 3 | 11-12 | typical 1.12, dry (one in ten) 0.42 m³/s | 1.64659 × 0.6832 = 1.125; × 0.2547 = 0.419 | holds |
| 4 | 12-14 | 117 km; 74 km normal, 32 more typical, lowest 11 km Morice to Buck Creek dry only | reach csv 116.598, 73.54, 32.018, 10.632; parquet: dry-only 0-10.632 km, area step 567 km² at 10.632 km | holds |
| 5 | 14-16 | routed 1.6 × gauge; scaled, every segment above Buck Creek with flow (105.6 km) under in a normal September | log 1.60; routed gauge_scaled 105.559 normal; parquet: the 2 no-flow segments at 38.7 and 95.3 km | holds |
| 6 | 16-17 | BULK box ≥ 1,000 km², lake outlets out, dry September 25 to 77 %, 08EE003 lowest | gauges csv: 8 gauges, 25.47 (08EE003) to 76.73 | holds |
| 7 | 21-24 | three quotes, pp. 6, 7, 7 | PDF text (printed pp. 6-7) | verbatim |
| 8 | 25 | evidence data rows 121, 865, 866 | `literature_evidence.csv` rows: the same key, pages 6/7/7, SALMON/CO/SK migration | holds |
| 9 | 25-26 | "the Bulkley River east of Houston", p. 7 | PDF p. 7 | verbatim |
| 10 | 28-29 | Figure 4: one September mean a year, 1980-1998, no station named | rendered figure: 19 points 1980-1998, legend "Upper Bulkley" | holds |
| 11 | 29-30 | follows point for point (0.39 1981, 5.00 1984, 0.37 1991, 6.07 1996) | rendered figure against log's 19 values | holds |
| 12 | 30-31 | last 13 give 7 under 1, 8 at or under 1.1 against 9; 1989 is 1.1007 | HYDAT recompute: 1989 1.100667, 1994 1.0982 | holds |
| 13 | 34-36 | no BULK row of the timing table is September | `life_history_timing.csv` BULK rows: none 09-01..09-30 | holds |
| 14 | 40-41 | 2,319 km², 1.1 km above the Morice; 45 Septembers 1931-2024 with 80 % of days, 19 in 1981-2010 | log; `min_frac` 0.8 | holds |
| 15 | 43-47 | table 45/20, 19/8, 13/7 | log | holds |
| 16 | 49-50 | normal 1.65 (over 19), median 68 %, p10 25.5 % (27.0 % normal alone) | log | holds |
| 17 | 50-51 | median September 63 % of days under 1; driest tenth every day | log 0.63; 90th percentile 1.00 of 45 | holds |
| 18 | 55-56 | 295 segments, 117 km: 102 river, 9 lake, 6 wetland | log 101.556, 9.065, 5.977 | holds |
| 19 | 56-57 | two flows on 293 segments, each a 1981-2010 monthly mean | log 293 of 295 each; wet's product description | holds |
| 20 | 60-62 | typical 68 %, dry 25.5 % | log | holds |
| 21 | 64-65 | two segments (0.4 km, one lake) no flow in either source | reach csv not_classed 0.076 river + 0.332 lake, both sources | holds |
| 22 | 67-72 | the four rows of km | reach csv, gauge readings, `all` | holds |
| 23 | 76 | Buck Creek 567 km², joining 10.6 km above the Morice | parquet area 2291.0 → 1723.7 at 10.632 km | holds |
| 24 | 77 | typical stretch to about 43 km | 10.632 + 32.018 = 42.65; parquet: first normal segment at 42.73 km | holds |
| 25 | 77-80 | scaled, below Buck Creek reads as the gauge (typical over 1, dry under); above Buck Creek normal on routed, at least typical on balance | parquet: scaled flow below Buck Creek 1.646; balance gauge_scaled above: 233 normal, 43 typical, 2 NA | holds (gauge readings, as the section's) |
| 26 | 80-81 | river lines alone: 58.8, 32.0, 10.6 | reach csv river row | holds |
| 27 | 81-83 | 15 km lake and wetland; 14.7 under normal in every reading but the balance as published (0.5 km lake dry only); other 0.3 km no flow | reach csv: 8.733 + 5.977; balance published lake 8.245 / 0.488 / 0.332 | holds |
| 28 | 87-89 | 8 gauges ≥ 1,000, 25-77 % (median 60); chinook spawning 27-85 % (median 71); 08EE003 lowest in both | gauges csv; window gauges csv (08EE003 27.46 lowest) | holds |
| 29 | 90-92 | class median gives 0.99 vs 0.42; chinook 1.48 vs 0.58 | 1.64659 × 0.6008; 2.09854 × 0.7071 = 1.484, × 0.2746 = 0.576 | holds |
| 30 | 93-94 | readings differ on 42.7, none, 23.4, 19.0 km | log | holds |
| 31 | 98-99 | 1.60 and 5.11; 19 normal Septembers, model 30 years | log | holds |
| 32 | 100-101 | wet: routed median +17 % July-August, every size class 11-33 %, no September mean error | monthly_error.md lines 9, 36; September figures there are minimum statistics only | holds |
| 33 | 101-104 | balance as published the only gauge-ratio reading leaving any clear (42.7 km) | reach csv gauge readings clear: 0, 0, 42.65, 0 | holds |
| 34 | 108-111 | reach rule; within 1 m (0 m); contiguous; 105-130 km | code 133-168; log 0.00 m | holds |
| 35 | 112-115 | 31 gauges; only 08EE003 snaps to reach; constants; release | code; log | holds |
| 36 | 116-118 | all 31 recomputed, counts, normal and both percents; 11th-percentile copy stopped | code 254-268; findings.md records the mutation | holds |
| 37 | 122-124 | 43 parts and BULK part held to size and md5 before and after; manifests list same parts | code 116-120, 367-374 (HEAD size and ETag against manifest md5; digest of key+md5) | holds |

### research/window_low_flow.md

| # | claim | evidence | verdict |
|---|---|---|---|
| 38 | header: size table's range dated 2026-12-21, from the gauge table via the new script's log | log size table | holds |
| 39 | BULK chinook spawning large gauges 27 to 85 % | log | holds |
| 40 | range column: 0.5-64, 32-87, 27-85, 0.6-66, 27-74, 26-74 | log (0.46-64.43, 31.56-86.68, 27.46-84.65, 0.57-66.16, 26.96-74.42, 26.36-74.01) | holds |
| 41 | 08EE003 27 %, about the small streams' median 26 % | window gauges csv 27.46; log 26.05 | holds |
| 42 | 74 of 117 km normal, 106 km typical, 1.6 × gauge; 1.48 vs 0.58 | 73.54; 105.56; 1.60; row 29 | holds |
| 43 | "Only the upper Bulkley's mainstem is held to a low flow, against one need" | script holds one reach | holds |

### NEWS.md, CLAUDE.md, scripts/README.md, research/README.md, inst/NOTICE.md

| # | claim | evidence | verdict |
|---|---|---|---|
| 44 | NEWS: 20 of 45; 7 of 13; all but 2 of 295; 74 of 117 km; 1.6 ×; 25-77 %, 08EE003 lowest | rows 2, 4-6, 21 | holds |
| 45 | NEWS: reproduces counts, normal, median and dry year of chinook spawning rows of BULK's 31 gauges on the same release | code 91, 254-268 (also `last_year`) | holds |
| 46 | NEWS: quotes join `0280`'s checked list | `scripts/0280-literature-verify.R` QUOTED_DEFAULT | holds |
| 47 | CLAUDE.md: the three tables and the parquet, never a flow per segment | tracked tables carry km, counts and gauged normals only | holds |
| 48 | scripts/README: every BULK gauge, both flows, published and scaled; needs database, HYDAT release; stops on the known answer | code | holds |
| 49 | research/README: 20 of 45; 7 of 13 | row 2 | holds |
| 50 | NOTICE (HYDAT): September figures in the gauges csv, log, gauge figures in the write-up | code; files | holds |
| 51 | NOTICE (Atlas): `on_reach` and the reach csv | code 196, 133-170 | holds |
| 52 | NOTICE (modelled flows): reach csv, log, write-up, the ratio at one segment, the figures window_low_flow.md and NEWS.md repeat | rows 42, 44; research/README, scripts/README, CLAUDE.md carry no modelled figure | holds (planning/ review files repeat figures too; NOTICE lists no planning file for any source, so consistent with the repo's practice) |

### Comments and log strings of data-raw/segment_low_flow_flag.R

Header (3-6, 9-39, 41-49), 59, 101-104, 208-209, 236-237, 365-366, 404, 417-419 and the log strings 342-345,
358-359, 390, 396-401, 427, 471-472, 475, 493 were each read against the code and the evidence above: the BULK-box
range 25-77 % and 60 % against 25 % (rows 6, 28), "43 km" (42.65, row 30), 2,319 against 2,315 km² (log), the
test frame's eleven rows against `flow_class()` (each row worked by hand), "lake outlets left out" (`sepn`, 351),
wet's "+17 %", "+11 to +33 %", "+14 to +33 % under 100 km²" and "no September mean error" (monthly_error.md lines
9, 32, 36, 96-101), "calibration gauges" (wet's own term, line 33 there). All hold.

## Observations (not findings)

- wet's catchment-tree areas jitter on four double-line (edge 1250) segments between 52.8 and 55.2 km (886 against
  1,103 km² among neighbours near 1,050), so their size class flips between `100-1000` and `>=1000`. Reclassing the
  size readings on a monotone (running-minimum) area changes 0 km of any class on either source, published or
  scaled. Upstream data, no effect on this run's tables.
- If the gauge's segment ever carried no flow, `factor_s` would be NA and both scaled readings would be written as
  not classed without a stop; today both sources carry flow there (1.60, 5.11). Not a defect of the current run.

## Verdict

## Clean

No issues found. Both enumerations hold on the current tree: 18 inputs, each pinned, bounded by an accepted check,
or named in the run record; 52 prose rows, each matching the code, the data, the source PDF or wet's document at the
pinned commit.
