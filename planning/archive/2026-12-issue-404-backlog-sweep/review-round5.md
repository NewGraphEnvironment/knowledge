# Code-check round 5 of #404

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of every H3 under `## Mechanisms` (14), `|` rows skipped; under "Rules that stand alone",
  "Documentation Staleness" (the diff is Markdown and issue bodies). No other heading there, under Security or under
  Spreadsheets and PDFs names a tool or shape this diff uses, so none was read.
- `code-check-shell.md`: "`gh` CLI" (the pass reads and edits issue bodies through `gh`); no other heading names a tool
  or shape this diff uses (no shell code changes).
- `code-check-r.md`, `code-check-spatial.md`: no heading's index line names a tool, shape or pattern this diff uses (no
  R, SQL or spatial code changes), so none was read (0 read, all skipped).
- index, diff and changed files read from file.

## Method

The set, by construction: `gh api -X GET search/issues -f q='repo:NewGraphEnvironment/knowledge "#404" in:body'`
re-run on 2026-12-11 returned the same open issues as the brief (#398, #403, #374, #313, #209, #277, #322, #394, #177;
the rest closed), plus #395, #397, #399, #402, #404 and #405: 15 issues. Each body and title was read live
(`gh issue view --json`, saved and printed whole). As a widening control, the same search was run for each of #397,
#398, #399, #402, #403 and #405 (`is:open`): it added #211, #90, #382, #289, #16, #132 and #238, all read; #289, #16,
#132 and #238 are number matches in text (a count of 403 segments, "report 402"-like strings), #211 and #90 say only
that the figures moved to #398 (true), and #382 names none of the placed issues. The last two edits of #398, #403 and
#405 were read from GraphQL `userContentEdits` to see round 4's changes exactly. The parser was run on the branch's
file: `list`, `free` (#232, #382, #394, #399), `lanes` (CLASH only on pairs with an edge or on pairs as before) and
`unplaced` for all 14 issue numbers (none). The counts the pass wrote were re-derived: `data/fiss_evidence.csv` holds
13 `swimming/snorkeling`, 6 `visual observation above water` and 2 `VO` rows (21), `data/fiss_site_species.csv` 30, 24
and 12 (66). No home path, host, port, service name or private repo name in the diff's added lines or the 15 bodies.

## Enumeration

| issue | sentence (abridged) | verdict |
|---|---|---|
| #177 | "It waits on moves 12, 13, 19, 27, 38 and 43 (... move 43, #405, added by the 2026-12-07 pass, #404, because #403's rule ... changes `data/fiss_evidence.csv` ...); move 32 merged in PR #389" | pass: row 8's cell is 12, 13, 19, 27, 32, 38, 43; 32 named as merged. 12 and 19 are ticked too and listed as in the cell (pre-existing wording, not made false by the pass) |
| #177 | "the move runs after moves 13 and 27" | pass: true; the full list follows in the next sentence |
| #177 | batch 46 task "It also waits on and carries move 38's (#394) workbook area fix (#386)" | pass: unchanged by the pass, still true |
| #177 | batch 46 task "It also waits on and carries move 43's (#405) rule for fish seen and not caught (#403)" | pass: row 8 waits on 43; batch 46 l.909-910 |
| #177 | batch 46 task "If move 44 (#398 ...) merges first, the promotion redraws those figures" | pass: matches batch 46 l.910-911 and batch 63; #398 carries the same step (accepted: no edge between 8 and 44) |
| #177 | footer "Backlog: `planning/backlog.md`, move 8" | pass |
| #209 | (search hit on "returns 404"; no sentence about the backlog) | n/a |
| #277 | "Order (backlog pass #332, 2026-12-04): after #281 ... one after the other with backlog move 32 (#345) and #322" | pass: dated record |
| #277 | "Move 32 merged (PR #389); the 2026-12-06 pass (#392) moved that order to backlog move 38 (#394)" | pass: dated, true |
| #277 | "The 2026-12-07 pass (#404) added backlog move 43 (#405), which runs after move 38 and also adds to that file: this issue and move 43 run one after the other too" | pass: Singles l.1300 "one after the other with moves 38 and 43 and #322"; row 43 waits on 38 |
| #313 | "Backlog move 28 in `planning/backlog.md` (batch 40)" | pass |
| #313 | "It waits on the moves its row in `planning/backlog.md` lists" | pass |
| #313 | "The 2026-12-07 pass (#404) added move 42 (#399), which fixes `0153`'s `DOC_RE` first, for the same file" | pass: row 28 waits on 42; CLASH 28 42 on `0153` |
| #322 | "Order (backlog pass #332, 2026-12-04): ... this issue and move 32 run one after the other. Move 32 merged (PR #389); the 2026-12-06 pass (#392) moved that order to backlog move 38" | pass: dated, true |
| #322 | "The 2026-12-07 pass (#404) added backlog move 43 (#405) ... this issue and move 43 run one after the other too" | pass: track paragraph l.221 "as #322 and moves 38 and 43 now do" |
| #374 | "[ ] Blocked by #372 ... and #373" | pass: both open, in move 35, which row 36 waits on |
| #374 | "[x] Blocked by #380 (backlog move 40 ...; added by the 2026-12-06 pass, #392)" | pass: row 40 done, PR #400 |
| #374 | "[ ] Blocked by #399 (backlog move 42: `0153` reads `.xlsx` and `.docx` hrefs whole, which lands before this issue rewrites `0153`; added by the 2026-12-07 pass, #404)" | pass: row 36 waits on 42; CLASH 36 42 |
| #394 | "move 8's evidence rebuild waits on this move and carries it" | pass: row 8 waits on 38 |
| #394 | "Site 51767:8's issue ... is filed: #403 (2026-12-07) ... the 2026-12-07 backlog sweep (#404) places #403 in a move after this one" | pass: written by move 38's session; true now (move 43, waits on 38) |
| #395 | title "Backlog move 39: habitat_modelling and peace scans OCRed, the catalogue captures merged" | pass: row 39 and batch 58 heading |
| #395 | "three scanned reports join `habitat_modelling` ..., and 17 join `peace` ... skips the 20 scans" | pass: 3 + 17 |
| #395 | "`planning/backlog.md` orders it (move 39), after move 35, which also writes the attachment verdicts table" | pass: row 39 waits on 35; CLASH 35 39 |
| #395 | "#397 adds the 17 `peace` scans move 35's rebuild skipped, by the same recipe and in the same sitting: one `0275` run over every `replace` row, then `peace`'s whole build list updated and pushed beside the other two" | pass: batch 58 l.1172-1178, Order row 58 |
| #395 | member table #385, #318, #397 | pass: row 39 "(3 issues)", Order row 58 |
| #397 | (no sentence about the backlog; "Found by backlog move 35 (#382)") | pass: true; membership is carried by #395 |
| #398 | "Split from backlog move 13 (#232) ... The 2026-12-07 backlog pass (#404) placed it in move 44, batch 63." | pass: row 44, batch 63 (round 4's fix) |
| #398 | "[ ] Blocked by backlog move 13 (#232) ... and by backlog move 27 (#312), which also edits `vignettes/tuning-chinook-rearing.Rmd`; added by the 2026-12-07 pass (#404)" | pass: row 44 waits on 13, 27; CLASH 13 44, 27 44 |
| #398 | "[ ] If this merges before backlog move 8's promotion (#177), that promotion redraws these figures ...; #177's body carries the same step" | pass: #177 batch 46 last task |
| #399 | (no sentence about the backlog) | pass: own umbrella of move 42; moves 36 and 28 wait on it, a pure order carried by #374 and #313 |
| #402 | "Found while planning #394 ..." (no placement sentence) | pass: membership carried by #405 |
| #403 | "Found while planning backlog move 38 (#394) ...; filed on its own ..., and placed by the 2026-12-07 backlog pass (#404) in move 43 (#405), batch 62, after move 38." | pass: row 43, batch 62 (round 4's fix) |
| #403 | "On 2026-12-06 no other comment ... named a count as estimated; observed-not-caught wording has not been searched for." | pass: dated; the "Found since" section records the later search |
| #403 | "Found since (backlog sweep #404, 2026-12-07)": 19 rows at 10 sites (COTR, PINE, UPCE), five "No Fish Caught"; UNTH rows under "worded otherwise"; 21 rows in `data/fiss_evidence.csv` (13, 6, 2) and 66 in `data/fiss_site_species.csv` | pass: matches batch 62 and #405 ("three groups", "more worded otherwise"); 21 and 66 re-derived |
| #403 | "Move 38's plan (#394) adds an `n_estimated` column ...; the rule here may reuse it" | pass: #394's decision 1 |
| #403 | "The sweep placed this issue in move 43 (#405), after move 38." | pass (round 4's fix) |
| #404 | Decisions 1 to 4 (move 8 waits on 43; #397 joins batch 58; #398 move 44 waiting on 13 and 27; #402 in move 43 with #403, after move 38) | pass: rows 8, 39, 43, 44 and batches 58, 62, 63 |
| #404 | "The build then writes `planning/backlog.md`, files the umbrella issues ..., and opens one pull request that closes this issue" | pass: as filed; #405 filed |
| #405 | "`planning/backlog.md` orders it (move 43), after move 38, which reruns the same chain over the same files" | pass: row 43 waits on 38; CLASH 38 43 |
| #405 | "files each other piece as its own issue naming move 43, and places it nowhere in the backlog file" | pass: standard instruction |
| #405 | "Why here: a rerun of move 38's chain after move 38's own: `0220`, a commit, `0225`, a commit, `0250`, the class script ... and the grayling script" | pass: batch 62 l.1240-1242 |
| #405 | "19 rows at 10 sites in three groups ...; 21 in `data/fiss_evidence.csv`. So the evidence moves, and move 8's evidence rebuild carries it." | pass: owed step in both #405 and #177; 21 re-derived |
| #405 | "`research/fdis_export.md` also gains lines from move 38, the gradient track's #322 and the single #277, so this move runs after move 38 and one after the other with #322 and #277" | pass: #322 and #277 both carry it (round 4's wording, now unambiguous) |
| #405 | member table #402, #403 | pass: row 43 "(2 issues)", Order row 62 |

Outside the set (widening control): #211 "the figures follow in #398" and "Figures (moved to #398, 2026-12-07)", #90
"item 5's figures are #398": pass, no placement claim. #382 "moves 28 and 36 (#374, the `fraser` rebuild) wait on this
move": pass, true (move 39's wait on 35 is a pure order carried by #395).

## Round 4's fixes, as worded live

- #398: "The 2026-12-07 backlog pass (#404) placed it in move 44, batch 63." replaces "The next `/backlog-sweep`
  places it."; the duplicate "Placed in move 44 ..." clause left the last task. True, no contradiction left in the body.
- #403: "placed by the 2026-12-07 backlog pass (#404) in move 43 (#405), batch 62, after move 38" and the last
  sentence's "The sweep placed this issue in move 43 (#405), after move 38." True; the two say the same thing.
- #405: "the gradient track's #322 and the single #277" resolves round 4's noted ambiguity; matches the file's
  "the single #277".

## Clean

No failing row: every sentence about placement, waits, owed work or state in the 15 bodies holds against the branch's
`planning/backlog.md` and GitHub on 2026-12-11, and round 4's three edits read true.
