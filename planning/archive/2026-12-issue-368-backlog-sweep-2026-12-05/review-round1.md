# Code-check round 1 — #368 backlog sweep 2026-12-05

## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of every H3 under `## Mechanisms` (A guard that fails toward pass; A fixture that cannot
  reach the failure mode; A proxy is not the property; Verification that reads its own output; A guard's scope, escape
  hatches, and remedies; A fix lands in one of two callers that share a harness; Restore the bug and prove the guard
  fires; A shared working tree, and what generators leave in it; A wrapper's exit is not the work; Zero-length, empty,
  and unset are three different things; The probe is broken before the world is; Written data outlives the fix;
  Serialization loses meaning silently; One fact derived twice), table rows skipped. Of the rules that stand alone,
  "Documentation Staleness" read; the other 30 headings not read (no code, secrets, spreadsheets or PDFs in the diff).
- code-check-r.md: no heading read (the diff has no R code); all headings unread.
- code-check-shell.md: no heading read (the diff has no shell code; `backlog_moves.sh` was only run); all headings unread.
- code-check-spatial.md: no heading read (no spatial code); all headings unread.

## What was checked, and how

- `backlog_moves.sh list`: every row parses; move 8 reads batches `13, 23, 46, 50` (3 + 1 + 2 + 1 = 7 issues, as its
  cell says) and move 32 `45, 51` (2 + 1 = 3 issues). Batch rows 50 and 51 carry the same seven cells as their
  neighbours.
- `backlog_moves.sh unplaced`: over the frozen set it prints only #368; over today's 81 open issues it prints #368 and
  #369, the deliberate provenance-only case.
- `backlog_moves.sh lanes` (exit 0): the only `CLASH` pair involving move 32 that is not already ordered before this pass
  is 30/32 on `research/README.md`, and move 32's `waits on` now names 30. 13, 25, 26, 27 and 28 against 32 are each
  ordered by their own `waits on`. `inst/NOTICE.md` clashes only between moves 25 and 26, matching #361's line.
- GitHub: PR #364 closed #263, #266, #267, #343; PR #363 closed #304, #307; PR #367 closed #331 (all merged
  2026-12-06 UTC). #275, #355, #359, #361, #365, #369 open; #361 carries `track:habitat-map`. #307's body records #275
  left unplaced at move 23's gate (2026-12-04). #177 and #345 bodies carry batches 50 and 51, and #345's waits sentence
  names move 30.
- Tree (`origin/main`): `R/compare_rules.R:167` passes `near_river_table` with no `near_river_lfid`;
  `R/known_spawning.R:112` passes `near_river_lfid = TRUE`; `DESCRIPTION` lists `fresh` with no floor. fresh 0.57.1
  installed, v0.60.1 the latest release. The six files batch 51 says name `research/grayling_habitat.md` are exactly the
  six `git grep` finds outside `planning/`.
- Private names: no host, credential path or client in the diff; the resume block's home-relative repo path is the
  form 40 archived planning files already carry.

## Findings

- **[severity: fragile]** planning/backlog.md:166-169 — the gradient track's line still reads "`research/fdis_export.md`
  is in moves 29 and 32" and "move 29's gate settles whether #322 or #266's fold of `research/fdis_export.md` goes
  first". This pass recorded #266 and #343 closed by PR #364 (lines 1000, 93) and updated the baselines track for #331,
  but left this sentence: move 29 has merged, and its plan settled the order (#266 folded first, #322 then adds to the
  folded file; `planning/archive/2026-12-issue-343-backlog-move-29-research-files-folded/task_plan.md:18`). A session
  starting #322 from this line would look for a gate decision that is already made and a move 29 that is done. The text
  predates this diff, but the build's go step (applying `GO-CLOSED`) is what made it false, and it is the one mention of
  a closed member's pending decision left in a track line. Suggested wording: "`research/fdis_export.md` is in move 32;
  move 29 folded it first (#266, PR #364), so #322 adds to the folded file".
  - **Rule:** code-check.md "Written data outlives the fix" ; code-check.md "Documentation Staleness"

Nothing else found: no row the parser misreads, no issue placed twice or nowhere, no false count or closure claim, and
no planning file contradicting `planning/backlog.md` beyond the historical "## The report" section the brief exempts.

index, diff and changed files read from file
