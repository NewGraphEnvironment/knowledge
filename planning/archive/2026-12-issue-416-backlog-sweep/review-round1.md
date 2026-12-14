# Code-check round 1: branch `416-backlog-sweep-2026-12-14` (#416)

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all 14 H3s under `## Mechanisms`, tables skipped. Rules that stand alone, Security and
  Spreadsheets: none read, since no heading names a tool, shape or pattern in this diff (Markdown planning text only).
- `code-check-r.md`, `code-check-shell.md`, `code-check-spatial.md`: 0 headings read; none names a tool, shape or
  pattern this diff uses (no R, shell or spatial code changed).

index, diff and changed files read from file

## What was checked

- `backlog_moves.sh` `list`, `lanes`, `next`, `free` on the file: every row parses; `lanes` prints exactly the six new
  clashes the report names (8–49, 27–49, 38–49, 44–46, 44–49, 46–49), each ordered by a wait; no `UNKNOWN`.
- `tick` on a copy for #413, #412, #411, #414, #395, #398, #310: each ticks its row and its batch checkbox.
- `unplaced` against the 86 issues open now: only #416 (the pass's own), #419 and #420 (left for the next pass).
- #372, #373, #375, #376, #382: closed, each by PR #418 (closing event's closer), merged 2026-12-14.
- New members' titles, filing dates and comment counts (#411–#414, #417: none); PR #410 merged before #413 was filed.
- Every Touches path exists, bar the three marked "a new".
- `research_check.sh`: the four flags and word counts as stated (5,913; 3,159; 2,226; 4,903).
- Evidence table: 38 rows with `variable` in `instream_flow`/`depth`/`velocity` at data rows 1146–1304 (GR 33,
  FISH 5); `data/flow_members.csv` 26 rows; the research file's header says 40.
- `research/bull_trout_tuned.md` and `research/habitat_thresholds_tuned.md` references as batch 65 states; batch 13
  (move 8) touches `data-raw/vignette_chinook.R` and `tests/testthat/test-tune_repick.R`; batch 39 (move 27) the
  settings register and bundle test; batch 57 (move 38) `data-raw/README.md`; batch 35 (move 25)
  `data/coho_additions.csv`; batches 56/57/62 `data/fiss_bcfishobs_class.csv`.
- #395 title and body, #398, #310 and #414 bodies match task_plan.md's "Umbrella bodies" text.
- The public sweep's `tree` scan run on a scratch clone at `d18f13c3`, `81ced794` and the branch head.

## Findings

- **[severity: bug]** planning/backlog.md:156 and planning/backlog.md:1404 — the scan's hit count is wrong: both say
  the tree scan "reports 52 hits in 17 tracked files", but `public_sweep.py tree` at `d18f13c3` (and at `81ced794`)
  prints `-- db 1, host 33, private_repo 12, project_repo 5`, which is 51 hits in 17 files; line 1404's own breakdown
  (33 + 12 + 5 + 1) sums to 51. The 52 appears to count the scan's "generated CLAUDE.md conventions" summary line as a
  hit. The same 52 is in planning/active/findings.md:33 and planning/active/task_plan.md:54 (and the plan review's
  Acceptance 1 corrected the file count but kept it). Matters because batch 67's acceptance is "each of the scan's
  hits" triaged, and its plan will count against a number the scan never prints.
  - **Rule:** code-check.md "One fact derived twice"

- **[severity: bug]** planning/backlog.md:1411–1412 — "The scan reported the same hits again at this pass, so the
  recurrence rule puts this move first." The file does not put it first: move 48 is the 48th row, after free moves 38,
  39, 45, 46 and 47, and `backlog_moves.sh next` prints `/planning-init #394`. The recurrence rule (the sweep skill)
  promotes an issue to the top of the report's ranked list, which is where task_plan.md puts it ("Ranked top three",
  1). A reader following the file's own "How to use" (take the first unticked, unwaiting move) will not start it
  first, so the sentence claims an order the table does not hold; say "first in this pass's ranked list", or reorder.
  - **Rule:** none

- **[severity: security]** planning/active/progress.md:13 and planning/active/progress.md:17 — the `### Resume`
  block names a path under the home directory (a `local_path`-class value). The repo's CLAUDE.md holds `planning/`
  written since 2026-10-16 to "no home paths", and the archived sweep's `tree` scan holds `planning/active/` to that
  class: at the branch head it reports `local_path 2` on exactly these two lines (the scan's five new `project_repo`
  hits on the same file are the branch name `416-backlog-sweep-2026-12-14` matching the slug pattern, a false
  positive, not a leak). The block is written by the park step, and earlier December archives carry the same
  lines, so the lasting fix is in the skill that writes it; here, reword the two lines before the archive (after
  which the scan no longer sees them).
  - **Rule:** none
