# Findings — Grayling: propose link's default from the evidence, start the baselines register, and retune from it (#280)

## Issue context

**If done:** grayling's `default` in link is a baseline we stand behind, recorded in a register that says what each value rests on, and the tuning's grayling rearing pick is read from it. **If never:** the evidence #140 gathers sits beside a `default` set to get started, and the tuning keeps refining that start.

## Problem

#140 gathers what the literature and grayling capture records say about where grayling rear and spawn (`research/grayling_habitat.md`, `data/literature_evidence.csv`'s GR rows, `data/gr_use.csv`). Turning that into a baseline is a separate decision, split from #140 at its plan gate (Al, 2026-11-26) so the evidence is read before a baseline is proposed.

link's `default` for grayling today:

| stage | gradient max | channel width min | MAD min |
|---|---|---|---|
| rearing | 3.49 % | 1.5 m | 0.021 m³/s |
| spawning | 2.49 % | 4 m | 0.2 m³/s |

## Proposed

Blocked by #140 (the evidence).

- [ ] **1. A proposed `default` for link,** rearing and spawning, from #140's evidence. This creates the baseline register (`inst/method/baselines.csv` and its test, specified in #139) with grayling's values as its first rows: each carries its source and its standing, and the purpose of any width floor (biological or screening) is stated. It is filed in link beside NewGraphEnvironment/link#343, with the evidence.
- [ ] **2. Retune grayling rearing from the proposed `default`,** and report whether the pick moves, whether the published rule stays in the region, and the anchoring check's three picks (#141) beside those it gave on the current `default`. A candidate run (`DEV=1 0320`, or a candidate `0320`); a promotion waits on Al's word. `0320` reads link's thresholds from `LINK_REPO` at the build's commit, so a run from a proposed start needs a way to hand `knw_tune_grid()` the proposed row, kept to a DEV or candidate run.
- [ ] **3.** The standing in the thresholds table, and `research/grayling_habitat.md` revised with the proposal and the retune.

The "before", from #141 (`research/baseline_anchoring.md`; logs `scripts/logs/habitat/20261104_tune_anchor_check-*`). `default` (`width>=1.5|g<=0.0349|none`) is outside the region on both readings. Each pick is given as its distance behind the best (deviance / SE) and the parts it differs from the best in:

