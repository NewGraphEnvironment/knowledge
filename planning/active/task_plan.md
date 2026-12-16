# Task: Backlog move 26: low flow in life-stage windows (#310)

**If we do it:** each life-stage window says how low flow gets in it, at gauges and then on segments. **If we never do:** the window flows stay 30-year means of mean days.

Move 26 carries batch 37, one member: #227 (7-day minimums and dry-year departures in life-stage windows, the rest of #42). #227 has three steps: read wet's monthly error, build a gauge table of window means and 7-day minimums by year with each year's departure from normal, and then choose how a segment says how low it gets. Its blocker, move 47 (#412, re-verify `research/flow_requirements.md`), merged on 2026-12-15.

## Decided at the gate

No plan gate in this pane: a coordinator dispatched this park (`GATE=coordinator`). These are mechanism choices made while planning (2026-12-15), each with its reason, revised by the Plan review (`review-plan.md`); the forks that are the owner's are under `## Open decisions`.

- **wet current first.** wet 0.13.0 was released on 2026-12-16 (UTC), after 0.4.39 was installed here; the functions used kept their signatures, but `frac_provisional` changed meaning. The build installs current wet and the log records its version.
- **Gauges: every unregulated BC station, gated per window.** `wet::wet_station_select(min_years = 0)`: its default counts only years with all 12 months, so it drops seasonal gauges, among them the Bulkley near Houston (08EE003), seasonal from 1981 to 1998. The selection is made per station and window instead: a window-year counts when `wet_window_stats()` finds at least 80 % of its days (`min_frac`), and a station-window needs at least 10 normal window-years. `wet_station_select()` keeps only stations HYDAT marks unregulated.
- **Days: the published HYDAT record only** (`wet::wet_station_daily(sources = "hydat")`). wet has an open issue in which an all-zero provisional record comes back as flow, and a zero would be the lowest week of any window it sits in.
- **Which gauges carry which windows: wet's box for the group.** BULK and MORR both lie in HYDAT's Skeena sub-drainage (08E) and UFRA and COTR (the Cottonwood) both in the upper Fraser's (08K), so the station-number prefix gives two regions, each mixing coast and plateau. wet already pools natural gauges for these four groups in a lon/lat box per group (`scripts/departure_sites.csv` in wet's repository: the sites maxan for BULK, gosnell for MORR, swift for UFRA, naver for COTR). Each group's windows are read at the selected gauges inside its box, so knowledge's gauge numbers are drawn from the same gauges as wet's carried departures. The file is read over HTTPS at a pinned wet commit, which the log names. Each gauge row also carries its four-character HYDAT sub-sub-drainage and whether it lies in the group itself (lon/lat transformed to BC Albers, EPSG:3005, then point-in-polygon on `whse_basemapping.fwa_watershed_groups_poly`).
- **Lake outlets marked.** A gauge below a large lake has damped low flows, so each gauge carries the `lake` flag from `wet::wet_station_snap()`, and the write-up reads the two apart.
- **Normal: window-years starting in 1981–2010**, wet's normal period. A window crossing 1 January takes the year it starts in, as `wet_window_stats()` does.
- **The statistics.** Per window-year: the window mean, the 7-day minimum and the minimum (`stats = c("mean", "min7", "min")`; the minimum is what the instantaneous needs come nearest to), and `frac_ice`. Per station and window, over all its window-years: the normal window mean and normal 7-day minimum; the median, and the 10th percentile, of the window mean as a percent of the normal window mean (`mean_pct_of_normal_mean`), of the 7-day minimum as a percent of the normal window mean (`min7_pct_of_normal_mean`, the ratio a segment's window mean could carry) and of the 7-day minimum as a percent of the normal 7-day minimum (`min7_pct_of_normal_min7`, a dry year's low week against an ordinary year's, wet's own convention); the median `frac_ice`; the window-years used and the normal ones. Column names say "of normal", never "departure". A 10th percentile needs 20 window-years and is NA below that. By group and stage, the log reports the median over stations of each station value with the number of stations; the write-up leads with medians, because wet found mean-based normals skewed by wet years.
- **A sparse station-window is dropped, not refused:** under 10 normal window-years it is left out and listed in the log.
- **The one-ended BULK coho migration is skipped**, as `data-raw/segment_window_flow.R` skips it.
- **No home path in the log.** HYDAT's release comes from `tidyhydat::hy_version()`; the path `wet` reads HYDAT from is never printed.
- **The plan names other repositories' issues in words**, as the notes of this public repo must; the build may cite wet's issues by number in `research/`, as other research files do.

## Open decisions

1. How this PR ends #227, whose last step asks for the segment choice with the gauge table in hand, a table that does not exist at this gate:
   a. Close #227 at the gauge table and its write-up, and file the segment choice (flag segments near a threshold, or ask wet for a dry-year ratio) as its own issue naming move 26, decided there with the table in hand; the PR closes #227 and #310 (recommended; it follows the move's rule for a piece beyond one PR)
   b. Hold this PR after Phase 2, put the table to the owner, and build the chosen way here before the PR opens
2. What `data/` tracks from the gauges:
   a. The per-station summary and the per-year rows of every gauge, the by-year table #227 asks for (estimated 50,000 to 100,000 rows, 3 to 5 MB; the repo already tracks CSVs of 4 to 8 MB) (recommended)
   b. The summary only, the per-year rows in ignored `data/flow_window/`
   c. The summary, and the per-year rows of the gauges in the group itself only

