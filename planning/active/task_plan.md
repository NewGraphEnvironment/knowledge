# Task: Rebuild the low flow flag on wet's mended Bulkley segment areas (#527)

wet rebuilt its published catchment traits on 2026-12-25, and the Bulkley part that `data-raw/segment_low_flow_flag.R`
reads has new values and a new digest. A segment partway up a river now carries its own upstream area, from the
Freshwater Atlas's main-flow tree, and a new column, `area_source`, says so. The script sets each segment's size class
from that area, so its run record names the earlier build. Rerun it on wet 0.15.0, say whether any size class moves,
and bring `research/segment_low_flow.md` up to date.

## Decided at the gate

Drafted 2026-12-26 UTC with nobody at the pane (the coordinator's plan gate), then reviewed (`review-plan.md`). These
are mechanism choices, made by the session.

- **The script's block on areas read further down the river is replaced, not kept.** It compares wet's published area
  with `fwapg.mainflow_tree_area`, and on wet 0.15.0 the two are the same number on every such segment, so it would
  report "0 in another size class" about nothing. It reads wet's `area_source` instead. That also drops the script's
  only need for `fwapg.mainflow_tree_area`.
- **Which size classes moved is read from two tracked logs**: the 2026-12-25 log lists each case segment's published
  (polygon) area and class, and the new log lists each main-flow-tree segment's area and class. No new tracked table.
- **That every other segment is unchanged is cited to wet's before-and-after comparison**,
  `data/checks/segment_area_compare.txt` at wet v0.15.0: no row differs in any column but `log_area` and `area_source`,
  and `log_area` differs only where `area_source` is `mainflow_tree`. Not to the build check
  (`segment_traits_768876badf.txt`), which does not compare with the earlier build.
- **The run does not wait for wet's flow-table mend** (the move's row in `planning/backlog.md`): the research file says
  that on these segments the area and the water balance's flow describe two places.
