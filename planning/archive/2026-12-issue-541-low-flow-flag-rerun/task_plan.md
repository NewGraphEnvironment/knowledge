# Task: Reload wet's published flow: segments partway up a river now carry their own water balance flow (#541)

On 1.2 % of main-flow segments the Freshwater Atlas gives the segment a watershed polygon measured further down the
river, and wet's water balance published the flow at that polygon's outlet. Since wet's build of 2026-12-27 it
publishes the flow at the segment. The low-flow flag on the upper Bulkley (`data-raw/segment_low_flow_flag.R`) was
last run on the earlier build, so its run record, one table and `research/segment_low_flow.md` describe a flow no
longer published.

## Decided at the gate

Nobody approved this plan in a pane: it is parked for the coordinator's plan gate. These are the drafter's calls
(2026-12-29), but for the first, which the backlog pass of 2026-12-28 made.

- **Scope is the one task this issue still holds: rerun the flag.** The table reload is made by link's province-wide
  move and checked by the retune (#348); the count of affected visits is made. No database table is dropped or loaded
  here. The chinook window-flow research and the one-off checks under `data-raw/` stay on the build they were measured
  on.
- **The comment asking for a side copy of the annual pick before any drop is declined here**, since nothing is
  dropped; the reload's own issue carries it.
- **Install wet at its tag v0.17.3 before the run.** The backlog named 0.17.1; the two releases since change no
  function.
- **No new guard in the script.** That the balance takes the segment's own area on the reach's main-flow-tree segments
  is read once from the published parts and recorded.
- **Two statements the backlog's batch text does not have, corrected in the research file.** wet 0.17.2 measured
  whether these segments need their own depth of runoff and kept the polygon's, so that question is no longer open.
  And wet's own write-up says routed PCIC's flow does use the polygon's area, where ours says it does not.

The expected values below are from a run of the unchanged script at planning, in a throwaway worktree, on wet 0.15.0
(the Plan review computed the same classes from the published parts).

## Phase 1: Rerun the flag on the published flow

- [x] Check no running job on the machine is reading wet (the library is shared), then install wet from its tag
      v0.17.3 with `pak`. Record the version and commit in `progress.md`.
- [x] Rewrite the script's header note on areas off the main-flow tree (`data-raw/segment_low_flow_flag.R`): the
      balance's flow on those segments is the flow at the segment since wet's build of 2026-12-27; routed flow is
      still the flow at the polygon's outlet, except on a segment that holds one of PCIC's outlets. Review it and
      commit it before the run, since the script refuses uncommitted code.
- [x] Run it with `LOG=scripts/logs/flow_window/<yyyymmdd>_segment_low_flow_flag.txt` and `HYDAT=` naming a copy of
      the release in `data/window_low_flow_run.csv` (2026-10-19), against an fwapg database. tidyhydat's default copy
      is an older release and stops the run. The right copy is already on disk, and the machine-local memory note on
      the window low-flow runs says where: **never download a release over it.**
  - A failed run still writes its log, and a log is never overwritten: delete the untracked log, fix, commit, run
    again.
  - Any later change to the script, a review fix included, needs a new run, so the run record names the reviewed
    code.
- [x] Check the run record, `data/segment_low_flow_run.csv`. Stop and report if any of these differ:
      `wet_version` 0.17.3; `wet_commit` `21bdc39e55256de22f14db81fe05b46082c5d93a`; `wet_catalog_built`
      2026-12-27T06:10:50Z with `wet_monthly_parts_digest` `1b2b5b0e8e4978779002cdd3d9231fcc`. `knowledge_commit` is
      the script's commit, and every other column is unchanged.
- [x] Check the tables against the tracked ones. `data/segment_low_flow_gauges.csv` is byte-identical. In
      `data/segment_low_flow_reach.csv` only four rows move, `wet_balance` `gauge_scaled` and `size_scaled` by `all`
      and `river`; every `*_published` row and every `pcic_routed` row is unchanged.

| row | `km_under_normal` (segments) | `km_under_typical` (segments) | `class_changes_upstream` |
|---|---|---|---|
| gauge_scaled, all | 84.850 (233) to 85.738 (235) | 20.708 (43) to 19.821 (41) | 10 to 6 |
| gauge_scaled, river | 70.140 (186) to 71.028 (188) | 20.708 (43) to 19.821 (41) | blank |
| size_scaled, all | 84.850 (233) to 85.738 (235) | 1.713 (3) to 0.825 (1) | 10 to 6 |
| size_scaled, river | 70.140 (186) to 71.028 (188) | 1.713 (3) to 0.825 (1) | blank |

- [x] Compare the log with `scripts/logs/flow_window/20261226_segment_low_flow_flag.txt`. Only the times, the commit,
      the wet version and flow build, the two scaled balance lines and the 30 to 40 km bin of the balance should
      differ; the gauge's snap line (1.1 km above the Morice, a segment draining 2315 km2), the model-over-gauge
      ratios (1.60 and 5.11), the gauge-against-size km and the catchment tree stay. Anything else that moved is
      traced to its cause before it is committed, and reported.
- [x] Read the published September rows once. Monthly parts are keyed by drainage, not group, so read the reach's
      part of each source directly (`wet_segment_monthly()` drops `area_source`), taking segment ids from
      `data/flow_window/segment_low_flow.parquet`. On the reach, `wet_balance` rows reading `mainflow_tree` are exactly
      the 24 segments wet's traits list so, and no routed row reads it. Record counts only in `progress.md`: no flow
      per segment goes into a tracked file.
- [x] Read the new log for home paths and host names (the public sweep skips `scripts/logs/`), then commit the log and
      the tables.

## Phase 2: Say what moved

- [x] `research/segment_low_flow.md`, header and table: Verified, #541 among its issues, the new log, commits, wet
      version and flow build, what is now byte-identical to what; the row "balance, scaled to the gauge" becomes
      85.7, 19.8, 10.6, 0.
- [x] Same file, the paragraph "Five of the 24, 2.58 km, are in another size class": its "this run's areas equal
      those ... and its reach table is byte-identical to that run's" is false after the rerun. Keep "0 km change
      outcome with them" only as far as the new run shows it (on the scaled balance those segments are under
      1 m³/s whatever the class; as published they are clear under either class: confirm both from the parquet).
