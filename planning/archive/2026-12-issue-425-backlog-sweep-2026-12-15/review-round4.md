# Code-check round 4 of #425: the enumeration

## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of the H3s under `## Mechanisms`, table rows skipped: "A guard that fails toward pass", "A
  fixture that cannot reach the failure mode", "A proxy is not the property", "Verification that reads its own
  output", "A guard's scope, escape hatches, and remedies", "A fix lands in one of two callers that share a harness",
  "Restore the bug and prove the guard fires" (in part). The remaining seven Mechanisms headings and the stand-alone
  rules were not read: the diff is Markdown and issue bodies, with no code, shell, R or spatial tool in it.
- code-check-r.md, code-check-shell.md, code-check-spatial.md: no heading read (0 of each file's headings name a tool,
  shape or pattern this diff uses; the diff adds no R, shell or spatial code).

index, diff and changed files read from file

## Round 3's fixes (994f9088)

All three hold against their artifacts:

- The Verified block's research-file clause: `research_check.sh` from the repo root at HEAD flags exactly seven files,
  the seven named, with the reasons named (bull_trout_tuned words, grayling_rearing_tuned words, flow_requirements age,
  field_gradient words, fdis_export words, chinook_stream_size age, thermal_requirements age). The 2026-12-14 block
  names the same four as carried by #413, #412 and #329, so "four carried as before" holds.
- "edited `scripts/README.md`'s notes on them": PR #424's diff adds a three-line note to `scripts/README.md` on the
  OCRed scans of `peace`, `habitat_modelling`, `coho` and `bull_trout_grayling`; the build line is unchanged.
- "removing the home-directory prefix and rewriting the notice's per-user temporary path": move 39's archive
  `findings.md:166` (prefix removed) and `review-round2.md:15` (40 lines in 12 logs rewritten to the generic form).

## Findings

- **[severity: fragile]** GitHub issue #432 body, second paragraph — "It rests on `scripts/0294-ch-mad-build.R`,
  `scripts/0295-ch-mad-use.R` and `data/ch_mad_use.csv`, which are frozen on the published v2 visit tables". The
  script headers say otherwise for 0294: `scripts/0294-ch-mad-build.R:3-7` reads "written from the one evidence build
  (scripts/0310, issue #57)" and "0295 is frozen on the published v2 table (0299 PULL=TRUE VERSION=v2)", so 0295 (and
  the `data/ch_mad_use.csv` it wrote, last changed 2026-10-17) is frozen and 0294 is not: it reads the current
  `data/fdis/derived` build. The sentence follows CLAUDE.md's summary ("0291–0298 are frozen on the published v2
  tables"), which itself also says 0294 writes from 0310's build, rather than the scripts it names. It matters to
  the issue's instruction ("Re-read it against those scripts and tables ... say which statements are of the frozen v2
  build"): the file's figures came from 0294 as it stood on 2026-10-15/17, before #57 rewrote it (it then walked the
  network itself, per its header lines 4-5), so a reader re-verifying against today's 0294 as a frozen script would
  take the rewritten method for the one that produced the figures. Same mechanism as rounds 2 and 3: a fact about
  another artifact taken from an intermediate account. Fix: say 0295 and `data/ch_mad_use.csv` are frozen on the v2
  table, and that 0294 was rewritten in #57 to select from 0310's build, so the file's 0294 figures are of its
  pre-#57 form.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

No other sentence in the enumeration is false.

## Enumeration

Every `+` line of `git diff origin/main...HEAD -- planning/backlog.md` and every sentence of #430 to #433, each
re-derived from the artifact named in the Source column (not the PWF files). 

### planning/backlog.md (Verified block, rows, batch 54, batch 69, closed list): 46 items

