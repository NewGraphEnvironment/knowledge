# Findings — Backlog move 26: low flow in life-stage windows (#310)

## Issue context

**If we do it:** each life-stage window says how low flow gets in it, at gauges and then on segments. **If we never do:** the window flows stay 30-year means of mean days.

Backlog move 26 in `planning/backlog.md` (batch 37). Run `/planning-init <this issue>`.

When the plan finds that a batch, or one of its members, is more than one PR's work, it carries the first piece and files each other piece as its own issue naming move 26, for the next `/backlog-sweep` to place in another move.

## 37. Low flow in life-stage windows

**Why here:** its own analysis on wet's gauges (split from move 14); wet's monthly error is done, its donor departures run at four streams, and an open wet issue on routed PCIC's monthly shape bears on the late-summer windows.

**Touches:** a new `data-raw/window_low_flow.R`, a new `data/window_low_flow_gauges.csv`, a new `research/window_low_flow.md`, `research/README.md`, `inst/NOTICE.md`, `CLAUDE.md`

**Gate:** flag segments whose window flow lies near a threshold, or ask wet for a dry-year ratio, with the gauge table in hand.

| issue | title |
|---|---|
| #227 | Low flow in life-stage windows: 7-day minimums and dry-year departures (rest of #42) |

## Tasks

