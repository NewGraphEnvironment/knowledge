# Code-check round 5 of #368

## Checklist read

- `code-check-python.md`: in full.
- `code-check-r.md`: no heading's index line names a tool, shape or pattern this diff uses (markdown and GitHub issue
  bodies, no R); 0 headings read, all not read.
- `code-check-shell.md`: read "`gh` CLI" (the body-file re-read rule among its bullets); the rest not read (no shell in
  the diff).
- `code-check-spatial.md`: no heading applies; 0 read.
- `code-check.md`: the prose of every H3 under `## Mechanisms` (fourteen), table rows skipped.
- index, diff and changed files read from file.

Measured 2026-12-06 06:15–06:30 UTC against `origin/main` 366c9b8d (unchanged since round 4), the branch at ebe48a89,
and GitHub at that time.

## Round 4's fix, against the evidence

- In-flight claims: #344 labelled 05:53:14Z (comment 05:53:15Z), #345 05:53:52Z (05:53:53Z), #357 05:54:28Z
  (05:54:29Z), #358 05:55:05Z (05:55:06Z). The open `in-flight` set today is exactly #344, #345, #357, #358, #365 and
  #368. The Verified paragraph's "moves 30, 32, 33 and 34 were claimed during the go (2026-12-06, 05:53 to 05:55 UTC)"
  holds.
- Move 32's parked plan (`origin/345-backlog-move-32-the-workbook-second-sour` at 0e40df6f, "Initialize PWF baseline for
  #345 (parked)", 06:11:49Z, after #345's batch-51 edit at 05:55:57Z): its frame names batch 51, #359; "Start after
  move 30" is under "Decided at the gate"; Phase 0's first box is "#344 (move 30) merged ... otherwise build nothing";
  Phase 3 is batch 51; Validation closes #359. So "move 32 parked its plan after #345's body gained batch 51, so it
  carries batch 51 and builds after move 30" is true, and #345's new sentence ("Its plan, parked on 2026-12-06 ...,
  carries batch 51 and builds once move 30 has merged") is true.
- #345's body history: 05:55:57Z (this pass), 06:14:43Z (round 4's fix), no edit by another session between them, so
  the fix overwrote nothing.

## Claims re-checked (round 4's table as the list, re-measured)

All true today: 81 open (80 at the go + #369, created 05:55:53Z); the seven closed (#263, #266, #267, #343 by PR #364;
#304, #307 by PR #363; #331 by PR #367, each from `closingIssuesReferences`); `unplaced` prints #369 and #368 only;
`R/compare_rules.R:164-168` and `R/known_spawning.R:112` at 366c9b8d; `DESCRIPTION:55` `fresh,` with no floor; fresh
0.57.1 installed, v0.60.1 latest release; `frs_habitat_predicates()` stops on a table without `near_river_lfid` and
`frs_habitat_classify()` passes it; move 8 and move 32 rows as `list` parses them; Touches over unticked moves give
`CLAUDE.md` [13, 25, 26, 27, 28, 32], `research/fdis_export.md` [32], `inst/NOTICE.md` [25, 26], `R/compare_rules.R`
[8]; `lanes` prints `CLASH 30 32: research/README.md`; PR #363 edits `CLAUDE.md` and
`scripts/0280-literature-verify.R`; PR #364 edits `research/fdis_export.md`; PR #367 edits `inst/method/baselines.csv`;
the six files citing `research/grayling_habitat.md` and the eight citing `research/parameter_sets.md` (with
`research/habitat_literature.md`'s "Spawning") by `git grep` at origin/main; #101 open and parked; #365 in flight on
`track:habitat-map`, #361 on `track:habitat-map`; #358's "moves 11, 25 and 28 wait on it" matches the table.

## Observation, not a finding

The habitat-map line says #361 is "ordered against nothing but the moves that edit `inst/NOTICE.md` (moves 25 and
26)", which is what the Touches say. Move 32's parked plan (Phase 2) would also edit `inst/NOTICE.md` if the owner takes
its Open decision 2's recommended option (a tracked class table). The line's own rule for those moves ("whichever
merges second merging `main` in") would apply to move 32 the same way, so no action changes; the next pass meets it if
the plan's Touches grow.

## Clean

No issues found.
