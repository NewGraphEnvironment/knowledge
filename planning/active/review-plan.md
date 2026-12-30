# Plan review — #554, research/modelled_discharge.md re-verified (2026-12-30)

Blockers raised: 2
Owner forks: 0

A read-only Plan agent read the plan against the issue, the file and the sources at wet's and link's `origin/main`. Its
summary: built as first drafted, the plan could leave false or stale statements in the file. Line numbers are
`research/modelled_discharge.md`'s.

1. **Blocker, assumption: the local wet and link checkouts are stale, and the plan read bundles from disk.** Probed:
   wet's checkout is 524 commits behind `origin/main`, link's 356. **Folded:** every file is read by ref, a bundle only
   after its build matches the live manifest's.
2. **Blocker, gap: the hydromosaic section holds statements wet's research contradicts, and no box checked them** ("It
   is not the FWA", CMIP6 and water temperature "not checked", 8 models, the region digit, `discharge.sh`). Probed in
   wet's `pcic_hydrology.md`, `pcic_channel_scale.md` and `fwapg_mad_method.md`. **Folded:** a box of its own, and
   "not re-run" only after wet's research was searched.
3. **Gap: "weakest at lake outlets" is false on annual error** (22.4 % against 27.8 %). Probed. **Folded.**
4. **Gap: no box said routed flow is not yet at the segment**, and the 0.20 cut is against the balance at the
   watershed's outlet. Probed. **Folded.**
5. **Gap: "Who reads it" would imply `default` uses flow to classify habitat.** Probed: its method table is channel
   width for all 188 groups; its rules were not read through here. **Folded** as a check on each bundle's table and rules.
6. **Assumption: the Buck Creek flattened peak still holds**, though the issue and the draft findings said it was of the
   old method. Probed: 0.48 held out. **Folded.**
7. **Gap: the dry-year 7-day minima are 51.6 to 86.4 % below, not 51 to 88, and the cited file does not hold them.**
   Probed. **Folded.**
8. **Gap: "both sources miss by more" in fry migration may no longer hold.** Not recomputed here. **Folded:** the box
   now asks for both bases and labels them.
9. **Acceptance: the Liard box passed either way with no statistic named.** Probed: median −0.7 to −2.2 %, summed flow
   −11 to −13 %. **Folded.**
10. **Assumption: the low-flow flag rerun is done, and only thresholds and grades are on the 2026-10-24 build.** Probed.
    **Folded.**
11. **Assumption: `beehive.pacificclimate.org` disallows everything**, not only the data paths. Probed in wet's record;
    no request was made. **Folded:** say so, move the portal link, keep the recipe only as a record.
12. **Acceptance: the proof missed qualitative claims**, and the research-file check passes on a new date alone. **Folded:**
    a row for every factual sentence, each with a line reference.
13. **Gap: sentences no box named** (the matching-period figures, the monthly-bias pointer, the balance median 17.9).
    **Folded.**
14. **Scope: the backlog entry says a citing file whose figure moved gets edited.** Probed: it does. **Folded.**

No decision in the plan is the owner's.

## Files the plan names

```
research/modelled_discharge.md
research/README.md
planning/backlog.md
research/window_low_flow.md
research/segment_low_flow.md
research/flow_requirements.md
research/discharge_resolution.md
research/chinook_stream_size.md
research/chinook_window_flow.md
research/ip_models.md
research/habitat_thresholds_tuned.md
data/tune/BT_rear_grades_record.csv
data/tune/BT_spawn_grades_record.csv
data/tune/CH_rear_grades_record.csv
data/tune/CO_rear_grades_record.csv
data/tune/GR_rear_grades_record.csv
data/tune/ST_rear_grades_record.csv
data/tune/WCT_rear_grades_record.csv
data-raw/segment_low_flow_flag.R
data-raw/public_sweep.py
R/link_flow.R
R/link_segments.R
R/link_walks.R
R/compare_rules.R
inst/sql/ch_dist_profile.sql
inst/sql/ch_dist_profile_window.sql
scripts/0310-evidence-build.R
```
