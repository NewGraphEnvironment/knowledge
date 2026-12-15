# Findings — Generated research pages for the six other fitted keys, with pointers at their old _tuned.md paths (#413)

## Issue context

**If done:** the six other keys `0320` fits (bull trout rearing and spawning, coho, grayling, steelhead and westslope cutthroat rearing) each have a research page generated from the tracked tables in #211's template, and the hand-written `research/*_tuned.md` files they replace become one-line pointers. **If never:** chinook rearing is the only key whose write-up cannot drift from the tables, and six hand-written files in six layouts keep quoting numbers a promotion can move.

Follows #211 (PR #410), which landed the template, the generator (`data-raw/tuning_reports.R`, `R/tuning_report.R`), the check register (`inst/method/checks.csv`) and chinook rearing's page. Part of #90.

## What each key needs

- A hand-written block, `research/tuning/blocks/<species>_<stage>.yml`: the prose, with no digit typed outside a placeholder, and an expectation for every claim it writes. Every `data/literature_evidence.csv` row a block cites is read against its PDF before it is cited, and the generator holds it to its fields and its line's md5.
- `KEYS=<key> Rscript data-raw/tuning_reports.R` for the page, and the README's row for the key gains its link.
- A one-line pointer at the old path, with every reference to it updated in one pass (CLAUDE.md, the research README, the vignettes, issue bodies), as #211 did for `chinook_rearing_tuned.md`. Anything in the old file that is a record of earlier work rather than the current result moves to `planning/archive/`.

| key | status in `research/tuning/README.md` | old file |
|---|---|---|
| BT_rear | fitted | `research/bull_trout_tuned.md` (shared with BT_spawn) |
| BT_spawn | fitted | `research/bull_trout_tuned.md` |
| CO_rear | fitted, grades withheld (`curve_gate`) | `research/coho_rearing_tuned.md` |
| GR_rear | fitted | `research/grayling_rearing_tuned.md` |
| ST_rear | fitted | `research/steelhead_rearing_tuned.md` |
| WCT_rear | underpowered, grades withheld | `research/westslope_cutthroat_rearing_tuned.md` |

## To settle at the plan

- **Bull trout's one file, two pages.** The pointer at `bull_trout_tuned.md` names both pages; decide where its spawning evidence (`research/bt_spawning.md`) is linked from.
- **Rainbow and the cross-key file.** `research/rainbow_rearing_tuned.md` describes a key link's `default` no longer models (RB rearing reads `not_modelled`), and `research/habitat_thresholds_tuned.md` spans keys. Say whether each stays as it is, moves to `planning/archive/` with a pointer, or is folded into `research/tuning/README.md`.
- **Size.** Six blocks, each with its literature rows read against PDFs, may be more than one plan-init: split by key if the plan measures it so, keeping this issue as the order.

Figures stay with #398. The data bundle per key and the readiness test are #414 (#90 item 7).

## Exploration, 2026-12-14 (on `origin/main` 160d6046)

- **The generator already builds facts and renders a page for all six keys.** `.knw_report_facts()` and
  `.knw_report_render()` with a stub block (one word per prose field, one `TRUE` expectation) render `BT_rear`,
  `BT_spawn`, `CO_rear`, `GR_rear`, `ST_rear` and `WCT_rear` with no refusal; `.knw_report_pages` already names all
  seven stems. So the work is the blocks, the pointers and the fixed sentences below, not new generator plumbing.
- **Fixed sentences that are chinook's, not every key's.** On `BT_spawn` the Evidence paragraph says "111 of them with
  bull trout" and "bull trout were caught on 21.1 %", and the grade sentence calls its curve a "detection curve"; the
  spawning response is spawner evidence (`R/spawner_evidence.R`, `R/tune_run.R` lines 10-18), so both misdescribe it.
  The other sentences read on the stub renders: the near-a-river clause of "The table counts each changed segment
  once" drops correctly for a pick without the allowance (`BT_rear`, `GR_rear`); "grades are withheld" prints for
  `CO_rear` and `WCT_rear`; the power sentence prints "underpowered." for `WCT_rear`. Phase 1 reads every sentence.
