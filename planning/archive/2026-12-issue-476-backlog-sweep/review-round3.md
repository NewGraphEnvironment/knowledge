# Code-check round 3: the #476 backlog pass

## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of every H3 under `## Mechanisms` (14 headings), table rows and evidence blocks skipped.
- code-check-shell.md: "`git diff a..b` compares TIPS" and "`gh` CLI" (the diff's checks use both); no other heading,
  since no other index line names a tool or shape the diff uses.
- code-check-r.md, code-check-spatial.md: no heading read. The diff is Markdown and one Python script, and no index
  line in either file names a tool or shape it uses.
- index, diff and changed files read from file.

## What was run (read-only)

- `git fetch`; `origin/main` has not moved since the branch's last merge (`HEAD..origin/main` is empty). Since 7f3f1c80,
  main merged PR #479 (move 57), PR #481 (move 58) and PR #488 (move 59), plus their tick and release commits.
- `backlog_moves.sh list | next | free | lanes`: no `WARN`; moves 61 to 64 open, 65 `waiting`, 49 waits on 65; `next`
  names #313 (move 28, open on GitHub); `free` lists eight moves. `lanes` prints no `UNKNOWN`. The pass's new pairs are
  now five (44–65, 49–65 ordered, 55–61, 60–61, 60–65): 59–65 dropped out when move 59 merged.
- `unplaced` over the 76 frozen issues prints only #476 (exempt). Over the six issues filed since the report it prints all
  six, left for the next pass by design.
- Filed bodies #489, #490 and #491 compared with task_plan.md's three drafts by script: each matches exactly.
- `gh` state of every issue and PR the pass names, read now (list below).
- `python3 -I data-raw/public_sweep.py tree`: seven `project_repo` hits, all the branch name in `planning/active/`
  (#463's accepted false positive). A grep of `planning/active/` for home paths, host names and tunnels finds none.

## Findings

## Clean
No issues found.

## Mechanism and enumeration

**Mechanism.** The pass measured each claim once, at 7f3f1c80, and wrote it in the present tense. Each later merge of
`main` was then re-checked through two narrow keys: the resume's fixed list of files the plan edits (its `git diff
--name-only` lines), and sentences that name a move, PR or issue whose state changed. A claim can also rest on files
neither key covers: what a script the promotion runs writes, which research file cites which, the clash set `lanes`
computes. `main` can make such a claim false without matching either key, and PR #481's new
`research/segment_low_flow.md` did exactly that to batch 81. Each sentence then has three copies, one per artifact
(the backlog section, the task_plan draft, the filed issue), all made from one draft. They agree because they share a
source, so their agreement never showed whether the claim was still true. Rounds 1 and 2 found instances of this. This
round checks every place the mechanism reaches against the code and GitHub as they are now.

**Every copy of each umbrella body:**

| place | verdict |
|---|---|
| #489 body ↔ task_plan.md move-61 draft | identical (script compare) |
| #489 ↔ backlog batch 80 section and Order row 80 | agree: members, Touches, moves 55 and 60, the 2026-12-15 logs |
| #490 body ↔ task_plan.md move-62 draft | identical; both carry the `research/segment_low_flow.md` clause (round 2's fix 3) |
| #490 ↔ backlog batch 81 section (line 1852) | agree (round 1's fix 1) |
| #491 body ↔ task_plan.md move-65 draft | identical |
| #491 ↔ backlog Moves row 65, Order row 46, batch 46 section | agree: waits (link's province-wide builds, #162), move 63's order, move 49's wait, members, gate questions |

**Sentences naming moves, PRs or issues whose state may have changed (read on GitHub now):**

| claim | verdict |
|---|---|
| Closed lines for #447, #448, #1 (PR #479, #481, #488) | hold: all three closed 2026-12-21, and each was its move's umbrella and only member |
| Batch 13's carry line (round 2's fix 4) | holds: #63 and #148 are in move 65 |
| Batch 46's carry line, "Carried by move 65, #491" | holds |
| Batch 81's clause on `research/segment_low_flow.md` | holds: line 135 there cites the flow file's percent-of-MAD needs |
| Tracks: "#462 in flight, its pull request (PR #469)" | holds: #462 open, PR #469 open, title as written |
| "#462's pull request (which changes the chinook page only)" | holds: under `research/tuning/` PR #469 changes only `chinook_rearing.md` and its block |
| Moves 44, 49 and 60 each edit `R/tuning_report.R` | holds: `lanes` lists it in 44–49, 44–60 and 49–60 |
| Batch 80: move 55 edits `0280`, move 60 runs it; neither is merged | holds: #465 and #466 open, their branches on origin; `lanes` clash 55–61 on `0280` |
| Batch 80: move 55's plan compares with the 2026-12-15 logs | holds: the newest `0280` logs on `main` are still 20261215 (PR #481 changed `QUOTED_DEFAULT` and committed no `0280` log) |
| Batch 80 premises (`QUOTED_DEFAULT` lacks the thermal file) | holds at HEAD; PR #481 added only `research/segment_low_flow.md` |
| Batch 81: 3,026 and 2,980 words; "no open move edits either file" | holds: `main` did not touch `research/flow_requirements.md` or `research/fdis_export.md`; `lanes` FREE for 62 |
| Batch 82 (#474, `R/tune_score.R`) | holds: #474 open; the file is unchanged on `main` |
| Batch 83: one hit is an open member of move 11 | holds: #4 open, move 11 waiting |
| Batch 46 and #491: link's province-wide builds are still waiting | holds: link#502 ("Province-wide builds at the new tokens (waiting)") is open |
| Batch 46: link merged `default_minimal_mad` on 2026-12-15; wet's blended build live since 2026-12-15 | holds: matches #348's body (lines 11 and 13) |
| Moves row 65 and #491: #162 not landed | holds: #162 open |
| Batch 68 (move 49) waits on move 65's promotion | holds: `0335` reruns `vignette_chinook.R`; Moves row 49 lists 65 |
| #313 (move 28), which `next` names | open; the pass makes no claim about it |

**Lists derived from code that `main` changed after 7f3f1c80:**

| place | verdict |
|---|---|
| Batch 46 Touches (line 1102): the five tuning `.bib` files | holds in effect. PR #488 made `data-raw/vignette_bib.R` also write `vignettes/planning-method.bib`, and `0335` reruns that script. But that bib cites no tool and has no `version` field, so a promotion leaves its bytes unchanged. No open move names the file either, so `lanes` misses no clash. #491 and its draft say "the vignette bundles and bibliographies". Not a finding. |
| task_plan.md:88 and findings.md:129, the new pair 59–65 | report-time record (accepted, like the `**Verified:**` block); the pair is gone now that move 59 has merged |
| task_plan.md:251, "no `CLASH` beyond the six named above" | still met: five of the six remain, and no new pair appears |
| findings.md:151–157 ("The build") | holds as a record. Line 157's "six planned new clash pairs" was true at step 7, before the second merge. The second-merge bullet (round 2's fix 5) names #1's closure. That merge also removed the 59–65 pair, which narrows the clash set and leaves the PR's verification unchanged. |
| Placed count (task_plan.md:216, findings.md:141) | report-time record; `unplaced` over the frozen 76 is empty now |

**Public-repo rule:** no host name, private repository, client identifier or home path in the pass's tracked text. The
sweep's only hits are the accepted branch-name `project_repo` false positive in `planning/active/`.
