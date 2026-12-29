# Findings — Backlog sweep 2026-12-28 (#551)

## Issue context

**If we do it:** this repo's `planning/backlog.md` places every open issue in a move again, so the next move can be started. **If we never do:** the issues filed since the last sweep stay in no move, and nothing starts them.

A backlog sweep, run as planned work (`/backlog-sweep`, "At scale the sweep is planned work"). Its plan session runs the sweep's steps 0 to 4 and parks the report as its plan. The plan carries the set of open issues it read, frozen, and its draft of the file, and the build reads the claims, the pull requests and main again at the go and before each review round. The report goes to the owner, whose yes is the go. The build then writes `planning/backlog.md`, files the umbrella issues, comments each agreed closure's reason, and opens one pull request that closes this issue and the agreed closures when it merges. A no closes this issue, with the owner's words as its comment, and the next sweep reads them.

Start it with `/planning-init <this issue> park review`.


## Measured for the report (2026-12-28)

- **wet's flow build of 2026-12-27**, read from its 43 published monthly parts: 53,800 segments with `area_source`
  `mainflow_tree` and a flow, 20,497 of them where the balance is the default (#541's count). Every changed row is the balance's.
- **The published evidence** (`visits_link.csv`, md5 `c746c582…`): 124 of 45,529 visits have their stream line on one of the 20,497,
  and 125 by the segment's line. The walks to a river were not counted.
- **The upper Bulkley reach**: 24 of 295 segments (7.66 km) carry changed flow, none where the balance is the default. September
  classes on the gauge's ratios, new build against `data/segment_low_flow_reach.csv`, in km: the balance as published 22.603 under
  in a normal year, 50.937 in a dry one only, 42.650 clear, all as tracked; scaled to the gauge 85.738 normal and 19.821
  typical against 84.850 and 20.708. So 0.887 km moves, two segments, 32.1 and 32.6 km above the Morice.
- wet 0.15.0 reads the new build as it is. wet 0.17.1's changed gauge snap, tried on the 31 gauges, gives the tracked flags.
- **The local flow table** is the build of 2026-10-24, with no `area_source` column and no `discharge.wet_load`.
- `scripts/0326-review-grade.R` refuses a flow load or a walk md5 other than the published grades' (`.knw_review_build_check()`).
- **#547's seven sources**: a search of the central Zotero library by author finds none of them.
- **Research-file check**: seven files flagged; `research/habitat_literature.md` at 3,459 words and
  `research/modelled_discharge.md`, verified 2026-10-27, had no issue.

- The readings by basin size, on the balance: as published 22.603 / 27.509 / 66.078 km, as tracked; scaled 85.738 normal and 0.825
  typical against 84.850 and 1.713. The same two segments.
- `wet_db_load()` makes its indexes with names Postgres picks, so a renamed table's do not collide (read, not tried).

## Frozen set

#3
#4
#11
#15
#16
#33
#51
#63
#64
#70
#71
#85
#90
#101
#131
#132
#139
#148
#162
#180
#186
#199
#209
#210
#228
#238
#239
#241
#242
#243
#246
#275
#301
#303
#320
#322
#329
#348
#349
#351
#361
#398
#413
#414
#426
#427
#428
#429
#464
#491
#505
#541
#547
#549
#551

frozen: 2026-12-28T18:57:08Z ecf4d0747102e08d17be3cc00b997595f35f1379
since: 2026-12-28T18:57:08Z ecf4d0747102e08d17be3cc00b997595f35f1379
state: MOVE-STATE: move 11 (#180) unclaimed
state: MOVE-STATE: move 44 (#398) unclaimed
state: MOVE-STATE: move 49 (#414) unclaimed
state: MOVE-STATE: move 65 (#491) unclaimed
state: MOVE-STATE: move 78 (#541) unclaimed
state: MOVE-STATE: move 79 (#547) unclaimed
state: GO-TAKEN: #301 claimed on 301-large-river-flow-limits
