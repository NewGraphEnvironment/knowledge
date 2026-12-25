# Plan review of the parked plan for #301 (target groups), 2026-12-24

Blockers raised: 1
Owner forks: 1

One Plan agent read the plan, findings, #301, #302, #303, #219, link's target-group build, GeoParquet, province-wide
build and trial-map issues, link's backlog, `planning/backlog.md`, CLAUDE.md, `data-raw/public_sweep.py`, and re-ran
the findings expression on the tracked tables. Each finding was probed before it was folded.

## Blocker

1. Phase 2's read of "the last `### Answered at the plan gate`" would take #301's garbled 2026-12-22 record
   (`- 1 link?s PMTiles member closed on: a`) for an answer to this plan's decision 1. Probed (`gh issue view 301`, the
   body's tail): confirmed. Folded: Phase 2 reads only a subsection dated 2026-12-24 or later that answers this plan;
   Phase 1 repairs the record and drops the blank lines.

## Gap

2. Steelhead rearing is `fitted` in `data/thresholds.csv`, so option (a)'s "every tuned rule" was false. Probed:
   confirmed (ST rear `fitted`; ST comparison rows in MORR and BULK). Folded: options say what they cover, option (c)
   adds SETN for steelhead, and whether the umbrella counts steelhead is open decision 2 (the owner fork).
3. "The seven keys still on default in the same places" overclaimed: no candidate group has westslope cutthroat
   comparison rows. Probed: confirmed (16 groups, none a candidate; corrected from 17 in code-check round 1, which had counted the total row `ALL`). Folded: the question says so.
4. The options left out the trial maps of BULK and MORR the owner has already seen. Probed: link's two trial issues,
   closed 2026-12-06 and 2026-12-14. Folded: option (b) is described as that map moved onto the parent gradient with
   grades.
5. Option (c)'s "link's proof groups, the smallest step" rested on builds at an older access version that the
   parent-gradient guard now refuses. Accepted on link's issue text. Folded: that option is dropped; "link already
   proved its parent gradient" is gone from (a).
6. The question was partly written for the builder, and argued Pine by the work done there. Folded: rewritten in what
   the owner sees, each extra group's cost to link said in words; groups named by code and atlas name only.
7. No wording for the unanswered case. Folded: with no answer nothing is recorded, and link's build keeps waiting.
8. #302's edit targeted its first box, which is its own gate decision. Probed: confirmed. Folded: the Problem paragraph
   and the second box.
9. The resume block was missing. Not a defect: step 10's block appends it after this review.
10. The findings table left out rows. Folded: every comparison row of each candidate is listed.

## Ordering

11. Edit #301 first, then link's issue, #302 and the backlog; merge `main` before the backlog edit. Folded.
12. #302's path and format decision could go to this gate. Declined: it is #302's own stored-data decision, planned when
    its wait clears (recorded under "Decided at the gate").

## Assumption

13. link's target-group issue is not a move row in link's backlog, so naming the groups makes it buildable but does not
    schedule it. Folded into "Where the umbrella stands".
14. "If not answered: the build records (a)" defaulted a scope fork. Folded (see 7).
15. Place names in public text: folded; groups are named by code and Freshwater Atlas group name.

## Scope and acceptance

16. The three "Decided at the gate" entries are mechanism. Agreed.
17. Every edit is issue text, so the `github` sweep must run. Folded: once after Phase 2, unconditionally.
18. The sweep reads this repo only. Folded: link's edited body is read by hand against its categories.
19. Missing checks (the same groups and date in four places; link's text kept; the repaired record). Folded into the
    verification. `devtools::test()` kept, worded as showing only that nothing broke.
20. The notes name no other repository's issue and nothing private. Agreed.

## Files the plan names

planning/active/task_plan.md
planning/active/findings.md
planning/active/progress.md
planning/backlog.md
data/thresholds.csv
data/thresholds_groups.csv
data/compare/BT_rear_compare.csv
data/compare/BT_spawn_compare.csv
data/compare/CH_rear_compare.csv
data/compare/CO_rear_compare.csv
data/compare/GR_rear_compare.csv
data/compare/ST_rear_compare.csv
data/compare/WCT_rear_compare.csv
data-raw/public_sweep.py
