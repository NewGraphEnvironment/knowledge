# Code check, round 4 (enumeration): backlog sweep 2026-12-30 (#560)

Read at branch head 0da0579e. `origin/main` was fetched during the round (15d89432) and holds nothing the branch lacks.

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all 14 H3 sections under `## Mechanisms` (table rows skipped), and "Documentation Staleness"; the other 24 sections
  not read.
- `code-check-r.md`, `code-check-shell.md`, `code-check-spatial.md`: no section read. The diff holds one Python script and prose, and no index line of
  these three names a tool or shape it uses.
- The index: Python and R with first sentences; from the last R headings on, every heading without its sentence.

index, diff and changed files read from file

## Findings

- **[severity: fragile]** #491's body, "The article's westslope cutthroat section", last bullet (row 122; planning/backlog.md:1281-1282 sends the session
  to it) — "`data-raw/vignette_method.R` stops too, until its two calls to `.tune_population()` take the gate" is false. The script filters the population
  a third time, without that function, and that one stops it first. The per-species funnel (lines 247 to 271) drops visits on `barrier_dnstr_<sp>` itself
  (lines 261 to 263) and stops at line 267 when the count is not the run's `visits_in`. In a gated run `visits_in` is the gated count (`R/tune_run.R:195`;
  bull trout rearing 17,205 against 11,805 in #558's table), so it stops there with both calls already given the gate. The calls are at lines 543 and
  578. That funnel is also what the methodology article prints under "no barrier" (`vignettes/tuning-method.Rmd:492`), so a session that got past the stop
  by loosening the count check would publish today's counts as the gated run's. Fix: name the funnel's own filter beside the two calls, for example "until
  its per-species funnel, which filters on `barrier_dnstr_<sp>` itself, and its two calls to `.tune_population()` take the gate". Read from the code, not
  run. **This hits a round 3 fix** (the bullet was added on that round's finding, which named the two calls only).
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

## The rule on what lands where, against each box of #558's plan

| box | the gate rides | the gate follows |
|---|---|---|
| `0310` writes the gate; its receipt declares the table | #558: code, tried on no build until #491's | #558, on the promoted build |
| a visit at a barrier's foot | #558: code, or the reason not to | #558 |
| `0320` passes the gate; settings, record, receipt | #558: code, the gate off by default | #558 |
| whether `access_<sp>` can replace `in_range` | #558: the published evidence holds both columns | #558 |
| `settings.csv` rows, with `research/bayesian_alignment.md`'s | #491: they describe the published run, and "every published ... register ... as it was" says so again. The two files move together (`data-raw/bayesian_alignment_check.R` holds one to the other) | #558 |
| the methodology article's section, and the `CLAUDE.md` note | #491: they describe the published run | #558 |
| before and after for every key | #491: needs the new build | #558 |
| bull trout's Dolly Varden lifts, "Confirm on the new build" | #491: needs the new build | #558 |
| the retune and the promotion | #491 | #558 |

No box is stranded and none is done twice, under either answer. Batch 46, #491's copy, #558 and #132 agree.

## The 144 rows

Verdicts: held, false, short. "Same text" means the row repeats an earlier one word for word.

| rows | verdict | what settles it |
|---|---|---|
| 1 | held | the frozen set has 57 numbers; `free` still offers moves; no closure is listed |
| 2 | held | comments: #553, #554 and #558 none, #557 one, the claim |
| 3 | held | both commits are on `origin/main`; moves 78 and 79 are ticked before dd0c98a6; wet's newest tag is v0.17.3 |
| 4 | held | recounted outside tables and fences: 3,832, of which 1,249 and 1,436 |
| 5 | held | the file's "How good it is" and "Flow in a life-stage window"; wet v0.17.3 `research/water_balance_method.md` line 248; the live manifest lists `segment_daily` |
| 6 | held | the member tables of #301 and #132 |
| 7 | held | merge times: PR #561 05:04Z, PR #562 05:56Z, PR #563 06:27Z |
| 8, 9 | held | link#502 and link#687, both open; both searches run again return them |
| 10 | held | wet#387 with its move wet#394; wet#398 and wet#399 with theirs, wet#406 and wet#407; the search returns them |
| 11, 12 | held | each named issue is open and is about the file named; the check itself was not rerun |
| 13, 14 | held | #560 is open; the Moves rows |
| 15, 16 | held | `list` reads both rows as open; `free` offers both |
| 17, 18 | held | PRs #548 and #562; the title of the second says no starting value moves |
| 19, 20, 21 | held | PRs #552, #556 and #563, all merged; #301's body on the Elk River, 2026-12-29 |
| 22, 23 | held | PR #559; `research/access_gate.md` lines 162 to 168; `R/tune_run.R:329` (`gate = NULL`) |
| 24 | held | prediction: `R/link_lifts.R` selects `lift_rule`, absent from link's `R/` at v0.92.0 and there at v0.93.0; the coming builds are at link's current release |
| 25, 26 | held | #63's decision in batch 46; #558, "To decide" 1 |
| 27, 28, 29, 30 | held | as rows 53 to 61 and 74 |
| 31, 32 | held | #348, "The flow reload": kept whole, renamed aside, deleted only on the owner's word |
| 33 | held | PR #559 merged 2026-12-30T00:09:53Z |
| 34 | held | `R/link_barrier_dnstr.R:44-45` joins on the code alone, and a missing code matches nothing; #491's last section |
| 35 | held | #491's last section, and #131's archive ("up to 5 empty visits a key"); the counts were not run again |
| 36 | held | instruction: `R/link_lifts.R:80-85` has both arms; `scripts/0310-evidence-build.R:351` writes the columns the tuning filters on; no test names the function |
| 37, 38 | held | #558's title and "To decide" 1, (a) recommended |
| 39 | held | instruction: #558 and #491's gate both ask it, before the build |
| 40 | held | instruction: the tool's header says a number after `#` in `waits on` is ignored; row 65's state cell names #162 the same way |
| 41, 42 | held | instruction: the table above, box by box |
| 43, 44 | held | the same in #558; #132 keeps the member |
| 45 | held | `research/access_gate.md:179`, "which today's filter misses (#491)"; no other line makes the claim |
| 46 | held | PR #563's diff; `wct_slope` in `data-raw/vignette_method.R` |
| 47 | held | prediction: `wct-guard` pins `honest_dev_rec`, which a retune moves. The build stops earlier too, at the setup chunk, whose `link_v` pin is "0.78.1" and whose `lost` pin holds the keys that did not beat `default`. Both stops are loud and in the same file, so no wrong action follows |
| 48, 49 | held | instruction: as rows 111 to 122 |
| 50 | held | `lanes` reads it with no `UNKNOWN`; the paths exist but the new test |
| 51, 52 | held | #554 was filed 2026-12-28; 2,327 words recounted; the file's header |
| 53, 54 | held | the file's first section; the live manifest: built 2026-12-27T06:10:50Z |
| 55 | held | instruction: no test or script reads the file's text |
| 56, 57 | held | wet v0.17.3, the same file: 23.1, 27.6 and 23.0 % at the 290 gauges |
| 58 | held | the same file: 3,219,925 and 1,312,918; ours: 3,154,131 and 1,378,712 |
| 59 | held | the same file: the shortfall "was placement (theirs, fixed)" |
| 60 | held | the same file's table and its 53,833 segments |
| 61 | held | `segment_daily` in the manifest, 445 parts over both sources in wet's `research/discharge_publish.md`; a 30-year day mean holds no single year |
| 62 | held | the balance's "within ±5 % in the other months" still holds, so "most" is right |
| 63 | held | wet's NEWS for 0.4.15: the five gauges most like the watershed; the file still has "modelled from monthly climate" and both sentences |
| 64 | held | wet's `data/checks/gauge_monthly_compare_20260717.txt`, 283 shared gauges: +8.1, +6.1, -12.4, +17.3 |
| 65, 66 | held | link v0.126.0: `discharge_source: wet` in those three `config.yaml` files, none in `default`; the file's last section, "still what link and fresh read" |
| 67 | held | `research/README.md:27`, "not yet read by link" |
| 68 | held | instruction: #348 reloads the table before the runs |
| 69, 70 | held | instruction: `CLAUDE.md`, `data-raw/segment_flow_resolution_check.R:21`, `research/discharge_resolution.md:70`, `research/ip_models.md:81` |
| 71 | held | wet#387 is open, its move waiting |
| 72 | held | instruction: complete for what the batch asks |
| 73, 74 | held | #553 was filed 2026-12-28; PR #562 merged; the recount |
| 75 | held | the recount: 2,685 of 3,832 |
| 76 | held | instruction; nothing contradicts it |
| 77 | held | `research/baseline_anchoring.md:131` and `:151`; `research/bull_trout_redds.md:29`; `research/tuning/blocks/bull_trout_rearing.yml:33`. No other heading of the file is named by text |
| 78 | held | `research/access_gradients.md:107`, quoting line 54 |
| 79, 80 | held | `inst/method/baselines.csv:12`; `research/bt_spawning.md:54`; `research/ip_models.md:121-122`; no test names the file |
| 81 | held | instruction: `QUOTED_DEFAULT` in `scripts/0280-literature-verify.R` does not list it |
| 82, 83 | held | the batch's work; #132's member table |
| 84, 85, 86, 87, 88, 89, 90 | held | each issue is closed, by the pull request named, on the dates the API gives; #558 is open |
| 91, 92, 93, 94, 95, 96, 97, 98, 99, 100 | held | same text as rows 31 to 40; `umbrellacheck 65` prints nothing |
| 101, 102, 103, 104, 105, 106, 107, 108, 109, 110 | held | same text as rows 41 to 50, the note on row 47 included |
| 111 | held | instruction: the rule that covers what the list leaves out |
| 112 | held | `wct-guard` is a `stopifnot()`, and at least the two sentences of row 121 have no guard |
| 113 | held | a heading: "known now" claims no completeness |
| 114 | held | instruction: the bullet's second sentence, and `abs(... - 1451.9798) < 5e-4` in the guard |
| 115 | short | the string and the count also change if `curve_gate`, `fdis_inside` or `bcfishobs_lift` moves on the new run. The string is pinned whole, so the build stops, and row 111 has the section read again: no wrong action follows, so not a finding |
| 116 | held | `data-raw/vignette_method.R:620-635` leaves `gate` NULL on another run, evidence or gate table; `gate_words` is then empty; the bundle's test expects NULL |
| 117, 118 | held | `data-raw/access_gate_build.R` pins the published build's record table by md5 and calls `.lnk_pipeline_prep_obs_province(conn, loaded, ...)`; the signature is `(conn, loaded, schema, ...)` at v0.83.0 and `(conn, schema, observations, map, ...)` from v0.84.0 to v0.126.0 |
| 119 | held | #558 is the open issue for the gate on every species |
| 120 | held | `wct_edges` and the loop under it, over `default`'s limit, the pick's and link's. The row's end in the body, "edit `wct_edges` there", is right too |
| 121 | held | `vignettes/tuning-outcomes.Rmd:336` and `:351`; no other sentence of the section says it outside the paragraph of row 116; no condition of the guard reads it |
| 122 | false | the finding: the funnel at lines 247 to 271 stops first, and takes neither call |
| 123, 124 | held | Moves row 81, batch 100; `free` prints the command |
| 125, 126, 127 | held | as rows 56, 63 and 64 |
| 128, 129, 130 | held | as rows 61 and 57 |
| 131 | held | as rows 58 and 59 |
| 132, 133 | held | as rows 65 and 67 |
| 134, 135 | held | Moves row 80, batch 99; `free` prints the command |
| 136, 137 | held | as rows 26 and 39 |
| 138, 139 | held | instruction: the table above |
| 140 | held | as row 43 |
| 141, 142 | held | link's `R/` has the table from v0.84.0 and `lift_rule` from v0.93.0; `inst/receipt/evidence.yaml` is what a new table is declared in |
| 143 | held | #131 closed 2026-12-30T00:09:54Z by PR #559 |
| 144 | held | as row 39 |

Rows covered: 144 (142 held, 1 false, 1 short).

## The other checks

| check | result |
|---|---|
| `backlog_edits.py` on a copy of `origin/main`'s file | 12 edits, exit 0, `cmp` identical to the branch's file |
| a second run | refuses, exit 1, file unchanged |
| `list` | open 49, 80, 81; waiting 11, 44, 65; no warning |
| `lanes` | 80 and 81 free against every open move, sharing the research index only with each other; no `UNKNOWN`; one `UNORDERED` pair, 44 and 65, on paths this pass did not add |
| `free`, `next` | #554 and #553; #554 |
| `unplaced` | #560 over the frozen set; #564 (accepted) and #560 over the open list |
| `tick`, each of the six open and waiting moves, on a copy | six clean ticks; after all six, `next` says every move is ticked |
| `umbrellacheck` 65, 80, 81 | nothing but `move 81 waits`, the accepted wait on ticked move 79 |
| other copies of a changed fact in `planning/backlog.md` | the lines naming #131, #541, #547, #549, #557 and #558 were read: what is not this pass's own sits in a dated paragraph, a ticked row or batch, or an earlier pass's section |
| private text in every added line and the five bodies | searched for home and temporary paths, host names, local addresses and ports, database service names, credentials and tokens, password-manager references, terminal session names, and private repositories, and `data-raw/public_sweep.py` run in `tree` and `commits` modes. No hit bar earlier rounds' lists of the kinds they searched, and conventions' own bare names |

Outside the diff, for whoever does the promotion: `vignettes/tuning-method.Rmd:450-453` says the published tables predate knowledge 0.18.0. #348 and #349 list
the matching sentences of the Bayesian-practice article and of `research/bayesian_alignment.md`, not this one. No line of the pass claims otherwise.