- **`inst/NOTICE.md` stays unless a sentence reads wrong**: its line on the areas the logs print (wet's catchment traits
  and fwapg's main-flow tree) still covers the old logs and the new one.

## Phase 1: The script reads `area_source`

Review added: the printed columns, the parquet column list, the comments.

- [x] `data-raw/segment_low_flow_flag.R`: raise the version guard to wet 0.15.0, its message naming `area_source`
- [x] Set `reach$area_source <- traits$area_source` and stop unless it is `polygon` or `mainflow_tree` on exactly the
      segments that have an area (two reach segments have neither):
      `!identical(is.na(reach$area_source), is.na(reach$area_km2)) || !all(reach$area_source %in% c("polygon", "mainflow_tree", NA))`
- [x] Add `area_source` to the column list of the `data.frame(reach[c(...)])` that builds `seg`, so it reaches the
      parquet
- [x] Replace the `sql_below` query (with its comment) and the whole closing block on it (with its heading comment) with
      a block that prints one line, the count and km of reach segments with `area_source == "mainflow_tree"`, then a
      table of them with the columns `linear_feature_id`, `km_above_morice` (1 decimal), `km` (3), `area_km2`
      (1 decimal, as the old log rounds) and `size_class`
- [x] Header notes: rewrite the "SEGMENTS WET WILL MEND" note (the area is mended, the balance's flow is not) and the
      `INPUT:` lines (wet 0.15.0; the database is for the reach and the gauge snap)
- [x] `lintr` adds no finding on the file; the new guard fires on a made-up bad value in a scratch copy of its lines
- [x] Commit (reviewed by `/code-check branch` before the PR)

## Phase 2: Rerun on wet 0.15.0

Review added: the order around `LOG=`, `git diff` in place of `cmp`, the expected values, the log diff.

The run needs `HYDAT=` naming a copy of release 2026-10-19 (not tidyhydat's default) and the database variables
pointed at a local database holding fwapg; this machine's memory notes on these runs give both. If the database does
not answer, start nothing: stop and ask.

- [x] With the committed script and wet 0.14.1 still installed, run once **without `LOG=`** (pass `HYDAT=`, which is
      checked first): it stops at the version guard
- [x] Install wet at tag v0.15.0 from GitHub with pak (the run record needs its commit), after checking that no running
      R job on this machine reads wet; report the install
- [x] Run with `LOG=scripts/logs/flow_window/<yyyymmdd UTC>_segment_low_flow_flag.txt`. A failed run still writes the
      log and an existing log is never overwritten: delete the untracked log, fix, commit the script, run again. Any
      later change to the script needs a rerun, so the run record's commit reproduces the run
- [x] `git diff --exit-code -- data/segment_low_flow_gauges.csv data/segment_low_flow_reach.csv` is clean (the script
      overwrites them in place); a figure that moves is traced to its cause and reported
- [x] `data/segment_low_flow_run.csv` differs only in `knowledge_commit`, `wet_version`, `wet_commit`
      (`69e26bb5fdde1ac5cdfaeff503adbcf0ca952420`), `wet_traits_catalog_built` (2026-12-25T08:20:51Z) and
      `wet_traits_part_digest`; the monthly flows still read built 2026-12-05T01:46:19Z. If either build time differs,
      stop and report: the wet citations below would not describe what was read
- [x] Diff the new log against `20261225_segment_low_flow_flag.txt`: only the times, the knowledge commit, wet's version
      and commit, the catchment build and digest, and the closing case block differ
- [x] Join the new log's main-flow-tree segments to the 2026-12-25 log's case rows by `linear_feature_id`: expected the
      same 24, each new area equal to the old `area_tree_km2`, and 5 in another size class than their
      `size_published` (four 1,103 to 882 km², across 1,000; one 107 to 99, across 100)
- [x] Commit the run record and the log (and any table that moved), after reading the log for home paths and host names

## Phase 3: Say what moved

Review added: the two wet links, the 2026-12-25 log in the header, where "0 km" and "unchanged" are cited.

- [x] `research/segment_low_flow.md`: header (verified date, #527, the new log and the 2026-12-25 log the earlier areas
      come from, knowledge commit, wet 0.15.0, the two tree builds, the byte comparison)
- [x] Rewrite "Which segments carry the area of a point further down the river": the area half is mended
      (`area_source`); which segments change size class; 0 km change outcome, cited to the 2026-12-25 log's "km that
      change class when the size class takes the tree's area" lines (all 0.000) and the unchanged reach table, not to the
      new log; every other segment unchanged, cited to `segment_area_compare.txt`; the balance's flow on those segments
      still rests on the polygon's area until wet mends its flow tables
- [x] Move the file's two wet links from `v0.14.1` to `v0.15.0` and check each sentence against the file at that tag
      (the runoff depth beside routed flow also still stands on the polygon's area; routed flow itself does not)
- [x] Grep the file, `scripts/README.md`, `research/README.md`, `inst/NOTICE.md`, `research/window_low_flow.md` and
      `research/flow_requirements.md` for sentences the run or the mend makes stale; update `scripts/README.md`'s wet
      floor and log description and `research/README.md`'s row
- [x] Quote gate on the research file: `ONLY=research QUOTED=research/segment_low_flow.md LOG=<scratch>
      Rscript scripts/0280-literature-verify.R` exits 0
- [x] Commit (reviewed by `/code-check branch` before the PR)

## Validation

- [x] `devtools::test()`: no failure or error
- [x] `python3 data-raw/public_sweep.py tree` and `commits` pass
- [x] `/code-check` clean (each commit, or once over the branch with `/code-check branch`)
- [x] PWF checkboxes match landed work
- [x] `/planning-archive` on completion

How each change is proved: the script's guards by firing each once; the tables by `git diff` against the tracked copies;
the size-class moves by the join of two tracked logs; the research file's quotes by the quote gate and its numbers
against the logs, the tables and wet's files at v0.15.0.

For the pull request: `Bump: patch` (the NEWS line is the release step's).
