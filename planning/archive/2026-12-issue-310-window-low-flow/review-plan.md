# Plan review of #310 (move 26), 2026-12-16

Blockers raised: 2
Owner forks: 2

A Plan agent read the plan against #310, #227 and #42, the files it names, the installed wet and wet's repository. Each finding was probed before it was folded. The probes: `data/life_history_timing.csv` and NEWS.md for COTR, wet's DESCRIPTION and releases, `wet_station_select()`'s help, and wet's site boxes and departure note.

## Blockers

- **B1. The region unit gives two regions, not four.** BULK and MORR both lie in 08E; UFRA and COTR (the Cottonwood, a Fraser tributary: NEWS.md, the timing rows) both lie in 08K. Each three-character sub-drainage also mixes coast and plateau. Verdict: confirmed and folded. The plan now uses wet's per-group lon/lat boxes from its site table (probed: maxan BULK, gosnell MORR, swift UFRA, naver COTR), with a four-character sub-sub-drainage column. This was decided as mechanism. It is not an owner fork, because the boxes are wet's existing pools.
- **B2. `wet_station_select()`'s default drops seasonal gauges** ("Seasonal gauges therefore never qualify", in its help), among them 08EE003. It also had no rule for a group with no gauges. Verdict: confirmed and folded. The plan now calls `min_years = 0` and gates on 10 normal window-years per station-window. The boxes always hold gauges.

## Gaps

- **G1. Winter windows are mostly ice estimates.** Folded: a median `frac_ice` column and a caveat in the write-up.
- **G2. wet's prior work on these windows is not read.** Folded into Phase 1's reading step: the site reports, the station departure note and `research/modelled_discharge.md`.
- **G3. The summary's years and the group figure are undefined.** Folded: every window-year is used, the normal is window-years starting in 1981 to 2010 (labelled by start year), and the group figure is the median over stations with its count.
- **G4. "Refuse" is ambiguous.** Folded: a sparse station-window is dropped and listed in the log.
- **G5. Phase 3 contradicts the decision, and #310 is not closed.** Folded: Phase 3 is rewritten, and the PR closes #227 and #310.
- **G6. The NOTICE row, HYDAT's release date and a home path in the log.** Folded: the row names the table, the log and the research file; the release comes from `tidyhydat::hy_version()`; no path is printed; and a fallback is stated.
- **G7. Option (b) needs the ignored parquet.** Folded into Phase 3 and decision 1's framing.
- **G8. The `flow_requirements.md` sentence overclaims.** Folded: `min` is added, the sentence is worded as "nearer", and the file's header is touched.

## Assumptions

- **A1. The 7-day minimum against the normal mean mixes seasonal shape with dryness.** Folded: a second ratio against the normal 7-day minimum, and "of normal" names.
- **A2. A 10th percentile is noisy on short records.** Folded: it needs 20 window-years, the count is reported, and the write-up leads with medians.
- **A3. "In the group" is a location, and lake outlets damp low flows.** Folded: the `lake` flag from `wet_station_snap()`.
- **A4. wet's version.** Confirmed: wet 0.13.0 was released at 2026-12-16 03:30Z, and 0.4.39 is installed. Folded: install current wet first.

## Scope

- **S1. What gets tracked.** This changes the shape of stored data, so it is an owner fork: open decision 2.
- **S2. Decision 1's options (b) and (c) cannot be decided before the table exists.** Folded: decision 1 is reframed as close-and-file against hold-and-build.

## Ordering and acceptance

- **O1. Put the new issue's number into the write-up once it exists.** Folded into Phase 3.
- **O2. The hand recomputation and the log checks are not checkboxes.** Folded: both are Phase 1 checkboxes.
- **AC1. Name wet's issues by number in the plan.** Declined. The planning notes in this public repo name other repositories' issues in words. The build may cite them by number in `research/`.
- **AC2. Transform to BC Albers before the point-in-polygon test.** Folded.
- **The plan wrongly says `segment_window_flow.R` names #227.** Confirmed. That edit is dropped, and `research/modelled_discharge.md` is added.

## Files the plan names
data/life_history_timing.csv
R/timing.R
data-raw/segment_window_flow.R
data-raw/window_low_flow.R
data/window_low_flow_gauges.csv
data/literature_evidence.csv
research/window_low_flow.md
research/README.md
research/chinook_window_flow.md
research/modelled_discharge.md
research/flow_requirements.md
inst/NOTICE.md
CLAUDE.md
tests/testthat/test-data-dir.R
data-raw/public_sweep.py
