# Code-check round 3: branch `416-backlog-sweep-2026-12-14` (#416)

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all 14 H3s under `## Mechanisms`, with the `|` table rows skipped. I read closely "A guard's
  scope, escape hatches, and remedies" (restatements, "Compression runs both ways") and "One fact derived twice". No
  heading under Rules that stand alone, Security or Spreadsheets was read: none names a tool, shape or pattern in this
  diff, which is Markdown planning text only.
- `code-check-r.md`, `code-check-shell.md`, `code-check-spatial.md`: 0 headings read. No R, shell or spatial code
  changed, so none names a tool, shape or pattern this diff uses.

index, diff and changed files read from file

## Mechanism

Rounds 1 and 2 found the same mechanism. One fact is restated in several places: the Moves row, the `## Order` row, the
batch prose, the `**Verified:**` line, findings.md, task_plan.md and the issue bodies. An edit or a measurement reached
some of those copies and not the others. The places it reaches are:

- every copy of a count or a member list the pass wrote;
- every batch section whose waits or membership the pass changed;
- the pre-existing prose in those sections, which states waits and states of moves in the present tense.

## What was checked

- **Parser.** `backlog_moves.sh` `list`, `lanes`, `next`, `free` and `unplaced` (the 86 issues open now) run on the file:
  - Every row parses.
  - Moves 26, 44 and 49 carry the stated waits.
  - There are exactly six new clashes (8–49, 27–49, 38–49, 44–46, 44–49, 46–49), with no `UNKNOWN`.
  - Only #416, #419 and #420 are unplaced.
  - `tick` on a scratch copy for #413, #412, #411, #414, #395, #398 and #310 ticks each row.
- **Public sweep.** `public_sweep.py tree` on a scratch clone at d18f13c3 reads `db 1, host 33, private_repo 12,
  project_repo 5`, which is 51 hits in 17 files. The conventions line reads host 3, internal_ref 5, local_path 1, which
  is 9.
  - The host hits are in two tests and one check script.
  - The private-repo hits are in `DESCRIPTION`, comments, error messages and `research/run_archive.md`. The package they
    name is public.
  - The project-repo hits are in three additions tables, and the database hit is in the workbook class table.
  - Moves 25, 38 and 43 are the open moves whose Touches name those tables.
- **`research_check.sh` at d18f13c3.** The four flags and word counts are as stated: 5,913; 4,903; 2,226; and 3,159.
  #329 is open and carries `research/field_gradient.md`.
- **Evidence table.**
  - It has 1,304 data rows.
  - 38 `instream_flow`, `depth` or `velocity` rows lie at data rows 1146–1304: GR 33 and FISH 5.
  - Data row 1146 was added 2026-11-10, after the 2026-10-09 verification.
  - `data/flow_members.csv` has 26 rows, and the file's header says 40.
- **References to the replaced files** (git grep at d18f13c3):
  - `bull_trout_tuned` is cited by seven research files and the README.
  - Every reference to the five replaced files, to the rainbow file and to the cross-key file is inside batch 65's
    Touches, CLAUDE.md, NEWS.md, the research README, `research/minimal_network_tuning.md`, the bundle script and the
    repick test.
- **Issues.**
  - #372, #373, #375, #376 and #382 are closed. PR #418 merged at 16:37:58Z and names those five as closing.
  - 86 issues are open: 89 − 5 + #419 + #420.
  - #417's title equals #395's new members row. Its body has four items and a fifth report with no `CITATION.cff`.
  - `0275` accepts a `patch` action (`ACTIONS`, `do_patch`).
- **Copies of the pass's changes.**
  - Batch 58 has 4 issues in its Moves row, its Order row, the #397 paragraph ("all four") and #395's title, heading,
    If-we-do-it line, members table and batch sentence.
  - Move 26 waits on 47 in its row, in batch 37's prose, in #310's task and in batch 66.
  - Move 49 waits on 8, 27, 38, 44 and 46 in its row, in batch 68 ("those four, and on move 46") and in #414's line.
  - The Verified line, the Closed and transferred bullets and findings' measurements agree with the above.
  - No private name or home path is among the added lines.

