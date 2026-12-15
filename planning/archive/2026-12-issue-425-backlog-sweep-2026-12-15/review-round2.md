# Code check, round 2 (#425)

## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of every H3 under `## Mechanisms` (all fourteen; table rows and evidence blocks skipped; the
  last eight read by their bold lead sentences). None of the headings under `## Rules that stand alone`, `## Security`
  and `## Spreadsheets and PDFs` read: the diff is prose and tables, no code.
- code-check-r.md: no headings read (the diff adds no R); all skipped.
- code-check-shell.md: no headings read (the diff adds no shell); all skipped.
- code-check-spatial.md: no headings read (the diff adds no spatial code); all skipped.

## What was checked

- Round 1's fix (0a0bb4fb): every one of the twelve `scripts/logs/rag/20261215_0150_395_{check,push,update}_*.log`
  carries the notice as a block that opens "duckdb keeps downloaded extensions" and ends at the `?duckdb_storage` line.
  Each block is 8 lines. There is 1 block in each check log, 2 in each push log and 7 in each update log, as
  `findings.md` lines 23 to 26 and `review-plan.md` line 18 now say. No other place on the branch takes a count from a
  pattern match. "Twelve committed store logs" is the 12 `.log` files; the run's `.txt` and `.csv` are not logs. 80
  frozen issues, 13 of them in `## Singles` (counted by set intersection).
- The `changed` counts against each check log's own summary: 111/209, 147/514, 13/55 and 4/115. `coho` read 53 of 53
  `ok` in `20261204_check_coho.log`. #420's body gives 109 of 208 and 140 of 511 (2026-12-07). The two quotes from the
  archives are verbatim: move 35's "sanitized … tempdir notice dropped" and move 39's "the four patched Peace report items".
- GitHub: #318, #385, #395, #397 and #417 closed by PR #424, and #407 by PR #423. PR #421 closes #381, #384, #386, #387,
  #391 and #394. #419, #420, #425 and #426 to #429 are open. #419 and #420 were created 2026-12-14. #430's body matches
  batch 69 (why here, Touches, gate and its counts, members). Batch 58's members are the four closed with #395.
  `origin/main` has not moved since the branch's last merge.
- Parser (published tree), read-only: `list` reads move 50 as open, lane W, waits on 39, model sonnet, and move 36 as
  waits on `35, 40, 42, 45, 50` (35, 40, 42 and 45 ticked). `next` and `free` run (`free` names #430). `lanes` prints
  `CLASH 36 50` on the three scripts and FREE for every other pair with 50, with no UNKNOWN. `unplaced` over the frozen
  set prints only #425. Order row 69 has 7 cells, like its header.
- `.knw_path_rel()` is at `R/run_ledger.R:63` and maps paths to repo-relative or `~`. None of the three scripts writes
  a log of its own.
- Public text: no host, credential, client or private repo name in the added lines. `progress.md`'s resume block names
  the checkout as a `~`-relative path, which is the form the repo's log rule asks for. Earlier archives carry it, and
  the public sweep counts it as a baseline, so it is not raised here.

## Findings

- **[severity: fragile]** planning/backlog.md:1468 (also planning/active/findings.md:22 and :158,
  planning/active/task_plan.md:35, planning/active/review-plan.md:19): "move 39 read its logs for home paths only" is
  false against move 39's own record.
  - Its code-check round 1 (`planning/archive/2026-12-issue-395-habitat-modelling-peace-scans/review-round1.md:22`)
    found that the notice's second line printed a per-user temporary path.
  - Its README (line 15) says "the logs were scrubbed before they were committed": the path was rewritten by hand to
    the generic `/tmp/Rtmp…` form the committed logs now show.
  - Its round 3 grepped every log for many classes of private fact, not home paths alone.
  - What the sentence needs is still true: the notice block was kept in all twelve logs.
  - It matters because the sentence is #419's evidence. It contrasts move 35's hand sanitizing with a move 39 that
    supposedly only read its logs, when move 39 also sanitized its logs by hand. That is the recurrence the
    ranked-first move exists to end, and batch 69's prose shows it as a narrower failure than it was.
  - Suggested wording: move 39 scrubbed the notice's temporary path by hand and kept the notice.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" (its "Compression runs both ways" paragraph:
    compressing evidence added a quantifier, "only", that the source does not support).
- **[severity: fragile]** planning/backlog.md:359 against planning/backlog.md:1480 (and #430's body): the same gate is
  described two ways.
  - Order row 69 gives #419's first route as "a filter in each script".
  - Batch 69's section and #430 give it as "a filter the three scripts share". That is the shape the plan review folded
    in (G2): it put `R/run_ledger.R` and its test on Touches for a shared helper.
  - The two are different designs, offered as one option of one gate. A plan session that reads the Order row's
    summary gets the per-script version, which the Touches line does not cover. ("In each script" is #419's own
    wording; the sweep's decision replaced it everywhere but this cell.)
  - **Rule:** none

No other issue found. The new rows, sections and closures parse, place every frozen issue, and agree with GitHub, the
logs and #430.

index, diff and changed files read from file
