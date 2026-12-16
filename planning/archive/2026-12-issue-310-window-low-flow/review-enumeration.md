# Enumeration after round 3 (#310)

Round 3 named the mechanism behind rounds 1 to 3: a token (a commit, a "byte-identical" claim, a pointer into the log,
a figure copied to another file, a scope word) is carried unchanged while the thing it names moves. Two of round 3's
findings sat inside round 2's fixes (its rerun changed `data/window_low_flow_gauges.csv` without re-verifying the
reproduction claim; its history fold orphaned the commits the intermediate run records name), so the loop ends only on
an enumeration. The candidate set, taken by construction from the places such a token stands for something, checked
2026-12-16 at the commit after d87a0c1c:

| # | token | where | source of truth | holds |
|---|---|---|---|---|
| 1 | run commit `cd140b5` | `data/window_low_flow_run.csv`, the log's line 2, `research/window_low_flow.md` header | ancestor of HEAD; script, `R/` and timing table unchanged since (`git diff --quiet`) | yes |
| 2 | "a second run with the same script gave byte-identical data tables, and the same log and run record bar their times and commit" (reworded after round 4) | write-up header | rerun at HEAD (script unchanged since cd140b5): both CSVs `cmp` identical (md5 7dff7f09, 6e1b61d2), log identical bar start, finish and commit lines; round 4 reproduced it again in its own worktree, the run record differing only in `knowledge_commit` | yes |
| 3 | "Reproducible: a second run gave byte-identical tables" | `findings.md`, Phase 1 run | the Phase 1 run's tables; the gauges table has since changed by the lake fix and is reproduced under 2 | yes, annotated |
| 4 | "the log's first table" | write-up, box table | log line 204, the first by-window table | yes |
| 5 | "the log's size table" | write-up | log line 380 | yes |
| 6 | "the log's lake-outlet table" | write-up (was "last table", fixed) | log line 336 | yes |
| 7 | 46 to 84 %, 42 to 68 % | `research/modelled_discharge.md` | write-up answer and the log's box table, as the median over each box's gauges (qualifier restored) | yes |
| 8 | 46–84, 42–68, 24–34, 62–76, 44–58, 63–77 % | #448 body | log's box and size tables; carries the box-median qualifier | yes |
| 9 | 0.63, 0.23, 17 %, 11 to 33 %, 14 to 33 % | #448 body | wet's `research/station_flow_departure.md`, `research/monthly_error.md` (17 % reworded to a median, as round 1 did in the write-up) | yes |
| 10 | pointer sentences without figures | `research/flow_requirements.md`, `research/chinook_window_flow.md` (2), `research/README.md` row, `CLAUDE.md` entry | the write-up's scope | yes |
| 11 | Freshwater Atlas columns | `inst/NOTICE.md` HYDAT row (was `gauge_wsg` only, now all four) | `data-raw/window_low_flow.R` placement code | yes |
| 12 | lake counts 46 of 182, 8 in the summary, 26 unplaced | write-up | log line 16 and the gauges CSV (8 lake gauges, 2 NA) | yes |
| 13 | shas cited in `review-round*.md`, `progress.md` | planning notes | each resolves; the off-branch ones (db002cb9, 19eac820, 1508b89 in round 3; 4ee9ffe8 in round 2) are cited as the orphans or the folded commit's old name; 33f396e is wet's | yes |
| 14 | NEWS bullet: 208 gauges, 189 with approved daily flow, every complete window, per gauge and window with 10 normal window-years (dry year with 20), 46 to 84 % as the box median, #448 | `NEWS.md` (added after round 3, scope words fixed after round 4) | the log's lines 7 and 14–17 and box table, the script's thresholds | yes |
| 15 | the HYDAT row's Freshwater Atlas sentence: `gauge_wsg`, `in_group`, `snap_accepted`, `lake` | `inst/NOTICE.md` | the gauges CSV's columns and the script's placement code (round 4: every Atlas-derived column, none in the gauge-years table) | yes |

Accepted: the intermediate run records committed at 4fd9ad75, 7dd5c5e1 and 0c7bf26b name commits the round-2 fold
orphaned; they are history, superseded by the final record, and no further fold will be made before the push (the
final record's commit is checked to be an ancestor of HEAD before `/gh-pr-push`).
