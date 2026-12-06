# Code-check round 2 (branch, #377)

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all 14 H3s under `## Mechanisms` (table rows skipped). Under `## Rules that stand
  alone`, `## Security` and `## Spreadsheets and PDFs`, none read: no heading names a tool, shape or pattern this diff
  uses (the diff is Markdown planning text and one table a shell parser reads).
- `code-check-shell.md`: "`git diff a..b` compares TIPS; a change on `a` shows up as the branch's" and "A failed
  `git fetch` leaves the comparison you make next reading stale refs" (the merge check rests on both); the other
  headings not read, as the diff uses none of their tools.
- `code-check-r.md`: no heading read; the diff holds no R.
- `code-check-spatial.md`: no heading read; the diff holds no spatial code.

Index, diff and changed files read from file.

## What was checked

- Parser, on the branch's `planning/backlog.md`: `list` (37 rows, moves 35 to 37 open with lanes W, W, X and waits-on
  `33, 34`, `35`, `—`; move 11 `10, 34, 36` and move 28 gaining `35, 36`), `free` (#345, #357, #358, #369), `next`
  (#345, since move 30 is now ticked), `prwaits` (nothing), `lanes` (rc 0, no UNKNOWN; the seven pairs with moves 35
  and 36 are 11-36, 28-35, 28-36, 33-35, 34-35, 34-36 and 35-36, each settled by `waits on` directly or through move
  35; move 37 clashes with nothing). `tick` on scratch copies for #382, #374 and #369: each flips its row and ticks
  its batch's carry line (52 and 53; 54; 55). `grep -c '#9001'` is 0. `## Order` rows 52 to 55 have the table's
  seven cells.
- `unplaced`: against the frozen set (87 issues) prints only #377. Against the live open list (90) it prints #377
  and #380, #381, #383, #384, #385, all filed after the report (#385 at 17:57 UTC, after the pass's commit); #264,
  #292 and #344 are in the frozen set and now closed.
- The merge: `origin/main` (fetched) is still the merge base 1d05bd41, and `git diff origin/main HEAD --
  planning/backlog.md` removes only the old move 11 and move 28 rows, which the branch rewrote. Move 30's tick (row
  and batch 43's carry line with PR #378) is intact.
- The #264/#292/#344 closed line: all three closed 2026-12-06 17:49 UTC, `completed`; PR #378 merged at 17:49:22 and
  its closing references are exactly #264, #292 and #344, which were batch 43's members and move 30's umbrella.
- The #371 line: #301's #219 row reads `#365 merged` in its waits-on cell with the note in the piece cell; #177, #180
  and #232 carry no labels; the move umbrellas filed since (#309, #310, #312, #313, #342, #343, #345, #357, #358,
  #382) carry no `umbrella` label; #371 is open with its closure comment.
- Batches 52 to 55 against #372 to #376 and #369: counts (29 report ids, 20 `fraser`'s, 8 skipped; 283 to 272; 117
  `peace` documents; nine extent collections; five `pine` keys) and the scripts named match the bodies; each Touches
  line holds every repo file its members say they edit (#369's `research/README.md` row is a line edit, which the
  rule in the file's tracks paragraph and batch 48 leave off Touches). Batch 55's three blocks and the extractors that
  hold them (`^### ` start, end at the next `##`/`###`) are as `origin/main`'s two scoring scripts read them; the
  three `data-raw/parameter_sets_*.R` scripts and `research/habitat_literature.md`'s "Spawning" citation exist.
- Planning files: progress.md's counts (89 open against 87 frozen at 17:45 UTC; #380/#381 new, #383 filed by the pass)
  and the round-1 entry agree with the issue timestamps and the git log; task_plan.md's ticked boxes match the
  commits and issue edits, and the unticked ones (code-check, archive, PR, Validation) are not yet done.
- Public text: no host, machine name, port, credential path, home path outside `~`, client or project identifier,
  or private-repo link in the added lines.

## Clean

No issues found.
