# Code-check round 4 of #404

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of every H3 under `## Mechanisms` (14), with `|` rows and evidence blocks skipped; under
  "Rules that stand alone", "Documentation Staleness" (the diff is Markdown and issue bodies). No other heading there,
  under Security or under Spreadsheets and PDFs names a tool or shape this diff uses, so none was read.
- `code-check-r.md`, `code-check-shell.md`, `code-check-spatial.md`: no heading's index line names a tool, shape or
  pattern this diff uses (no R, shell, SQL or spatial code changes), so none was read (0 read, all skipped).
- index, diff and changed files read from file.

## Method

The set was built from `git diff 7fc08aec...HEAD -- planning/backlog.md`: each changed or new `waits on` cell and each
new edge in it, and each added line matching "waits on", "after move", "carries", "redraw", "first", "before" or "one
after" (`git diff -U0 ... | grep '^+' | grep -iE ...`, 30 lines, each placed in a row below or found to be a premise
with no order in it). The bodies were read live on 2026-12-11 (`gh issue view`): #395, #177, #313, #374, #398, #322,
#277 and #405, plus #403 and #394, which a search of issues updated since 2026-12-07 whose body names #404 also returns
(#403's "Found since (backlog sweep #404, 2026-12-07)" section, written at plan time; #394's line placing #403 "in a
move after this one"). The parser was run on the branch's file: `list`, `free`, `lanes`, `unplaced` (for #395, #397,
#398, #399, #402, #403, #405) and `tick` on a copy for #395, #399, #405 and #398. `members_check.sh --list` was run on
the live bodies of #395, #405 and #177.

## Enumeration

| # | edge or owed step (file line) | kind | waiting/owing issue: its body names it? | other end: its body names it? | verdict |
|---|---|---|---|---|---|
| 1 | move 8 waits on 43 (row 8, l.161; batch 46 l.909-910) | order + move 8's own carry | #177: yes ("It waits on moves 12, 13, 19, 27, 38 and 43"; batch 46 task "waits on and carries move 43's (#405) rule") | #405: yes ("move 8's evidence rebuild carries it") | pass |
| 2 | move 28 waits on 42 (row 28, l.181; batch 61 l.1218-1220) | order | #313: yes ("added move 42 (#399), which fixes `0153`'s `DOC_RE` first, for the same file") | #399: not needed | pass |
| 3 | move 36 waits on 42 (row 36, l.189; batch 61) | order | #374: yes ("Blocked by #399 (backlog move 42 ...)") | #399: not needed | pass |
| 4 | move 43 waits on 38 (row 43, l.196; batch 62 l.1228, l.1242-1243) | order | #405: yes ("after move 38, which reruns the same chain") | #394: not needed (says #403 goes "in a move after this one", true) | pass |
| 5 | move 44 waits on 13 (row 44, l.197; batch 63 l.1265-1266) | order | #398: yes (first task, "Blocked by backlog move 13 (#232)") | #232: not needed | pass |
| 6 | move 44 waits on 27 (row 44; batch 63 l.1266; move 27's batches 38 and 39 both list the chinook article on their Touches, checked) | order | #398: yes (same task, "and by backlog move 27 (#312)") | #312: not needed | pass |
| 7 | move 39 waits on 35, new reason (batch 58 l.1177-1178: `peace` cred-built only once move 35 merges) | order, cell unchanged | #395: yes ("after move 35"; #397 named as "the 17 `peace` scans move 35's rebuild skipped") | #382: not needed | pass |
| 8 | move 8 carries move 43's evidence change (batch 46 l.909-910; batch 62 l.1238) | owed step | #177: yes (batch 46 task) | #405: yes | pass |
| 9 | whichever of moves 8 and 44 merges second redraws (batch 46 l.910-911; batch 63 l.1267-1268) | owed work | #177: yes (batch 46 last task) | #398: yes (last task, "#177's body carries the same step") | pass |
| 10 | move 43 one after the other with #322 (track paragraph l.221; batch 62 l.1242-1243) | one-after-the-other | #322: yes, now (Order paragraph: "added backlog move 43 (#405) ... this issue and move 43 run one after the other too") | #405: yes ("one after the other with #322 and #277") | pass (round 3's fail, fixed) |
| 11 | move 43 one after the other with #277 (Singles l.1300; batch 62) | one-after-the-other | #277: yes, now (same sentence in its Order paragraph) | #405: yes | pass (round 3's fail, fixed) |
| 12 | batch 61 summary "landed before moves 36 and 28 edit `0153`" (l.302) | order | as rows 2 and 3 | — | pass |
| 13 | batch 58: one `0275` run and one update over #385, #318, #397 (l.1172-1178; summary l.300) | inside one move | #395: yes ("one `0275` run over every `replace` row, then `peace`'s whole build list updated and pushed beside the other two") | — | pass |
| 14 | batch 62 "Move 38 adds a column for withheld estimates, which this rule may reuse" (l.1239) | an option | — | — | n/a |
| 15 | batch 61 "as move 36 waited on move 40 for the same file" (l.1220) | history; move 40 done (PR #400) | — | — | pass |
| 16 | 2026-12-07 `**Verified:**` paragraph: "move 36 and move 28 wait on move 42, and move 8 on move 43" (l.134) | summary | matches cells of rows 8, 28, 36 | — | pass |
| 17 | 2026-12-07 paragraph and Closed list: "#383 closed since the report, done in PR #401 (move 41)" (l.135, l.1338) | state | PR #401 merged 2026-12-07T14:10:40Z, #383 closed 14:10:42Z, after the report; row 41 ticked on `main` | — | pass |
| 18 | row 39 relabelled to 3 issues, `peace` (l.192) | label | #395: retitled "Backlog move 39: habitat_modelling and peace scans OCRed, the catalogue captures merged"; its member table reads #385, #318, #397 under batch 58 (`members_check.sh --list`) | — | pass |
| 19 | batch 58 Touches `data/peace_members.csv` "(written by move 35)" (l.1180) | premise | true: present on move 35's branch (`382-backlog-move-35-...`), absent on `main` | #395 lists it | pass |

Premises re-checked: `0fffcb4c` is an ancestor of `origin/main` and its `0153:78` `DOC_RE` is as batch 61 says; `0220:362`
writes with `delete_dsn = TRUE` and no `OGR_CURRENT_DATE`, `0225:172-173` pins it; `data/fiss_evidence.csv` holds 13
`swimming/snorkeling`, 6 `visual observation above water` and 2 `VO` rows (21); `data/fiss_site_species.csv` carries
51767:8 twice with `n_caught` 7 (electrofishing, visual observation above water).

Parser on the branch's file: `list` reads rows 42 to 44 (lanes W, Y, E; waits on `—`, `38`, `13, 27`); `free` gives
#232, #382, #394, #399; `lanes` gives CLASH only on pairs with an edge (13/44, 27/44, 28/42, 36/42, 38/43; 28/39 and
35/39 as before); `unplaced` names none of the seven; `tick` on a copy ticks rows 39, 42, 43 and 44 and their four
batch checkboxes cleanly. The Order table's 65 rows all have 7 cells. No private identifier in the diff's added lines
or the read bodies (a scan for home paths, host names, ports, service names and private repo names; the only hits were
"report <id>" matching the port pattern).

## Round 3's fixes, as worded live

- #322 and #277: "The 2026-12-07 pass (#404) added backlog move 43 (#405), which runs after move 38 and also adds to
  that file: this issue and move 43 run one after the other too." True against batch 62 and the track and Singles
  lines; nothing private.
- #405 ("Why here"): "`research/fdis_export.md` also gains lines from move 38, the gradient track's #322 and #277, so
  this move runs after move 38 and one after the other with #322 and #277." True. Not counted: the file calls #277 "the
  single #277", and the body's "the gradient track's #322 and #277" can be read as putting #277 in that track; the
  issue numbers resolve it, so nothing is misordered.

## Findings

- **[severity: bug]** #398 body, paragraph 2: "The next `/backlog-sweep` places it." is false since this pass placed
  #398 in move 44 (row 44, batch 63), and the same body's last task now says "Placed in move 44 by the 2026-12-07
  backlog pass (#404)", so the body contradicts itself. The pass edited this body twice (round 2's first task, the
  owed-redraw task) and left the sentence. Same shape, lower weight: #403's body, paragraph 2, "filed on its own ...
  and placed nowhere in `planning/backlog.md`", now placed in batch 62 (move 43); this pass wrote #403's "Found since
  (backlog sweep #404, 2026-12-07)" section at plan time, so it is an edited body too, though the round brief's list
  of edited bodies omits it. Impact is small (a session planning #405 or #398 reads one stale sentence beside a true
  one), but both are prose a later state made false in bodies the pass edited. Remedy: in #398 replace the sentence
  with "Placed in move 44 (batch 63) by the 2026-12-07 backlog pass (#404)." (or drop it, since the last task says
  so); in #403 change "and placed nowhere in `planning/backlog.md`" to "placed by the 2026-12-07 sweep (#404) in move
  43 (#405), batch 62", and its last sentence to the past tense.
  - **Rule:** code-check.md "Written data outlives the fix" (when a derived value changes, enumerate every artifact
    quoting it, issue bodies included); repo convention feature-workflow.md "Issue bodies get edited, not appended".
    The edited-body list is again a recalled list: #403 is missing from it, which is round 3's mechanism one step over
    (bodies edited at plan time).

Every enumeration row passes: round 3's two fails (rows 10 and 11) are fixed in #322, #277 and #405.
