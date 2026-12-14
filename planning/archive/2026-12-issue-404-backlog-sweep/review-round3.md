# Code-check round 3 of #404

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of every H3 under `## Mechanisms` (14), with `|` rows and evidence blocks skipped. No
  heading under "Rules that stand alone", Security or Spreadsheets and PDFs names a tool or shape this diff uses (it
  is Markdown only), so none of them was read.
- `code-check-r.md`, `code-check-shell.md`, `code-check-spatial.md`: no heading's index line names a tool, shape or
  pattern this diff uses (no R, shell, SQL or spatial code changes), so none was read (0 read, all skipped).
- index, diff and changed files read from file.

## Mechanism

The sweep writes an edge or an owed step in `planning/backlog.md` in one of three places: a Moves row's `waits on`
cell, a batch section's prose, or prose outside the table (the track paragraph, the `## Singles` lines). It then edits
issue bodies from a recalled list of "the moves whose rows changed". The two lists (orders written in the file, bodies
edited) agree only for orders that live in a `waits on` cell of a row the pass already edits. An order written only in
prose, or in a body the pass edited for another reason, is not on the list. Round 1 (the owed step between moves 8 and
44, written only in batches 62 and 63) and round 2 (#398's waits, in the cell but not the body) were both that kind of
order. The set below comes from the diff (`git diff 7fc08aec...HEAD -- planning/backlog.md`): every changed or new
`waits on` cell, every new edge in it, and every added line matching "waits on", "after move", "carries", "redraw",
"first", "before" or "one after". Bodies were read live on 2026-12-11.

## Enumeration

| # | edge or owed step (file line) | kind | waiting/owing issue: its body names it? | other end: its body names it? | verdict |
|---|---|---|---|---|---|
| 1 | move 8 waits on 43 (row 8, l.161; batch 46 l.909-910) | order + move 8's own carry | #177: yes ("waits on ... 38 and 43", batch 46 task "waits on and carries move 43's ... rule") | #405: yes ("move 8's evidence rebuild carries it"), which an order does not require | pass |
| 2 | move 28 waits on 42 (row 28, l.181; batch 61 l.1219-1220) | order | #313: yes ("added move 42 (#399), which fixes `0153`'s `DOC_RE` first") | #399: not needed | pass |
| 3 | move 36 waits on 42 (row 36, l.189; batch 61 l.1219-1220) | order | #374: yes ("Blocked by #399") | #399: not needed | pass |
| 4 | move 43 waits on 38 (new row 43, l.196; batch 62 l.1228, l.1243) | order | #405: yes ("after move 38, which reruns the same chain") | #394: not needed (it says #403 is placed "in a move after this one", which is true) | pass |
| 5 | move 44 waits on 13 (new row 44, l.197; batch 63 l.1265-1266) | order | #398: yes (Tasks open "Blocked by backlog move 13 (#232)") | #232: not needed | pass |
| 6 | move 44 waits on 27 (new row 44, l.197; batch 63 l.1266) | order | #398: yes (same line, "and by backlog move 27 (#312)") | #312: not needed | pass |
| 7 | move 39 waits on 35, with the new reason (`peace` is cred-built only once move 35 merges; batch 58 l.1177-1178) | order, cell unchanged | #395: yes ("after move 35"; #397's paragraph names move 35's rebuild) | #382: not needed | pass |
| 8 | move 8 carries move 43's evidence change (batch 46 l.909-910; batch 62 l.1238) | owed step (move 8's alone; the order fixes who does it) | #177: yes (batch 46 task) | #405: yes | pass |
| 9 | whichever of moves 8 and 44 merges second redraws the figures (batch 46 l.910-911; batch 63 l.1267-1268) | owed work, either direction | #177: yes (batch 46 task) | #398: yes (last task) | pass |
| 10 | move 43 one after the other with the gradient track's #322 (track paragraph l.221; batch 62 l.1242-1243) | order with no fixed direction (each waits on whichever goes first) | #322: **no**, its "Order" paragraph names move 38 (#394) only | #405: **no**, it names move 38 only | **fail** |
| 11 | move 43 one after the other with the single #277 (Singles l.1300; batch 62 l.1242-1243) | order with no fixed direction | #277: **no**, its "Order" paragraph names move 38 (#394) only | #405: **no** | **fail** |
| 12 | batch 61 "landed before moves 36 and 28 edit `0153`" (l.302) | order | same as rows 2 and 3 | — | pass |
| 13 | batch 58: one `0275` run and one update over #385, #318 and #397 (l.1172-1178) | inside one move | #395: yes | — | pass |
| 14 | batch 62 "Move 38 adds a column ... which this rule may reuse" (l.1239) | an option, not owed work | — | — | n/a |
| 15 | the 2026-12-07 `**Verified:**` paragraph: "move 36 and move 28 wait on move 42, and move 8 on move 43" (l.134) | summary | matches the cells of rows 8, 28 and 36 | — | pass |

Parser checks on this branch's file: `list` reads all three new rows (batches 61, 62, 63, lanes W, Y, E, waits on
`—`, `38`, `13, 27`). A `tick` on a copy ticks rows 39, 42, 43 and 44 cleanly, including row 43, whose batches cell
holds a second colon. `unplaced` names none of #397, #398, #399, #402, #403 or #405. `lanes` gives CLASH pairs only
where an edge exists (13/44, 27/44, 28/42, 36/42, 38/43). No private identifier in the diff's added lines.

## Findings

- **[severity: bug]** `planning/backlog.md:221` and `:1300` (with batch 62, `:1242-1243`). The pass changed the order
  for `research/fdis_export.md` from "#322 and move 38" to "#322 and moves 38 and 43" in the track paragraph, and from
  "move 38 and #322" to "moves 38 and 43 and #322" on #277's Singles line. Neither #322's body nor #277's was edited:
  each body's **Order** paragraph still says only that the 2026-12-06 pass "moved that order to backlog move 38
  (#394)". #405's body names move 38 and not #322 or #277. So this new order is written only in the file. A session
  that picks up #322 or #277 from its body will not see that #405 also adds to `research/fdis_export.md` and
  `data/fiss_evidence.csv`'s blocks, and could open its PR alongside #405's. The 2026-12-06 pass wrote the move-38
  order into both bodies; this pass extended the order in the file but not in either body. Remedy: add "and backlog
  move 43 (#405), added by the 2026-12-07 pass (#404)" to the Order paragraphs of #322 and #277. #405 may say the same
  in its "Why here" if the waiting side is to read it from #405 too. #394 does not name #322 or #277, so its precedent
  does not require #405 to.
  - **Rule:** code-check.md "A fix lands in one of two callers that share a harness". The order was updated in the
    file and not in the two bodies that restate it. The repo rule is CLAUDE.md "A pointer to another issue goes in
    that issue's body, not a comment".

Not counted as a finding: #395's title still reads "Backlog move 39: habitat_modelling scans OCRed, the catalogue
captures merged", but its body and the row now include `peace` and #397 (3 issues). Nothing parses the title, so no
check fails. `feature-workflow.md` asks for a retitle when scope moves, so it may be worth one `gh issue edit`.
