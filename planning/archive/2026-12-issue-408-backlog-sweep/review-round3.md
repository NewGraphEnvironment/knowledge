# Code-check round 3 of #408's backlog pass (2026-12-12)

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all fourteen H3s under `## Mechanisms` (table rows and evidence blocks skipped). Of
  `## Rules that stand alone`, `## Security` and `## Spreadsheets and PDFs`, none read: no heading there names a tool,
  shape or pattern this text-only diff uses (19 headings not read).
- `code-check-r.md`, `code-check-shell.md`, `code-check-spatial.md`: no heading read. The diff holds no R, shell or
  spatial code, and every index heading in them names a tool or pattern the diff does not use.

## Clean

No issues found.

What was checked, on the branch at 81afce7b (`origin/main` still at 5d9d1a74 after a fetch, so nothing has landed
since the merge):

- **Batch 64's list of moves that also edit `CLAUDE.md` and `scripts/README.md`** ("moves 25 to 28, 35 and 36"). Each
  named move was checked against its batch sections in the file:
  - Move 25 (batch 36) names both files on its Touches line.
  - Move 26 (batch 37) and move 27 (batch 38) name `CLAUDE.md`.
  - Move 28 (batch 40) names both.
  - Move 35 (batch 53) names both in words ("the instructions file's lines", "`scripts/README.md`'s store build lines").
  - Move 36 (batch 54) names both in words.
  
  So every member named holds, and move 13, merged in PR #410, is gone from the list. No other open move's Touches line
  names either file. The section's instruction, that whichever merges second merges `main` in, holds for any pair.
- **The parser, run on a copy** (`BACKLOG_ROOT` set, the published `backlog_moves.sh`):
  - `list` reads move 45 as `open`, lane W, waiting on `42`, model `sonnet`. Move 36 reads `35, 40, 42, 45`, and move 28
    ends `40, 42, 45`.
  - `free` prints #382, #394 and #407. `prwaits` is empty.
  - `lanes`, diffed against the file at 5d9d1a74, adds only `CLASH 28 45` and `CLASH 36 45`
    (`scripts/0153-reports-to-zotero.py`), plus `FREE` lines naming move 45. It prints no `UNKNOWN`.
  - `tick '#407'` flips row 45 to `done:` and ticks batch 64's carry line, and nothing else. Ticking moves 35, 36 and 38
    in turn ticks only their own batches.
  - `unplaced` over the 87 lines of findings.md's `## Frozen set` prints only #408.
  - The Order table's header and rows 46 and 64 each have 7 cells.
- **The 2026-12-12 `**Verified:**` paragraph.** At e7e26f67, `DOC_RE` (line 78) had no terminator after the extension
  alternation. `sort_reports()` sends a one-parent report whose parent holds a file to `filed`, and sends a
  several-parent report to `ambiguous`, so "sets aside every report whose parent holds a stored file" is right. The
  counts 51 + 22 + 13 + 1 come to the 87 the paragraph names. Current issue states: #399 closed, and #407, #408, #411
  and #412 open.
- **Batch 46, Order row 46 and move 8's state cell, against #348's comment of 2026-12-11** (read from GitHub). They
  agree with it on four points:
  - wet's annual pick joins by `linear_feature_id`.
  - No link bundle yet reads wet's discharge with the main-stem fill on the minimal network.
  - The retune picks between `default`'s method table (every group on `cw`) and `default_tuned`'s (every group on `mad`).
  - The blended build is merged and not uploaded, and moves the pick at 10,656 segments.
  
  The new text names no other repository's issue by number.
- **Public text.** The added lines hold no cross-repo `name#N` other than `knowledge#408` in progress.md's resume block,
  and no host, machine, credential path or absolute home path.
- **PWF against the log.** `git log --first-parent e7e26f67..HEAD` shows the baseline, the draft note, the merge, the pass
  commit, round 1, the merge of `origin/main` and round 2. That matches progress.md's Phase 1 entry and the ticked boxes.

## Notes (not findings)

- Move 38's batch 56 says it may change "a line of the instructions file if `data/fiss_site_species.csv` gains a column".
  Batch 64's list of moves editing `CLAUDE.md` does not name move 38. The edit is conditional and only a line edit, and
  the list's instruction (whichever merges second merges `main` in) covers it anyway, so nobody would act differently.
  The next pass may add it if move 38's plan makes the edit.

index, diff and changed files read from file