| reading | best-scoring rule (2 tied) | pick from `default` | pick from the flow start |
|---|---|---|---|
| published (#92) | `width>=1\|g<=0.0549\|Q50@D500` | `width>=2\|g<=0.0549\|none`, 5.7 / 10.4, size and exception | `mad>=0.021\|g<=0.0549\|none`, 11.6 / 13.9, size and exception |
| minimal network (#120) | `width>=2\|g<=0.0549\|Q50@D500` | `width>=1.5\|g<=0.0549\|none`, 9.3 / 10.9, size and exception | `width>=2\|g<=0.0549\|none`, 3.9 / 5.3, exception |

Step 2 reads its retune against this table: `data-raw/tune_anchor_check.R` on the retune's tables gives the "after".

Relates to #139 (the baseline review and the register's specification), #140 (the evidence), #141 (the anchoring check), #64 (the per-species template), NewGraphEnvironment/link#343.


## Exploration (2026-12-03, at main 8bb4b42a)

- #140 and #141 are closed; #139 (umbrella, `track:baselines`) holds the register's spec in `## Order` and, under
  Decisions (2026-12-03), that this tuning's pick sets link's flow numbers.
- link's GR `default` row is the same at the published build's commit `193cb8aa` and at link `main` (v0.104.0-2):
  spawn 0.0249 / 4 / 0.2, rear 0.0349 / 1.5 / 0.021.
- Published GR rearing (`data/tune/GR_rear_summary.csv`): minimal network, run `20261103_0838`, link run
  `20261102_203300-60ab009d`; recommended `width>=1.5|g<=0.0549|none`, best `width>=2|g<=0.0549|Q50@D500`, flow start
  `width>=2|g<=0.0549|none`; `default` outside the region (14.35 behind, SE 11.79). `GR_spawn_v1` is `no_response`.
- `knw_tune_grid()` (`R/tune_grid.R`) adds the species' own default values to fixed ladders (width 1, 1.5, 2, 3, 4;
  gradient 0.03 … 0.30 with 0.0549; MAD 0.1 … 1) and counts departures from them; `0320` reads link's `default`
  and `default_tuned` thresholds from `LINK_REPO` at the ledger's `run_link_sha` (lines 328-349). A proposed value on
  the ladders leaves the grid and the scores as they were; only departures and the pick move.
- `data-raw/tune_anchor_check.R` reads any `TUNE_DIR`'s `<key>_tune.csv` and `_summary.csv` (no database); the
  minimal-network "before" is `scripts/logs/habitat/20261104_tune_anchor_check-minimal-20261103_0838.csv`.
- `data/thresholds.csv` carries `default_value` (link's current `default`) and `default_in_region`; `knowledge/thresholds/v1`
  is not yet uploaded (NEWS 0.6.0).
- `tests/testthat/test-settings-register.R` is the model for the register's test; link is not a package dependency.
- Stale installs here (m4): link 0.78.1 (link `main` 0.104.0), wet 0.4.39 (0.7.3). `0320` reads link's thresholds
  from the `LINK_REPO` checkout at the ledger's sha, not the installed link, so the DEV runs need no install; `0310`
  (not run here) would.
- Evidence rows spot-checked: 1203 (3.0 m constructed channel), 1215 (juveniles 1-8 m), 1223 (spawning flows
  0.096-33.90), 1224 (0.21 at peak spawn), 1263 (juvenile sites to 6.96 %), 1272 (sites 0.96-43 m wetted).

## Errors Encountered

| Error | Resolution |
|-------|------------|

## Phase 1: the register and its checker (2026-12-04)

- #139's `## Order` paragraph re-read: the register's columns, sources, purpose and standing match the plan; nothing
  moved.
- Owner's answers (#280's body, 2026-12-04): 1 (a), 2 (a) the draft, 3 (a).
- The checker (`R/baselines_register.R`, `.knw_baselines_check()`) returns one string per problem; the test feeds it
  the shipped register (no problems) and modified copies. Restore-the-bug, each a test block that fails if its check
  is removed: a bad standing, purpose, unit, part, stage-crossed parameter, gradient written in percent, version,
  source form, `borrowed` without a borrowed source, a duplicate and reordered columns (rows alone); a cited
  literature row of another species (CH), stage (GR rearing) or parameter, a row past the table's end, a `gr_use`
  class that does not exist (`5-8 %`) and a `gr_use` source on a non-grayling row (sources); a doubled value against
  link's `default` at v0.104.0 and a tag link lacks (`v0.0.1`) (link). 24 expectations, 0 failed, with `../link` at
  v0.104.0's tag present.
- lintr flags `.knw_baselines_read` as no visible global in the test file because lintr resolves against the
  installed package (code-check-r.md); it is defined in the source tree.
- Phase 1 validation: `devtools::test()` 2,755 passed, 0 failed, 4 skipped (05:35-05:37 UTC); `devtools::check()`
  0 errors, 0 warnings, 1 note (Rd example lines over 100 characters, in files this branch does not touch).

## Phase 2: `START=register` (2026-12-04)

- **Plan corrected:** `grid_args` reached every key alike, so passing rearing's current gradient (0.0349) as an extra
  step would have put it in the spawning grid too. `knw_tune_run()`'s `grid_args` now takes per-key entries
  (`GR_rear = list(...)`) that replace the shared arguments for that key alone (test in `test-tune_run.R`), and
  `0320` refuses a replaced key whose grid's rules are not those of the grid from link's `default`.
- Evidence staged as a copy (not a symlink, so no run writes into the main checkout): `data/fdis/derived_minimal/`
  (md5s c746c582, 6a2e28f1, 2e0f0f41 = `GR_rear_summary.csv`'s `evidence_md5`) and `data/fdis/build/fish.rds`
  from m4's main checkout.
- **Control** (`data/tune/dev_gr_control`, 05:42 UTC, 0.4 min on 12 workers): `data-raw/tune_table_compare.R`
  against the published `data/tune/GR_rear_tune.csv`: all 7,740 rules, `dev_heldout`, `ddev_best`, `se_diff` differ
  by 0, `in_region` and `converged` on none, `recommended`, `recommended_flow` and `is_default` the same
  (`scripts/logs/habitat/20261204_tune_table_compare-gr-control.txt`). The scorer commits since the published run
  changed nothing for GR rearing.
- **Offline** (`data-raw/baseline_repick.R`, log `20261204_baseline_repick-GR_rear.*`): repicking each table from
  its own start gives back its picks (the self-check), then from the register:
  - minimal network: pick `width>=1.5|g<=0.0549|none` (unchanged; 0 departures from the proposed start, so the start
    is the pick, as the plan note said); flow pick `width>=2|g<=0.0549|none` (unchanged; the proposed flow start
    `mad>=0.021|g<=0.0549|none` is outside the region); at 1.96 SE the picks become `width>=1.5|g<=0.0549|none` and
    `mad>=0.021|g<=0.0549|none` (were link's `default` and its flow version, the 3.49 % rules). The proposed default
    is in the region (9.34 behind, SE 10.94); link's was not (14.35, SE 11.79).
  - #92's full network: pick `width>=2|g<=0.0549|none` (unchanged, now 1 part from the start, the size, where it was
    2); flow `mad>=0.021|g<=0.0549|none` (unchanged; it is the proposed flow start); 1.96 SE picks unchanged
    (`width>=1.5|g<=0.0549|none`, `mad>=0.021|g<=0.0549|none`). The proposed default stays outside the region (10.02
    behind, SE 5.54; link's 19.26, SE 6.72).
  - Anchoring unchanged on both: the best rules are tied pairs with a Q50@D500 exception, and each pick sits 2 parts
    (size and exception) from the best a pick may be on both readings, the flow pick 1 (exception) on the minimal and
    2 on #92's. The proposed start moves the gradient to where every pick already was; it cannot say whether the
    width floor or the exception is right.
- **Proposed** (`data/tune/dev_gr_baseline`, 05:44 UTC): the log names the register's md5 (60375cc1) and each
  substituted value; the grid's 7,740 rules are the control's; scores the same as the control on every rule
  (`20261204_tune_table_compare-gr-proposed-vs-control.txt`); its picks (1 and 1.96 SE, both starts) equal the
  offline ones. Anchor logs `20261204_tune_anchor_check-gr-{control,proposed}.*`, identical to the 2026-11-04 minimal
  row. DEV logs copied to `scripts/logs/habitat/20261204_tune_run-gr-dev-{control,proposed}.txt`.
- **Guards proved:** `START=register` with `DEV=1` and no `DEV_DIR`, with no `DEV`, and `START=yes` each stop before
  any read. The grid guard: removing the current gradient from the extra steps did not fire it, because link's
  `default_tuned` GR row (`mad>=0.97|g<=0.0349`) puts 0.0349 on the grid anyway; a register with rearing width 1.2 m
  (off the ladder) read by a copy of `0320` is refused (8,256 rules against 7,740).

## Phase 3 (2026-12-04)

- Filed the proposal in link: NewGraphEnvironment/link#580, beside link#343, citing the research file and register at
  branch commit 45009ad3. #280's body names it and moves the thresholds-table standing to #139's "To file when
  reached"; #139's standing item says grayling's waits there and names link#580.
