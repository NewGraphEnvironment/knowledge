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

## Errors Encountered

| Error | Resolution |
|-------|------------|
