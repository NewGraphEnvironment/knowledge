# Code-check round 2 — #368 backlog sweep 2026-12-05

## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of every H3 under `## Mechanisms` (all fourteen), table rows and evidence blocks skipped;
  of the rules that stand alone, "Documentation Staleness" read; the other headings not read (no code, secrets,
  spreadsheets or PDFs in the diff).
- code-check-r.md: no heading read (the diff has no R code); all headings unread.
- code-check-shell.md: no heading read (no shell code in the diff; `backlog_moves.sh` was only run); all headings unread.
- code-check-spatial.md: no heading read (no spatial code); all headings unread.

index, diff and changed files read from file

## What was checked

- Round 1's fix (planning/backlog.md:166-169): `lanes` puts `CLAUDE.md` in exactly moves 13, 25, 26, 27, 28 and 32
  among open moves, matching "moves 13, 25 to 28 and 32"; the only open move whose Touches name
  `research/fdis_export.md` is 32 (batch 45, line 824), matching "is in move 32"; PR #364 closed #266. The fix holds.
- Enumeration: `grep -nE` over planning/backlog.md for moves 23 and 29, #263, #266, #267, #275, #304, #307, #331, #343
  and "in flight". Every hit outside **Verified:** paragraphs, ticked batch sections and Order rows of ticked batches
  read: lines 162, 771, 816, 868, 957, 969, 972 order work after move 23 or 29 (met, true); 890 ("the quote checks of
  moves 29, 30 and 31 run on whichever copy is on `main` when they run") stays true; 148 (#331 done in PR #367),
  151-153 (#365 in flight: it carries `in-flight`), 974-977 (#275 single), 1000-1002 (closures) are correct. One hit is
  false (below).
- GitHub: PR #363 closes #304, #307; PR #364 closes #263, #266, #267, #343; PR #367 closes #331 (all merged
  2026-12-06). #275, #355, #359, #361, #365, #369 open; #361 labelled `track:habitat-map`.
- `backlog_moves.sh list` parses every row (move 8 batches 13, 23, 46, 50; move 32 45, 51; waits 23, 29, 30).
  `unplaced` over the frozen 87 prints only #368; over today's open issues, #368 and #369 (the accepted provenance-only
  case).

## Findings

- **[severity: fragile]** planning/backlog.md:906 — batch 49's section (open, move 34) still says "The move waits on
  move 23, in flight, whose branch edits `scripts/0280-literature-verify.R`". Move 23 merged in PR #363 (2026-12-06),
  which this pass records at lines 134 and 1001, so "in flight" and "whose branch" are now false: the edit to `0280`
  is on `main`, and batch 48's #337 rewrites `main`'s copy. It is the same mechanism round 1 named (the go step's
  `GO-CLOSED` recorded moves 23 and 29 as done without sweeping prose that treats them as pending), and the only
  remaining live sentence that names a merged move as in flight. A session planning move 34 from this section would
  look for a branch that no longer exists. Suggested wording: "The move came after move 23 (PR #363), which edited
  `scripts/0280-literature-verify.R`, which batch 48's #337 rewrites, and the instructions file." (#358's body, line 3,
  says "waits on move 23 (#307), whose branch edits ..."; not a planning file, but the same staleness if the build
  edits umbrella bodies to match.)
  - **Rule:** code-check.md "Written data outlives the fix"; code-check.md "Documentation Staleness"

Nothing else found: no row the parser misreads, no issue placed twice or nowhere, no false count, closure or `waits
on`, no private name, and no planning file contradicting `planning/backlog.md` beyond the historical "## The report"
section the brief exempts.