- [ ] Blocked by backlog move 47 (#412), which re-verifies research/flow_requirements.md, the thresholds #227's flags read; added by the 2026-12-14 pass (#416).

## Read while planning (2026-12-15)

- #227 is the move's one member and is free (no claim, branch or PR). Its blocker, move 47 (#412), is closed: `research/flow_requirements.md` was re-verified on 2026-12-15, and its "Comparing a need with #42's monthly flows" section lists which needs a monthly or window mean can be compared with and which (instantaneous, percentile) need the daily distribution.
- wet 0.4.39 is installed here; wet 0.13.0 was released on 2026-12-16 (UTC), with the same signatures for the functions used (the Plan review). The installed 0.4.39 It exports `wet_station_select()`, `wet_station_daily()`, `wet_window_stats()` (stats `mean`, `min`, `max`, `min7`, `frac_below`, `cov_day`; one value per window per year; `min_frac` 0.8 by default) and, since #227 was filed, `wet_departure_carry()` and `wet_window_extend()`.
- `wet_station_select()` returns 7 columns (station, name, province, lon, lat, gross drainage area, years) and keeps only stations HYDAT marks unregulated; by default it counts only years with all 12 months, so seasonal gauges never qualify (its help). The local HYDAT database answers it.
- wet has an open issue in which `wet_station_daily()` returns an all-zero provisional discharge record as flow, so the gauge read takes the published HYDAT record only.
- wet's monthly error note: routed PCIC reads about 17 % low in March to May and 17 % high in July and August across the province, the summer excess holding in every basin size; the balance runs 14 to 31 % high under 100 km². wet's open issue on routed PCIC's monthly shape is still open.
- `data/life_history_timing.csv` has complete windows in four groups: BULK (12 rows), MORR (26), UFRA (2), COTR (2; the Cottonwood, a Fraser tributary). `data/flow_window/` (the segment window flows) is ignored and absent from this worktree.
- `inst/NOTICE.md` has no HYDAT row yet.

## Phase 1 (2026-12-16)

### Versions and inputs

- wet installed at 0.13.1, commit 3600344ae25ca1e7aa9bfd48b361de70d9ff4161 (`pak::pak("NewGraphEnvironment/wet")`). Its window, select, daily and snap signatures are as planned. `wet_hydat_path()` is not exported, so the script defaults to `tidyhydat::hy_default_db()` and takes `HYDAT=`.
- HYDAT: the machine's tidyhydat copy is the 2025-10-14 release; ECCC served 2026-10-19 (`tidyhydat:::hy_remote()`). The newest release was downloaded into a private cache outside the repo and passed as `HYDAT=`, leaving the shared copy alone. wet's site reports rest on 2026-07-17, so a figure set beside one of theirs can differ by the three months of approval between releases.
- wet's site boxes are read from `scripts/departure_sites.csv` at the installed wet commit (the file last changed at 5f7b921). Boxes: BULK maxan (lon -128.80..-125.00, lat 53.60..55.80), MORR gosnell (-129.25..-125.45, 53.11..55.31), UFRA swift (-121.17..-117.37, 51.74..53.94), COTR naver (-124.49..-120.69, 52.33..54.53). The BULK and MORR boxes overlap heavily, so most of their gauges are read under both groups.
- Database: a local fwapg load (`PG*` or `PGSERVICE`), for the watershed groups and `wet_station_snap()`.

### What wet already measured, and what bears on the windows (read 2026-12-16)

- **Monthly error** (wet's `research/monthly_error.md`, verified 2026-12-15): routed PCIC reads -17 % in March–May and +17 % in July–August across the province; the July–August excess holds in every basin size (+11 to +33 %). The balance is within 7 % by season, but runs +14 to +33 % high under 100 km². So the late-summer windows (spawning, fry migration, BT and ST migration) sit in the months where routed PCIC reads high, and the spring windows where it reads low.
- **Station departures** (wet's `research/station_flow_departure.md`, verified 2026-11-27): 43.5 % of Buck Creek's (08EE013) approved days are ice estimates (`B`), 19.6 % at 08EE003; 08EE003 was seasonal 1981–1998, so it has no winter normal; mean-based normals are pulled up by wet years (at Buck Creek the median spawning year is 36 % under the mean normal); a window crossing 1 January takes its start year. Departures carried from donor gauges score median NSE 0.63 for the migration-window mean, 0.49 for the spawning-window mean and 0.23 for the migration-window 7-day minimum, which also extends badly (every method's median NSE below 0). So a dry-year 7-day minimum carried onto segments by wet's donor method would be its weakest statistic.
- **Site reports** (`data/checks/departure_site_{maxan_bulk,gosnell_morr,swift_ufra,naver_cotr}_20260717.txt`): each holds the chinook migration and spawning windows only (from BULK's timing for maxan, and each group's own for the other three), at one target stream, with the box's pool counts. Maxan's box holds 81 natural gauges, 53 with at least 3 complete migration windows.
- knowledge's `research/modelled_discharge.md` quotes wet's 2023–2026 spawning-window departures at 08EE013 and 08EE003 (58–82 % below the mean, 7-day minima 51–88 % below) and says a 7-day minimum per segment needs daily flow neither source publishes.
- **What this adds:** every window of the timing table (11 at BULK, 26 at MORR, 2 each at UFRA and COTR), not only chinook migration and spawning; every gauge in each box rather than one target; the spread across gauges; gauges in the group beside the rest of the box; and lake outlets apart.

### The run (`scripts/logs/flow_window/20261216_window_low_flow.txt`)

- 208 unregulated HYDAT stations lie in any box; 19 have no approved daily flow; 182 snap to a stream, 48 of them lake outlets. (After code-check round 2 the lake flag is unknown where wet refused the snap: 46 lake outlets among the 182, 8 of them in the summary, and COTR's lake-outlet gauges drop from 3 to 2.) Per group, gauges in the summary (in the box / in the group / lake outlets): BULK 31 / 8 / 3, COTR 24 / 2 / 3, MORR 30 / 3 / 3, UFRA 13 / 3 / 2.
- 62,000 window-years; 2,551 gauge-windows, of which 1,442 have fewer than 10 normal window-years and are left out of the 1,109-row summary. Winter windows keep fewer gauges (BULK incubation 23 of 31): seasonal gauges have no winter.
- 08ED002 (Morice River near Houston) is flagged a lake outlet; it sits a few kilometres below Morice Lake (lon -127.43, lat 54.12), so the flag is right.
- **Reproducible:** a second run gave byte-identical tables and the same log bar its start and finish times. (The lake fix of code-check round 2 changed the gauges table; reproduction was checked again at that script after round 3: both tables byte-identical.)

### Hand recomputation (BULK, 08EE013 Buck Creek, CH spawning 08-01 to 09-15)

Recomputed from `wet::wet_station_daily()` with a loop of its own (80 % of the 46 days, window inside the record, 7-day means of present runs), not `wet_window_stats()`:

| statistic | by hand | table |
|---|---|---|
| window-years | 50 | 50 |
| normal window-years | 29 | 29 |
| normal window mean (m³/s) | 0.912822 | 0.912822 |
| normal 7-day minimum (m³/s) | 0.430015 | 0.430015 |
| window mean % of normal mean, median / p10 | 64.4656 / 31.5622 | 64.47 / 31.56 |
| 7-day min % of normal mean, median / p10 | 33.8745 / 15.6657 | 33.87 / 15.67 |
| 7-day min % of normal 7-day min, median / p10 | 71.9078 / 33.2547 | 71.91 / 33.25 |

Per year, the 50 window-years agree to within 4.4e-6 m³/s (the table's six significant figures). The median year sits 35.5 % under the mean normal, as wet's note gives (36 %).

## Errors Encountered

| Error | Resolution |
|-------|------------|
| `soul_published_tree`: "no such soul repo: '<empty>'" | Pass the soul checkout's path as its first argument |
| `wet::wet_hydat_path` is not exported | `tidyhydat::hy_default_db()`, with `HYDAT=` to name another copy |
