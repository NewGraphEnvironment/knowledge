# Code-check round 3, branch review (#441)

## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of every H3 under `## Mechanisms` (14 headings, table rows skipped; "Written data outlives
  the fix", "One fact derived twice" and "A fix lands in one of two callers that share a harness" read whole, the
  others' opening prose); under `## Rules that stand alone`, "Documentation Staleness". The other stand-alone,
  Security and Spreadsheets headings not read (the diff holds no code, config, credential, URL builder or spreadsheet).
- code-check-r.md, code-check-shell.md, code-check-spatial.md: no heading read; none names a tool, shape or pattern the
  diff uses (the diff is Markdown planning text only).
- index, diff and changed files read from file.

## Clean

No issues found.

## Mechanism

Round 1's finding came from a fact that moved under the pass: batch 36's carrier changed from move 25 to move 54 (and
moves 25, 26, 43, 47 and 50 were ticked on `main` after the park), while sentences elsewhere that restate which open
move edits a shared file, or which move carries or blocks something, were written against the old fact and not
reread. The same mechanism reaches (a) every sentence naming move 25, batch 36, #289, #285 or #309, (b) every sentence
naming moves 26, 43, 47 or 50 as open, in flight or carrying something, and (c) every sentence naming which moves edit
a file that a new move (51 to 54) now also edits. Below is that enumeration, read on the branch tip 605142cb against
GitHub and `origin/main` ab84cf94 on 2026-12-17.

## Enumeration