- **The old files describe #73's run, not the published one.** Each `*_tuned.md` is verified 2026-10-24 or 2026-10-25
  on run `20261024`; the published tables are run `20261103_0838` on link's minimal network. `bull_trout_tuned.md`
  says BT rearing MAD ≥ 0.35 m³/s, ≤ 25 %; the published pick is MAD ≥ 0.35 m³/s, ≤ 10.49 %. So none of their numbers
  is the current result, and each moves whole to #73's archive.
- **Picks on the published tables** (stub renders): BT_rear MAD ≥ 0.35 m³/s, ≤ 10.49 %, no allowance (default
  width ≥ 1.5 m, ≤ 10.49 %); BT_spawn width ≥ 2 m, ≤ 25 %, a ≥ 1 m³/s river within 500 m (default width ≥ 2 m,
  ≤ 5.49 %); CO_rear MAD ≥ 0.1 m³/s, ≤ 5.49 %, a ≥ 3 m³/s river within 2,000 m, grades withheld; GR_rear width
  ≥ 1.5 m, ≤ 5.49 % (default ≤ 3.49 %), three baselines rows, no timing rows; ST_rear MAD ≥ 0.5 m³/s, ≤ 8.49 %, a
  ≥ 1 m³/s river within 250 m, 11 groups with both outcomes; WCT_rear MAD ≥ 0.03 m³/s, ≤ 25 %, 6 groups,
  underpowered, grades withheld, no timing rows.
- **Who names each old file** (`git grep`, outside `planning/archive/` and `scripts/logs/`):
  `bull_trout_tuned.md` by `research/README.md`, `bt_spawning.md`, `bull_trout_forms.md`, `bull_trout_juveniles.md`,
  `bull_trout_migration.md`, `bull_trout_redds.md`, `habitat_thresholds_tuned.md`, `habitat_weights.md` and
  `planning/backlog.md`; each of coho, grayling, steelhead, westslope cutthroat and rainbow by `research/README.md`,
  `habitat_thresholds_tuned.md` and the backlog (steelhead also by `rainbow_rearing_tuned.md`);
  `habitat_thresholds_tuned.md` by `CLAUDE.md`, `NEWS.md`, `data-raw/vignette_chinook.R`,
  `tests/testthat/test-tune_repick.R`, the research README, six research files and the backlog. No vignette names
  any of them. Issue bodies not yet searched (Phase 8).
- **Literature rows on the rule parts** (gradient, discharge, channel width) in `data/literature_evidence.csv`:
  BT 59, CO 49, GR 70, ST 56, WCT 1 (RB 6, CH 121). Chinook's block cites nine; a block per key reads its rows
  against PDFs, which is the bulk of each key's work and why decision 1 is put to the owner.
- **`test-tuning-report.R`'s byte-for-byte test covers every committed page**, so new pages need no new test of their
  own; its fixture is chinook's alone, so Phase 1's spawning test adds a fixture key.

## Errors Encountered

| Error | Resolution |
|-------|------------|
| (none yet) | |

## Plan review, 2026-12-14

The Plan review and each finding's verdict are `review-plan.md`. Probes confirmed `NA` on three keys' pages
(withheld graded km on `CO_rear` and `WCT_rear`; TURN's blank `change_pct` on `GR_rear`; `picked NA` for the
near-a-river parts of a pick without the allowance), "1 departures" on `BT_rear`, that nothing reads the old files by
path (`data-raw/vignette_chinook.R` names `habitat_thresholds_tuned.md` in a comment, `test-tune_repick.R` in a test
title), and that `research/README.md` already treats `rainbow_rearing_tuned.md` as #269's retired record.
