# Findings — Backlog move 29: research files folded, the second PR (#343)

## Issue context

Backlog move 29, batch 42: fold #263, #266 and #267 under the research-file check's limits, one PR. Body and gate as on
the issue; its comments hold only the in-flight claim.

## Measured at the plan (2026-12-05, `origin/main` 54e184d2)

`research_check.sh` on the four files this PR touches:

| file | prose words | issue-headed sections | verified | verdict |
|---|---|---|---|---|
| `research/bayesian_alignment.md` | 4,836 | 0 | 2026-11-12 | FLAG words |
| `research/fdis_export.md` | 5,287 | 6 | 2026-09-26 | FLAG words, sections, age |
| `research/habitat_thresholds_tuned.md` | 7,275 | 8 | 2026-11-13 | FLAG words, sections |
| `research/minimal_network_tuning.md` | 2,997 | 0 | 2026-11-28 | OK (3 words under the limit; an edit there must not add words) |

`Rscript data-raw/bayesian_alignment_check.R` on `main`: `FAILED: 15 problems`, all `file:line` anchors in `R/tune_run.R`
and `R/tune_score.R` (each cited line sits six to eight lines below where the file now has it).

Headings that citers pin (grep of `CLAUDE.md`, `scripts/`, `R/`, `tests/`, `research/`): see `task_plan.md`.

## Phase 1: `research/fdis_export.md` (2026-12-05)

