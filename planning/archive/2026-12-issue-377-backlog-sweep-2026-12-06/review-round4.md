# Code-check round 4 of #377 (backlog sweep 2026-12-06)

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all 14 H3s under `## Mechanisms` (table rows skipped), "One fact derived twice" and
  "Written data outlives the fix" above all; none of the other headings read (no heading under the other sections
  names a tool, shape or pattern this Markdown diff uses).
- `code-check-shell.md`: "`git diff a..b` compares TIPS; ...", "A failed `git fetch` leaves the comparison you make
  next reading stale refs", "`git worktree prune` deregisters every missing worktree ..." (this round's merge probe used
  a scratch worktree, removed by `git worktree remove --force`), "A list read page by page repeats an item ..."; the
  other headings not read (the diff holds no shell code).
- `code-check-r.md`: no heading read (no R in the diff); all others not read.
- `code-check-spatial.md`: no heading read (no spatial code); all others not read.

Index, diff and changed files read from file.

## The mechanism

Round 3's finding was one fact (what move 35 waits on, so when it may start) held in several copies, one of them
(#382's start line) written from the narrower, pre-Plan-review version of it (move 34 only, before B1 added move 33).
The pass re-wrote the copies it authored, but every copy of a wait fact the pass *changed* is reachable by the same
mechanism, including copies an earlier pass wrote. So the enumeration below covers every statement of a wait, a
waiter, a start condition or a derived count of them for moves 11, 28, 33 to 37, in the file (new and old sections),
#382's live body and the report, and every other fact the pass wrote twice. Source of truth for waits:
`backlog_moves.sh list` and `lanes` on the branch's file (run 2026-12-06 after `git fetch`; rc 0, 78 pair lines, no
UNKNOWN for 35 to 37), plus the clash reasons in the batches.

Parser facts: 11 waits `10, 34, 36` (state waiting); 28 waits `13, 20, 22, 23, 25, 26, 27, 32, 33, 34, 35, 36` (12
moves); 33 `23`; 34 `23`; 35 `33, 34`; 36 `35`; 37 `—`. Lanes with a new move: 11-36 (0161, 0154), 28-35 (verdicts),
28-36 (0153), 33-35 (verdicts), 34-35 (key map, 0150, tags, map script), 34-36 (0153, key map, 0150, 0154, 0156, tags,
map script), 35-36 (key map, tags, map script, 0150); 37 clashes with nothing. `free`: #345, #357, #358, #369.

## Enumeration: wait facts

