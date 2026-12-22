# Task: Tuning: the fixed-effects fit keeps a column constant within groups when its values are not dyadic (#474)

`.tune_glm_fe()` (`R/tune_score.R`) projects each column onto the within-group space and drops a column whose projection
is zero. A column constant within every group projects to exactly zero only where rounding cancels, as it does for powers of two (the title's "dyadic" is too wide); otherwise
rounding noise is left, the column is kept with an arbitrary coefficient, and #203's guard (under the prior, stop and
name the fold and the column) does not fire.

## Decided at the gate

No plan gate in this pane: these are mechanism choices made while planning (2026-12-21), for the coordinator's plan gate.

- **Where the test sits: on the projected column, inside the IRLS step, before the QR.** `.lm.fit()` judges a column
  against its own norm on entry, which here is already the projected one, so noise is measured against noise and kept.
  A column whose projected weighted norm is at or below `tol` times its norm before the projection is set to zero, and
  the QR then drops it by the path a dyadic column takes today. A column above it is not touched, so a fit with no such
  column is the same to the bit.
- **The tolerance is the `1e-11` the function already passes to both its QRs** (and `glm.fit()`'s own at this
  `epsilon`), named once. The probe in `findings.md` puts rounding noise near 1e-15 and a column that varies at one
  visit of 4,000 at 3e-4, so nothing sits near it. It gets no `settings.csv` row: it is no new number, it is a numerical
  guard that shapes no result, and a row would stale the methodology bundle.
- **Not an exact "one value per group" test before the loop**, though it needs no tolerance: the issue asks for the
  relative norm, which is how the dense fit's QR judges a column and which sees the visits each step weights.
- **The fold stops under the prior, as #203 decided.** This change makes that stop reachable; it does not reopen it.
- **The score cache's settings do not change**: no score moves, so no cached score is stale.
- **The control for the DEV run is the published `data/tune/<key>_tune.csv`**, read to its 6 decimals. A run of the code
  before the change is made only for a key that does not reproduce it.
- **The parallel workers' own defect is #496, not this issue**: they run the installed package, not the checkout. Here the
  DEV run works round it with a library of its own; the fix, and which past checks it touches, are planned there.

## Phase 1: The tolerance, test first

- [x] In `tests/testthat/test-tune_score.R`, make the #203 test's `log_area` a non-dyadic constant per group
  (`log(runif())`), keep the powers of two as a second case, and correct its comment. Watch the non-dyadic case fail on
  the present code: `fallback` is `FALSE` and `.tune_score_one()` does not stop.
