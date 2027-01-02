# Findings — Backlog sweep 2027-01-02 (#580)

## Issue context

**If we do it:** this repo's `planning/backlog.md` places every open issue in a move again, so the next move can be started. **If we never do:** the issues filed since the last sweep stay in no move, and nothing starts them.

A backlog sweep, run as planned work (`/backlog-sweep`, "At scale the sweep is planned work"). Its plan session runs the sweep's steps 0 to 4 and parks the report as its plan. The plan carries the set of open issues it read, frozen, and its draft of the file, and the build reads the claims, the pull requests and main again at the go and before each review round. The report goes to the owner, whose yes is the go. The build then writes `planning/backlog.md`, files the umbrella issues, comments each agreed closure's reason, and opens one pull request that closes this issue and the agreed closures when it merges. A no closes this issue, with the owner's words as its comment, and the next sweep reads them.

Start it with `/planning-init <this issue> park review`.

## What was read

- The three unplaced issues whole (#573, #574, #575; none has a comment), the research files they name, and #491, #558, #301, #303,
  #348 and #349 where they touch the same subject.
- `link` at its tags 0.119.0 to 0.130.0 and its move for the province-wide builds; cred's current version.
- The archive index against the run and evidence folders on one machine, by checksum; the database's schemas and flow load.
- Every waiting row, and every single with a condition.

## Claims of the draft, each with its source (read 2027-01-02)

| claim | source |
|---|---|
| eight research files flagged; `research/large_rivers.md` 4,050 words, `research/run_archive.md` 2,528, `research/zotero_database.md` 1,224 | the research-file check |
| `link` cleared cutthroat's limit in `default` and `default_tuned` in 0.129.0 | `rear_mad_max` in both configs' thresholds: 40 at v0.128.0, 9999 at v0.129.0 and on `main` |
| `default_tuned` cleared the other three in 0.120.0, and `default` still holds 100, 40 and 60 | the same column at v0.119.0, v0.120.0 and `main` (0.130.0) |
| `default` sizes by width, so its limits draw nothing | `link`'s NEWS for 0.129.0 |
| the file treats 40 m³/s as standing | its lines 18, 27, 43 to 45, 196 to 200 and 265 |
| other places state it | `research/README.md:30`; `data-raw/large_river_use.R` lines 4, 5, 61 to 65; `data-raw/large_river_records.R` lines 4 and 5; `CLAUDE.md:206` |
| the three limits act in `default_mad` and `default_minimal_mad` | both bundles extend `default`'s family, replace only the method table, and size every group by flow |
| `link`'s review map quotes the Elk finding | the contract file of its review segments, lines 33 to 42 |
| poppler 26.04.0 stops on a PDF the file quotes | an earlier run of the evidence gate there; 26.08.0 is on the machine this was read on |
| the archive index: 285 rows, 249 stored objects, 22 promoted and 14 superseded events, five tuning runs, first batch 2026-10-30 | `data/archive_index.csv` |
| no receipt is archived or under `data/tune/` | the index's object names; a listing of the folder |
| the two unlisted runs are bull trout rearing, scored on the two `derived_zz415_*` folders | each run's `BT_rear_summary.csv`: `evidence_dir` and its checksums, which match |
| the index lacks them | no grade record of either run, and neither folder's `visits_link.csv`, `visits_species.csv` or `walks.csv`, matches a `source_md5` |
| `data-raw/minimal_network_check.R` reads the two evidence folders by default | its header, lines 17 and 18 |
| `derived_window` is `data-raw/chinook_window_tune.R`'s input, on a load wet no longer publishes | the script's line 51; the folder's `window_run.csv`; batch 46 on the load of 2026-10-24 |
| its `visits_link.csv` and `walks.csv` are not in the index; its `visits_species.csv` is the published one | checksums |
| Zotero was 10.0.7 at the first measurement and is 10.0.11 now; later logs do not name it | the archived plan of #127; the installed application; the two later logs |
| three scripts act on the stored-file reading | `R/zot_check_files.R:58`, `R/literature_verify.R:100`, `scripts/0270-habitat-collection-build.py:221` |
| cred is 0.17.0, installed and latest | the installed package; its `main` |
| `link`'s minimal and full province-wide builds were made 2027-01-01 | its move's comments of that day; the run ids in the two schemas' logs |
| the published builds are now `fresh_default_minimal_20261102` and `fresh_default_20261103` | the run ids in those schemas' logs; the comment on #303 of 2027-01-01 |
| `link` deletes them once its new builds pass and nothing here reads them | the owner's decision of 2026-12-31 in its move, and the comment on #303 |
| some scripts write a plain name in their code | five in `data-raw/` for the minimal build, and `data-raw/link_flow_tie_check.R:38`, `scripts/0322-tune-grad-extend.R:69` and `scripts/0298-ch-rule-compare.R:145` for the full one |
| `knw_parent_read()` refuses the renamed pair under either name | `R/parent_read.R:60` to `:67`; the comment on #303 says the parent rows keep the old name |
| three faults in the new builds, fixes in a later build; the hold on the next runs lifted | `link`'s move: its comment of 2027-01-01 21:02 UTC and its two later decisions of that day |
| the database has no `discharge.wet_load`, and its flow table names the build of 2026-10-24 | a read of that database |

## Checks run on the draft

- `backlog_edits.py` over a copy of `origin/main`'s file: 6 edits; a second run refuses.
- `unplaced`: #580 alone.
- Lanes: no new line; moves 84, 85 and 86 are `FREE` against every open move.
- No open pull request to compare.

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
#558
#573
#574
#575
#580

frozen: 2027-01-02T03:18:47Z a7c1f747bf51b7e0a65ff1c18144bf24fc605036
since: 2027-01-02T03:29:33Z a7c1f747bf51b7e0a65ff1c18144bf24fc605036
state: MOVE-STATE: move 11 (#180) unclaimed
state: MOVE-STATE: move 44 (#398) unclaimed
state: MOVE-STATE: move 49 (#414) unclaimed
state: MOVE-STATE: move 65 (#491) unclaimed
state: MOVE-STATE: move 84 (#573) unclaimed
state: MOVE-STATE: move 85 (#574) unclaimed
state: MOVE-STATE: move 86 (#575) unclaimed
