## Outcome

The 2026-12-15 backlog pass. It placed the two issues the file did not (#419, #420) in a new move, move 50 (#430,
batch 69: store logs written sanitized, the cred-built stores' checks read ok), and did not fold them into move 36,
whose design gate is the store lane's heaviest. Move 36 now waits on move 50 for the three scripts both edit. No
closures. At the go, moves 39 and 45 had merged, so the six issues they closed went to `## Closed and transferred`.
#426 to #429, filed after the report, are left for the next pass. The research-file check, run again at the go,
flagged three files the read had not (move 38's additions took `research/fdis_export.md` over the length limit, and two
files aged past the limit overnight), so #431, #432 and #433 were filed for the next pass to place. What the review
taught: five rounds, each finding a sentence about another move or the tree that came from an intermediate account (the
plan session's state, the Plan review's wording, the last round's finding) rather than from the artifact it names. One
finding sat inside a previous fix. The loop ended on an enumeration of the 77 sentences and cells the branch added to
`planning/backlog.md` and to the bodies of #430 to #433.

## Measurement

80 issues frozen, all placed (44 batched, 13 single, 22 on a track, #425 named on its `**Verified:**` line). At the go:
78 open, 6 closed and 4 filed since the report. Move 39's check logs: 111 of 209 `bull_trout_grayling` rows, 147 of 514
`habitat_modelling`, 13 of 55 `coho` and 4 of 115 `peace` read `changed`. Each of its 12 store logs carries duckdb's
8-line tempdir notice once (check), twice (push) or seven times (update); the first count, "6 to 38 lines", counted
every line matching `duckdb` and was corrected in review round 1. The research-file check flagged four files at the
read and seven at the go.

## Evidence

`scripts/logs/rag/20261215_0150_395_*.log` (move 39's store logs, the measurements above); `review-round*.md` and
`review-verdict.md` here.

Closed by: the pull request for branch 425-backlog-sweep-2026-12-15
