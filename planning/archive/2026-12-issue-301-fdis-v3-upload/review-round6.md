# Review round 6: the merge of origin/main into the branch (faaeb617)

## Checklist read

- `code-check-python.md`: in full.
- `code-check-r.md`: no heading's tool, shape or pattern is used by this diff (two prose files, no R); 0 sections read, the rest not read.
- `code-check-shell.md`: no heading's tool, shape or pattern is used by the diff itself; 0 sections read, the rest not read.
- `code-check-spatial.md`: no heading applies; 0 sections read, the rest not read.
- `code-check.md`: the prose of all fourteen H3s under `## Mechanisms` (table rows skipped), and "Documentation Staleness" under `## Rules that stand alone`; the other standalone headings not read.

## What was checked

- NEWS.md at HEAD: `# knowledge (development version)` is the first heading, holding the branch's one bullet; under it,
  `# knowledge 0.21.1` and every released section below are byte-identical to `origin/main`'s (compared with `cmp`).
  HEAD has 104 top-level headings against main's 103, the one added being the development heading. No conflict markers
  are left in either file.
- planning/backlog.md: `git diff origin/main HEAD` holds exactly the branch's own five hunks (lines 362 to 363, the
  move 46 row at 452, 674, 1116) plus the resolution's one edit at 2023. So nothing of main's is lost and nothing of the
  branch's is duplicated. The branch's rewrite of the #277 singles entry is gone with main's removal of that entry. Its
  one fact beyond the upload date, that #277's edit publishes as a later version, still follows from the file: batch 88
  says move 65's build carries both, and batch 46's text at 1116 says that rebuild publishes as a later version.
- I grepped main's added lines (`git diff <merge-base> origin/main | grep '^+'`) for the upload's old form. In the
  backlog, they hold it at 264 (the pass summary), 354 (the move 69 row) and 2022 (batch 88). The first two are main's
  ticks and were left as main wrote them, by instruction.
- Private text: the merge commit's message and the diff's added lines hold no home paths, host names or private
  repository names.

## Findings

- **[severity: fragile]** planning/backlog.md:2022-2024: the sentence the resolution edited now contradicts itself. It
  still reads "It waits on #219's `knowledge/fdis/v3` upload ... (2026-12-22; uploaded 2026-12-23): ... so a change
  merged before it would publish old effort beside new passes". So batch 88 says the move waits on an upload that the
  same parenthesis says has happened, and it gives as the reason a risk that the upload has already closed. Before the
  resolution, main's batch 88 agreed with its move 69 row (354) and its pass summary (264): all three said "waiting".
  After it, batch 88 alone says the upload is done, and its main clause still says "waits". This is the one line the
  resolution wrote, so it is not one of main's accepted ticks. Either the clause is reworded to match the date (for
  example "It waited on ...", with the risk clause in the past), or the date is left out of batch 88 the way it was left
  out of the row. As it stands, a reader of batch 88 cannot tell whether move 69 is still gated.
  - **Rule:** code-check.md "A fix lands in one of two callers that share a harness" ; code-check.md "Documentation Staleness"

index, diff and changed files read from file