## Phase 1: The gauge table

- [ ] Before building: `bash "$T/skills/_shared/members_check.sh" "$(git remote get-url origin)" 310 310-backlog-move-26-low-flow-in-life-stage-w --batch 37` (T from `soul_published_tree`). On a non-zero exit or any line but `FREE`, build nothing of this batch: write the line under `## Open decisions` and stop.
- [ ] Install current wet (`pak::pak("NewGraphEnvironment/wet")`) and note its version and commit in `findings.md`.
- [ ] Read, in wet's repository: its research file on monthly flow error by region, season and basin size; its research file on station flow departures (the ice share at 08EE003 and 08EE013, the seasonal gauges, the skew of mean-based normals, the start-year convention); the four site reports of 2026-07-17 (`data/checks/departure_site_{maxan_bulk,gosnell_morr,swift_ufra,naver_cotr}_20260717.txt`), which already hold chinook migration and spawning means and 7-day minimums per window-year at these groups; `scripts/departure_sites.csv`; and wet's open issues on routed PCIC's monthly shape and on donor departures at ungauged sites. Also knowledge's `research/modelled_discharge.md`, which quotes wet's 7-day minima. Write into `findings.md` what bears on the windows (routed PCIC reads high in July and August, where the late-summer windows sit) and what knowledge adds: the non-chinook windows of BULK and MORR and the spread across gauges.
- [ ] Write `data-raw/window_low_flow.R`, after `data-raw/segment_window_flow.R`'s pattern: refuse an uncommitted tree; read `data/life_history_timing.csv` with `knw_timing_read()`; read wet's site boxes at a pinned commit; select stations as decided; place each gauge (box, group, sub-sub-drainage, `lake` flag) with a database holding `whse_basemapping` (PG* or PGSERVICE); read daily flow; call `wet::wet_window_stats()` once per group, so window names stay unique; write the per-year rows and a run record (knowledge commit, wet version and the pinned commit, HYDAT's release, stations, windows) and the summary `data/window_low_flow_gauges.csv`, where decision 2 puts each; print the by-group summary and every dropped station-window to the log.
- [ ] Run it from the repo root, `2>&1 | tee scripts/logs/flow_window/<yyyymmdd>_window_low_flow.txt`; check the log names the commit, wet's version, the pinned wet commit and HYDAT's release, and holds no home path.
- [ ] Recompute one station-window's summary row by hand from `wet::wet_station_daily()` and set it beside the table's; record both in `findings.md`. Then commit the table and the log.

## Phase 2: The write-up

- [ ] `research/window_low_flow.md`: the header line (`**Verified:**`, `**Issues:** #227, #310, #42`, `**Produced by:**` the script and log), then a plain-language walk: why a 30-year mean of mean days says nothing about a dry year's low week; what the gauges show by group and stage, medians first, with the number of stations (how far the 7-day minimum and a dry year's window mean fall below normal); gauges in the group beside the rest of its box, and lake outlets apart; the winter windows' ice share; what wet's seasonal error means for reading the late-summer windows on modelled flow; what wet already measured at these groups and what this adds; what the table does not say (gauges only, no segment). Every number from the table or the log.
- [ ] `research/README.md`: its row. `research/chinook_window_flow.md` (its two mentions of #227 as where the 7-day minimum lives) and `research/modelled_discharge.md` (its 7-day minima paragraph): point them at the new file.
- [ ] `research/flow_requirements.md`: in "Not comparable with monthly means", one sentence that the gauge table gives the window minimum and 7-day minimum at gauges, nearer the instantaneous rows than a monthly mean though not the same statistic; update its header line.
- [ ] `inst/NOTICE.md`: a row for HYDAT (Environment and Climate Change Canada's National Water Data Archive) naming `data/window_low_flow_gauges.csv`, `scripts/logs/flow_window/*_window_low_flow.txt` and `research/window_low_flow.md`, its licence read from the open.canada.ca catalogue record. If the terms cannot be confirmed there, the table and log stay untracked, the write-up quotes no HYDAT number, and an issue is filed for the terms.
- [ ] `CLAUDE.md`: the new table in the `data/` root list with its script and research file, and the `data/flow_window/` entry naming the new ignored files.
- [ ] `python3 data-raw/public_sweep.py tree` clean on the branch.

## Phase 3: The segment piece, as open decision 1 is answered

- [ ] On (a): file the segment issue naming move 26, its body carrying the gauge result and the two ways (flags near a threshold of `research/flow_requirements.md`, read from `segment_windows.parquet`, which must be rebuilt first since it is ignored; or a dry-year ratio asked of wet); then put the new issue's number into `research/window_low_flow.md` and its `research/README.md` row; the PR body closes #227 and #310.
- [ ] On (b): put the table to the owner, then build the chosen way here: flags need `data-raw/segment_window_flow.R` rerun to rebuild `segment_windows.parquet` and use the gauge table's ratios; a request to wet is drafted, filed on wet and named in the write-up. The PR body closes #227 and #310.

## Validation

- [ ] Tests pass (`devtools::test()`; `test-data-dir.R` holds `data/`'s top level)
- [ ] `/code-check` clean (once over the branch with `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

How each change is proved: the script refuses an uncommitted tree and its log names the commit, wet version and commit, and HYDAT release (Phase 1's checkbox); one summary row is recomputed by hand before any number is quoted (Phase 1); every number in `research/window_low_flow.md` is checked against the table or log line it comes from; the public sweep and the test suite pass.
