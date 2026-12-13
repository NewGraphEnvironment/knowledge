# Merge review, round 3: mechanical check of merge 921e3160

## Checklist read

- `code-check-python.md`: in full.
- `code-check-r.md`: headings read by index line for the tools this review uses: 1 ("`identical()` on two reader results tests the reader, not the file"), 135 of 136 not read (no R code was written or run; md5s were taken from the files).
- `code-check-shell.md`: 7 headings read ("`git diff a..b` compares TIPS; a change on `a` shows up as the branch's", "git pathspec excludes: use the long form", "On this Mac `stat` and `date` are GNU, so the same flag letter means something else", "Git plumbing calls whose default answers a different question", "`grep -c` prints the count AND exits 1 when it is zero", "A failed `git fetch` leaves the comparison you make next reading stale refs", "`pipefail` fails `cmd | head -N | grep -q` on SIGPIPE"); 70 of 77 not read.
- `code-check-spatial.md`: 0 of 101 headings read (no spatial tool in this review).
- `code-check.md`: the prose of all fourteen H3s under `## Mechanisms` (evidence tables skimmed for the first three only); `## Rules that stand alone` and later not read.

Index, diff and changed files read from file.

## What was checked

1. **Clean three-way merge.** HEAD 921e3160's parents are ddbf6ec7 (branch tip) and e7e26f67 (`origin/main` when merged; `origin/main` has since moved to 3cfe19f1, #409). `git merge-tree --write-tree ddbf6ec7 e7e26f67` exits 0 and writes tree 36290d3f, equal to `HEAD^{tree}`. Merge base 873291cb, as stated. (Against today's 3cfe19f1 the tree differs only by #409's commits; `git merge-tree --write-tree HEAD origin/main` also exits 0, and #409 touches none of the branch's files: `data-raw/ecocat_links_check.py`, `data-raw/zotero_upload_check.py`, `scripts/0153-reports-to-zotero.py`, `scripts/README.md`, three `scripts/logs/rag/` logs.)
2. **Each side carries only the other's hunks.** The `+`/`-` lines of `git diff ddbf6ec7 HEAD` equal those of `git diff 873291cb e7e26f67`, and those of `git diff e7e26f67 HEAD` equal those of `git diff 873291cb ddbf6ec7` (only `index` lines differ, as they must for the two files both sides changed). The two files both sides changed, `CLAUDE.md` and `research/README.md`, pass the same test file by file.
3. **No fact stated twice in two forms.** Main's added lines (archive included) were grepped for the invariants the branch moved: `research/fig/`, `chinook_rearing_tuned.md`, `research/tuning/`, `checks.csv`, the stability-check column names, `tuning_report`, `0297`, `0298`, `0335`. The hits are in `planning/backlog.md` and archived review records, all inside dated `Verified:` passes or move descriptions ("not yet on `main`", "on its branch until it merges"), which state the state at their date and are not restatements of a description the branch changed. Main's `CLAUDE.md` hunk (the EcoCat paragraph) and `research/README.md` hunk (the `stream_temperature.md` row) share no fact with the branch's hunks in those files. On the merged tree the only references to `research/fig/chinook_rearing_tuned*` are the branch's own `scripts/0297` and `scripts/0298` comments and write paths, unchanged by main.
4. **md5 pins.** Every `all` pin in `research/tuning/chinook_rearing.md`'s provenance table (18 files: the tune and compare tables, `inst/method/checks.csv`, `inst/method/settings.csv`, `R/tuning_report.R`, `R/checks_register.R`, `R/rows_md5.R`, `data/compare/floodplain.csv`, `data/tune/flow_window/ch_rear_verdict.csv`, `inst/vignette-data/chinook_rearing.rds`, the block) matches `md5 -q` on the merged tree. Main changed no file under `data/`, `inst/`, `R/`, `tests/`, `vignettes/`, nor `DESCRIPTION` or `NEWS.md`, so no bundle, row-subset pin or test pin can have moved; no branch code or test reads a file main changed (`research/README.md`, `research/stream_temperature.md`, `CLAUDE.md`, `scripts/README.md`, `planning/backlog.md`).

## Clean

No issues found.
