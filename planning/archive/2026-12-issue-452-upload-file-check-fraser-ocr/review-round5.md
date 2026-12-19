## Checklist read

narrow merge review: no checklist file read

## Clean

Merge commit `c2321df8` (branch `47f44798`, origin/main `ea29d632`).

- `git merge-tree` of the two parents conflicts in `NEWS.md` only, and HEAD differs from that automatic merge in `NEWS.md` only.
- `NEWS.md` is byte for byte the branch's development section (both bullets) followed by main's whole `NEWS.md`, so the development heading sits above 0.17.0 and no released text is lost or moved.
- `CLAUDE.md`, `DESCRIPTION` and `research/README.md` each equal a clean three-way merge. Both sides' changes are present (version 0.17.0 and `RSQLite` in Suggests). No contradiction found between the two sides' diffs.
- Main changed nothing under `scripts/`, and in `R/` only `tuning_report.R`. No test or vignette reads `data/zotero_key_map.csv` or `data/corpus_tags.csv`.
- No conflict marker in any tracked file. `planning/active/` holds only the branch's files.
- In a scratch clone of HEAD: `zot_check_files`, `tuning-report`, `vignette-data` (3 skips), `pkgdown-navbar`, `data-dir`, `settings-register` and `checks-register` tests have 0 failures and 0 errors, and `pkgdown::check_pkgdown()` finds no problems. The full test suite and `R CMD check` were not run.
