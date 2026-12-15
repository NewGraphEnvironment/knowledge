# Plan review of #413 (park review, 2026-12-14)

Blockers raised: 1
Owner forks: 2

A Plan agent reviewed `task_plan.md` against the issue, `findings.md` and the code, rendering all six keys in memory
with a stub block and writing nothing. Each finding below was probed before it was folded or declined; the probes
re-rendered the stub pages into the session scratchpad and read the lines named.

## Findings and verdicts

- **B1 (Blocker): `NA` prints on the published tables.** Confirmed: `CO_rear` and `WCT_rear` (grades withheld) print
  "Weighted by grade, NA km under `default` become NA"; `GR_rear` prints "to NA % (TURN), median NA %", TURN having 0
  accessible km and a blank `change_pct` (`data/compare/GR_rear_compare.csv`), and counts TURN in its 81 groups. The
  probe found a third: the thresholds table prints `picked NA` for the near-a-river parts of a pick without the
  allowance (`GR_rear`, `WCT_rear`). Folded into Phase 1, each with a test, and a `NA` grep over every page joins the
  acceptance.
- **G1 (Gap): the register's questions and the generator's sentences are chinook-shaped.** Confirmed:
  `inst/method/checks.csv` says "detection curve" (`curve_gate`) and "both caught and not caught" (`power`), and the
  spawning population is visits that caught and coded bull trout (`R/tune_run.R` near line 325), so "604 visits, 111
  of them with bull trout" is wrong as well as "were caught on". Folded: Phase 1 branches on the summary's `response`
  (`U` or `S`) and makes the two register questions true for both responses.
- **G2 (Gap): smaller sentences.** Confirmed "1 departures" (`BT_rear`) and "0 of them through the near-a-river
  allowance" for a pick without one. Folded into Phase 1; `bcfishobs_lift` on a spawning key (presence records, not
  spawners) goes into the spawning block's prose, with an expectation.
- **G3 (Gap): the fixture is chinook's alone.** Accepted: Phase 1 parametrises the test fixture by key and page stem,
  with a `response` column in its summary.
- **A1 (Assumption): chinook's block says "the other tuned keys' pages follow this one".** Accepted: a Phase 1
  checkbox rewords it (its block pin moves, so chinook's page is rerun).
- **A2 (Assumption): decision 3's reason was false.** Confirmed: `data-raw/vignette_chinook.R` names
  `habitat_thresholds_tuned.md` in a comment and `test-tune_repick.R` in a test title; nothing reads the file by path.
  Decision 3 is rewritten without that reason, with the drift argument put to the owner (an owner fork).
- **A3 (Assumption): decision 2 misstated the status quo.** Confirmed: `research/README.md` already says "rainbow
  rearing is not modelled, so its file has no page to point to", and the file is #269's retired record. Decision 2 is
  rewritten with keeping it (#269's choice) as the recommended option (an owner fork).
- **A4 (Assumption): the westslope cutthroat literature claim was wrong.** Accepted: no WCT row bears on a rearing
  rule part. The plan now says what a block does with no matching row.
- **G4 (Gap): repointing is not a path swap.** Confirmed `research/bt_spawning.md` restates #73's spawning rule
  (width ≥ 2 m, ≤ 13 %) and `habitat_thresholds_tuned.md` lines 20-22 say the species files hold #73's reading.
  Folded: each such sentence is re-read against the published run and rewritten, not repointed.
- **G5 (Gap): no per-file disposition.** Accepted: each old file gets a disposition table in `findings.md` before it
  moves, as #232 did for chinook's.
- **O1 (Ordering): the move and the pointer in one commit lose the rename.** Accepted: each move is its own commit,
  the pointer the next.
- **G6 (Gap): the literature step.** Accepted: the plan now says where the PDF text comes from (the #29 archive's
  script copied to the scratchpad), never to rewrite the table with `write.csv`, what a read checks, and what happens
  when a row fails.
- **S1 (Scope): under decision 1 (a).** Accepted: Phase 1 fixes the generator for all six keys, the PR says "Part of
  #413", and which shared-file edits land now is stated. Open issue bodies naming the old files are #64 and #177.
- **AC1 (Acceptance): "read whole" is not checkable.** Accepted: restore-the-bug runs for the new tests, a `NA` grep,
  and the spawning test pins named sentences.

## Files the plan names

R/tuning_report.R
R/spawner_evidence.R
R/tune_run.R
data-raw/tuning_reports.R
tests/testthat/test-tuning-report.R
tests/testthat/test-checks-register.R
inst/method/checks.csv
inst/method/baselines.csv
data/literature_evidence.csv
research/tuning/README.md
research/tuning/blocks/_opening.md
research/tuning/blocks/chinook_rearing.yml
research/tuning/chinook_rearing.md
research/bull_trout_tuned.md
research/coho_rearing_tuned.md
research/grayling_rearing_tuned.md
research/steelhead_rearing_tuned.md
research/westslope_cutthroat_rearing_tuned.md
research/rainbow_rearing_tuned.md
research/habitat_thresholds_tuned.md
research/chinook_rearing_tuned.md
research/bt_spawning.md
research/bull_trout_forms.md
research/bull_trout_juveniles.md
research/bull_trout_migration.md
research/bull_trout_redds.md
research/habitat_weights.md
research/grayling_habitat.md
research/README.md
CLAUDE.md
NEWS.md
