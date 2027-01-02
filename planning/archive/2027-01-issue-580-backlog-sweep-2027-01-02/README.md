# Backlog sweep 2027-01-02 (#580)

## Outcome

The pass placed the three issues the last one filed: #573 (`research/large_rivers.md`), #574 (`research/run_archive.md`) and #575
(`research/zotero_database.md`) are moves 84, 85 and 86, each its own umbrella, and all three can start now. Batch 46, the waiting retune,
gained a paragraph on the two November builds `link` renamed: which scripts cannot be pointed at the new names, and until when each build is
needed. The pass closes no issue. Nothing had moved between the plan and the go, so the draft made at planning became the file, and the
review is where it changed: statements that one reviewer had passed were found false by the next, each because a count or a list was given as
complete without being taken from the population. What ended that was giving a reviewer every added sentence by number, and
cutting the sentences found short twice instead of rewording them again.

## Measurement

- 54 open issues read and frozen, 54 placed: 14 in moves, 13 singles, 24 on tracks, 2 through open batches, and this pass's own.
- Review, by round: 3, 2, 3, 1 and 0 findings, 9 in all, every one fixed. Three were made by an earlier round's fix: a command split over two lines, which would
  have run the whole evidence gate in place of one file's quotes, a count of published sets one short, and a wrong verb. Round 3 enumerated the 110 sentences and table rows the
  pass adds, with two reviewers.
- Every script that opens a database was searched for where it takes `link`'s schema name from: an environment variable, a name in its code, the parent
  table's record, or, for one script, the evidence ledger.

## Evidence

- `backlog_edits.py`: the pass's edits, which give `planning/backlog.md` from the file at a7c1f747.
- `review-round*.md` and `review-verdict.md`: each round's claims against their sources, and how the loop ended.

Closed by: the pull request for branch 580-backlog-sweep-2027-01-02