- [x] Same file, the section's last paragraph: the balance's flow there is now the polygon's depth of runoff over the
      segment's own area, and "what that does to the balance's km is not measured here" becomes the result (as
      published no class moves; scaled, 0.887 km goes from under in a typical September to under in a normal one). wet
      measured the depth assumption and kept the polygon's. Routed flow and the runoff depth beside the balance are
      still the polygon outlet's, except on a segment holding one of PCIC's outlets, so correct "Routed flow does not
      use the polygon's area". Routed flow's mend is still open in wet and can move the routed figures again. Read each
      statement about wet in wet's files at tag v0.17.3 and link it there. Add no new quotation marks outside a cited
      PDF passage, which the quote gate would refuse.
- [x] `research/README.md`: the file's row no longer says their balance flow is that of a point further down.
- [x] A `NEWS.md` bullet under a new `# knowledge (development version)` heading above the latest release; no version
      change.
- [x] The research quote gate passes:
      `ONLY=research QUOTED=research/segment_low_flow.md LOG=<scratch>.csv Rscript scripts/0280-literature-verify.R`.
- [x] At the PR (`Bump: patch`), edit #541's body so the reload task reads as carried by the retune (#348) and
      link's reload, not by this PR.

## Validation

- [x] Tests pass
- [x] `/code-check` clean (each commit, or once over the branch with `/code-check branch`)
- [x] PWF checkboxes match landed work
- [x] `/planning-archive` on completion

The change is proved by the script's own gates (the chinook spawning rows reproduced, the made-up class frame, every
part matching its manifest before and after), by Phase 1's checks of the run record, tables and log against the
expected values, and by `python3 data-raw/public_sweep.py tree` passing. No test reads these files, so the test suite
only shows nothing else broke.
