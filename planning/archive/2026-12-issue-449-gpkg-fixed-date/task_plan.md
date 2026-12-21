# Task: 0220's GeoPackage stamp moves with every commit to R/, so committed GeoPackages stop matching a rerun (#449)

`scripts/0220-fiss-xls-parse-nfc.R` dates each group's GeoPackage (`gpkg_contents.last_change`) from the last commit
touching the script, all of `R/`, the codes table, the seen list and the group's fetch log, manifest and reports file.
Any commit under `R/`, a merge included, moves that date, so the committed GeoPackages stop matching a rerun by one
field while their rows are unchanged, and nothing reports it. #402 set out to give the same bytes from two runs.

## Decided at the gate

No plan gate ran in this pane (parked for the coordinator's plan gate). These are mechanism choices made while
planning and after the Plan review, 2026-12-20. The fork that was the owner's is answered below.

- The dirty check is unchanged: it still refuses an uncommitted or untracked change anywhere under `R/` (because
  `load_all()` sources all of it) and to the tracked files the run reads. It guards what builds the rows, not the date.
- `0225` is not edited: its stamp reads no `R/` path.
- The guard is a test in `tests/testthat/`, skipped where there is no source tree, like the other source-tree guards.
  No CI workflow is edited for (a): the test compares one constant with the committed files.
- The PR carries `Bump: patch`; no version changes on the branch.
- The owner's answer (issue body, "Answered at the plan gate, 2026-12-21"), decision 1, how the committed site
  GeoPackages keep matching a rerun: **(a)**, one fixed date for good, the one they carry now. A rerun matches at any
  commit and no stored file changes; the date no longer says which version of the code built a file. Not taken: (b)
  date from the parser's four files and rewrite seven files, (c) the same with no rewrite, (d) document only.

## Phase 1: one fixed date for 0220's GeoPackages

- [x] `tests/testthat/test-fiss_stamp.R`, run red first: the value `0220` gives `OGR_CURRENT_DATE` is a string literal,
      and `gpkg_contents.last_change` of every committed `data/*/fiss_sites_*.gpkg` (at least five, read with RSQLite,
      read-only) equals it. Skips with no source tree or no RSQLite
- [x] Script: replace the `git log` stamp and `stamp_date` with the literal `2026-12-15T15:14:46.000Z`, the date the five
      committed files carry; keep the dirty check on the same paths
- [x] Script header ("same bytes" note) and comments: the date is a constant that says nothing about which code built
      the file (git history does); the same bytes come from one sf/GDAL/SQLite build and one database
- [x] Mutations, each restored after: another date in the constant (red); the `git log` stamp restored (red)
- [x] Docs: the `0220` bullet in `scripts/README.md`, the sentence in `CLAUDE.md` above the conventions marker; grep
      both and `research/` for every other statement of what the date follows
- [x] `NEWS.md` bullet under the development heading
- [x] `lintr` on the new test, `devtools::test()` (`/code-check`: under Validation, once over the branch)

## Phase 2: acceptance on the workbooks

- [x] With Phase 1 committed, symlink each group's `fiss_xls` from the main checkout and run `0220` once each with
      `WSG_TARGET=` `COTR`, `LNTH`, `PINE`, `UNTH`, `UPCE` (upper case; `PGSERVICE=fresh_local`), output into the ignored
      `scripts/logs/fiss/runs/`: `git status` is clean, so no tracked file moved. Any difference is a finding: stop
- [x] In a scratch worktree, commit a change to an `R/` file the parser does not reach, run one group, and `git status`
      is clean. The old rule fails this
- [x] `0225` is not rerun: `git diff origin/main` over its script and inputs is empty

## Validation

- [x] Tests pass
- [x] `/code-check` clean (each commit, or once over the branch with `/code-check branch`)
- [x] PWF checkboxes match landed work
- [x] `/planning-archive` on completion

Verification: the test is red without the constant and under each mutation; a rerun of all five groups changes no
tracked file, and after an unrelated commit under `R/` a rerun of `PINE` changes none.
