# Findings — Call fresh::frs_near_river_specs() instead of the internal .frs_near_river_specs() (#531)

## Issue context

**If we do it:** `knw_compare_rules()` resolves its near-river pairs through a function fresh exports, so a fresh release cannot remove it unannounced. **If we never do:** `knw_compare_rules()` stops with an object-not-found error on the first fresh that folds the internal into its export.

Move 76 of `planning/backlog.md` (batch 95), its own umbrella. Start it with `/planning-init <this issue>`. Best landed before the retune's comparison (move 65, #491), an order of preference and not a wait.

`R/compare_rules.R` line 162 takes `.frs_near_river_specs` from fresh with `utils::getFromNamespace()`. fresh has exported the same function as `frs_near_river_specs()` since 0.62.0, with the same arguments (`params`, `species`, `models`). fresh 0.67.0 keeps the internal until this is done, and a fresh issue then folds it into the export.

- [ ] Call `fresh::frs_near_river_specs()` at that line, and raise the `fresh (>=)` floor in `DESCRIPTION` to 0.62.0.
- [ ] Move the two calls (`"cw"`, `"mad"`) into a small helper, and pin what it returns for each model in a test: chinook's channel width 15 and discharge 3, each within 1,000 m. A wrong or swapped model then fails. The fixture is a copy of chinook's rules and of chinook's row of `parameters_habitat_thresholds.csv` from link's `default` (link is no dependency of this package): the pair is in that row, and the rules inherit it. A pair written on a rule reads the same under both models, so it would test nothing. The export only checks `models` and then calls the internal, so comparing the two proves nothing; the test never names the internal.
- [ ] Call `fresh::frs_habitat_connect()` in place of `.frs_run_connectivity` at `R/compare_rules.R` line 587. It fits: in fresh 0.60.0, 0.62.0 and 0.67.0 the internal only passes its seven arguments to that export (read 2026-12-27). Change the help text, `CLAUDE.md` and `research/database_builds.md` where they name the internal; the last credits fresh 0.42.0, and the export exists only from 0.59.0, so its version goes or changes with the name.
- [ ] `data-raw/compare_fresh_check.R` gives the tracked km again. It covers the connectivity call and the `"cw"` pair: no group is on `"mad"` at the link commit it reads.

Install fresh 0.62.0 or later in a library of the move's own (`R_LIBS`), never the shared one: fresh 0.67.0 breaks link 0.56.0 to 0.115.0, and a shared library can hold one of those.

- [ ] `knw_compare_rules()` refuses a fresh older than 0.62.0 by version. fresh is in `Suggests` and the function checks only that it is installed, so without this it stops on an older one with an error that does not say why.
- [ ] Report what a shared library needs once this merges: fresh 0.62.0 to 0.66.0, which still hold the internal those link releases take, or 0.67.0 with link 0.115.1 or later.

Two other calls take a fresh internal and stay: `.frs_run_connectivity` in `scripts/0298-ch-rule-compare.R` (line 215), which is frozen, and `.frs_near_river_walk_sql` in `data-raw/walk_bank_check.R` (line 88), which has no export. Nothing planned in fresh removes either.

The fresh issue named above waits on this one. #101 (parked) also edits `R/compare_rules.R`: whichever merges second brings `main` in.

## Exploration, 2026-12-27

- fresh's tags: `frs_near_river_specs()` exported from 0.62.0, `frs_habitat_connect()` from 0.59.0. At 0.62.0 and
  0.67.0 `.frs_run_connectivity()` passes `conn, table, habitat, species, params, params_fresh, verbose` to the export.
- The export refuses a `models` value outside `cw`/`mad`, then calls the internal.
- fresh 0.67.0's NEWS: `.frs_habitat_models()` is gone (link 0.56.0 to 0.115.0 take it);
  `.frs_near_river_specs()` and `.frs_sql_num()` stay. link 0.78.1 also takes `.frs_run_connectivity`.
- link `default` at `193cb8aa`: chinook's row has no spawning pair and a rearing pair `model`, discharge 3, channel
  width 15, 1,000 m. Its `rear_mad_min` is 0.28 there and 0.5 on link's `main`; the pair is the same. All 188 groups in
  its `parameters_habitat_method.csv` are on `cw`.
- The check's last run (`scripts/logs/habitat/20261220_compare_fresh_check.txt`, fresh 0.61.2) gave the tracked km on
  `VICT` and `LKEL`: the before-picture. Its near-river walks rounded to 0.0 min.
- The check needs five ignored files (curve, grade table, three visit tables). The main checkout's match the grade
  record's `grades_md5` and `evidence_md5`.
- The drafting machine's shared library: fresh 0.61.2, link 0.78.1. So the helper test skips there without `R_LIBS`:
  read the SKIP count, not only the FAIL count.
- Tracked phrases in `inst/method/settings.csv` point into `R/compare_rules.R` (`vv$area_m2`, `vv$edge_type` lines);
  this work leaves those lines alone. No bundle or research page pins the file's md5.
- #101's body does not mention this file or this issue; no open PR, and no branch for #101.

## Found by the review, older than this branch, not changed here

`scripts/0330-compare.R` passes `WORKERS` and `TUNED_AS` to `knw_compare_rules()`, which is the only place they are
checked, and by then each key's earlier tables and the run's combined ones are removed. A mistyped value fails every
job and leaves the candidate run without its earlier comparison; nothing tracked is touched
(`review-round3.md`; the two checks were run on their own, not through the script). A check beside the fresh floor,
near the top of the script, would cover both.
