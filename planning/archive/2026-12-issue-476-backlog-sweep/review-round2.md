# Code-check round 2: the #476 backlog pass

## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of every H3 under `## Mechanisms` (14 headings), table rows and evidence blocks skipped.
- code-check-shell.md, code-check-r.md, code-check-spatial.md: no section read in full; the diff is Markdown and one
  Python script, and no index line in those three files names a tool or shape it uses.
- index, diff and changed files read from file.

## What was run (read-only)

- `backlog_moves.sh list | next | free | lanes` on `planning/backlog.md`: every Moves row parses at seven cells, no
  `WARN`; moves 61 to 64 open, 65 `waiting`, 49 waits on 65; `next` and `free` name free moves. `lanes` against the
  merge-base's file prints exactly six new clash pairs (44–65, 49–65, 55–61, 59–65, 60–61, 60–65) and no `UNKNOWN`.
  Every Order-table row has seven cells.
- A trial `git merge origin/main` in a scratch worktree: main has moved again since the branch's last merge (move 59,
  #1, ticked by PR #488). The merge is clean and the merged file lists move 59 as done; the pass wrote no sentence about
  move 59 or #1. The resume's merge step covers it before the push.
- Facts checked at HEAD: `QUOTED_DEFAULT` lacks `research/thermal_requirements.md` and holds
  `research/segment_low_flow.md`; the research-file check reads `research/flow_requirements.md` at 3,026 words and
  `research/fdis_export.md` at 2,980; move 55's parked plan diffs its full `0280` run against the 2026-12-15 logs;
  link's `default_minimal_mad` (link#621, closing link#598) closed 2026-12-15 and link's province-wide-builds move is
  open and waiting; PR #469 is open and changes only the chinook page under `research/tuning/`; #4 is the open hit of
  #463 that sits in batch 17; move 8's gate decision 4 is #162 before the retune's runs; #447 and #448 are closed;
  every other issue the pass names is open.
- `gh issue view` 489, 490, 491; `python3 -I data-raw/public_sweep.py tree` (seven `project_repo` hits, all the branch
  name in `planning/active/`, the accepted #463 false positive; round 1's review file adds the seventh).

## Findings

- **[severity: fragile]** planning/backlog.md:1852 against issue #490's body and planning/active/task_plan.md:154 —
  Round 1's fix (the batch 81 sentence the task names) put the constraint that `research/segment_low_flow.md` cites the
  flow file's percent-of-MAD needs (its line 135), so the consolidation keeps them or updates that citation, into the
  backlog file only. #490, the umbrella `/planning-init` plans move 62 from, still says only "no open move edits either
  file", and so does the draft it was filed from. A planner reading the issue consolidates
  `research/flow_requirements.md` with no word that another research file points into it, and can leave that pointer
  dangling. Add the clause to #490's body (edit, not a comment); the draft is archived as it stands.
  - **Rule:** code-check.md "A fix lands in one of two callers that share a harness"
- **[severity: fragile]** planning/active/findings.md:147 — "neither touches an anchor of `backlog_pass.py` or a
  sentence of the pass" is the archive's record of what main's merge changed, and round 1 found that main's new
  `research/segment_low_flow.md` did make one of the pass's sentences (batch 81's) wrong. The record says the pass
  needed no revision after the merge when it needed one; a reader of the archive gets the wrong account of the build.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"
- **[severity: fragile]** planning/backlog.md:581 — Batch 13's carry line still says the remainders of #63 and #148
  were "left unplaced at its gate (2026-12-20), which the next `/backlog-sweep` places". This pass placed both in move
  65 and rewrote the identical clause on batch 46's carry line (now "Carried by move 65, #491"), but left this sibling.
  A session reading batch 13 is told a sweep still owes their placement.
  - **Rule:** code-check.md "Written data outlives the fix"

Nothing else found: the file parses, its waits and the waiting move's state read as intended, the umbrella numbers
agree across the Moves table, the Order table, the carry lines and the filed issues, and the other claims the pass wrote
hold at HEAD. No host name, private repository, client identifier or home path in the pass's tracked text.
