# Task: Triage public_sweep.py tree hits in tracked data/*_additions.csv and crate references (#411)

**If we do it:** the public sweep's tree scan reads clean again, so a new hit in a future branch stands out. **If we never do:** every run of the sweep reports the same old hits, and a real new identifier can hide among them.

While checking #232's branch with the #56 archive's `public_sweep.py tree`, the scan reported hits in files outside that branch's diff: matches on the host and project-repo patterns in some tracked `data/*_additions.csv` files, and matches on references to the `crate` package. None were in #232's files, and they were not investigated.

## Decided at the gate

No plan gate in this pane: explored and drafted here, parked for the coordinator's plan gate. Everything below
was measured on `origin/main` at 160d6046 (2026-12-14, `python3 -I planning/archive/2026-10-issue-56-public-flip/public_sweep.py tree`:
51 hits in 17 files: db 1, host 33, private_repo 12, project_repo 5, exit 1; 52 in 18 at the resume, below; the generated-conventions line is reported, not failed).

- **Every hit is a false positive; none is a real identifier, so nothing is removed from a tracked file and no history is rewritten.**
  Each hit was read at its line (`findings.md`, "Triage"):
  - `host` (33): `m1` as a code identifier: a model object in `tests/testthat/test-tune_score.R` (23), a run-id fixture string in
    `tests/testthat/test-parent_read.R` (5), a segment-measure column alias and variable in `data-raw/segment_flow_resolution_check.R` (5).
  - `private_repo` (12): `NewGraphEnvironment/crate` and `crate#N` in `DESCRIPTION`, five R files, two `data-raw/` scripts, one test and
    `research/run_archive.md`. `crate` is public (`gh repo view` read 2026-12-14), so it leaves the sweep's private list. The other ten names stay (all private, same read).
  - `project_repo` (5): file names `data/rag/pdf/bull_trout/salmo_scoping_2015.pdf` and `.../kl_workshop_2018.pdf` in the `pdf` column of
    `data/bull_trout_additions.csv` (two public third-party reports), and the slugs `interior-fraser-2026`, `white-sturgeon-2024`,
    `white-sturgeon-2014` inside canada.ca page URLs in `data/coho_additions.csv` and `data/sturgeon_additions.csv`.
  - `db` (1): `63333` is a `fish_observation_point_id` value in `data/fiss_bcfishobs_class.csv`, not a port.
- **An allowance is a (file, whole delimited token) pair, never a whole-file or whole-pattern exemption.** The token is the run of non-space,
  non-quote, non-comma characters around the match, not the matched text alone: the project-repo pattern matches only the last two words and the year,
  so a prefixed slug (`<client>-` before an allowed one) would keep the same matched text and hide (the Plan review reproduced it). A different token on
  a hit line, or the same pattern in another file, still reports. The three `m1` files, the five project-repo tokens and the two `63333` are the only allowances (ten pairs); `crate` is removed from the pattern.