Members re-checked (`members_check.sh origin 343 <branch> --batch 42`, soul's checkout): `FREE` #263, #266, #267.

Claims read against the code before the fold, each with its verdict:

| claim | verdict |
|---|---|
| 115 species codes in `data/fdis_species_codes.csv` | holds (115 rows) |
| 126 age codes in `data/fdis_age_codes.csv` | holds (126 rows) |
| snap search 500 m, `snap_limit` 200, `snap_limit_code` 500 | holds (`scripts/0230-fdis-load.R:87-91`) |
| 6010 excluded, 1425 a candidate | holds (`0230:92-94`) |
| width/gradient sentinels (≥ 500, > 100), temperature −1 to 35 °C | holds (`0230:107,218-231`) |
| `knw_rule_in()` keeps a gradient only from 0 up; curve and grade clamp to 0 | holds (`R/rule_in.R:71`, `R/tune_curve.R:81`, `R/grade.R:59`) |
| "fresh#266 (open)" | **stale**: closed 2026-10-28 as completed; reworded to a statement true either way |
| v2 newest published, v3 built not uploaded | holds (`aws s3 ls s3://fresh-bc/knowledge/fdis/` lists v1, v2) |

Every other number was carried from its logged measurement unchanged; the fold computed three: the juvenile char row
(35 + 584 + 509 + 329 = 1,457), "4 % above it" (2 % above the span plus 2 % above a point with no fished length) and the
codes naming two or more 20k keys (10,889 − 4,045). Dropped as superseded or held elsewhere: #35's downstream rerun
effects (in `habitat_weights.md`, `bt_spawning.md`, `chinook_stream_size.md`), the 1,645/2,038 old-snap miss count, the
per-class detail of the size-class counts, and the order the work was done in.

Result: 5,287 → 2,975 prose words, 6 → 0 issue-headed sections, verified 2026-12-05: `research_check.sh` OK. The two
pinned headings are plain "Placement" and "The site span"; every cited path and `#N` resolves.

## Phase 2: `research/habitat_thresholds_tuned.md` (2026-12-05)

Members re-checked: `FREE` #263, #266, #267 (the Phase 1 call, same session).

- The published picks match each `data/tune/<key>_summary.csv` (`rule_recommended`, `rule_recommended_196`, run
  `20261102_203300-60ab009d`); `test-tune_repick.R` passes (7 expectations, 0 failed, 0 skipped).
- New in the file: the published run's checks table, read from `data/compare/checks.csv` (the file had carried only
  #145's and #92's checks). Every other number is carried from the earlier text.
- Folded: #145's and #92's per-run tables (picks, 1.96, grades, km) into one "How the picks moved across runs" table
  holding each run's pick and km change; #92's "what each rule changes" into one paragraph; the floodplain table kept
  (`data-raw/vignette_chinook.R:24` says the floodplain is in this file) with its km comparison as a column.
- Dropped as superseded: #92's grade spread table, #73-vs-#92 pick changes, #92's Atlas-gradient region table, the
  "BT spawning should not be applied" caveat (set on #92's run, where its nested selection trailed no rule; on the
  published run it beats no rule, 420.1 against 424.6) and the per-group RB and GR access lists (RB is retired).
- One claim corrected while folding: "as on #145's and #92's" for GR, ST and WCT's nested selection; #92's WCT beat both
  references, so the sentence names #145's run only.
- Kept headings for citers: "Method", "Which gradient is scored", "At 1.96 SE" (`chinook_rearing_tuned.md:376`),
  "Limits" (`bull_trout_tuned.md:209`, `chinook_rearing_tuned.md:168`); the cross-species table opens the results, so
  `minimal_network_tuning.md:11`'s "first results section" still holds and that file is not edited.

Result: 7,275 → 2,449 prose words, 8 → 0 issue-headed sections: `research_check.sh` OK.

## Phase 3: `research/bayesian_alignment.md` (2026-12-05)

- PRs #325 and #341 (the merges behind the drift) added `knw_tune_score()`'s per-group deviance and `0320
  START=register`; the anchored code text is unchanged, only its lines moved (the check found each anchor once).
- The 15 `file:line` anchors in "Choices with no settings key" brought current (6 to 8 lines down each); the three pinned
  tables are otherwise byte-identical. Prose line numbers into `R/tune_*.R` (unchecked, and drifting with every edit)
  were replaced by function names; `R/tune_repick.R`, `R/tune_curve.R` and `R/grade.R` were re-read for the claims kept.
- Quotes 23 → 17 (`n_quotes`): dropped the six that decide no row (Rethinking pp. 210, 214, 413, 428 inline, 429; BDA3
  p. 311); their pages stay cited where a row cites them.
- The meaning audit's three rounds collapsed to one paragraph naming the pages re-read; the rounds are in the #185
  planning archive.
- `Rscript data-raw/bayesian_alignment_check.R`: PASS (17 quotes, 11 steps, 70 settings, 19 choices); with
  `MD=vignettes/tuning-bayesian-practice.Rmd`: PASS (5 quotes). Both logs committed; the earlier failing run's log was
  deleted first, so the day has one of each.

Result: 4,836 → 2,886 prose words, 0 issue-headed sections: `research_check.sh` OK.

## Phase 4: README, citers and the sweep (2026-12-05)

- `research/README.md`: the three rows rewritten to what each folded file now covers.
- Citation sweep (`CLAUDE.md`, `scripts/`, `R/`, `tests/`, `vignettes/`, `research/`, `data-raw/`, `inst/`,
  `_pkgdown.yml`, `NEWS.md`, `data/*.md`): every heading a citer quotes resolves ("Placement", "The site span", "At
  1.96 SE"; "Limits" and "Method" unquoted), the facts `scripts/0230`'s and `0240`'s design notes send readers to are
  in the folded `fdis_export.md`, the floodplain `data-raw/vignette_chinook.R:24` points to is in the thresholds file,
  and `minimal_network_tuning.md`'s "first results section" is the published run's. `fdis_export` in `0299`, `0310`,
  `inst/receipt/*.yaml` and `test-publish.R` is the receipt input's name, not the file. `NEWS.md` entries are history
  and stay. No citer needed rewording, so `minimal_network_tuning.md` (2,997 words) is untouched.
- `research_check.sh` over the four files: all OK; `--added origin/main` prints no new issue-headed heading.

## Measurement

| file | prose words, before → after | issue-headed sections | verified |
|---|---|---|---|
| `research/fdis_export.md` | 5,287 → 2,975 | 6 → 0 | 2026-09-26 → 2026-12-05 |
| `research/habitat_thresholds_tuned.md` | 7,275 → 2,447 | 8 → 0 | 2026-11-13 → 2026-12-05 |
| `research/bayesian_alignment.md` | 4,836 → 2,886 | 0 → 0 | 2026-11-12 → 2026-12-05 |
| `research/minimal_network_tuning.md` | 2,997 → 2,997 | 0 | unchanged |

The plan forecast cuts of 43 %, 59 % and 38 %; the folds cut 44 %, 66 % and 40 %. The floor was set by the facts the
citers send readers to (fdis) and by the quotes and argument each verdict rests on (alignment); the thresholds file went
furthest because its per-run tables repeated each key and tables cost no prose words.

## Errors Encountered

| Error | Resolution |
|-------|------------|
| `task_plan.md` cut short by a heading match: `index("## Open decisions")` found the phrase inside Phase 1's text | restored from the baseline, cut at the last match (`rindex` on the line start) |

## Code-check, rounds 1 and 2 (2026-12-05)

Round 1: nine claims short of their sources, fixed. Round 2: nine more, two of them inside round 1's fixes (the
ladder-top reading, rescoped and still wrong against the 1.96 table; and "the tables are its own" contradicting the
floodplain fix). The ladder-top sentence ("where a region runs to the ladder's top, a limit near `default`'s costs") was
found wrong twice, so it is cut, not reworded a third time; the reading stays in the species files it came from. Shared
mechanism: shortening a sentence dropped the qualifier (run, population, unit or denominator) that made it true.

Round 3 was the enumeration the mechanism implies: 195 entries (every number-bearing prose sentence of the three folds
and every table the fold built), 187 holding and 8 wrong, all fixed. Round 4 read round 3's fixes alone: 9 of 10 hunks
hold; the tenth ("1 species measured only there") was ambiguous and now carries the pre-fold wording verbatim ("1
species measured only on a dropped copy").
