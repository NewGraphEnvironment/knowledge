# Code-check round 1: branch 310-backlog-move-26-low-flow-in-life-stage-w (#227, #310)

## Checklist read

- `code-check-python.md`: in full (no Python in the diff; nothing applies).
- `code-check.md`: the prose of every H3 under `## Mechanisms` (table rows skipped), read closely for "A guard that
  fails toward pass", "A proxy is not the property" and "A guard's scope, escape hatches, and remedies"; of the
  stand-alone rules, "Documentation Staleness". The other 27 stand-alone and security/spreadsheet headings were not read
  (no tool or shape in the diff they name).
- `code-check-r.md`: read by heading: "`system2(stdout = TRUE)` warns on a non-zero exit instead of raising…", "A URL
  handed to a reader goes through R's 60 s connection timeout", "Postgres row order is never fixed unless the query fixes
  it…", "`paste()` with a zero-length argument returns length ONE, not zero", "`sort()` and `order()` collate by
  `LC_COLLATE`…", "A `data-raw/` script must load the source tree, not the installed package"; about 150 other headings
  not read.
- `code-check-shell.md`: no heading read (no shell in the diff beyond a `git status` call from R, covered by the R
  `system2` rule); about 120 headings not read.
- `code-check-spatial.md`: no heading read in full; the script's one spatial step is a point-in-polygon join in SQL on
  lon/lat transformed to 3005, which the index's headings (edge cases on arm64/amd64, FWA lookups) do not change here.

## What the run record covers, against what the script reads

The guard (`data-raw/window_low_flow.R:75-81`) refuses a dirty `git status --porcelain` on the script, `R/` and
`data/life_history_timing.csv`, and writes `HEAD` into `data/window_low_flow_run.csv` as standing for the run.

| input the script reads | where | recorded by |
|---|---|---|
| the script itself | — | knowledge commit (guarded clean) |
| `R/` through `pkgload::load_all()` | line 66 | knowledge commit (guarded clean) |
| `DESCRIPTION`, `NAMESPACE` (also read by `load_all()`) | line 66 | commit only; not in the clean check (immaterial here) |
| `data/life_history_timing.csv` | line 95 | knowledge commit (guarded clean) |
| wet's site boxes over HTTPS | lines 105-109 | `wet_sites_sha`, but `WET_SITES_SHA` is taken unvalidated (finding 5) |
| the installed wet (`wet_station_select`, `_daily`, `_window_stats`, `_snap`) | 122-164 | `wet_version`, `wet_commit` (`RemoteSha`, written `""` when absent) |
| HYDAT (sqlite at `HYDAT=` or tidyhydat's default) | 85-87, 122, 153 | `hydat_release` (the release date, not the file's bytes) |
| tidyhydat (default path, `hy_version`) | 85-87 | not recorded (does not change values) |
| **the fwapg database**: `fwa_watershed_groups_poly` (gauge_wsg, in_group) and, inside `wet_station_snap()`, `fwa_indexpoint`, `fwa_streams_watersheds_lut`, `fwa_watersheds_poly`, `fwa_watersheds_upstream_area` and the lakes (snap_accepted, lake) | 130-145 | **nothing** (finding 4) |
| constants (normal years, minimums, min_frac) | 69-73 | recorded |

## Findings

- **[severity: bug]** research/window_low_flow.md:6 — The header says the tables and log come from "knowledge 0cdd8d5",
  but the log it cites (`scripts/logs/flow_window/20261216_window_low_flow.txt`, line 2) and
  `data/window_low_flow_run.csv` both name `f1dd8256…`, the commit of the era-check rerun (7dd5c5e1 rewrote both).
  0cdd8d5 is two commits earlier and its script lacks the size table's 1981–2010 column the write-up quotes
  ("over 1981–2010 alone it narrows to 44 to 58 %"). The public provenance line names a commit that did not produce
  the cited numbers. (The brief's "the log and run record name commit 0cdd8d5" is wrong the same way.) After the
  planned final rerun at HEAD, the header must name that rerun's commit, which neither 0cdd8d5 nor f1dd8256 is: HEAD's
  script differs from f1dd8256's by c3294897 (read: comment rewrap, `sql_wsg`/`pg_array` extraction and the
  `cols_place` reorder, which selects the same columns in the same order; nothing computed moves).
  - **Rule:** code-check.md "Documentation Staleness"

