## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all 14 H3 sections under `## Mechanisms` (table rows and evidence blocks skipped), plus "Documentation Staleness"; the other headings not read.
- `code-check-r.md`: "Regenerated binaries churn git even when nothing changed"; the other 141 headings not read (the diff's only R change is a comment).
- `code-check-spatial.md`: "FWA lookup area follows watershed codes, so side channels get the river's" and "A relation between FWA watershed codes is not a place"; the other 101 headings not read.
- `code-check-shell.md`: none of its 79 headings (the diff holds no shell code outside planning notes).

index, diff and changed files read from file

## Clean

No issues found in the diff's published text.

## Mechanism behind the round 1 finding

A claim's scope was taken from its paragraph's topic instead of stated. The run classes each segment along independent axes (flow source; published or scaled; ratios from the gauge or from the size class; and, in this rerun, old or new size class and old or new flow). A sentence names the axes its paragraph is contrasting, and the axis the topic has already fixed in the writer's head goes unsaid. That paragraph is about size classes, so it was checked on the size-class reading; the reader fills the gap with the file's main reading, the gauge's.

So each sentence below was held on every axis it does not name. "Both readings" means gauge and size class.

## Listing

### research/segment_low_flow.md (written or changed): 22

| # | sentence | holds for | verdict |
|---|---|---|---|
| R1 | header: knowledge, wet, flow build, tree, HYDAT, log | run record | true |
| R2 | gauge table byte-identical to the 2026-12-26 run's | no reading; not in the diff | true |
| R3 | reach table differs only in the four rows of the balance scaled to the gauge | both readings, `all` and `river` | true |
| R4 | earlier areas come from the 2026-12-25 log | areas | true |
| R5 | table row 85.7 / 19.8 / 10.6 / 0 | balance, scaled, gauge reading, as every row of that table | true (85.738, 19.821, 10.632, 0) |
| R6 | 0 km change outcome with the five, same year under old and new size class | size reading (the gauge's uses none), both sources, both treatments, 20 cases | true |
| R7 | all five under in a normal September on routed flow and the scaled balance | routed published and scaled, balance scaled, both readings | true |
| R8 | the round 1 sentence: 97 km under in a normal September; other four clear by size class, dry only on the gauge's ratios | balance as published, both readings, named | true |
| R9 | other 271 segments have the traits they had (reflowed) | traits, tree unchanged | true |
| R10 | balance's flow on the 24 follows the area | balance | true |
| R11 | since 2026-12-27 it is the flow at the segment | balance, `wet` at v0.17.3 | true |
| R12 | balance is the default on none of the 24 | published part, `pick` FALSE on all 24 | true |
| R13 | as published, no segment changes class | balance, both readings (0 and 0) | true |
| R14 | scaled, two segments (0.887 km) go from typical to normal | balance, both readings, the same two (32.06 and 32.62 km) | true |
| R15 | scaled balance's km under in a normal September 84.9 to 85.7 | both readings | true |
| R16 | rebuilt earlier flow gives the 2026-12-26 balance rows back | all four balance readings: km, segment counts, class changes 10 | true |
| R17 | the depth holding upstream is an assumption | method | true |
| R18 | `wet` kept the polygon's depth; 2.4 % of 52,800 off by more than 10 % | all segments counted, either default source (the deciding count, balance default only, is 437 of 19,980, 2.2 %) | true as worded |
| R19 | two modelled depths, neither scored against a gauge | method | true |
| R20 | routed flow on the 24 is the outlet's, except where a segment holds a PCIC outlet | routed | true |
| R21 | runoff depth beside the balance is the outlet's; this file reads none | balance; the script reads `q_m3s` only | true |
| R22 | routed mend open as of 2026-12-29 and can move routed figures | routed; `wet` issue 387 open | true |

### research/README.md row: 1

| Q1 | the 24's balance flow is now the flow at the segment | balance, all 24 | true |

### NEWS.md bullet: 5

| # | sentence | holds for | verdict |
|---|---|---|---|
| N1 | rerun on the 2026-12-27 flow, with its own balance flow at the segment | balance | true |
| N2 | on the balance as published no segment changes class | both readings | true |
| N3 | scaled, two segments (0.9 km) typical to normal | both readings | true |
| N4 | routed results and gauge table unchanged | routed rows and log lines, both readings and treatments | true |
| N5 | the research file has the new table | n/a | true |

### data-raw/segment_low_flow_flag.R header: 4

| # | sentence | verdict |
|---|---|---|
| S1 | area from the polygon, or the main-flow tree where the polygon is coded below the segment | true |
| S2 | the log lists those segments with area and size class | true |
| S3 | balance flow on them is at the segment since 2026-12-27 | true |
| S4 | routed flow is the outlet's, except on a segment holding a PCIC outlet | true |

### Planning notes, statements of a run or `wet` result: 15

Instructions, process steps and checklists are left out, since they assert no result.

| # | statement | verdict |
|---|---|---|
| P1 | findings: 24 of 295 segments (7.66 km) carry the changed balance flow, none where it is the default | true (the 124-visit count beside it was not re-measured) |
| P2 | findings: published no class moves; scaled 0.887 km typical to normal | true, both readings |
| P3 | findings: flow and catchment build times | true |
| P4 | findings: the `wet` write-up summary, 437 of 19,980 | true; "kept" comes from `wet` issue 388's closing comment, the file at v0.17.3 still calls it the owner's to decide, and progress.md says so |
| P5 | task_plan: `wet` 0.17.2 kept the polygon's depth; 0.17.2 and 0.17.3 change no function | true |
| P6 | task_plan: Phase 1's four-row table | true |
| P7 | task_plan: snap, ratios and tree stay in the log | true |
| P8 | task_plan, Phase 2: "as published they are clear under either class" | false: the same mechanism. The 97 km segment is under in a normal September, and on the gauge's ratios the other four are under in a dry one. It is the expectation written before the run ("confirm both from the parquet"), and progress.md records the correction, so no change is asked |
| P9 | task_plan, Phase 2: published no class moves; scaled 0.887 km | true |
| P10 | progress: what differs between the two logs | true |
| P11 | progress: 293 rows a source, 24 `mainflow_tree`, 269 `polygon`, flows equal the run's | true |
| P12 | progress: rebuild moves 0 as published, 2 scaled (32.1 and 32.6 km) | true |
| P13 | progress: copy of the round 1 sentence | true, both readings named; "all four source and flow readings" is 2 sources by 2 treatments |
| P14 | review-plan: 85.738, 0.825, 10 to 6, four rows | true |
| P15 | review-round1: the four read `under_dry_only` on the gauge and `clear` on size | true |

Count: 32 sentences in published text, all true; 15 planning statements, 14 true and 1 (P8) superseded in the same directory.

### Copies elsewhere of a changed fact

- `research/window_low_flow.md` (the #448 bullet): routed figures only, which did not move. True.
- `NEWS.md`, the 0.23.1 entry: says the balance's flow still stands on the outlet's area. History of that release.
- `research/flow_requirements.md`, `scripts/README.md`, `CLAUDE.md`, `inst/NOTICE.md`: state no changed fact.
- `planning/backlog.md`: the move's record, not a claim about the result.
- Unchanged sentences of the research file that name one axis only (the stretch above Buck Creek, the size-against-gauge km, the "only reading on the gauge's ratios" sentence): read against the new reach table, none is made false by the rerun.

## Also checked

- Published September parts: `area_source` reads `mainflow_tree` on the 24 balance rows and no routed row; both sources' flows equal the run's exactly.
- The script, `R/` and the two window tables are unchanged since the run's commit.
- `data-raw/public_sweep.py tree`: no hits. The diff was searched for home paths, host names and private repository names: none.
- Not rerun: the research quote gate (the diff changes no quotation).
