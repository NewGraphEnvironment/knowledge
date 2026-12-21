# Code-check round 2, #448 (branch review)

## Checklist read

- code-check-python.md: in full.
- code-check-r.md, by heading (5 read): "`system2(stdout = TRUE)` warns on a non-zero exit instead of raising, so a
  `tryCatch(error =)` around it never fires"; "Postgres row order is never fixed unless the query fixes it, so a pick,
  a float sum and a presence check can each depend on it"; "Numeric routines that err at their edge, and `round()`";
  "`match()` treats NA as a matchable VALUE, so two unknowns join to each other"; "A `data-raw/` script must load the
  source tree, not the installed package". The other headings not read.
- code-check-spatial.md, by heading (3 read): "FWA `upstream_route_measure` misses the next segment's start"; "A
  Freshwater Atlas main stem's downstream end lies on the receiving river's centreline, not at the confluence"; "FWA
  main flow is not edge type 1000 alone". The other headings not read.
- code-check-shell.md: no heading read (the diff has no shell; its one `system2("git", ...)` pair is covered by the R
  heading above).
- code-check.md: the prose of every H3 under `## Mechanisms` (the fourteen), table rows skipped; no heading under
  "Rules that stand alone" or the later sections.

## What each token stands for, against what the guarded code reads

| token | computed from | what the run reads under it | covered? |
|---|---|---|---|
| knowledge commit (`git rev-parse HEAD`, refused when `git status --porcelain` lists the script, `R/`, `data/window_low_flow_gauges.csv` or `data/window_low_flow_run.csv`) | HEAD and those four paths | the script; `R/` through `load_all()` and `source("R/run_ledger.R")`; the two tracked tables (stations, lon/lat, areas, snap and lake flags, constants, the known answer's rows and the six medians) | yes |
| HYDAT release (`hy_version(hydat)$Date` = `run227$hydat_release`) | the HYDAT file's VERSION table | `wet_station_daily(hydat =)` daily flows from the same file | yes |
| `wet_version`, `wet_commit` (`packageDescription("wet")$RemoteSha`) | the installed wet's DESCRIPTION | every `wet::` function's code (`wet_station_snap`, `wet_station_daily`, `wet_window_stats`, `wet_segment_monthly`, `wet_segment_traits`, `wet_catalog`) | only where wet was installed from a remote: otherwise `wet_commit` is written as `""` with no refusal (finding 2) |
| `wet_catalog_built`, `wet_traits_catalog_built` (manifest `built`) | the manifest JSON fetched at run time | (a) which manifest: `getOption("wet.catalog_url", ...)` and `getOption("wet.traits_catalog_url", ...)`; (b) the BULK parquet parts both readers fetch by key over HTTPS | (a) no: the manifest URL is not recorded; (b) no: part keys carry no build id and nothing checks the bytes read against the manifest's md5 (finding 1) |
| database (reach, snap) | none (accepted tradeoff, bounded by the reach stops, `reach_segments`/`reach_km` and the snap-equals-tracked check) | fwapg | not flagged, as agreed |

## Findings

- **[severity: fragile]** data-raw/segment_low_flow_flag.R:95-100, 476 — the catalogue build stamps (round 1's fix,
  item 1) stand for the segment flows and upstream areas the run read, but cover neither input fully. (a) Both
  catalogues are read through options (`wet::wet_catalog()`'s default `getOption("wet.catalog_url", ...)`, and the
  script's own `getOption("wet.traits_catalog_url", ...)`), and the project `.Rprofile` sources the user's, so a
  session pointed at a test or local tree records that tree's `built` stamp and nothing says it was not the published
  manifest; `attr(catalog, "manifest")` is available and not written. (b) `wet_segment_monthly()` and
  `wet_segment_traits()` fetch `part-BULK.parquet` by a key with no build id and verify nothing, so a republish between
  the manifest read and the part read, or a part overwritten in place, gives data the recorded stamp does not
  describe. wet ships the means: record `attr(catalog, "manifest")` and `wet:::wet_catalog_digest()` of the BULK rows
  of each catalogue, and run `wet:::wet_catalog_verify()` on those rows (a HEAD per part) before reading.
  - **Rule:** code-check.md "A proxy is not the property" ; code-check.md "Written data outlives the fix"

- **[severity: fragile]** data-raw/segment_low_flow_flag.R:93-94, 475 — `wet_commit` falls back to `""` when the
  installed wet carries no `RemoteSha` (an `R CMD INSTALL` of a checkout, the route the repo's own conventions use when
  pak refuses), and the run proceeds and writes a run record whose commit is blank, with `wet_version` the only token
  for wet's code (a development checkout keeps one version across many commits). The summary method the known answer
  proves and the snap rule both live in wet, so this token carries weight. Refuse a value that is not 40 hex
  characters, or record the checkout's commit another way.
  - **Rule:** code-check.md "A guard that fails toward pass" ; code-check.md "A proxy is not the property"

- **[severity: fragile]** research/segment_low_flow.md, "The answer" paragraph ("within the gauges of the same size, a
  dry September keeps from 25 to 77 % of normal"), and NEWS.md ("among the BULK box's gauges of 1,000 km² and more a
  dry September keeps 25 to 77 % of normal"; NEWS.md was revised in round 1, item 3) — both drop the qualifier "lake
  outlets left out" that the log's size table and the research file's later section carry. With them in, the BULK box's
  gauges of 1,000 km² and more in `data/segment_low_flow_gauges.csv` include the Morice River near Houston (lake
  outlet, dry September 78.64 % of normal) and the Babine at Nilkitkwa Lake (57.69 %), so the range is 25 to 79 %, not
  25 to 77 %. ("08EE003 is the lowest" holds either way.) Add the qualifier to both sentences.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** NEWS.md ("The script stops unless it reproduces the published chinook spawning rows of
  BULK's 31 gauges") and scripts/README.md ("stops unless it reproduces the tracked chinook spawning rows of BULK's
  gauges") — both reworded in round 1 (items 3 and 4), and both still say more than the guard checks. The known answer
  (script lines 229-243) compares six fields of the window-mean summary (`n_years`, `last_year`, `n_normal`,
  `normal_mean`, and the median and 10th percentile of the mean): the rows also hold `first_year`, `n_normal_min7`,
  `normal_min7`, the four `min7_*` columns and `frac_ice_median`, none of which this script computes. The research
  file states it exactly ("counts, normal and both percents, at the published rounding"); NEWS and the README should
  say the same (for example, "reproduces the window-mean summary of BULK's 31 gauges' published chinook spawning rows").
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** data-raw/segment_low_flow_flag.R:18-21 (design note) — "at 08EE003 the size class's median
  says the need is met in a dry year where the gauge says it is not" is false read as written about the gauge: the
  size class's median dry September (60.08 %) times the gauge's own normal (1.647 m³/s) is 0.99 m³/s, under the need,
  which is what research/segment_low_flow.md itself says ("just under the need"), and on the scaled flows the two
  readings class 0.000 km differently on routed flow (log). It holds only on the published modelled flow at the gauge's
  segment (routed 2.64 m³/s, where the size class leaves 0 to 10 km clear and the gauge's ratio puts it dry-only). Say
  which flow the comparison is on.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

Checked and found supported (no finding): every other number and quantifier in research/segment_low_flow.md, the
revised research/window_low_flow.md (the six ranges, 27 % and 26 %, 106 km, 1.48 and 0.58 m³/s), NEWS.md, CLAUDE.md,
scripts/README.md, inst/NOTICE.md and research/README.md, against the log, `data/segment_low_flow_{gauges,reach,run}.csv`,
`data/window_low_flow_gauges.csv` and the ignored parquet (Buck Creek's 567 km² step at 10.63 km, the 42.73 km
typical-year edge, the two flowless segments being the same in both sources); wet's research/monthly_error.md at the
pinned commit gives the quoted +17 %, +11 to +33 %, 21 % and +14 to +33 %, and no September mean error; the two logs
differ only in their start and finish times; no home path, host or credential in the diff.

index, diff and changed files read from file