## Findings

- **[severity: fragile]** planning/backlog.md:1314–1315: batch 63 still states move 44's waits as move 13 and move 27
  only.
  - Its prose explains its waits as "so this move waits on move 13 … so it waits on move 27 too". This pass added a
    third wait, on move 46, to move 44's row and to #398's task list.
  - The pass recorded that wait only in batch 65's prose, which is the other move's section. For move 26 it wrote the
    new wait into the waiting move's own section (batch 37: "so this move waits on move 47 (the 2026-12-14 pass)").
    Earlier passes do the same, for example batch 46 says "so the build waits on move 38 too".
  - A move-44 planner reading batch 63 gets two of its three waits, and the reason for the third sits elsewhere. This
    is the mechanism again: an edit reached the row, the issue body and the other batch, but not this batch's own
    statement of the fact.
  - Fix: add a sentence to batch 63, as batch 37 got. For example, "it redraws every page under `research/tuning/`,
    which move 46 (#413) adds six to, so it waits on move 46 too (the 2026-12-14 pass)."
  - **Rule:** code-check.md "One fact derived twice"

- **[severity: fragile]** planning/backlog.md:1209: batch 58 still says that "move 35 is in flight".
  - This sentence predates the pass, in the section the pass edited. It reads "Moves 35 and 28 also write the verdicts
    table, and move 35 is in flight, so this move waits on move 35 and move 28 on this move."
  - The pass's own at-the-go record contradicts it. The `**Verified:**` line (line 162) and the Closed bullets
    (lines 1504–1505) record move 35 as done in PR #418. Move 35's row and batch 52/53 checkboxes are ticked.
  - The new #417 paragraph, eleven lines below, is written on the premise that move 35 is finished ("split from it, so
    it joins this move and not that one").
  - Move 39's wait on 35 is now satisfied, which `free` confirms by listing #395. Only the reason in the prose is stale.
  - Fix: past tense, for example "move 35, which merged in PR #418, also wrote it".
  - **Rule:** code-check.md "One fact derived twice"

- **[severity: bug]** planning/active/findings.md:36–37: the #411 measurement's list of where the private-repo hits sit
  leaves out `research/run_archive.md`.
  - It says every private-repo hit sits "(in `DESCRIPTION`, code comments and error messages)". The scan at d18f13c3
    also puts one in `research/run_archive.md:57`, which is research prose and none of the three.
  - Batch 67 in `planning/backlog.md` (line 1404) has the complete list, "`DESCRIPTION`, code comments, error messages
    and `research/run_archive.md`". Round 2 confirmed that the backlog's copy is right and did not check this one.
  - The archived findings will disagree with the backlog on which file kinds move 48's triage covers. It is the same
    shape as round 2's "six research files": a member list corrected in one copy only.
  - Fix: add "and `research/run_archive.md`" to the parenthetical.
  - **Rule:** code-check.md "One fact derived twice"

- **[severity: fragile]** planning/backlog.md:1360–1361: batch 65's list of what names
  `research/habitat_thresholds_tuned.md` is incomplete.
  - The list is "`CLAUDE.md`, `NEWS.md`, `research/minimal_network_tuning.md`, the chinook bundle script and a test".
    At d18f13c3, `research/habitat_weights.md` and `research/README.md` also name it, besides the five `*_tuned.md`
    files the move rewrites.
  - Neither omission changes a lane or a wait. `research/habitat_weights.md` is already in the Touches line, and the
    README is excluded from Touches by the pass's own rule.
  - The sentence still gives a member list that a gate choosing to fold or archive the file would act on. findings.md's
    copy ("… and research files") is not wrong, so the two copies differ.
  - Fix: add `research/habitat_weights.md` and the research README to the list, or write "among others".
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" (a restatement names its population by
    member list)
