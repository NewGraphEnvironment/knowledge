## Outcome

The 2026-12-21 backlog sweep placed every one of the 76 issues open at its report: five moves (61 to 65), each a
batch, and no closures. Move 61 (#489) fixes the evidence gate (#475, #471, #459); move 62 (#490) consolidates
`research/flow_requirements.md` and corrects `research/fdis_export.md`'s pass range (#467, #470); moves 63 (#474) and
64 (#463) are their own umbrellas; batch 46, left in no live move when move 8 merged, became move 65 (#491) with the
remainders of #63 and #148, waiting on link's province-wide builds and the provenance track's #162, and move 49 now
waits on it. The pass's edits were a script (`backlog_pass.py`) checked against the report's draft, so the build wrote
what the report showed. What was learned: main merged three moves (57, 58, 59) while the pass was parked and reviewed,
and each merge can stale a sentence the pass wrote through a file the resume's watch list does not name (move 58's
write-up made batch 81's pointer stale); and a fix to such a sentence has three copies to reach, the batch section,
the plan's umbrella draft and the filed issue, which round 2 found the first fix had missed.

## Measurement

- 76 frozen issues, all placed (`backlog_moves.sh unplaced` empty, #476 exempt); #447, #448 and #1 closed after the
  report and were recorded under `## Closed and transferred`; six issues filed after the report (#477, #482, #483,
  #484, #486, #487) are left for the next pass.
- `lanes`: six new clash pairs at the report (44–65, 49–65, 59–65, 60–65, 55–61, 60–61), five once move 59 merged; no
  `UNKNOWN`. Tick check clean on a copy for every open move.
- Code-check: three rounds, ended by enumeration (the three umbrella bodies in their issue, draft and section, and
  every sentence naming an issue whose state changed); round 2 found a defect inside round 1's fix.

Closed by: the pull request for branch 476-backlog-sweep-2026-12-21