- [x] In the same file, on the direct fit (never with `workers`, which would run the installed package, #496):
  - the non-dyadic constant column is `NA` with `fallback_cols` naming it, with and without the ridge;
  - with no prior its scores equal the dense fit's where the held-out groups' `log_area` varies (`findings.md`);
  - a rule that differs at one visit of one group is kept;
  - (review G2) `log_area` constant per group but for one visit off by 1e-4 is **kept**. This is the case that catches a
    tolerance that was not squared; do not go down to 1e-7, where the correct form drops the column too;
  - (review G1) one data set and one era, so no ridge row, with a constant `log_area` and a rule that is empty, then a rule
    in for whole groups: every column projects to zero, and `fallback` must be `TRUE` naming `log_area`.
- [x] `R/tune_score.R`, `.tune_glm_fe()`, on `Xd` before the ridge rows are bound, in squares and as a product, so a zero
  column gives no 0/0 (review G2):

  ```r
  within <- colSums(Xd^2)
  total <- within + colSums(sw * mX^2)
  Xd[, within <= tol^2 * total] <- 0
  ```

  `tol <- 1e-11` is a local of the function, for this and both QRs, and not a package-level object, which a worker would
  not find (review G5). Leave the lines above the function at their count, so `fallback_no_prior`'s anchor stays.
- [x] The same function, the dropped columns: `dropped[ls$pivot[seq_len(p) > ls$rank]] <- TRUE`. The present
  `-seq_len(ls$rank)` selects nothing at rank 0, so a fit whose every column projects to zero marks none dropped and the
  guard stays silent (review G1).
- [x] Update the comment above the function ("A column that is zero, ..."), with why the tolerance is not tightened:
  rounding noise grows with the visits (measured in Phase 1; `findings.md`).
- [x] Prove the tests guard it: put back, one at a time, the untouched `Xd`, the unsquared tolerance and the old `dropped`
  line, see a case fail for each, restore.
- [x] Time the fit before and after on made-up data the size of a real fold, and record it (review: 2 to 5 % on real folds).
- [x] Run the test suite in shards, several files at a time in separate processes, and `lintr` on the two files against
  `origin/main`.

## Phase 2: No pick or score moves

What this can show: that nothing is dropped wrongly on the published evidence. No column there comes near the tolerance,
so it says nothing of whether the guard fires; Phase 1's tests show that (review C1).

- [x] Copy `data/fdis/derived_minimal/` and `data/fdis/build/fish.rds` from the main checkout (clone copies, not
  symlinks), and hold their md5s to the summaries' `evidence_md5` before running. Not `data/fdis/derived`: its
  `fdis_sites.csv` in that checkout is an older copy that `test-vignette-data.R` refuses.
- [x] **Make the workers run the branch** (review B1, #496). From the Phase 1 commit, `git archive HEAD` into a scratch
  directory, `R CMD INSTALL --no-docs --library=<scratch lib>` it, and run everything below with `R_LIBS=<scratch lib>`.
  Prove it first, and log the proof: on a one-worker cluster started from a session that ran `pkgload::load_all()`,
  `getNamespaceInfo("knowledge", "path")` is in the scratch library and the worker's `.tune_glm_fe` body is identical to
  the checkout's. If it cannot be shown, use `WORKERS=1` with one process per species (about 15 min for bull trout).
  Install again after any later edit to `R/`. Nothing is installed over the shared library.
- [x] Two runs side by side, sharing the cores, each with its own `DEV_DIR` (review B2: without `EVIDENCE_DIR` the run
  looks in `data/fdis/derived`; `DEV_DIR` must be `data/tune/dev_<name>`). No grades; nothing tracked is written:

  ```bash
  export R_LIBS=<scratch lib> EVIDENCE_DIR=data/fdis/derived_minimal DEV=1 WORKERS=7
  SPECIES=BT DEV_DIR=data/tune/dev_474_bt Rscript scripts/0320-tune-run.R
  SPECIES=CH,CO,GR,ST,WCT DEV_DIR=data/tune/dev_474_rest Rscript scripts/0320-tune-run.R
  ```

  A rerun after an edit takes a new `DEV_DIR`: the score cache is not keyed on the scorer's code, so the old directory
  would hand back the old scores (review G3).
- [x] Compare each of the seven keys with its published table through `data-raw/tune_table_compare.R` (review G4), one call
  per key with its own `LABEL` (`474-<key>`), and require seven logs that find the tables the same:

  ```bash
  A=data/tune/GR_rear_tune.csv B=data/tune/dev_474_rest/GR_rear_tune.csv LABEL=474-GR_rear \
  COLS=dev_heldout,ddev_best,se_diff,ddev_null,converged,in_region,n_visits,n_detect,n_wsg,unseen_level_visits,n_wsg_varies,n_in,n_detect_in \
  PICKS=pick,recommended,pick_flow,recommended_flow Rscript data-raw/tune_table_compare.R
  ```

  The `boot_*` columns stay out: a DEV run does not fill them. A key that differs is run on `origin/main` too, in a
  worktree, a library and a `DEV_DIR` of its own, before anything is concluded.
- [x] Read the pick reports (7 of 7 picks kept) and the smoke tables (no key stops on the fallback guard), and commit the
  two run logs with the comparison logs under `scripts/logs/habitat/` (home paths out).

## Phase 3: The records that describe it

- [x] `research/bayesian_alignment.md`: the `fallback_no_prior` row and the paragraph on the scorer's fallback say the
  guard fires for any column constant within the groups from this change, and before it only where the projection was
  exactly zero; move the `R/tune_score.R:<line>` anchors the edit shifts (`heldout_intercept`, `prob_clamp`,
  `se_formula`, `pick_nearest_default`; the check names any other).
- [x] `vignettes/tuning-bayesian-practice.Rmd`, "What does the prior do?", the sentence on the fallback ("from knowledge
  0.18.0 a run stops if a fold under the prior would be sent there"): true of 0.18.0 to 0.20.1 only where the projection
  was exactly zero, so it names #203 and #474 with `issue()` in place of the version (review, Scope).
- [x] `NEWS.md`: add a `# knowledge (development version)` heading at the top, which the file lacks (review G6), and the
  bullet under it; `DESCRIPTION` is left alone and the PR body carries `Bump: patch`.
- [x] Issue #474's body corrected: the kept coefficient is arbitrary, not tiny, and it would move a held-out score where
  a fold's training groups all hold a constant and a held-out group does not. No published fold is one.
- [x] Last, after every edit to `R/tune_score.R`, code-check fixes included, since each moves the anchors:
  `Rscript data-raw/bayesian_alignment_check.R`, then again with `MD=vignettes/tuning-bayesian-practice.Rmd`; both exit 0,
  their logs committed.

## Validation

- [ ] Tests pass
- [ ] `/code-check` clean (each commit, or once over the branch with `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

Proof of each change: that the guard fires, by Phase 1's tests alone, each failing on the code it rejects; that nothing
else moves, by Phase 2's published tables reproduced rule by rule on workers shown to run the branch; Phase 3 by the
alignment check's exit status.
