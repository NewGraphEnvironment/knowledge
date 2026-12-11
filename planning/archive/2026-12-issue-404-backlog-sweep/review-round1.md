# Code check, round 1: #404's backlog pass (`git diff origin/main...HEAD`, base 7fc08aec)

## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of every H3 under `## Mechanisms` (all fourteen), table rows skipped; 0 other headings read
  (the diff is Markdown planning text only, so no standalone rule's tool or shape applies).
- code-check-r.md: 0 headings read, none named a tool, shape or pattern this diff uses (no R code changes).
- code-check-shell.md: 0 headings read, same reason (no shell code changes; the parser was run, not edited).
- code-check-spatial.md: 0 headings read, same reason.

## What was checked, and held

- `backlog_moves.sh list`: all 44 rows parse as seven-cell rows; moves 42, 43 and 44 parse with batches 61, 62 and 63.
- Tick on a copy for every open move (14): each prints `TICKED` with nothing on stderr.
- `lanes` (with `BACKLOG_ROOT`): the new clashes are 13–44, 27–44, 28–42, 36–42 and 38–43, none `UNKNOWN`; each is
  honoured by a `waits on` edge (44 on 13 and 27; 28 and 36 on 42; 43 on 38), and every edge the new prose promises
  is in the table (8 on 43; 28 and 36 on 42; 39 on 35; 43 on 38; 44 on 13 and 27), with none the prose lacks.
- `unplaced` against the frozen set in `findings.md` (86 issues) and against today's open list (86): only #404, the
  sweep's own issue. Frozen vs open now differs only by #383 (closed 2026-12-07 14:10Z, after main 0fffcb4c, so
  "closed since the report" holds; PR #401 merged) and #405 (this pass's umbrella).
- `prwaits`: none.
- Counts: move 39 (3 issues) = batch 58's #385, #318, #397; move 42 (1) = #399; move 43 (2) = #402, #403; move 44
  (1) = #398; the Order rows' issue counts agree.
- Issue numbers: #395, #397, #398, #399, #402, #403, #405, #177, #313, #374, #322, #277, #90, #211, #232, #382, #394
  resolve to the subjects the prose gives; #405's and #395's bodies carry the batch headings and member tables; #177,
  #313 and #374's bodies carry the new waits.
- Premises re-run: `DOC_RE` at `0153`:78 (xls before xlsx, doc before docx, no terminator); `0220`:362 writes with
  `delete_dsn = TRUE` and no `OGR_CURRENT_DATE`, `0225`:172–173 pins it; `data/fiss_site_species.csv` holds 51767:8
  twice, electrofishing and visual observation above water, `n_caught` 7 each; `data/fiss_evidence.csv` holds 21 rows
  by an observation method (13 + 6 + 2) and 58778:3 GR with `n_caught` 2; the Step 2 pattern in `findings.md`
  reproduces 24 rows, 19 at 10 sites in COTR, PINE and UPCE, five of them "No Fish Caught"; move 35's branch's `peace`
  build log reads "Skipped 17 PDF(s)" and writes `data/peace_members.csv`; move 13's branch holds `R/tuning_report.R`,
  `data-raw/tuning_reports.R` and `tests/testthat/test-tuning-report.R`, none on `main`; every path in batch 61's,
  62's and 63's Touches that is not named as new or as move 13's exists on `main`; batches 38 and 39 both touch the
  chinook article.
- Stale statements: the 2026-12-07 `**Verified:**` paragraph's research-file clause (#383, batch 60) is closed by its
  own trailing go clause; nothing else in the new prose is stale against move 41's tick or PR #401.
- `planning/backlog.md` passes soul's `public_leak_scan` with no hit.

## Findings

- **[severity: security]** `planning/active/progress.md`:13 and :17 — a local filesystem path (kind: a home-directory
  checkout path) in the resume block. The repo's `CLAUDE.md` says `planning/` carries no home paths from 2026-10-16,
  and the #56 `public_sweep.py` holds `planning/active/` to its `local_path` class, whose pattern matches both lines
  (soul's `public_leak_scan` reports `local_path` at 13 and 17 too). No file outside `planning/archive/` on `main`
  carries it today; this branch adds it to tracked public text. Rewrite both lines relative to the repo root (or drop
  the `cd`) before the PR.
  - **Rule:** none

- **[severity: fragile]** `planning/backlog.md`:1265 (batch 63) — the step owed by move 8 ("move 8's promotion reruns
  the figures with the pages wherever this move lands first") is written only in batch 63. Move 8 and move 44 are
  `FREE` in `lanes` and neither waits on the other, so either can land first, but none of move 8's own sections
  (batches 13, 23, 46, 50) nor #177's body names move 44, #398 or the figure redraw. The same holds for move 43's
  evidence change in the file: batch 46 (:908) names move 38's change to the evidence recipe that the build "waits on
  ... and carries", but not move 43's, which only batch 62 (:1235), the table edge and #177's body record. Whoever
  plans move 8 from its batch sections misses the figure redraw if move 44 merges first, and its promotion then fails
  the figure-age test batch 63 adds. Add a line to batch 46 (or 13) and to #177's body naming move 43's evidence change
  and move 44's figures.
  - **Rule:** none

index, diff and changed files read from file
