# Code check of #449's branch, round 3

## Checklist read

- code-check-python.md: in full.
- code-check-r.md: 16 of 136 headings: "`on.exit()` at a script's top level", "A `data-raw/` script must load the
  source tree", "Regenerated binaries churn git", "Tests that silently do not run", "testthat counts an uncaught
  error", "A `skip_if_not()` skips only its own block", "`expect_gt()` and friends take no `info`", "`R CMD build`
  ships every top-level directory", "`$` on a list partial-matches", "Under `R CMD check`", "`dbConnect(SQLite(),
  path)` CREATES the file", "`vapply(..., USE.NAMES = FALSE)`", "A `pkg::` call in a test",
  "`system2(stdout = TRUE)`", "`load_all()` refuses an installed dependency", "`load_all()` runs every `.R` file".
  The other 120 were not read. Long sections were cut at 3500 characters.
- code-check-shell.md: 4 of 77 headings: "`git diff a..b` compares TIPS", "git pathspec excludes", "`git checkout
  <path>`", "Git plumbing calls whose default answers a different question" (cut at 3500 characters). The other 73
  were not read.
- code-check-spatial.md: 6 of 101 headings: "An offset regex", "A reader that accepts a UTC offset", "A GeoPackage is
  a SQLite database", "The same leak reaches R and OGR SQL", "Restoring a GeoPackage", "sf and terra can link
  different GDALs" (long ones cut at 3500 characters). The other 95 were not read.
- code-check.md: 16 of 39 headings: the prose of every H3 under "## Mechanisms" (table rows skipped), "Documentation
  Staleness", "An assertion that matches an interpolated value". The other 23 were not read.

index, diff and changed files read from file

## Mechanism behind round 1's findings

- The two sentences: the prose states the outcome the change was made for ("the committed files match a rerun") while
  the code holds only one input to that outcome (the date literal). The bytes also depend on the rows, the builds and
  the database, so a sentence written from the issue's goal drops those conditions.
- The two home paths: text written for a private, one-machine reader (the resume block) was pasted into a tracked
  public file without the public sweep.

## Where the first mechanism reaches

| Place | What it claims | Verdict against the code |
|---|---|---|
| `0220` header, "SAME BYTES FROM TWO RUNS" | date does not move with a commit; same rows give same bytes on one build and database | Holds, conditions stated |
| same note, refusal sentence | uncommitted or untracked changes to the listed inputs are refused | Holds: matches `input_paths` and the `git status` call |
| `0220` comment above `script <-` | inputs committed; a workbook change shows in the content alone | Holds |
| `0220` comment at `st_write()` | one fixed date, so no commit moves it | Holds |
| `CLAUDE.md` above the marker | same two facts | Holds |
| `scripts/README.md` `0220` bullet | conditional same bytes | Holds. "git history does" say which code built the file: history gives the commit holding the file, which bounds the code; no record names the commit that ran. Not raised |
| `test-fiss_stamp.R` header and test name | the date alone, not the rows | Holds (round 1's rewording) |
| `NEWS.md` bullet | a commit that changes no row no longer puts the files out of step; date no longer says which code | Holds for the cause it names, the date (round 1/2 rewording) |
| `task_plan.md`, "Decided at the gate" | "A rerun matches at any commit" | Unconditional, and true of the date only. It reproduces the wording of option (a) as the owner was asked it, so it is a record. Not raised |
| `task_plan.md`, "Verification" | all five groups unchanged before and after an unrelated `R/` commit | Wider than what was run: `progress.md` and `findings.md` record one group after the commit, and the Phase 2 box asks for one. It is the plan's criterion, and the date being a literal gives the same result for the other four. Not raised; a PR body should quote the measured form |
| `task_plan.md` dirty-check and header items, `findings.md` acceptance, `progress.md` phases | what was guarded and measured | Holds |

## Outside the diff

Nothing tracked is made false. Searched `CLAUDE.md` above the marker, `scripts/`, `research/`, `R/`, `data-raw/`,
`tests/` and `inst/`. `0225`'s header and the `scripts/README.md` `0225` bullet describe `0225`'s own stamp, which is
unchanged and does not list `0220`'s script. The "`0220` stamps ... from the clock" lines in
`data-raw/fiss_effort_area_check.R` and `data-raw/fiss_seen_check.R` describe their baseline runs on older code, and
this diff does not change what was true there.

## Also checked

- `test-fiss_stamp.R` passes in a fresh clone of the branch head.
- `data-raw/public_sweep.py tree`: no hits.
- The `planning/active/progress.md` path replacement (round 1) holds.

## Clean

No issues found.
