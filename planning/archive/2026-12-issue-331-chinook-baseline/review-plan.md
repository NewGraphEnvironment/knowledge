# Plan review — #331 (chinook baselines), 2026-12-05

Blockers raised: 2
Owner forks: 4

A Plan agent reviewed `task_plan.md` against #331, #139 and the code, read-only. Each finding was probed before it was
folded or declined; verdicts below. "Folded" means `task_plan.md` now says so (marked "(review)").

## Blocker

- **B1. A third start from bcfishpass's values equals link's `default` and breaks grayling's repick.** Probed:
  `R/tune_grid.R:92` and `data-raw/baseline_repick.R:58` count `!is.na(exc_q)` for every rule and read no `default`
  exception; link's `configs/bcfishpass` CH row at `193cb8aa` holds the same three parts as `configs/default`; its GR
  row has `NA` MAD columns. Confirmed. Folded: no third start; the write-up says the picks coincide and points to
  #276's example-set scores. The reviewer's alternative reading (bcfishpass's example parameter sets) was decided in
  the plan, not put to the owner: the issue's own text names 0.46 and 0.28, link's `default` values, and #276 already
  scored the example sets.
- **B2. Option (b) at 7.49 % changes the grid, so `0320`'s grid guard and the repick refuse.** Probed: the ladder has
  0.07 and no 0.0749; `knw_tune_grid()` adds the start's gradient. Confirmed. Folded: option (b) is 7 %, with its
  forecast effect.

## Gap

- **G1. `link_default` in the known-reach scores is width-based and never reads the spawning MAD; the ladder has width
  rungs and a 4.49 % rung.** Probed: `link_default` and `ladder:width>=4|g<=0.0449|none` both score 0.7518073;
  `ladder:mad>=0.46|g<=0.0449|none` scores 0.761. Confirmed; findings.md's sentence was false and is corrected.
  Folded into Phase 3 (no extension of the scoring script; an off-ladder value is put to the owner).
- **G2. #139's decision asks for link's use rate beside the pick; there is none for chinook.** Folded as open decision 4.
- **G3. Existing work: `research/habitat_literature.md` already traces each value; `research/chinook_stream_size.md`
  bears on a 0.5 m³/s floor.** Folded: the write-up is a section of `habitat_literature.md`; whether capture records may
  ground a chinook row is open decision 2, as it was the owner's for grayling.
- **G4. The draft omitted rows against its values, and our own research calls the 4 m spawning width a screening
  device.** Probed `habitat_literature.md:43`: confirmed. Folded: the draft table has a "for" and an "against" column,
  and the spawning width's purpose is shown as the owner's choice.
- **G5. `test-baselines-register.R`'s `spawn_mad_min` block would match chinook's row too; the overwintering citation
  check should be a permanent test.** Folded into Phase 1.
- **G6. While `default` keeps a width floor, a MAD baseline cannot move the published pick.** Folded into open decision
  1's note.

## Ordering

- **O1. Forecast the retune before the gate.** Folded into open decision 1, marked as the review's offline forecast,
  unverified, which Phase 2 confirms.
- **O2. Drop the third-start step.** Folded (B1).
- **O3. Check the rows before the gate.** Declined: a park changes no data, and the plan already returns any value the
  check moves to the owner before its row is written.

## Assumption

- **A1. Row 412's life history is blank, and Woll's flow is a regression, not wet's.** Folded into the draft table's
  "against" and Phase 1's check.
- **A2. link versions to v0.106.0; the local link `main` is behind origin.** Folded into the wording and findings.
- **A3. The one-SE region admits nothing under 7 %.** Folded into the frame and the draft table.
- **A4. The tuning's `default` carries no exception.** Folded into the frame and Phase 4's write-up.
- **A5. `START=register` with a rearing MAD of 0.5 passes the grid guard; the evidence copy exists; #92's table has
  the flow columns.** Recorded; no change.

## Scope

- **S1. Recheck all 60 rows?** Folded: the rows the confirmed values cite or name are read against their PDFs, the
  rest carry their earlier audits (decided as mechanism).
- **S2. A new research file overlaps `habitat_literature.md`.** Folded (G3).
- **S3. The near-river exception's discharge is also a discharge value.** Folded as open decision 3.

## Acceptance

- **AC1-AC5.** Folded: `tune_table_compare.R`'s `PICKS` per comparison, the forecast written before the runs,
  `TUNE_DIR` with each anchor check, Phase 3's rows named, and the link tag and `LINK_REPO` recorded.

## Files the plan names

planning/active/task_plan.md
planning/active/findings.md
planning/active/progress.md
R/baselines_register.R
R/tune_grid.R
tests/testthat/test-baselines-register.R
inst/method/baselines.csv
scripts/0320-tune-run.R
scripts/0280-literature-verify.R
scripts/0336-archive.R
data-raw/baseline_repick.R
data-raw/tune_anchor_check.R
data-raw/tune_table_compare.R
data/thresholds.csv
data/literature_evidence.csv
data/ch_mad_use.csv
data/tune/CH_rear_tune.csv
data/tune/CH_rear_summary.csv
data/tune/parameter_sets/ch_spawn_scores.csv
scripts/logs/habitat/20261104_tune_anchor_check-minimal-20261103_0838.csv
scripts/logs/habitat/20261104_tune_anchor_check-published.csv
research/habitat_literature.md
research/chinook_stream_size.md
research/baseline_anchoring.md
research/parameter_sets.md
research/README.md
CLAUDE.md
NEWS.md
