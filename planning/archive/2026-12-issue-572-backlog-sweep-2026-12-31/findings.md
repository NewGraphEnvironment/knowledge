# Findings — Backlog sweep 2026-12-31 (#572)

## Issue context

**If we do it:** this repo's `planning/backlog.md` places every open issue in a move again, so the next move can be started. **If we never do:** the issues filed since the last sweep stay in no move, and nothing starts them.

A backlog sweep, run as planned work (`/backlog-sweep`, "At scale the sweep is planned work"). Its plan session runs the sweep's steps 0 to 4 and parks the report as its plan. The plan carries the set of open issues it read, frozen, and its draft of the file, and the build reads the claims, the pull requests and main again at the go and before each review round. The report goes to the owner, whose yes is the go. The build then writes `planning/backlog.md`, files the umbrella issues, comments each agreed closure's reason, and opens one pull request that closes this issue and the agreed closures when it merges. A no closes this issue, with the owner's words as its comment, and the next sweep reads them.

Start it with `/planning-init <this issue> park review`.


## What was read

- The two unplaced issues whole (#568, #571; neither has a comment), and #491, #464, #558, #361, #301 and #139 where they touch
  the same files.
- `link` at its tags 0.107.0 to 0.129.2 and its backlog; the closed issues behind the bull trout decision there.
- The published files at both addresses; the database's flow load; every waiting row and single with a condition.

## Claims of the draft, each with its source (read 2026-12-31)

| claim | source |
|---|---|
| `link`'s `default` holds bull trout rearing to 0.1349 from 0.128.0, 0.1049 at 0.127.0 | `inst/extdata/configs/default/parameters_habitat_thresholds.csv` at tags v0.127.0, v0.128.0, v0.129.2 |
| `default_tuned` keeps 0.1049 | the same file of `default_tuned` at v0.129.2 |
| what the value rests on | `link`'s NEWS for 0.128.0 and its `research/habitat_baselines.md` |
| the register proposes 0.15; a `proposed` row is skipped by the check against `link` | `inst/method/baselines.csv:14`; `R/baselines_register.R:108`; `tests/testthat/test-baselines-register.R:33` |
| the three standings and what each means | `R/baselines_register.R:65`; `research/habitat_literature.md:62` |
| where 15 % is called proposed | `research/habitat_literature.md:134`, `:169`, `:186`, `:190`; `research/baseline_anchoring.md:152`; `research/README.md:17`, `:62`; `research/tuning/blocks/bull_trout_rearing.yml:46` |
| the page's table prints the register's row | `R/tuning_report.R:561` |
| the grid already holds 13.49 % | the gradients of `data/tune/BT_rear_tune.csv`; `default_tuned` held it at the build the run scored |
| the picks from 13.49 %: 56.5 (SE 75.5) and 69.3 (SE 73.7) behind | `data-raw/baseline_repick.R` run on a scratch copy of the register with that row changed |
| the picks from 10.49 % and 15 % | the same run's own-start row (65.3 behind); `research/baseline_anchoring.md:158` (30.6 behind) |
| #491's body says 15 % | its paragraph "Bull trout rearing's start" |
| both addresses serve the same bytes | `fdis/README.md`, the manifests of `knowledge/fdis/v2`, `v3`, `knowledge/nuseds/v1`, `knowledge/thresholds/v1`, and the NuSEDS README: same ETag and md5 |
| private files are refused at both | `habitat/review_grade/manifest.json` and `rag/log.json`: 403 |
| the flow figure in the methodology bundle holds the old address | `method.rds`, `svg$flow`; the script's line 457 |
| the bundle pins six ignored files and needs a database | `meta$md5_local`; `data-raw/vignette_method.R:380` |
| three bibliographies hold another form of it | `vignettes/tuning-chinook-rearing.bib:82`, `tuning-method.bib:168`, `tuning-stream-splits.bib:60` |
| `0299` uploads the provenance note with its tables | `scripts/0299-fdis-publish.R:313` |
| the note's published copy differs from the tracked one | md5 `f630e1a6…` in the bucket, `ce4cce46…` here |
| the NuSEDS reader checks one file against the manifest from the same address | `data-raw/nuseds_dates_read.R:30` |
| the bibliography script writes six files | `data-raw/vignette_bib.R:144` |
| a page block types no digit | `R/tuning_report.R:3` |
| the retune reads its start from `link`'s `default` | `scripts/0320-tune-run.R:359`: the register is read only under `START=register`, DEV only |
| three tuning pages keep the old address in their provenance lines | a search of `research/tuning/` |
| `research/large_rivers.md` treats cutthroat's 40 m³/s as standing | its answer table and "Where the limits come from"; `link` holds 9999 at 0.129.2 and 40 at 0.121.0 |
| `link`'s province-wide move is claimed; its last prerequisite, the update to the latest fresh, merged 2026-12-31 at 19:15 UTC (after the park) | its umbrella's label and Decisions of 2026-12-31; `link` PR 733, merged |
| the database has no `discharge.wet_load` | a read of the database holding the published build; its table comment names the build of 2026-10-24 |

## Checks run on the draft

- `backlog_edits.py` over a copy of `origin/main`'s file: 7 edits; a second run refuses.
- `unplaced`: #572 alone. Ticking moves 11, 44, 49, 65, 82 and 83 on a copy: clean.
- Lanes: four new lines, 44, 49 and 65 with 82, and 65 with 83, all `UNORDERED`.
- No open pull request to compare. The leak scan of the draft: clean.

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
#568
#571
#572

frozen: 2026-12-31T18:20:30Z ac6e2fe6b2760c897402f9a363f0cfe650db30fb
since: 2026-12-31T18:30:08Z ac6e2fe6b2760c897402f9a363f0cfe650db30fb
state: MOVE-STATE: move 11 (#180) unclaimed
state: MOVE-STATE: move 44 (#398) unclaimed
state: MOVE-STATE: move 49 (#414) unclaimed
state: MOVE-STATE: move 65 (#491) unclaimed
state: MOVE-STATE: move 82 (#571) unclaimed
state: MOVE-STATE: move 83 (#568) unclaimed
