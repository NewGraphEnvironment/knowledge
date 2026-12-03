## Outcome

The backlog pass of 2026-12-03 placed every open issue in `planning/backlog.md` again: batch 41 (#315, where each
network cuts, in the stream-splits article) joins move 27; #311 and #318 are singles; #320 and #322 are named on the
gradient track and #323 on the baselines track; no closures. It edited move 27's umbrella #312 (batch 41's section),
#139 (a #323 row after #281) and #70 (its members table rewritten member-first, so `umbrella.sh next` now offers #320),
and filed four research issues for the next pass to place: #326 (`bt_spawning.md`), #327 (`habitat_weights.md`) and
#328 (`ip_models.md`) to re-verify, and #329 to fold `field_gradient.md`. The plan was parked for the owner's go and
built on the resume. What was learned is about the planning record, not the backlog: the review's four rounds made
eleven findings, two in `planning/backlog.md`'s new lines and nine in the plan's own report and records, each written from
intent or an earlier reading rather than from the artifact, and copied into two or three files, so a fix to one copy
left others wrong (#276's PR #325 had opened during the plan; a fix to the lanes framing missed its copy in the ranked
top three).

## Measurement

- 81 open issues frozen at the plan and again at the go: 81 placed (32 batched, 11 move umbrellas, 13 singles, 24 on
  tracks, and #324 on the `**Verified:**` line); `backlog_moves.sh unplaced` over the 85 open after filing prints only
  #324 and #326 to #329.
- `lanes` on the new file is byte-identical to `main`'s: batch 41's only path was already in move 27's Touches. Move 20
  comes first; with it ticked on a copy, `free` names moves 18 and 22 together. The plan had said the backlog ran one
  move at a time; review round 1 measured otherwise.
- soul's research-file check flagged 13 files: four new issues, five carried by batch 29, three by #211, one by #311.
- Review: 4 rounds plus the plan review; round 3 measured about 100 claims over the branch, round 4 the 26 the fix
  commits wrote.

Closed by: the pull request for branch 324-backlog-sweep-2026-12-03
