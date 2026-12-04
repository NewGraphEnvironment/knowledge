# Plan review of #280 (Plan agent, 2026-12-04 UTC), with verdicts

Blockers raised: 1
Owner forks: 2

Each finding was probed before it was folded in; the plan's "Decided at the gate" marks the corrections "(review)".

## Blocker

- **B1. The Phase 2 runs read the wrong evidence ledger.** Confirmed: `data/tune/GR_rear_summary.csv` names
  `evidence_dir` `data/fdis/derived_minimal` and its tagged ledger; the default directory's newest ledger is #145's
  full build, so `0320` would read link at the wrong commit and stamp the wrong run. This worktree has no `data/fdis/`.
  Folded: `EVIDENCE_DIR=data/fdis/derived_minimal` on both runs, and a staging step (evidence and `fish.rds`) first.

## Assumption

- **A1. Grid and scores equal only by luck.** Confirmed (`R/tune_grid.R:80-82` adds the start's own gradient and MAD;
  link's `default_tuned` GR row at `193cb8aa` keeps 0.0349 on the grid). Folded: `START=register` passes link's
  current `default` values as extra ladder steps, so the grid is the published one whatever values are confirmed.
- **A2. More columns move than departures and the pick.** Accepted: Phase 2's "Read" names them.

## Gaps

- **G1. An offline after.** Accepted, and it removes the cut of #92's reading (table in git at `5500b94a`, confirmed):
  an offline repick and anchoring from the register on both saved tables, whose pick must equal the DEV run's.
- **G2. The register test under R CMD check.** Confirmed (`.Rbuildignore` holds `^data$`). Folded: source-tree skips,
  `LINK_REPO` resolved from the repo root, checks in an internal function taking a data frame, `devtools::check()` in
  Phase 1.
- **G3. The link check tested nothing.** Accepted (link's tags are all `v<semver>`; `193cb8aa` is v0.78.1-3; link's GR
  row is unchanged through v0.104.0). Folded: an unchanged value carries `link_version` 0.104.0, a changed one
  `proposed`; a missing tag skips by name.
- **G4. The cited-row check too weak.** Accepted: `species_code`, `life_stage` and `parameter` must match; `gr_use`
  classes checked against `data/gr_use.csv`; `hagen_segments` names its script and log.
- **G5. Nothing committed tied the after to the register.** Accepted: both `0320` DEV logs are committed.

## Draft values (Open decision 2)

- **E1. Spawning gradient cited rows 1190-1197 as reviews' "low gradient".** Confirmed (1190 says "medium gradient",
  1191-1192 are site studies, 1193-1197 rearing). Folded: 1190-1192 and 1255.
- **E2. Spawning width 3 m marked grounded on one channel.** Accepted: draft standing now `placeholder`.
- **E3. Rearing gradient's caveats.** Accepted: the river-polygon caveat, row 1263's any-size presence, rows 1193-1197
  against it, and its standing tied to the capture-records question, which now comes first (decision 1). Row 1272's
  width is wetted: said.

## Scope

- **S1. Decision 3 (a) leaves half of #280's step 3 undone.** Accepted: option (a) now moves it to #139's "To file when
  reached" and edits #280's body; it stays the owner's.
- **S2. Reading the published network only.** Resolved by G1: both readings get an after.

## Acceptance

- **C1. The 1e-6 control is realistic** (an earlier DEV run on the same evidence matched all 7,740 rules). Folded:
  compare `ddev_best` and `in_region` too; scorer commits since are what could break it.
- **C2. Name the comparison.** Folded: a named comparison whose log line lists its columns.
- **C3. A no-source-tree run.** Folded with G2.

## Files the plan names

inst/method/baselines.csv
tests/testthat/test-baselines-register.R
tests/testthat/test-settings-register.R
R/tune_grid.R
R/tune_run.R
R/tune_repick.R
R/tune_anchor.R
R/run_ledger.R
scripts/0320-tune-run.R
scripts/0325-publish.R
scripts/0336-archive.R
data-raw/tune_anchor_check.R
data-raw/grayling_segments.R
data/tune/GR_rear_tune.csv
data/tune/GR_rear_summary.csv
data/thresholds.csv
data/literature_evidence.csv
data/gr_use.csv
inst/method/settings.csv
research/grayling_habitat.md
research/baseline_anchoring.md
research/README.md
CLAUDE.md
NEWS.md
.Rbuildignore
