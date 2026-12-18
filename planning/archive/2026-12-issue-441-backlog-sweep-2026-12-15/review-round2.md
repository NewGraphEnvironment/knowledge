# Code-check round 2, branch review (#441)

## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of every H3 under `## Mechanisms` (14 headings, table rows skipped); under `## Rules that
  stand alone`, "Documentation Staleness". The other stand-alone, Security and Spreadsheets headings not read (the diff
  holds no code, config, credential, URL builder or spreadsheet).
- code-check-r.md, code-check-shell.md, code-check-spatial.md: no heading read; none names a tool, shape or pattern the
  diff uses (the diff is Markdown planning text only).
- index, diff and changed files read from file.

## Clean

No issues found.

## Checked, no finding

- Round 1's fixes (commit 605142cb): the #361 clause (backlog.md line 288) now names move 54 as the open move editing
  `inst/NOTICE.md`; every other batch whose Touches line names `inst/NOTICE.md` (8, 27, 35, 37, 51, line 1108's citation
  list) is in a ticked move, so the list is complete. The #322 clause (line 301) names move 54 among the moves editing
  `CLAUDE.md`; the open moves whose Touches name `CLAUDE.md` are 27, 28 and 54, all listed. Moves 51 to 53 name their
  `CLAUDE.md` and research README line edits in words, which the file's own convention leaves unordered.
  `progress.md`'s resume block carries `<repo>`, no home path.
- Same kind elsewhere: every remaining mention of move 25 as batch 36's carrier, or of moves 26, 43, 46, 47, 50 as open
  or in flight, sits in a ticked move's section (batches 54, 58, 64, 67, 65), in a `**Verified:**` paragraph at its read
  date, or is explicitly historical; batch 68 (move 49) still waits on move 44, which waits on #429, so the tuning-pages
  track is ordered before it transitively; #329 comes after #322, which comes after move 52, so its order holds.
- Parser on a copy (the skills repository's `backlog_moves.sh`): `list` rc 0, 54 rows parsed, move 54 `open P 26, 27, 28 opus`; `lanes`
  rc 0, the clashes on new rows (27-54 `CLAUDE.md`; 28-54 `CLAUDE.md`, `scripts/README.md`; 28-53
  `data/zotero_attachment_verdicts.csv`) each settled by a `waits on` cell; `tick` of every open move (27, 28, 44, 49,
  51, 52, 53, 54) ticks its batches cleanly; `free` names #312, #451, #431, #452; `next` `/planning-init #312`;
  `prwaits` empty.
- Coverage: frozen set (82) minus today's 81 open issues is exactly the 11 under `## Closed and transferred`; `unplaced`
  over today's open issues names only #442, #444, #447, #448, #449 (named as left for the next pass) and #454, #455
  (accepted, filed after the re-list).
- GitHub: PRs #436, #439, #443, #445, #446, #450 merged; #366 open and edits `scripts/0294-ch-mad-build.R`,
  `R/run_ledger.R`, `tests/testthat/test-run_ledger.R`; PR #446 edited `scripts/0150-store.R`, `R/run_ledger.R` and its
  test; PR #439 edited `research/fdis_export.md`; PR #450 edited `inst/NOTICE.md` and `CLAUDE.md`. #451, #452, #453 open
  with titles matching their rows; #453's body says move 54 runs after moves 27 and 28 with move 26 merged, matching
  the row; #289 and #285 name move 54 (#453); #398 carries the #429 blocked-by line; #413's Members table lists
  #436, #426 to #429 in the track paragraph's order; cred's open issue on a skipped missing file exists (filed
  2026-12-15).
- Premises still true on `origin/main`: `data/literature_evidence.csv` 1,304 rows, no `temperature`, `air_temperature`,
  `degree_days` or `fish_length` row after data row 1151.
- Public text: no host, home path, credential path, client identifier or private-repo link in the added lines;
  `data-raw/public_sweep.py tree` reports only the accepted `project_repo` hits on the branch name in progress.md. The
  bare name of the skills repository in findings.md's errors table matches earlier sweep archives and is no link or `name#N` (reworded in words before the PR opened).
