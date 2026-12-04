# Findings — Grayling: read the FISS workbook records into the evidence (0250 keeps no grayling) (#281)

## Issue context

**If done:** the grayling capture tables count the Upper Peace and Pine FISS workbook surveys FDIS lacks, so the evidence for grayling's `default` (#140, #280) covers the core of their BC range. **If never:** those tables rest on the FDIS export alone, and the Upper Peace, where grayling are best studied, is represented only by what FDIS holds.

## Problem

`scripts/0250-fiss-evidence.R` keeps only species that carry a `species_group` in `data/fdis_species_codes.csv` (`0250` lines 161, 233, 244), and grayling has none. So `data/fdis/derived/workbook_species.csv` and `data/fiss_evidence.csv` hold BT, CH and DV only, while the raw workbook records hold grayling: 804 rows in `data/upce/fiss_step2_fishcoll_upce.csv` and 10 in `data/pine/fiss_step2_fishcoll_pine.csv` (found by #140's plan review, 2026-11-26).

## Proposed

- [ ] Give grayling a `species_group` and run `0250` for it, with its existing dedupe against FDIS (most electrofishing fish are already there) and its placement.
- [ ] Count what the workbooks add for grayling: visits, groups, and how many are electrofishing with effort.
- [ ] Rerun #140's capture tables (`data-raw/grayling_use.R`) with the workbook visits as presence, and revise `research/grayling_habitat.md`. Workbook-derived rows fall under `inst/NOTICE.md`'s "Terms not yet settled" (#76), so they stay in their own table or the NOTICE row names the file.

Moved out of #140 at its plan review (Al, 2026-11-26). Relates to #140, #280, #139.

## Exploration (2026-12-04)

- Workbook grayling: Step 2 rows in UPCE (1,080 rows under `GR`, `Arctic Grayling`, `Arctic grayling`, `arctic
  grayling`) and PINE (149; the issue counted 804 and 10, the `GR`-coded rows only; 276 more are written-out names, per the plan review), 1,070 sites over 31 reports; Step 3 fish 2,128 in UPCE, 244 in PINE. Methods include
  backpack and boat electrofishing, angling, rotary screw trap (`RS`), seine, trap net, snorkel. Only five groups hold
  workbooks: COTR, LNTH, PINE, UNTH, UPCE.
- `data/fiss_evidence.csv` today: 1,348 rows, BT 1,293, CH 50, DV 4, BT/DV 1.
- `species_group` in `data/fdis_species_codes.csv` is read by 0230 (classification), 0240 (size classes, spawner),
  0310 (`knw_fdis_species()`, the receipt's `fdis_species_codes` input), 0320 (spawner evidence) and
  `data-raw/vignette_method.R` (a tracked, md5-pinned source of `method.rds`). Hence the plan's route around it.
- `knw_size_class()` refuses a group `fdis_size_breaks.csv` has no rows for; the breaks hold `char` and `CH` only.
- `knw_fiss_visits()` and 0310 turn `fiss_evidence.csv` into `workbook_species.csv` / `workbook_sites.csv`; nothing in
  the tuning (R/tune*, R/grade*) reads those tables today.
- `data/gr_use.csv` is cited by `inst/method/baselines.csv` (GR rear gradient, width, MAD rows) and checked by
  `tests/testthat/test-baselines-register.R`.
- `inst/NOTICE.md` "Terms not yet settled" already covers `data/<wsg>/fiss_*` and `data/fiss_*.csv`.

## Errors Encountered

| Error | Resolution |
|-------|------------|
