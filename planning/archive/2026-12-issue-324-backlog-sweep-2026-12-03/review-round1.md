# Code check, round 1: backlog pass #324

## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of every H3 under `## Mechanisms` (all fourteen; table rows skipped). No heading under
  "Rules that stand alone", "Security" or "Spreadsheets and PDFs" names a tool or shape this diff uses (it is markdown
  only), so none of those was read (25 headings not read).
- code-check-shell.md, code-check-r.md, code-check-spatial.md: no heading names a tool, shape or pattern this diff
  uses (no shell, R or spatial code changes), so none was read in full (all headings not read).

## What was run

- `backlog_moves.sh list`, `next`, `lanes`, `free` on `planning/backlog.md`: every row parses (rc 0); the Moves table is
  7 cells wide throughout and move 27's batches cell opens `38, 39, 41:`; the Order table's 43 rows are all 7 cells
  wide. `lanes` on the branch's file is byte-identical to `lanes` on `origin/main`'s copy, as the report says.
- `backlog_moves.sh unplaced` over the 85 open issues prints #324 (named only on the `**Verified:**` line) and
  #326-#329 (filed by this pass and, by the report's own rule, placed at the next pass). Nothing else is unplaced.
- The findings' placed list (81 numbers) against `gh issue list --state open`: every placed issue is open; the only open
  issues not in it are #326-#329.
- `umbrella.sh members/next` on #70 and #139: #70 reads #235, #317, #320, #322, #71 and `next` answers #320; #139 lists
  #323 after #281 and `next` answers #280, matching the backlog's track lines. #312's body carries batch 41 with the
  same Touches and gate as the backlog.
- Spot checks of claims against `origin/main` 490c089a and live GitHub: `CH,spawn,S,no_response` in
  `data/tune/CH_spawn_summary.csv`; `len_breaks` cut with `right = FALSE` (so 0 m lands in the under-50 m class);
  `git grep Reconnaissance1a` empty; the article's section "Why does a cut at a catch matter?" exists; PR #319 (#219)
  and PR #321 (#317) merged 2026-12-02, #317 closed, #282 closed by PR #316; #219's body owes two uploads on Al's word;
  #301's order is #219, #276, ..., #302, #303, #76; `research_check.sh` flags exactly thirteen files, with the word
  counts and dates the new issue bodies quote; batch 29 holds the five files named; link's open #490 and #540 are the
  parent-gradient build and review-map work the gate names.
- Private-text scan of every added line (hosts, machine names, home paths, ports, credential paths, private repo
  names, client identifiers): the only hits are the accepted `~/Projects/repo/knowledge` resume block in
  `progress.md`. The bare "soul" in the `**Verified:**` line matches how the synced `CLAUDE.md` already names it.

## Findings

- **[severity: fragile]** planning/backlog.md:48 (repeated in planning/active/findings.md:69): the `**Verified:**`
  line says "the stream-splits article names neither network's cut tokens". `vignettes/tuning-stream-splits.Rmd:99` on
  `origin/main` does contain the full network's token, `cut-full-top`, in a `stopifnot()` guard. findings.md's own
  Premises section records that line correctly. The reader-facing prose names neither token, so #315's premise still
  holds, but the committed sentence is false about the file as written. It should say "the article's prose" or "no
  token in its text".
  - **Rule:** none

- **[severity: fragile]** planning/active/task_plan.md:97-99 (the report's "Lanes" paragraph): "Every open move still
  chains through `CLAUDE.md` (move 20 first), so the backlog runs one move at a time." Both halves are false against
  the file. Move 18 (batch 27) touches no `CLAUDE.md`, and `lanes` prints `FREE 18 22`, `FREE 18 23`, `FREE 18 25`,
  `FREE 18 26`, `FREE 18 27`, `FREE 18 28`. Move 18 waits on 17 and 20, and move 22 waits on 20 and 24 (24 done). With
  move 20 ticked on a copy, `backlog_moves.sh free` prints two moves, `/planning-init #270` (lane I) and
  `/planning-init #306` (lane M), so once move 20 merges, two moves can run in parallel. The report's own top-three
  item 2 ("Move 18 frees at the same moment") contradicts the paragraph. The owner decides on this report, and the PR
  body may reuse it.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

No parser breakage, no leak, and no inconsistency between `planning/backlog.md` and the bodies of #312, #139, #70 or
#326-#329.

index, diff and changed files read from file
