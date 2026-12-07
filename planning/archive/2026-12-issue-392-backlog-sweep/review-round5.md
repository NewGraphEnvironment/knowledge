# Code-check round 5 (#392)

## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of every H3 under `## Mechanisms` (14 headings, table rows and evidence blocks skipped);
  of the other headings, none names a tool, shape or pattern this diff uses (planning markdown and issue bodies only),
  so 0 read beyond Mechanisms and the rest not read.
- code-check-r.md: 0 headings read; none names a tool or pattern this diff uses (no R code changes); all not read.
- code-check-shell.md: 0 headings read; the parser was only run read-only (`list`, `lanes`, `next`, `free`,
  `unplaced`), no shell code changes; all not read.
- code-check-spatial.md: 0 headings read; no spatial code; all not read.

## Round 4's fixes, read first

Issue bodies read with `gh issue view <N> --repo NewGraphEnvironment/knowledge` on 2026-12-07 UTC (all six edited
2026-12-07T00:56-00:57Z), against `planning/backlog.md` at HEAD 6e62152e.

| fix | what it says | checked against | verdict |
|---|---|---|---|
| #177 body | waits on moves 12, 13, 19, 27 and 38; move 38 (#394) added by #392; plan task: waits on and carries move 38's #386 area fix, since `0310` reads `knw_fiss_visits()` on `data/fiss_evidence.csv` | row 8 waits `12, 13, 19, 27, 32, 38`; batch 46 and batch 56 prose; #394 body | holds. The omitted 32 predates this diff (the 2026-12-06T21:43Z revision already dropped it, after PR #389 merged) and is stated as merged in the same sentence |
| #374 body | blocked by #380 (move 40: five fixes to `0153`, `0156` and `data-raw/zotero_upload_check.py`, landing before #374 rewrites `0153` and `0156`) | row 36 waits `35, 40`; batch 54 and batch 59 prose; #380's five plan items (0156 header; 0153 docstring + README section; `collection_reports()`; two upload-check cases) | holds; the README line edit is #380's and omitted as a summary |
| #309 body | move 39 (#395) added; it OCRs three scans into `habitat_modelling` and `coho`, DFO's 1996 Fraser River coho report among them | row 25 waits ends `34, 39`; batch 58 prose; #385's table (the DFO 1996 key is in `species/coho`) | holds |
| #313 body | move 39 (#395) also writes the verdicts table; move 40 (#380) fixes `0153` first | row 28 waits ends `36, 39, 40`; batch 40 Touches (both files); batch 58 and 59 prose; `lanes` CLASH 28 39 and 28 40 | holds |
| #277 body | order moved from move 32 to move 38 (#394), which edits the same file | Singles #277 line ("one after the other with move 38 and #322"); batch 56 prose | holds |
| #322 body | same move | gradient track prose ("as #322 and move 38 now do"); batch 56 prose | holds |
| Order row 59 | five small fixes to `0153`, `0156` and the upload check, landed before move 36 rewrites `0153` and `0156` | batch 59 section, Touches, #380 | holds; omits move 28's wait (accepted: a summary cell) |

## Enumeration of the new and changed `waits on` edges

`lanes` at HEAD prints CLASH 28 39 (`data/zotero_attachment_verdicts.csv`), 28 40 (`scripts/0153-reports-to-zotero.py`),
35 39 (`data/zotero_attachment_verdicts.csv`) and 36 40 (`scripts/0156-rag-dedup.R`, `scripts/0153-reports-to-zotero.py`);
every pair touching 38 or 41 is FREE. Each clash has its edge; 8 on 38 and 25 on 39 are order and content edges, not
file clashes, and the prose says so.

| edge (row) | backlog prose | waiting move's umbrella body | waited-on umbrella | verdict |
|---|---|---|---|---|
| 8 waits on 38 | Verified 2026-12-06 paragraph ("move 8 waits on move 38"); batch 46 ("so the build waits on move 38 too and carries it"); batch 56 ("move 8's evidence rebuild (batch 46) waits on this move") | #177: list includes 38; plan task names #386 and `0310` | #394: "move 8's evidence rebuild waits on this move and carries it" | consistent |
| 25 waits on 39 | Verified paragraph ("move 25 on move 39"); batch 58 ("so it waits on this move too") | #309: names move 39 and the coho scan | #395: no order claim about move 25; no contradiction | consistent |
| 28 waits on 39 | Verified paragraph ("move 28 on moves 39 and 40"); batch 58 ("move 28 on this move") | #313: names move 39 and the verdicts table | #395: no claim about move 28; no contradiction | consistent |
| 28 waits on 40 | Verified paragraph; batch 59 ("and so does move 28, whose batch 40 edits `0153`") | #313: names move 40 and `0153` | #380: no order statement; no contradiction | consistent |
| 36 waits on 40 | Verified paragraph ("move 36 on move 40"); batch 54 ("Move 40 fixes `0153` and `0156` first, so it waits on move 40 too"); batch 59; Order row 59 | #374 (own umbrella): "Blocked by #380 (backlog move 40 ...)" | #380: no order statement; no contradiction | consistent |
| 39 waits on 35 | batch 58 ("move 35 is in flight, so this move waits on move 35"); not in the Verified paragraph's edge list, which names the additions to existing rows (accepted as a summary) | #395: "orders it (move 39), after move 35, which also writes the attachment verdicts table" | #382: "moves 28 and 36 (#374) wait on this move"; it omits 39 (accepted: a waited-on umbrella need not name its waiters) and says nothing against it | consistent; #382 carries `in-flight` and a pushed branch, so "in flight" holds |

Parser, read-only: `list` reads all rows (8, 25, 28, 36, 39 with the cells above); `next` prints `/planning-init #232`;
`free` prints moves 13, 35, 37, 38, 40 and 41; `unplaced` given #318, #380, #381, #383 to #387, #391, #394, #395, #322
and #277 prints nothing, so each is placed. A scan of the branch's added lines and the six edited bodies for host names,
local service names and home paths found none.

## Clean

No issues found.

index, diff and changed files read from file
