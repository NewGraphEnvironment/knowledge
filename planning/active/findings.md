# Findings — Backlog sweep 2026-12-30 (#560)

## Issue context

**If we do it:** this repo's `planning/backlog.md` places every open issue in a move again, so the next move can be started. **If we never do:** the issues filed since the last sweep stay in no move, and nothing starts them.

A backlog sweep, run as planned work (`/backlog-sweep`, "At scale the sweep is planned work"). Its plan session runs the sweep's steps 0 to 4 and parks the report as its plan. The plan carries the set of open issues it read, frozen, and its draft of the file, and the build reads the claims, the pull requests and main again at the go and before each review round. The report goes to the owner, whose yes is the go. The build then writes `planning/backlog.md`, files the umbrella issues, comments each agreed closure's reason, and opens one pull request that closes this issue and the agreed closures when it merges. A no closes this issue, with the owner's words as its comment, and the next sweep reads them.

Start it with `/planning-init <this issue> park review`.


## What was read

- The four unplaced issues whole (#553, #554, #557, #558) and their comments; the moves' umbrellas (#491, #541, #547) and
  the track umbrellas #301, #132, #139, #70, #162.
- The parked plans on the claimed branches of moves 78 and 79, #557 and #301.
- Every issue edited since the last pass's freeze (2026-12-28T18:57Z): the four above, #541, #547, #491, #464, #351, #348, #301,
  #162 and #132. The other edits are that pass's own, #131's, or the claims.

## Claims of the draft, each with its source (read 2026-12-30)

| claim | source |
|---|---|
| `research/habitat_literature.md`: 3,459 prose words; sections of 1,249 and 1,067 | the research-file check; a word count by section outside tables and fences |
| three of its headings are named elsewhere | `research/baseline_anchoring.md:131`, `:151`; `research/bull_trout_redds.md:29`; `research/tuning/blocks/bull_trout_rearing.yml:33` |
| the bull trout source sentence is quoted | `research/access_gradients.md:107` |
| the evidence gate does not read its text | `QUOTED_DEFAULT` in `scripts/0280-literature-verify.R` does not list it, and its own header says so |
| `research/modelled_discharge.md`: 2,327 words, verified 2026-10-27, and its figures | the research-file check; its header and first section |
| routed 23.1 %, balance 27.6 %, default 23.0 % at the 290 gauges | wet at v0.17.3, `research/water_balance_method.md`, "Routed PCIC against the balance, and the segment pick" |
| routed the default on 3,219,925 segments, the balance on 1,312,918 | the same section |
| the Nechako Reservoir groups' outlets are placed | the same section: 0.4 % of flips, the shortfall "was placement (theirs, fixed)" |
| day-of-year means published for both sources | the published manifest: `segment_daily`, 199 routed and 246 balance parts; its source text calls them 1981–2010 day-of-year means |
| the live flow build is of 2026-12-27; `area_source`; 53,833 segments | the manifest's `built`; wet's NEWS for 0.16.0 |
| several of link's bundles read wet's flow, `default` does not | link at v0.126.0: `default_mad`, `default_minimal_mad` and `default_tuned` set `discharge_source: wet`, and the bundles built on `default_tuned` take it from there |
| citing files stay right | `research/discharge_resolution.md:70`, `data-raw/segment_flow_resolution_check.R:21` (23.0 %); `research/ip_models.md:81`; `CLAUDE.md:755` |
| barriers with no watershed codes, and the empty visits | `R/link_barrier_dnstr.R:45` joins on the code alone; `R/link_lifts.R:85` has the second arm; the counts are #491's body and #131's archive |
| no test names `knw_link_barrier_dnstr()` | a search of `tests/` |
| #558's evidence needs a link build of 0.93.0 or later | `R/link_lifts.R:103` selects `lift_rule`, which link writes from 0.93.0 |
| monthly flow: donor shares; balance +8.1 % April, +6.1 % May; routed -12.4 % March to April, +17.3 % July to August | wet at v0.17.3: NEWS for 0.4.15; `data/checks/gauge_monthly_compare_20260717.txt`, 283 shared gauges |
| the Liard's winter months within 4 % | wet at v0.17.3, `research/water_balance_method.md`, "Where it helps most" |
| the gate also counts confirmed habitat | `research/access_gate.md:165`, `:185` |
| three files lean on what the literature file says | `inst/method/baselines.csv:12`; `research/bt_spawning.md:54`; `research/ip_models.md:122` |
| the old flow load is kept whole | #348, "The flow reload"; #491's batch section |
| the database has no `discharge.wet_load` | a read of the database holding the published build; its table comment names the build of 2026-10-24 |

## Checks run on the draft

- `backlog_edits.py` over a copy of `origin/main`'s file: 11 edits, or as many as the script now prints; a second run refuses.
- `unplaced`: #560 alone. Ticking moves 65, 79, 80 and 81 on a copy: clean.
- Lanes: one new line, `CLASH 79 81: research/habitat_literature.md · ordered 81 waits on 79`.
- No open pull request to compare.

## At the go (2026-12-30T06:17Z, `origin/main` dd0c98a6)

| line | what the pass does |
|---|---|
| `GO-CLOSED` #541, #547 | "Closed and transferred" gains a line each; the baselines track's "are move 79" becomes what the move found |
| `GO-NEW` #564 | left for the next pass; claimed on the branch of #301 |
| `BUILT` #557 in PR #563 | the track line, batch 46 and the singles list name the pull request |
| `GO-EDITED` #553 | its body has the new word count and says its wait is met; #557, #301, #209 and #139 change nothing here |
| `GO-TOUCHED` batch 100 | measured again: 3,832 words, the two baseline sections 1,249 and 1,436; the headings and sentences batch 100 names are all still there |
| `GO-TOUCHED` batch 46 | the bull trout rearing page's block and page, which the promotion rewrites anyway |
| `GO-TOUCHED` batch 99 | only the research index moved |
| `GO-RESEARCH` | the same seven files |

Read again and unchanged: #429 and #162 open; link's province-wide move still waiting there, at v0.126.0; wet at 0.17.3, its live
manifest built 2026-12-27T06:10:50Z, and its figures at the 290 gauges. Not read again: the database (`discharge.wet_load`).
PR #563 overlaps move 65 on the bundle, its test and two articles, and move 49 on the test alone.
Bodies written: #491 (from the file), #553, #554, #558 and #132.

PR #563 merged 2026-12-30T06:27:52Z, during review round 2, so the file now has #557 closed. The database was read again after the
go: wet's 2026-10-24 load, no `discharge.wet_load`.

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
#553
#554
#557
#558
#560

frozen: 2026-12-30T03:41:36Z f94b6cc4570c9daed13fe3ed553f2a53acaf3489
since: 2026-12-30T06:17:10Z dd0c98a68ddcb91a07f6f926d8a171d76b3dd125
state: MOVE-STATE: move 11 (#180) unclaimed
state: MOVE-STATE: move 44 (#398) unclaimed
state: MOVE-STATE: move 49 (#414) unclaimed
state: MOVE-STATE: move 65 (#491) unclaimed
state: MOVE-STATE: move 80 (#554) unclaimed
state: MOVE-STATE: move 81 (#553) unclaimed
state: BUILT: #557 in PR #563
state: GO-TAKEN: #301 claimed on 301-cutthroat-bull-trout-large-rivers
state: GO-TAKEN: #557 claimed on 557-say-what-six-watershed-groups-do-and-do; PR #563
