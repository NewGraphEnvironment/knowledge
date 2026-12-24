# Findings — Backlog sweep 2026-12-24 (#515)

## Issue context

**If we do it:** this repo's `planning/backlog.md` places every open issue in a move again, so the next move can be started. **If we never do:** the issues filed since the last sweep stay in no move, and nothing starts them.

A backlog sweep, run as planned work (`/backlog-sweep`, "At scale the sweep is planned work"). Its plan session runs the sweep's steps 0 to 4 and parks the report as its plan. The report goes to the owner, whose yes is the go. The build then writes `planning/backlog.md`, files the umbrella issues, comments each agreed closure's reason, and opens one pull request that closes this issue and the agreed closures when it merges. A no closes this issue, with the owner's words as its comment, and the next sweep reads them.

Start it with `/planning-init <this issue> park review`.


## What the pass measured (2026-12-24)

- 73 open issues; the file leaves two unplaced, #509 and this pass's own #515.
- #509's premise holds: `data-raw/segment_low_flow_flag.R` lines 106, 117, 121, 368 and 372 are the only `:::` calls into
  wet in the repo's R and Rmd files outside `planning/`.
- wet 0.14.0 (released 2026-12-23) exports `wet_catalog_verify()` and `wet_catalog_digest()`, and `wet_catalog(tree =
  "catchment")` reads the option `wet.traits_catalog_url` first, then the published manifest, as the script's own call
  does. The machine the sweep ran on has wet 0.13.7 installed, so the build of move 72 installs the release first.
  The script also stops unless HYDAT is release 2026-10-19, which is not tidyhydat's default there: name a copy with `HYDAT=`.
- The published manifests are unchanged since the script's last run: monthly flows built 2026-12-05T01:46:19Z, catchment
  tree built 2026-12-04T22:59:28Z, as `data/segment_low_flow_run.csv` records.
- The five segments #509 lists read 1,103 km² upstream, where the river has 882 km² at four of them. The script's size
  classes break at 1,000 km² (`size_class()`), so those four take the wrong class, which its by-size readings use; the balance's
  flow there rests on the same area.
- `research/segment_low_flow.md` is in `0280`'s list of quoted research files, so an edit to it is checked with
  `ONLY=research QUOTED=research/segment_low_flow.md LOG=<scratch csv>`, in seconds.
- `knowledge/fdis/v3/manifest.json` answers 200 without credentials.
- The database holding the published build has no `discharge.wet_load` (`to_regclass` returns NULL), so #239 waits.
- wet has two open issues on giving the segments #509 lists the river's own area, one for the catchment tree and one for
  the flow tables; nothing else open there bears on batch 91.
- Closed since the 2026-12-22 report and not yet in the file's closed list: #442, #444, #463, #465, #467, #470, #474 and
  #490, all completed by merged pull requests (#501 to #504).

## Frozen set

The issues open at step 4's re-list (2026-12-24), one a line; step 5 checks the file against them.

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
#219
#228
#238
#239
#241
#242
#243
#246
#275
#277
#301
#302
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
#477
#482
#483
#484
#486
#487
#491
#492
#493
#495
#496
#498
#499
#500
#505
#506
#509
#510
#511
#512
#515