- **[severity: bug]** research/window_low_flow.md:432-433 — "In the incubation and steelhead overwintering windows, the
  share of days HYDAT marks as ice-affected estimates is 0.27 to 0.33". Two of the nine incubation windows are summer
  windows with no ice: MORR CT incubation (06-30 to 08-07) and MORR ST incubation (05-15 to 08-31) read `frac_ice`
  0.00 in the log's first table (the box table's MORR CT incubation and MORR ST incubation rows; the gauges CSV
  agrees, median 0.0000 for both). The
  0.27 to 0.33 holds only for the seven windows that cross the winter (BULK BT and CH incubation, MORR BT, CH, CO and SK
  incubation, MORR ST overwintering). "The incubation windows" quantifies over a set the figure does not hold for;
  say the winter incubation windows (those crossing 1 January).
  - **Rule:** none

- **[severity: fragile]** research/window_low_flow.md:439-440 — "routed PCIC reads 17 % high in July and August, in
  every basin size". wet's `research/monthly_error.md` (origin/main) gives +17 % as the province median and says the
  July–August excess "holds in every size class (+11 to +33 %)"; 17 % is not the figure in every size. The next
  sentence leans on the small-stream case, so the reader takes 17 % as the small-basin number. Write it as wet does
  (+17 % overall, +11 to +33 % by size class). The other cited wet figures (−17 % March–May; balance within 7 % by
  season, +14 to +33 % under 100 km²; NSE 0.63 and 0.23) match wet's files.
  - **Rule:** none

- **[severity: fragile]** data-raw/window_low_flow.R:130-145, 293-299 — The run record says the commit stands for the
  run, but four output columns (`gauge_wsg`, `in_group`, `lake`, `snap_accepted`) and three of the log's tables (the
  in-group, non-lake and lake-outlet tables, and the size table, which drops lake outlets) depend on the fwapg
  database the script reaches through `PG*`/`PGSERVICE`, and nothing in the record or the log names that database or
  its FWA load. A rerun against another fwapg (another host, a reload) can move the lake flag or a group placement
  and the record cannot say why. Record something that identifies the FWA content read (e.g. fwapg's version table or
  a count/hash of the watershed-group rows and the lake-outlet result), or say in the record and header that the
  placement columns are not pinned. The guard reads a coarser grain than its property ("the commit reproduces the
  run").
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** data-raw/window_low_flow.R:69, 105-106 — `WET_SITES_SHA` is taken from the environment and
  used in the raw URL unchecked, and written to the record as `wet_sites_sha`. raw.githubusercontent.com serves a
  branch or tag name at that position, so `WET_SITES_SHA=main` runs and records "main", a moving ref, under a column
  whose name and the write-up ("wet's site boxes at the same commit") promise a commit. Refuse anything that is not
  40 hex characters.
  - **Rule:** code-check.md "A proxy is not the property"

Every other number and quantifier in `research/window_low_flow.md` was checked against the log and the two CSVs and
holds: the answer's ranges (46–84, 42–68; the 15 June–September windows, 4 in BULK and 11 in MORR; 24–34 against
62–76; 44–58 against 63–77), the Bulkley case table (areas, normals, 64/32/33, 73/27/26, 101/80/80, 106/82/82; 18
normal window-years with none from 1999 to 2010), the box table's 14 rows, 13–31 gauges and 11–26 with a dry year,
each bullet's range, the size table's six rows, the lake-outlet counts (48 of 208; 9 unique in the summary) and
figures (74/52, 67/56), the in-group counts (8, 3, 3, 2; 62 against 61), the 0.53/0.57 in-group ice shares, 23 of 31,
208 stations, 19 without flow, 62,000 and 1,109 rows, 1,442 of 2,551, and 11/26/2/2 windows. The BULK and MORR boxes
share 64 of their 72 gauges with a window-year, so "most" holds.

index, diff and changed files read from file


_Commit shas in this file were re-pointed after round 2 folded a planning-note fix into an earlier commit, which rewrote every later sha._