- **Where the script lives (owner's answer at the plan gate, 2026-12-15, option a):** it moves to `data-raw/public_sweep.py`: a tracked tool
  path outside the package tarball, `CLAUDE.md` points at it, the sweep exempts its own path, and the archive keeps no second copy to drift.
- **Resume re-check, 2026-12-15 (main merged at fd3ece4f):** the hits moved to 52 in 18 files (db 2, host 33, private_repo 12, project_repo 5):
  main added `data/fiss_bcfishobs_class_20261208.csv`, a dated copy of the class table (#384) holding the same `63333` row, so `63333` is allowed
  in it as well (ten pairs, not nine). `DESCRIPTION` still holds one `crate` line; `CLAUDE.md`, `data-raw/README.md` and `planning/backlog.md`
  moved only by other issues' text, and the lines this plan edits are where it expects.
- **The nine hits in `CLAUDE.md`'s generated conventions stay reported, not failed:** they are fixed at their source in the skills repository,
  never in place, and this issue neither edits them nor files anything about them here.
- **No CI test is added.** The sweep also reads GitHub text and commit messages through `gh`, and a test over `tree` alone would fail a branch
  for a false positive; the owner runs it at a review. The verification is the mutation table in Phase 3, recorded in the archive README.

## Phase 1: Fix the sweep's patterns and allowances

- [x] Before building: re-read this plan's `## Open decisions` and the issue body's last `### Answered at the plan gate` subsection; record the owner's answer to decision 1 here and move it out of that heading (the last one out takes the heading with it)
- [x] `git mv planning/archive/2026-10-issue-56-public-flip/public_sweep.py data-raw/public_sweep.py`; its usage line names the new path
- [x] In the script: drop `crate` from `PRIVATE_REPOS`; add `ALLOWED`, a set of (file, whole delimited token) pairs (the three `m1` files, the five project-repo tokens as the whole file name or URL the column holds, the two `63333`; `findings.md`'s triage table is the list); make `tree()` take every match on a line (`finditer`, not `search`), widen each to its delimited token, and report the line unless every match's token is allowed
- [x] The script's self-exemption (`f == "planning/active/public_sweep.py"`) names `data-raw/public_sweep.py`. It is a whole-file exemption of the tree scan (as `EXEMPT_FILE` and the exempt prefixes are), accepted because the script must spell its own patterns (unmodified, it reports 17 lines against itself): a line added to it is read at review, never scanned

## Phase 2: Point the documentation at it

- [x] `CLAUDE.md`: the public-discipline paragraph names `data-raw/public_sweep.py` (not "the #56 archive's"), and says in one clause that an allowance is a (file, text) pair, so a new hit in an allowed file still shows
- [x] `planning/backlog.md`'s move 48 entry names the script under `**Touches:**`: point it at `data-raw/public_sweep.py`
- [x] A short entry for the sweep in `data-raw/README.md` (what it scans, how to run it, that an allowance is a pair)
- [x] Search the tracked tree outside `planning/archive/` for `public_sweep` once more; the #56 archive's README, task plan and reviews (about 40 files cite the old path) are left as they were, and this issue's own archive README says the script moved

## Phase 3: Verify (a mutation table, in a scratch repository)

- [ ] `python3 -I data-raw/public_sweep.py tree` exits 0 with `-- no hits` (the generated-conventions line is reported, not failed). While the plan files are in `planning/active/` it reports their lines that spell the allowed slugs (that directory is still held to the project-repo class; the Plan review reproduced 7 hits): so run it before archiving and expect exactly those, then again after `/planning-archive` and require exit 0
- [x] In a scratch `git init` copy of only the files the allowances name, each of these makes `tree` exit 1 with exactly the planted hit, and each is run once with the allowance restored to show the exit goes back to 0:
  `crate` put back into `PRIVATE_REPOS` (the crate lines return); one allowance deleted (each of the ten pairs, one at a time, its hits return); an `m4` token added on a line of an allowed `m1` file; a prefixed slug (`<client>-` before an allowed slug) in the sturgeon additions table; the allowed slug with a changed year in the bull-trout additions table; `m1` in a non-`.csv` file not on the allowance list (`.csv` is exempt from the host class, so a `.csv` plant proves nothing); a line added to the script itself is not reported (the accepted self-exemption, stated in the table, not a pass)
- [ ] Record the table, the before/after count (52 hits to 0) and the command in this issue's archive README, under `Measurement`, and, described in words that spell none of the allowed tokens, in the PR body (the sweep's `github` mode has no allowances and would report them there); note there that `crate` leaving the shared pattern list also covers the `github`, `commits` and `history` modes, which read the same list and are not run here (`crate` is public)

## Owed at the end (reported, done after merge)

- [ ] Report to the owner that the generated conventions' nine hits remain, fixed in the skills repository; nothing is filed from here

## Validation

- [ ] Tests pass (`devtools::test()`; nothing under `R/` changes, so the test run is a no-regression check)
- [ ] `/code-check` clean (each commit, or once over the branch with `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion
- [ ] The PR body says `Closes #411`; no `Bump:` line, since no package code or documentation page changes