| # | sentence or cell | source | verdict |
|---|---|---|---|
| 1 | Verified 2026-12-15 against 80 open issues | findings.md frozen set counted: 80 lines; open now 82 = 80 − 6 closed + #426–#433 | holds |
| 2 | a read of the two open issues the file did not place (#419, #420) and their comments (none) | `gh issue view` 419, 420: 0 comments each; `unplaced` at HEAD prints nothing | holds |
| 3 | each premise checked against `origin/main` 87f38030 | `git show 87f38030`: "Tick move #394", 2026-12-15T02:39Z, after PR #421's merge | holds |
| 4 | move 39's pull request (#424, open at the read, merged at the go) | PR #424 merged 2026-12-15T13:42Z; the go merge c9b7187b at 14:09Z; the plan commits (02:47–02:50Z) predate it | holds |
| 5 | 0150, 0156, store_key_map.R write no log of their own | grep for sink/writeLines/log paths in the three: none | holds |
| 6 | so each run's output is teed whole | follows from 5; #419 body "The scripts tee raw output" | holds |
| 7 | move 35's logs were sanitized by hand (its archived progress says so) | archive 2026-12-issue-382…/progress.md:49 | holds |
| 8 | move 39's update of four stores (`20261215_0150_395_check_*.log`) | four update, four check logs exist | holds |
| 9 | 111 of 209 bull_trout_grayling rows `changed` | check log lines 9–12 | holds |
| 10 | 147 of 514 habitat_modelling | check log | holds |
| 11 | 13 of 55 coho | check log | holds |
| 12 | 4 of 115 peace (the four items it patched) | check log lines 20–23; move 39 README:24 "exactly the four patched report items" | holds |
| 13 | cred's open work on store origins and on an update's item record (none) | cred's open issues: only #78 (vignette screenshots); searches for origin/path/version/item record empty | holds |
| 14 | research-file check run again at the go flagged seven files | `research_check.sh` at HEAD | holds |
| 15 | four carried as before: bull_trout_tuned, grayling_rearing_tuned by #413 (move 46) | #413 body's table names both; Moves row 46 is #413; 2026-12-14 block | holds |
| 16 | flow_requirements by #412 (move 47) | #412 title; Moves row 47 | holds |
| 17 | field_gradient by #329 | #329 title | holds |
| 18 | fdis_export over the length limit since move 38's additions (#431) | 2994 words before PR #421, 3167 at its first commit c60cb6ad, 3316 now | holds |
| 19 | chinook_stream_size and thermal_requirements for age (#432, #433) | check: both `FLAG age`, verified 2026-10-15 | holds |
| 20 | the pass's own issue, #425 | `gh issue view 425` | holds |
| 21 | move 50; move 36 waits on it; no closures | Moves rows 36 and 50; `lanes` CLASH 36 50 | holds |
| 22 | during the read, move 38 merged (PR #421), closing its five members and its umbrella | PR #421 closes 381, 384, 386, 387, 391 and 394 | holds |
| 23 | at the go, #318, #385, #395, #397, #417 closed, done in PR #424 (move 39) | PR #424 closingIssuesReferences | holds |
| 24 | and #407 in PR #423 (move 45) | PR #423 closes [407], merged 02:48Z, after the report was drafted (492643e9's message) | holds |
| 25 | #426 to #429, filed since the report, left for the next pass | created 13:54Z, issues not PRs | holds |
| 26 | Moves row 36: waits on 35, 40, 42, 45, 50 | `list`; batch 54 sentence | holds |
| 27 | Moves row 50: #430, batch 69, 2 issues, open, lane W | `list`; batch 69 | holds |
| 28 | Moves row 50: waits on 39 | batch 69 "after move 39" | holds |
| 29 | Moves row 50: sonnet | a choice, no fact | holds |
| 30 | Order 69: tracking #430, members #419, #420, count 2 | issue titles | holds |
| 31 | Order 69 gate cell | matches batch 69's gate and #430's | holds |
| 32 | Order 69 why: one store sitting, rebuilds the first logs through the fix | batch 69 | holds |
| 33 | after move 39, which pushed the same stores | four `20261215_0150_395_push_*.log` | holds |
| 34 | before move 36, which edits the same scripts | batch 54 Touches lists 0150, 0156, store_key_map.R | holds |
| 35 | batch 54: Move 50 makes the three write their logs sanitized first, so it waits on move 50 | Moves row 36 | holds |
| 36 | batch 69 heading and "Carried by move 50, #430" | `tick` on a /tmp copy ticks row and checkbox | holds |
| 37 | #419 and #420, both filed 2026-12-14 from move 35's (#382) runs | createdAt 2026-12-14T03:31Z; bodies name #382 | holds |
| 38 | #419: a log carries the home path (cred and ragnar print origin absolute) and duckdb's tempdir notice, because the three write no log and output is teed | #419 body; item 5 | holds |
| 39 | Move 35 took both out by hand, and its first pushes carried them to the public branch | move 35 progress:49; #419 "#382's first pushes carried them" | holds |
| 40 | move 39 sanitized by hand too, prefix removed, temp path rewritten; twelve committed store logs each still carry the notice | 12 `.log` files, each with the notice (2 to 14 lines); 0 home paths | holds |
| 41 | #420: update keeps a kept document's item version, so check reads edited items `changed`; the four counts | #420 body; CLAUDE.md on cred 0.13.0; check logs | holds |
| 42 | rebuilds (`ACTION=build`, `OVERWRITE=TRUE`, counts compared, check and push) | 0150 header line 7; `OVERWRITE` read at 0150:225 | holds |
| 43 | the repo writes paths relative in ledgers (`.knw_path_rel()`) | R/run_ledger.R:63; CLAUDE.md:692 | holds |
| 44 | after move 39, which pushed the same four stores and edited scripts/README.md's notes on them; before move 36, which edits the three scripts and rebuilds fraser | PR #424 diff; batch 54 | holds |
| 45 | the lines of CLAUDE.md and scripts/README.md on how a store's log is written change | CLAUDE.md:339 and scripts/README.md:386 (what a push log holds); no line yet says how a log is sanitized, so the move adds as much as it changes | holds, loosely |
| 46 | Touches; closed list (three lines: #318, #385, #397, #417 in PR #424; #395 its umbrella; #407 umbrella and one member in PR #423) | files exist; batch 58 members; batch 64 is #407 alone | holds |

### #430: 11 items

| # | sentence | source | verdict |
|---|---|---|---|
| 1 | If we do it: logs committed as written, checks read `ok` until a real change | #419, #420 | holds |
| 2 | If we never do: every sitting sanitizes by hand (move 35 did; move 39's logs still carry the notice) | items 7, 40 above (move 39 also did, which the parenthesis omits; not false) | holds |
| 3 | the checks of four stores keep reading edited items `changed` | four check logs | holds |
| 4 | Move 50 of planning/backlog.md; start with /planning-init | Moves row 50 | holds |
| 5 | the split rule (more than one PR's work) | the backlog file's how-to | holds |
| 6 | Batch 69 heading | backlog | holds |
| 7 | Why here: one store sitting, rebuilds are the first logs through the fix | batch 69 | holds |
| 8 | after move 39 (pushed the same four stores), before move 36 (same three scripts, rebuilds fraser) | items 33, 34 | holds |
| 9 | Touches, and the CLAUDE.md/scripts/README.md lines change | as item 45 | holds, loosely |
| 10 | gate: #419's route, #420's route, which stores; the four counts after move 39 | batch 69; check logs | holds |
| 11 | table: #419 and #420 titles | `gh issue view` | holds |

### #431: 7 items

| # | sentence | source | verdict |
|---|---|---|---|
| 1 | If we do / never do | research_check.sh | holds |
| 2 | 3,316 prose words, over the 3,000 limit, flagged for length, 2026-12-15 | check at HEAD; WORDS_MAX=3000 | holds |
| 3 | folded under the limit by #266 (PR #364) | PR #364 closes 266; 2977 words at its merge | holds |
| 4 | move 38 (#394, PR #421) added the catch, effort, label findings and the fresh-load classes (#384), which took it over | 2994 before PR #421; c60cb6ad and cbd54992 are PR #421 commits; 3167 then 3316 | holds |
| 5 | consolidate: revise in place, keep dates and issues on the header | instruction | holds |
| 6 | CLAUDE.md, scripts/0230-fdis-load.R and other files cite "Placement", "The site span" | CLAUDE.md:447, 0230:53 (Placement); discharge_resolution.md:54 (The site span); both headings exist | holds |
| 7 | README row; the next sweep places it | instruction | holds |

### #432: 7 items

| # | sentence | source | verdict |
|---|---|---|---|
| 1 | If we never do: Verified date of 2026-10-15, flagged at every pass | file header; check | holds |
| 2 | 1,877 prose words, under the limit | check | holds |
| 3 | last verified 2026-10-15, figures rerun 2026-10-17, flagged for age 2026-12-15 | header line 3; check | holds |
| 4 | rests on 0294, 0295, data/ch_mad_use.csv, which are frozen on the published v2 visit tables | 0294:3-7 | **false for 0294** (finding) |
| 5 | header points to the rule tuned in #54, replaced by later retunings and the minimal network's promotion (2026-11-13) | header line 4; CLAUDE.md | holds |
| 6 | re-read against those scripts, data/thresholds.csv, research/tuning/chinook_rearing.md, #42, #226 | files exist; header line 3 names #42, #226 | holds |
| 7 | README row; next sweep places it | instruction | holds |

### #433: 6 items

| # | sentence | source | verdict |
|---|---|---|---|
| 1 | If we never do: Verified 2026-10-15, flagged | header; check | holds |
| 2 | 2,333 prose words, under the limit, verified 2026-10-15, flagged for age 2026-12-15 | check | holds |
| 3 | header names rows with variable temperature, air_temperature, degree_days or fish_length, ranges of #38, #40, #47, #48 | header lines 3–6 | holds |
| 4 | the 0280 log of 2026-10-15 | header: `20261015_literature_verify.csv` | holds |
| 5 | the Fisheries/temperature collection with its members and additions files | header lines 6–8 | holds |
| 6 | re-read against table, collection, store, latest 0280 log; README row; next sweep places it | instruction | holds |

Totals: 77 items; 75 hold, 1 holds loosely (counted twice, backlog 45 and #430 9, the same sentence), 1 false (#432
item 4).

Also run: `backlog_moves.sh next` (`/planning-init #309`), `free` (move 50 free in lane W), `unplaced` (none),
`lanes` (the one new pair is `CLASH 36 50` on the three scripts), and `tick '#430' <url>` on a /tmp copy (ticks row 50
and batch 69's checkbox).