Verdicts: **true now**; **historical** (a `**Verified:**` paragraph at its date, or a ticked move's section or row);
**stale** (none found).

### (a) Move 25, batch 36, #289, #285, #309 — `planning/backlog.md`

| line | sentence | verdict |
|---|---|---|
| 35 | 2026-11-30 Verified: #285, #289 among the issues read | historical |
| 63 | 2026-12-04 Verified: "moves 13, 25, 26, 27 and 28 gain waits" | historical |
| 121 | 2026-12-06 second-pass Verified: "move 25 on move 39" | historical |
| 200-203 | this pass's Verified, "at the go": #287 and #309 done in PR #445 (move 25); move 25's gate left batch 36 (#289, #285) unplaced, placed as move 54 after 26, 27, 28 | true now (PR #445 merged 2026-12-16; #287, #309 closed) |
| 247 | Moves row 25: done PR #445, "batch 36 left unplaced at the gate, recorded in #309's body" | true now (`main`'s text) |
| 248-250 | rows 26 (done), 27 and 28 list 25 in `waits on` | true now (satisfied waits) |
| 276 | row 54: batch 36, "left unplaced at move 25's gate", waits on 26, 27, 28 | true now; parser `list` reads it `open`, `tick #453` ticks batch 36 |
| 288 | #361 clause: moves editing `inst/NOTICE.md` are "move 54, now that moves 25 and 26 have merged" | true now: `lanes` (run on a copy with the repo as root) shows no other open move whose Touches name `inst/NOTICE.md` |
| 301 | #322 clause: `CLAUDE.md` "in moves 13, 25 to 28, 32 and 54" | true now: the open moves whose Touches name `CLAUDE.md` are 27, 28, 54 (`lanes`: CLASH 27 28, 27 54, 28 54 on it); 13, 25, 26, 32 are ticked |
| 357 | Order row 35 (#309) | historical (batch 35 merged) |
| 358 | Order row 36 (#453): "left unplaced at move 25's gate"; "batch 35 shares their NOTICE and index lines" | true now (the second half is batch 35's old batching reason; batch 35 is merged, so no wait follows from it) |
| 796-803 | batch 35 section, ticked | historical |
| 808-816 | batch 36 section: carried by move 54, #453; "Move 25 (#309) carried this batch until its gate (2026-12-15) left it unplaced; the second pass ... placed it as move 54" | true now |
| 946 | batch 44 (move 31, ticked): "moves 13, 25, 26, 29 and 30 ... wait on it" | historical |
| 976 | batch 45 (move 32, ticked): "moves 13, 25, 26 and 28" wait on it | historical |
| 1266-1267 | batch 58 (move 39, ticked): "Move 25 quotes the `coho` store (batch 35) and revises the upper Fraser coho records (batch 36) ... so it waits on this move too" | historical; the wait it set for batch 36 is satisfied (move 39 merged, PR #424), so nothing is lost by move 54 not listing 39 |
| 1400 | batch 64 (move 45, ticked): "moves 25 to 28, 35 and 36 also edit those two files" | historical |
| 1470 | batch 67 (move 48, ticked): "a file moves 25, 38 and 43 also edit" | historical |
| 1664-1665 | Closed: #287 done in PR #445 (move 25); #309 move 25's umbrella, done in PR #445 | true now |

Outside `planning/`: `NEWS.md` line 15 (on `main`, not this branch) says the NuSEDS corrections and eDNA records
(#285, #289) were left for another move: true now.

### (a) Edited issue bodies

| issue | sentence | verdict |
|---|---|---|
| #453 | "Move 25 (#309) carried this batch until its gate (2026-12-15) left it unplaced; it runs after moves 27 and 28, with which it shares the instructions file and `scripts/README.md` (move 26, which shared `inst/NOTICE.md`, merged in PR #450)" | true now (27 shares `CLAUDE.md`, 28 both files; PR #450 merged 2026-12-17) |
| #289, #285 | "**Backlog:** batch 36 of move 54 (#453) ... Move 25 (#309) carried the batch until its gate ... placed batch 36 in move 54, after moves 27 and 28" | true now |
| #309 (not edited; closed) | its body records batch 36 as left for the next sweep | historical |

### (b) Moves 26, 43, 47, 50 — `planning/backlog.md`

| line | sentence | verdict |
|---|---|---|
| 145, 151, 159, 161, 166, 174, 177 | 2026-12-12 to 2026-12-15 (first pass) Verified paragraphs: #412 move 47, move 26 on move 47, move 50 placed | historical |
| 186-189 | this pass's Verified: "the open pull requests of move 43 ... and of #365 ... `R/run_ledger.R` and its test, which move 50 edits" | historical at the report date; lines 200-202 record each merge |
| 195 | `research/flow_requirements.md` by #412 (move 47) | historical; #412 closed by PR #443 (line 200-201, 1666) |
| 199 | "#365 and move 50 one after the other" | historical; consistent with line 285-286 (move 50 first) |
| 248, 265, 269, 272 | rows 26, 43, 47, 50 ticked with PRs #450, #439, #443, #446 | true now (all merged) |
| 274, 275 | row 52 waits on 43, row 53 waits on 50 | true now (satisfied) |
| 284-286 | habitat-map: "#365, in flight ... its open pull request also edits `R/run_ledger.R` and `tests/testthat/test-run_ledger.R`, which move 50 edited (PR #446), so it merges `main` in and runs that test before it merges" | true now: PR #366 open (`CONFLICTING`), its files include both; PR #446 merged |
| 301-302 | gradient: "#322 and moves 38 and 43 now do; move 52 folds the file again (#431) after move 43, and #322 adds to that fold after it" | true now (38, 43 merged; the order still holds) |
| 359, 384, 391 | Order rows 37, 62, 69 | historical (their moves are ticked) |
| 393 | Order row 71: "after move 43, which added to the file (PR #439)" | true now |
| 394, 395 | Order rows 72, 73: "on move 50's edit of it (PR #446)"; "move 50's sanitized logs" | true now |
| 825-835, 1330-1356, 1444-1453, 1504-1527 | batches 37, 62, 66, 69, all ticked ("before move 36" in 69 included) | historical |
| 1000-1003 | batch 46 (move 8, open): the evidence build "waits on move 43 as well and carries it" | true now (wait satisfied, carry still owed) |
| 1546-1550 | batch 70: "#365 has an open pull request editing `scripts/0294-ch-mad-build.R`" | true now |
| 1562-1565 | batch 71: "Move 43 added the workbook's seen fish to the file (PR #439), so this move waits on move 43 and folds what it landed" | true now |
| 1585-1586 | batch 72: "It waits on move 50, which edited `scripts/0150-store.R` first (PR #446)" | true now |
| 1594-1595 | batch 73: "after move 50, so its logs are written through #419's filter" | true now (#419 closed by PR #446) |
| 1666-1672 | Closed: #412, #402, #403, #405, #419, #420, #430, #227, #310 with PRs #443, #439, #446, #450 | true now |

Edited bodies: #452 ("on move 50's edit of it (PR #446)", "move 50's log filter") true now; #451 ("#365's pull
request (#366) edits `scripts/0294-ch-mad-build.R`") true now. #398 keeps an unticked "Blocked by backlog move 46
(#413)" line: move 46 is ticked, but #413 stays open as the track umbrella until #429 merges, so the block still holds
through #413, and the pass's added #429 line states it exactly (true now). Its "Blocked by backlog move 13 (#232)" line
predates this branch (not changed by it). #413: Members table rows (#436 merged; #426-#429 open), the `in-flight`
label removed (the claim comment stays by design: `gh_claim_get` reads nothing without the label) — true now.

### (c) Files the new moves' Touches name, and every place naming which moves edit them

| file (move) | places naming which moves edit it | verdict |
|---|---|---|
| `research/chinook_stream_size.md`, `research/thermal_requirements.md` (51) | 273, 392, batch 70 ("No open move edits either file"), #451 | true now (`lanes`: 51 FREE against every open move; PR #366 does not touch either file) |
| `research/fdis_export.md` (52) | 300-302 (gradient track names move 52), 1619-1622 (#277 names move 52), 1623 (#329: "after moves 29 to 31, which edit ... `research/fdis_export.md`") | true now; #329 does not name move 52, but it comes after #322, which comes after move 52, so the order holds |
| `scripts/0150-store.R` (53) | 275, 394, batch 72 | true now (`lanes`: no other open move); batch 69's "before move 36" historical |
| `data/zotero_attachment_verdicts.csv` (53) | 198, row 28 (`waits on` gains 53), #313 body (names move 53, #452) | true now (`lanes` CLASH 28 53 settled); batch 58's "Moves 35 and 28 also write" historical |
| `data/zotero_key_map.csv`, `data/corpus_tags.csv`, `NEWS.md` (53) | no sentence names another open move editing them | true now (`lanes`: FREE) |
| `CLAUDE.md`, `scripts/README.md` lines (53, in words) | 301 omits 53; 302-305 leave a line edit of those files unordered | true by the file's own convention (round 2 accepted) |
| `inst/NOTICE.md` (54) | 288 | true now |
| `CLAUDE.md` (54) | 301 | true now |
| `scripts/README.md` (54) | 302-305 convention; #453 body | true now (`lanes` CLASH 28 54 settled by 54 waiting on 28) |
| `research/coho_upper_fraser.md`, `data-raw/coho_upper_fraser_records.R`, NuSEDS files, `data/cu_du_decoder.csv` (54) | 358, batch 36 only; batch 26's `0340` lines are a ticked move's | true now (no other open move or track names them) |

### Parser and coverage, re-run this round

- `lanes` on a copy with the repo as `BACKLOG_ROOT`: rc 0; every CLASH on a pair with a new move (27-54, 28-53, 28-54)
  is settled by a `waits on` cell; the rest predate the pass.
- `tick` on copies for #453, #452, #451, #431, #312, #313, #398, #414: each `TICKED`, rc 0.
- `next`: `/planning-init #312`; `prwaits`: empty.
- `unplaced` over today's 81 open issues: #442, #444, #447, #448, #449 (left for the next pass, as written) and #454,
  #455 (filed after the re-list, accepted).
- Frozen set (82) minus today's open issues is exactly the 11 under `## Closed and transferred`; none of that section's
  numbers is open.
- Public text: `data-raw/public_sweep.py tree` reports only the accepted `project_repo` hits on the branch name in
  progress.md; no host, home path, private repo or client name in the added lines.

index, diff and changed files read from file.
