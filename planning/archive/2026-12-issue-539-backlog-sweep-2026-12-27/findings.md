# Findings — Backlog sweep 2026-12-27 (#539)

## Issue context

**If we do it:** this repo's `planning/backlog.md` places every open issue in a move again, so the next move can be started. **If we never do:** the issues filed since the last sweep stay in no move, and nothing starts them.

A backlog sweep, run as planned work (`/backlog-sweep`, "At scale the sweep is planned work"). Its plan session runs the sweep's steps 0 to 4 and parks the report as its plan. The report goes to the owner, whose yes is the go. The build then writes `planning/backlog.md`, files the umbrella issues, comments each agreed closure's reason, and opens one pull request that closes this issue and the agreed closures when it merges. A no closes this issue, with the owner's words as its comment, and the next sweep reads them.

Start it with `/planning-init <this issue> park review`.


## What the pass measured (2026-12-27)

- 55 open issues; the file leaves four unplaced: #530, #531, #537 and this pass's own #539. None has a comment.
- `python3 -I data-raw/public_sweep.py tree`: exit 1, three hits, `.gitleaks.toml` lines 28, 46 and 64, from PR #536. The script's
  `token()` reads one identical run of characters around all three, up to the first space. A made-up reference reads as
  another run, so an allowance on that run still shows it; an allowance on the matched scheme alone would not. Ten
  checkouts here hold such a file, and five of them, this one included, hold these bytes. The template itself was not found, so
  the plan of move 75 looks for it.
- fresh: the tip of `main` is 0.67.0. `frs_near_river_specs()` is exported since 0.62.0 with the internal's arguments, calls the
  internal, and refuses a model other than `"cw"` or `"mad"`. `.frs_run_connectivity()` passes its seven arguments to
  `frs_habitat_connect()` at 0.60.0, 0.62.0 and 0.67.0. The version installed where this pass ran, 0.61.2, has no
  `frs_near_river_specs()`, so the build installs a current one first.
- On link's `default` rules only chinook resolves a near-river pair: channel width 15 within 1,000 m under `cw`, discharge 3
  within 1,000 m under `mad`.
- This repo takes fresh's internals at four calls: two in `R/compare_rules.R`, one in the frozen `scripts/0298-ch-rule-compare.R`
  and one in `data-raw/walk_bank_check.R`, whose internal has no export.
- `data-raw/compare_fresh_check.R` last ran 2026-12-20 on fresh 0.61.2: 0.1 minutes, every km equal to the tracked rows.
- The research-file check flags six files; every one has an open issue. `research/fdis_export.md` reads 3,472 words. The
  consolidation before this one (PR #460) changed only that file and `research/README.md`.
- #520 closed 2026-12-26 as not planned, on the owner's word; the last pass's file still lists it in batch 46.
- #491's body names five files its batch's Touches line lacked. `scripts/0325-publish.R` line 53 names the evidence version as a
  constant, and `inst/receipt/fdis.yaml` and `scripts/README.md` state it too, so a new version changes those three as well.
- fresh 0.67.0's news says it breaks link 0.56.0 to 0.115.0, which take a removed internal by name. The link installed where
  this pass ran is one of those (0.78.1).
- The database holding the published build has no `discharge.wet_load`, so #239 waits.
- Closed since the 2026-12-25 report and not in the file's closed list: #302, #482, #520, #521, #527 and #529.
- The edit script, run over `main`'s file, makes 10 edits; run again over its own output it refuses and changes nothing.

## Frozen set

The issues open at step 4's re-list (2026-12-27 02:02 UTC), one a line, with the record of what the pass had read.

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
#530
#531
#537
#539

frozen: 2026-12-27T02:02:03Z 6eabbd306a2d5913e431108eeb85aee9ec82a98d
since: 2026-12-27T02:02:03Z 6eabbd306a2d5913e431108eeb85aee9ec82a98d
state: MOVE-STATE: move 11 (#180) unclaimed
state: MOVE-STATE: move 44 (#398) unclaimed
state: MOVE-STATE: move 49 (#414) unclaimed
state: MOVE-STATE: move 65 (#491) unclaimed
state: MOVE-STATE: move 75 (#537) unclaimed
state: MOVE-STATE: move 76 (#531) unclaimed
state: MOVE-STATE: move 77 (#530) unclaimed
