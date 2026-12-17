# Code-check round 1, branch review (#441)

## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of every H3 under `## Mechanisms` (14 headings, table rows skipped); under `## Rules that
  stand alone`, "Documentation Staleness". The other stand-alone, Security and Spreadsheets headings not read (the diff
  holds no code, config, credential, URL builder or spreadsheet).
- code-check-r.md, code-check-shell.md, code-check-spatial.md: no heading read; none names a tool, shape or pattern the
  diff uses (the diff is Markdown planning text only).
- index, diff and changed files read from file.

## Findings

- **[severity: fragile]** planning/backlog.md:287-288 and planning/backlog.md:300-301 — two clauses that name which
  moves edit a shared file still name move 25 as batch 36's carrier and omit move 54, which this branch made batch 36's
  carrier. The habitat-map track's #361 is "ordered against nothing but the moves that edit `inst/NOTICE.md` (moves 25
  and 26)": both are ticked, so the sentence now names no open move, while move 54 edits `inst/NOTICE.md` (batch 36's
  Touches, lines 818-821). The gradient track's #322 "runs beside none of" the moves that edit `CLAUDE.md`, listed as
  "13, 25 to 28 and 32": move 54 also edits `CLAUDE.md` (and `scripts/README.md`) and is not listed. The branch edited
  both paragraphs (lines 283-285 and 302) but not these clauses, so a session starting #361 or #322 reads that no open
  move shares those files with it. #361 and #322 are both open (checked 2026-12-17). Either add move 54 to both lists or
  say the lists name the moves as of an earlier pass.
  - **Rule:** code-check.md "Written data outlives the fix"

- **[severity: security]** planning/active/progress.md:22 and planning/active/progress.md:26 — the `### Resume` block
  carries a local checkout path (the machine's home-directory layout), the kind the repo's public sweep classes as
  `local_path`. `python3 -I data-raw/public_sweep.py tree` on this branch reports both lines (`local_path 2`), since
  `planning/active/` is held to that class; CLAUDE.md's "One discipline" says `planning/` carries no home paths from
  2026-10-16. `/planning-archive` moves the file under `planning/archive/`, which the sweep exempts, so the scan then
  passes, but the text stays public in the archive. Earlier sweep archives (#305's, #408's) carry the same block, so
  this is precedent rather than new to this branch; replacing the path with a repo-relative instruction ("from the
  repo's main checkout") before the archive removes it. The same scan's 5 `project_repo` hits on progress.md lines
  6 and 27-29 are the branch name matching the slug pattern, a false positive.
  - **Rule:** none

## Checked, no finding

- `backlog_moves.sh lanes` on a copy: rc 0; every CLASH on a pair with move 51-54 is settled by a `waits on` (27-54
  and 28-54 by move 54's 27, 28; 28-53 by move 28's 53); the rest were already in the file.
- `tick` on a copy for every open move (27, 28, 44, 51, 52, 53, 54): each ticks its batches cleanly, rc 0.
- `list`, `next` (`/planning-init #312`), `prwaits` (empty, as the plan says).
- Coverage: `unplaced` over today's 81 open issues names #442, #444, #447, #448, #449 (left for the next pass) and
  #454, #455, filed at 16:15 UTC on 2026-12-17, 17 seconds before the pass commit and after its re-list, so they are
  not in the `**Verified:**` line's list; the next pass places them. No other open issue is unplaced; #441 exempt.
- Frozen set (82) minus today's open = exactly the 11 issues under `## Closed and transferred`; each one's closing PR
  (GraphQL `ClosedEvent.closer`) matches the PR the file names: #445 (#287, #309), #443 (#412), #439 (#402, #403,
  #405), #446 (#419, #420, #430), #450 (#227, #310); every one merged.
- PRs #436, #439, #443, #445, #446, #450 merged; #366 open (`dirty`) and edits `scripts/0294-ch-mad-build.R`,
  `R/run_ledger.R`, `tests/testthat/test-run_ledger.R`, as batch 70 and the habitat-map text say. PR #439 edited
  `research/fdis_export.md`; PR #446 edited `scripts/0150-store.R`; PR #450 edited `inst/NOTICE.md` and `CLAUDE.md`.
- #451, #452, #453 open with the titles and bodies the drafts show (#452's and #453's updated for the merges); #431,
  #426-#429 open, #413 and #429 labelled `track:tuning-pages`; `umbrella.sh next knowledge#413` prints `NEXT #426`.
- #398 carries the #429 blocked-by line; #313 names move 53 (#452); #289 and #285 name move 54 (#453).
- `research/chinook_stream_size.md` and `research/thermal_requirements.md` still read `Verified: 2026-10-15`;
  `data/literature_evidence.csv` holds 1,304 data rows.
- No host, private repo name, credential path or client identifier in the diff's backlog.md text, findings.md,
  review-plan.md or task_plan.md, nor in #451-#453's bodies.
