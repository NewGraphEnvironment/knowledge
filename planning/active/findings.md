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

## Errors Encountered

| Error | Resolution |
|-------|------------|
| `task_plan.md` cut short by a heading match: `index("## Open decisions")` found the phrase inside Phase 1's text | restored from the baseline, cut at the last match (`rindex` on the line start) |
