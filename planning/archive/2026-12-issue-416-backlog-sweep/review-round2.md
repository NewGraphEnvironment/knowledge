# Code-check round 2: branch `416-backlog-sweep-2026-12-14` (#416)

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all 14 H3s under `## Mechanisms`, with the `|` table rows and evidence blocks skipped.
  None of the sections under Rules that stand alone, Security or Spreadsheets was read: no heading there names a tool,
  shape or pattern in this diff, which is Markdown planning text only.
- `code-check-r.md`, `code-check-shell.md`, `code-check-spatial.md`: 0 headings read. None names a tool, shape or
  pattern this diff uses, since no R, shell or spatial code changed.

index, diff and changed files read from file

## What was checked

- Round 1's three fixes:
  - No `52` for the scan count is left anywhere in `planning/backlog.md` or `planning/active/`. The `52` hits that
    remain are batch numbers 52 and 53, a row count in batch 56, review-plan.md's historical line (which carries its
    correction note, and is accepted) and round 1's own record.
  - The recurrence-rule sentence says "first in this pass's ranked list" in `planning/backlog.md:1411` and in the
    findings draft diff. Nothing else claims that move 48 is first in the table. task_plan's "Ranked top three" puts it
    first in the ranked list, which is correct.
  - No home path remains. The public sweep's `tree` scan at the branch head (7a88c34b), run on a scratch clone,
    reports `db 1, host 33, private_repo 12, project_repo 12` and no `local_path`. The seven `project_repo` hits beyond
    the base's five are the branch-name slug in progress.md and review-round1.md, which are accepted. A grep of the
    added lines for private repo, host and credential names finds none.
- Scan at d18f13c3:
  - `-- db 1, host 33, private_repo 12, project_repo 5`: 51 hits in 17 distinct files.
  - The conventions line reads host 3, internal_ref 5 and local_path 1, which makes 9.
  - The host hits are in two tests and one check script.
  - `research/run_archive.md` is among the private-repo hits, as batch 67 says.
- The findings draft diff:
  - Applied with `/usr/bin/patch` to d18f13c3's `planning/backlog.md` and to c5335195's, it applies cleanly.
  - The merged result differs from the branch's file only in the at-the-go tail of the `**Verified:**` paragraph and in
    the two `## Closed and transferred` bullets.
- `backlog_moves.sh` (`list`, `next`, `free`, `lanes`, `unplaced`):
  - Every row parses.
  - Moves 26, 44 and 49 carry the stated waits.
  - `lanes` prints exactly the six new clashes (8–49, 27–49, 38–49, 44–46, 44–49, 46–49) and no `UNKNOWN`.
  - `unplaced` against the 86 issues open now prints #416, #419 and #420 only.
- Placement: "63 named in a batch's `## Order` row" holds when any mention in an Order row is counted. With the 13
  singles and #416, the remaining 12 are on tracks only, so 89 in all.
- Issue dates and states:
  - #411 was filed 2026-12-12, #412 to #414 on 2026-12-13 (UTC), and #417, #419 and #420 on 2026-12-14. None has a
    comment.
  - #413 was filed two minutes after PR #410 merged.
  - #372, #373, #375, #376 and #382 are closed. Each closed at the same second as PR #418's merge.
- Evidence table:
  - It has 1,304 data rows.
  - 38 rows with `variable` `instream_flow`, `depth` or `velocity` lie at data rows 1146 to 1304: GR depth 17, GR
    velocity 16 and FISH `instream_flow` 5, from 14 sources.
  - Those 38 are exactly the rows of that kind that `research/flow_requirements.md` does not name.
  - Row 1146 was added 2026-11-10, after the file's 2026-10-09 verification.
  - `data/flow_members.csv` has 26 rows, and the file's header says 40.
- `research/tuning/` and `inst/vignette-data/` contents and the five `*_tuned.md` files are as stated.
- The bodies of #395 (title, heading, If-we-do-it line, members row, batch sentence, `replace` and `patch` row), #398,
  #310 and #414 match task_plan.md's "Umbrella bodies" text.

## Findings

- **[severity: fragile]** planning/backlog.md:1218: the run is still described as covering "all three issues' rows".
  - Batch 58's #397 paragraph says the batch's single `0275` run (dry, live, no-op dry) goes "over all three issues'
    rows". This pass made the batch four issues (#385, #318, #397, #417).
  - The new #417 paragraph at line 1225 puts #417's `patch` rows in "the same `0275` run as the rows above".
  - The pass updated what that run covers in two places: the Order row 58 ("every `replace` and `patch` row") and
    #395's body. It left the batch prose saying "all three".
  - A move-39 planner reading the batch text gets two statements of the run's scope that disagree, and "all three"
    now leaves out #417.
  - Fix: write "all four issues' rows", or drop the count.
  - **Rule:** code-check.md "One fact derived twice"

- **[severity: bug]** planning/active/findings.md:24: the count of research files citing `research/bull_trout_tuned.md`
  is wrong.
  - The measurement says `research/bull_trout_tuned.md` is "cited by six other research files" and lists six names.
  - `git grep -l bull_trout_tuned -- research` finds seven research files besides itself, plus `research/README.md`.
    The list leaves out `research/habitat_thresholds_tuned.md`, which names it at line 20.
  - Batch 65 in `planning/backlog.md` (five bull trout files, `research/habitat_weights.md` and
    `research/habitat_thresholds_tuned.md`) is correct. review-plan.md records the "six" beside "five" point as folded,
    but the fold reached the backlog and not this measurement. The archived findings will then disagree with the
    backlog on which files move 46's pointer pass must update.
  - Fix: "seven", with `habitat_thresholds_tuned` added to the list.
  - **Rule:** code-check.md "One fact derived twice"
