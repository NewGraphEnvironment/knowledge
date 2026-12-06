## Outcome

The 2026-12-06 backlog sweep. It placed the seven issues the file did not name (#369, #371 to #376) in three new
moves: move 35 (#382) carries batch 52 (merge `fraser`'s twice-filed reports and drop its copies, #372 and #373) and
batch 53 (rebuild `pine` and `peace` through cred, #375 and #376); move 36 (#374) rebuilds `fraser` through cred;
move 37 (#369) folds `research/parameter_sets.md`. Moves 11 and 28 now wait on the new moves where they share files.
The build also did #371, as the owner answered at the plan gate: #301's waits-on cell for #219 now parses, and #177,
#180 and #232 no longer carry `umbrella`. It filed #383 to re-verify `research/stream_temperature.md`. Moves 30 and 34
merged on `main` during the build, and their closures were recorded as facts. What was learned: a fact the pass
writes in several copies goes stale in the copy written from an older version of it. #382's start line named one of
the two moves it waits on, and an older batch counted move 28's waits from before this pass. The review's
enumeration of every copy found both and ended the loop clean after five rounds.

Closed by: the pull request for branch 377-backlog-sweep-2026-12-06