| place | statement | verdict |
|---|---|---|
| backlog Moves row 11 | waits `10, 34, 36`, **waiting** on Al's word | agrees (parser reads waiting) |
| backlog Moves row 28 | waits gains `35, 36` | agrees |
| backlog Moves rows 33, 34 | `23` | agrees (unchanged) |
| backlog Moves row 35 | `33, 34`, open, lane W, opus | agrees |
| backlog Moves row 36 | `35`, open, lane W, opus | agrees |
| backlog Moves row 37 | `—`, open, lane X, sonnet | agrees; X used by no other row |
| backlog `**Verified:**` 2026-12-06, last clause | "moves 11 and 28 wait on move 36, and move 28 on move 35, which waits on move 33" | true as written; not exhaustive (35's wait on 34 is carried by "split from move 34" and the row); no start instruction; report-time record (accepted) |
| backlog `**Verified:**`, "on move 34's branch, not yet on `main`" | | true at report time (accepted); false since PR #379 merged at 18:07Z (see note) |
| backlog Order row 52 why-here | "#374 is blocked by both" | agrees (#374 body) |
| backlog Order row 53 why-here | "after batch 52" | agrees (same move) |
| backlog Order row 54 why-here | "blocked by batch 52; ... moves 11's and 28's scripts ..., so both wait on it" | agrees |
| backlog Order row 55 why-here | "no open move edits the file" | agrees (only batch 55's Touches names `research/parameter_sets.md`) |
| backlog batch 52 | move 35 waits on move 34 (map script, `twin_same`) and on move 33 (verdicts); move 28 on move 35 | agrees with rows and lanes 33-35, 34-35, 28-35 |
| backlog batch 53 | "After batch 52, in the same sitting" | agrees |
| backlog batch 54 | waits on move 35; move 11 waits on it (0154, 0161); move 28 waits on it (0153) | agrees with lanes 11-36, 28-36 |
| backlog batch 55 | "No open move edits the file" | agrees |
| backlog batch 17 (move 11), line 926 in batch 49 | "`0154` is also in move 11, waiting on the owner's word" | agrees |
| **backlog batch 47, line 889** (written by the 2026-12-04 pass) | "move 28 waits on ten moves, so these wait on one and move 28 on this move" | **disagrees**: move 28 waits on 12 moves since this diff (finding 1) |
| #382 live body | waits on move 34 and move 33; moves 28 and 36 wait on this move; "once moves 33 and 34 have merged" | agrees |
| task_plan Decided | move 11 waits on 36; move 28 on 35 and 36 (verdicts, 0153) | agrees |
| task_plan Moves and batches | 35 waits on 33 and 34; 36 on 35; 37 on nothing | agrees |
| task_plan Ranked three | 1: 34 unblocks 35 and 36, 11, 25, 28 wait on it; 2: 37 the only new free move; 3: 35 once 33 and 34 merge | agrees (rows waiting on 34 are exactly 11, 25, 28, 35) |
| task_plan Lanes | the seven pairs, paths and resolutions | agrees with `lanes` line for line |
| progress.md | round-3 fix recorded | agrees |
| review-plan.md B1, G2 | 35 waits on 33 and 34; 28 gains 35 and 36 | agrees |

## Enumeration: other facts written twice

| fact | copies | verdict |
|---|---|---|
| batch 52 Touches | backlog / #382 / task_plan | identical (5 paths) |
| batch 53 Touches | backlog / #382 / task_plan | identical (4 paths, line edits in words) |
| batch 54 Touches | backlog / task_plan | identical (9 paths, same order) |
| batch 55 Touches | backlog / task_plan (no list; "research/README.md row is a line edit") | agree |
| gates 52 to 55 | Order rows / batch sections / #382 / task_plan | agree |
| headless cells | Order rows 52-55 (`—`, `—`, `—`, `likely`) / task_plan | agree |
| member lists and counts | Moves rows (4, 1, 1) / Order rows (2, 2, 1, 1) / #382 tables (#372, #373; #375, #376) / task_plan header (3 moves, 4 batches) | agree |
| #382 title and body | live / task_plan | identical but for the accepted dropped sentence and trailing blank lines |
| #383 body | live / task_plan | identical but trailing blank lines |
| #371 edits | backlog closed line / comment on #371 / #301 live body / labels | agree: #301's #219 cell reads `#365 merged`, note in the piece cell; #177, #180, #232 carry no label; move umbrellas from #248 on carry none, so "since move 20" / "from move 20 on" both hold |
| placed count | task_plan (50, 13, 22, #371, #377 = 87) / findings | agree |
| research flags | backlog Verified (nine, one new) / task_plan / #383 | agree |

## Findings

- **[severity: fragile]** `planning/backlog.md:889` (batch 47, outside the diff's hunks) — "move 28 waits on ten
  moves, so these wait on one and move 28 on this move". That count was move 28's waits-on cell when the 2026-12-04
  pass wrote it (`13, 20, 22, 23, 25, 26, 27, 32, 33, 34`, ten moves); this diff adds `35, 36`, so the row now names
  twelve and the sentence contradicts the table it justifies. It is the round-3 mechanism one copy over: the pass
  changed a wait fact (move 28's waits) and re-wrote the copies it authored, but not this derived count in an older
  section. No start decision reads it, so the harm is a false present-tense claim a reader checks against the row and
  finds wrong. Fix: "move 28 waits on twelve moves" (or drop the count: "move 28 waits on many moves").
  - **Rule:** code-check.md "One fact derived twice"

## Note (not a defect of this diff)

`origin/main` moved during this round: PR #379 (move 34, #358) merged at 18:07:05Z, closing #334, #337, #338 and
#358, and `da530db1` ticked move 34 (row and batches 48 and 49). A trial `git merge origin/main` in a scratch worktree
**conflicts** in `planning/backlog.md`'s Moves table: main's ticked move-34 row sits on the line the branch's new rows
35 to 37 follow, and the conflicted file makes `backlog_moves.sh list` refuse (line 163). Resolve by keeping main's
ticked row 34 and the branch's rows 35 to 37; then, as move 30's closures were, record "#334, #337, #338, #358: closed
since the report, done in PR #379 (move 34)" under `## Closed and transferred`. After that, move 35's wait on 34 reads
ticked and `free` still withholds it (move 33, #357, is open), which is what #382's "once moves 33 and 34 have merged"
says. The `**Verified:**` clause that move 34's inputs are "not yet on `main`" stays as the report-time record.
</content>
</invoke>
