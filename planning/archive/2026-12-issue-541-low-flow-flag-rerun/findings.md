# Findings — Reload wet's published flow: segments partway up a river now carry their own water balance flow (#541)

## Issue context

The issue body as read on 2026-12-29, with references to other repositories' issues written out in words.

**If we do it:** the flow evidence, floors and flags are read at the segment on 20,497 segments where they were read
further down the river. **If we never do:** a reload or a rerun stops on the new column, or the numbers here keep
describing a flow no longer published.

### What changed

On 53,833 main-flow segments (1.2 %) the Freshwater Atlas gives the segment a watershed polygon on its own line but
measured further down the river, and the water balance's flow was the one at that polygon's outlet. Since the build
uploaded on 2026-12-27 (wet 79ce4296) it is the flow at the segment: the polygon's depth of runoff over the segment's
own upstream area, by month and by day.

- The default flow (`pick`) changes only where the balance is the default: 20,497 segments, by a median of -14.3 % on
  mean annual flow, over 5 % on 14,503, and at least halved on 2,946.
- No `pick` moved, and no `pcic_routed` row changed. Routed PCIC on these segments waits on an open wet issue.
- `runoff_mm` and `coverage` are as they were. A new column, `area_source`, reads `mainflow_tree` on the adjusted rows
  and `polygon` on every other.
- Every other row is identical to the build before it (`data/checks/segment_flow_compare_20260717.txt` in wet).

A table loaded from an earlier build has no `area_source` column, so `wet_db_load()` refuses to load this one into it:
drop `discharge.fwa_v1_segment_monthly` (and the daily table where it is loaded), then load again. On a database
holding the load knowledge's published grades were made on, read #348's steps and link's reload issue first.

### What reads it here

Found by a code search on 2026-12-26: `data-raw/chinook_window_flow.R`, `chinook_window_evidence.R`,
`segment_window_flow.R`, `segment_low_flow_flag.R`, `link_flow_tie_check.R`, `review_grade_check.R`,
`segment_flow_resolution_check.R` and `walk_bank_check.R`, `inst/sql/ch_dist_profile.sql` and
`ch_dist_profile_window.sql`, `data-raw/database_receipts.R` and `scripts/0325-publish.R`.

### Proposed

Backlog move 78 (`planning/backlog.md`, batch 97) carries this issue.

- [ ] The reload is made by link's province-wide move before its builds read wet; on the database the retune runs on,
      the retune checks what it left and loads whole where a check fails (#348, "The flow reload"; batch 46)
- [x] Count the visits and flagged segments on the 20,497 (2026-12-28): 124 of the published evidence's 45,529 visits
      have their stream line on one of them; 24 of the upper Bulkley reach's 295 segments (7.66 km) carry the changed
      balance flow, none of them where the balance is the default
- [ ] Rerun the low-flow flag, `data-raw/segment_low_flow_flag.R`, which reads wet's published parts and needs no
      reload. Measured 2026-12-28 against the tracked table: on the balance as published no class moves; scaled to the
      gauge, two segments (0.887 km, about 32 km above the Morice) go from under the need in a typical September to
      under it in a normal one. The retune (#348) rebuilds the evidence on the reloaded flow. The chinook window-flow
      research (`data/tune/flow_window/`, `research/chinook_window_flow.md`) and the one-off checks under `data-raw/`
      stay on the build they were measured on: no published table reads them

### Comments

- 2026-12-28: before dropping `discharge.fwa_v1_segment_monthly`, copy its annual pick to a side table naming the load
  in the table's comment, since wet replaces its published parts in place. The reload's own issue carries this
  (checked 2026-12-29).
- 2026-12-30 (UTC): the in-flight claim.

## Plan-time exploration (2026-12-29)

- The script reads wet's published parts over HTTPS and writes three tracked tables and a parquet under ignored
  `data/flow_window/`. It reads no segment flow from the database. It refuses uncommitted changes to itself, `R/` and
  the two gauge-table files.
- No code, test or vignette reads `data/segment_low_flow_{gauges,reach,run}.csv`; they are read by
  `research/segment_low_flow.md` and named in `inst/NOTICE.md` (by pattern, so no change there).
- Published manifests on 2026-12-29: flow built 2026-12-27T06:10:50Z; catchment tree built 2026-12-25T08:20:51Z, the
  build the tracked run record names.
- No per-segment table from the last run survives, and wet's earlier parts are overwritten, so old against new is read
  from the tracked tables and the log.
- wet installed here is 0.15.0 (69e26bb); the latest tag is v0.17.3. Between them, in `R/`: `wet_station_snap()` keeps
  a river's gauge on its river (0.17.0), `wet_station_daily()` leaves out two kinds of day that are not flow, neither
  from HYDAT, and the segment readers change in their documentation. `wet_segment_monthly()` does not return
  `area_source`; the published rows carry it.
- The script's snap guard compares only the accepted and lake flags, so a gauge segment that moved would pass it. The
  log's snap line is what shows it.
- wet's `research/discharge_publish.md` at v0.17.3, "Flow on segments measured further down their river": the balance
  is scaled to the segment's area; `runoff_mm` and `coverage` stay the polygon's; **routed PCIC is not adjusted and its
  flow does use this area** (but for the segments that hold one of PCIC's outlets); the depth assumption was measured
  on 2026-12-28 and kept (437 of 19,980 balance-default segments off by more than 10 %). Our research file says routed
  flow does not use the polygon's area, which is wrong.
