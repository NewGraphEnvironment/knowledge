# Code check, round 1: backlog sweep 2026-12-30 (#560)

Read at branch head 180e1349 against `origin/main` dd0c98a6 (fetched again during the round, unmoved).

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all 14 H3 sections under `## Mechanisms` (tables skipped), and "Documentation Staleness" and "An ordered dispatch
  makes severity ordering load-bearing, and nothing enforces it"; no other section read.
- `code-check-r.md`, `code-check-shell.md`, `code-check-spatial.md`: no section read. The diff holds one Python script and prose, and no index line
  of these three names a tool or shape it uses.
- The index: headings and first sentences for Python and about two thirds of R from the file; for the rest, every heading from the file.
- The changed files were read in the checkout; the diff file's opening, and `planning/backlog.md`'s diff in full from git.

index, diff and changed files read from file

## Clean
No issues found.

## 1. Sentences added to `planning/backlog.md`

| place | claim | source | verdict |
|---|---|---|---|
| Verified | four unplaced issues, one comment (a claim on #557) | the comments of #553, #554, #558: 0 each; #557: 1, the claim | held |
| Verified | 3,832 words, seven in ten in two sections | recount outside tables and fences: 1,249 + 1,436 = 70 % | held |
| Verified | 24.2 % against 23.1 %; no daily flow against day-of-year means | the file's first section; wet v0.17.3 `research/water_balance_method.md` line 248; the live manifest's source text | held |
| Verified | the waits of moves 44, 65, 11; #239 | #429 and #162 open; link's backlog row 17 waiting; a read of this machine's default database: no `discharge.wet_load`, no `area_source` | held |
| Verified | #541, #547 closed by PRs #561, #562; #563 the one open pull request | the PRs' merge times (05:04Z, 05:56Z); the open list | held |
| Verified | link's and wet's open work, each with its move | link#502, link#687; wet#387 (its move wet#394), wet#398 and wet#399 (wet#406, wet#407) | held |
| Verified | seven flagged files, all carried | the list has seven and each has its issue | held; the check itself was not rerun |
| Moves | rows 80 and 81, lanes, wait on 79 | `list` and `lanes` read them; 79 is ticked, so 81 is free | held |
| Tracks | baselines: move 79 moved no baseline | PR #562's title and the file's section | held |
| Tracks | habitat map: #549, the Elk River and its grades, #557, #303 | PRs #552, #556, #563; #301's body | held |
| Tracks | access: what the gate counts, off when published | `R/access_gate.R`; `research/access_gate.md` lines 162 to 168 | held |
| Tracks | #558 needs link 0.93.0 or later | `R/link_lifts.R:103` selects `lift_rule`; link's NEWS for 0.93.0 adds it | held |
| Order | 46's gate gains #558's question | #558, "To decide" 1 | held |
| Order | 99, 100 | as batches 99 and 100 below | held |
| Batch 46 | the old load kept whole, renamed aside, deleted on the owner's word | #348, "The flow reload" | held |
| Batch 46 | the lookup misses barriers with no codes; 5, 5, 4 and 3 visits | `R/link_barrier_dnstr.R:45`; #491's last section; PR #559's note | held |
| Batch 46 | the second arm; no test yet | `R/link_lifts.R:80-85`; no file in `tests/` names the function | held |
| Batch 46 | #558's two orders; what the issue recommends | #558, 1 (a) and (b), and the paragraph under them | held |
| Batch 46 | one sentence of `research/access_gate.md` becomes false | line 179; no other line of that file makes the claim | held |
| Batch 46 | PR #563: two articles, a table in the bundle, lands first, a build that stops | its diff: `wct_slope`; the guard on `honest_dev_rec` (1451.9798) in `vignettes/tuning-outcomes.Rmd` | held |
| 99 | 2,327 words; verified 2026-10-27 and 2026-10-07; build of 2026-10-19 | recount; the file's header | held |
| 99 | live build of 2026-12-27 | the manifest: built 2026-12-27T06:10:50Z | held |
| 99 | 23.1, 23.0, 27.6 %; 3,219,925 and 1,312,918 | wet v0.17.3, the same file, lines 248, 267, 271 | held |
| 99 | Nechako outlets placed | the same file, line 273 | held |
| 99 | `area_source`, 53,833 segments | wet's NEWS for 0.16.0 | held |
| 99 | five most similar gauges, not a climate and snow model | wet's NEWS for 0.4.15 | held |
| 99 | balance +8 % April, +6 % May; routed -12 % and +17 % | wet's `gauge_monthly_compare_20260717.txt`, 283 shared gauges: +8.1, +6.1, -12.4, +17.3 | held; over all 315 gauges April is +7.3 |
| 99 | "all of that part has moved" | the same table | held for each figure named; the file's "within 5 % in the other months" for the balance still holds (largest 4.2) |
| 99 | which bundles read wet's flow | link v0.126.0: `discharge_source: wet` in `default_mad`, `default_minimal_mad`, `default_tuned`; none in `default` | held |
| 99 | the citing files stay right | `CLAUDE.md:755`, `data-raw/segment_flow_resolution_check.R:21`, `research/discharge_resolution.md:70`, `research/ip_models.md:81`; also read: `chinook_stream_size.md:140`, `chinook_window_flow.md:251`, `flow_requirements.md:155`, `habitat_thresholds_tuned.md:175` | held; segments with neither source are unchanged (both picks sum to 4,532,843 before and after) |
| 100 | three headings named elsewhere | `research/baseline_anchoring.md:131`, `:151`; `research/bull_trout_redds.md:29`; `research/tuning/blocks/bull_trout_rearing.yml:33`. A search for the file's other headings found none named | held |
| 100 | the quoted sentence | `research/access_gradients.md:107` | held |
| 100 | three files lean on it | `inst/method/baselines.csv:12`; `research/bt_spawning.md:54`; `research/ip_models.md:122` | held |
| 100 | the gate does not read its text | `QUOTED_DEFAULT`, `scripts/0280-literature-verify.R:106` | held |
| singles | #557 and #558 keep their tracks | both umbrellas' member tables | held |
| closed | #549, #131, #541, #547 | PRs #552, #559, #561, #562, all merged | held |

## 2. What each move reads, edits, waits on or rebuilds

| statement | the line that decides it | verdict |
|---|---|---|
| the fix must come before the evidence build | `scripts/0310-evidence-build.R:351` writes the `barrier_dnstr_<sp>` columns the tuning filters on | held |
| #491: the article's build stops until its bullet goes | the `wct-guard` chunk on PR #563's branch | held |
| #491: the access-check paragraph leaves by itself | `data-raw/vignette_method.R` there: `wct_gate` stays NULL unless run, evidence and gate md5s match | held |
| #491: a pick off the class edges stops the script | the `wct_edges` loop there: 3, 5.49, 8.49, 15, 20, 25 % | held |
| move 49 shares only a test with PR #563 | `proverlap`: `tests/testthat/test-vignette-data.R` | held |
| move 65 shares the bundle, its test and two articles with it | `proverlap`: the same four files | held |

## 3. Touches

| batch | result |
|---|---|
| 46 | the three added paths are right. The work #491 lists can also edit `data-raw/vignette_method.R` (only if the new pick is off a class edge) and `data-raw/access_gate_build.R` and `access_gate_tune.R` (only to bring the paragraph back). Each is conditional and no open move's Touches names them, so no order is wrong today: a note, not a finding |
| 99 | complete |
| 100 | complete, as long as the named headings and the quoted sentence stay, which the batch says |

## 4. The five issue bodies

| issue | against the backlog file | lost since the last edit before the pass |
|---|---|---|
| #491 | the batch section agrees (`umbrellacheck` prints nothing) | nothing of substance; a pointer to link's reload issue left the sentence and is still in #348. The text another edit added at 06:18:28Z is intact |
| #553 | agrees. `umbrellacheck` prints `UMBRELLA-DIFF move 81 waits`: the row keeps its wait on ticked move 79, and the body says that wait is met | nothing |
| #554 | agrees | nothing |
| #558 | agrees, both orders | nothing; the 06:18:30Z addition is intact |
| #132 | agrees | nothing but blank lines |

## 5. `task_plan.md` and `findings.md`

No statement found false once "What moved between the park and the go" is applied. The frozen set has 57 numbers, and the placed count sums to 57
(15 + 13 + 26 + 2 + 1). The line references into `R/link_lifts.R`, `R/link_barrier_dnstr.R` and `research/` resolve.

## 6. `backlog_edits.py`

| check | result |
|---|---|
| over a copy of `origin/main`'s file | 12 edits, exit 0; `cmp` with the branch's file: identical |
| a second run | refuses, exit 1, md5 unchanged |

## 7. The file parses

| verb | result |
|---|---|
| `list` | 80 and 81 open, 65 waiting, no warning |
| `lanes` | 80 and 81 free against every other open move; one unordered pair, 44 and 65, on paths this pass did not add |
| `next` | `/planning-init #554` |
| `unplaced` | #564 (accepted) and #560 (this pass's own) |
| `tick` on a copy, each open move | six clean ticks |

Private text: the added lines under `planning/active/` were searched for host names, home paths, ports, logins and credential references, and
`data-raw/public_sweep.py` was run in `tree` and `commits` modes. No hit.
