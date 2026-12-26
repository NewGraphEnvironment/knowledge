## Outcome

Planned from #301, this finishes #302: the grading written in `planning/archive/2026-12-issue-302-review-map-grades/` was run on
link's tuned build of the Morice, Bulkley, Pine and Seton, checked, uploaded to the private `habitat/review_grade/` and read
back. `research/review_grades.md` says what was graded, how it agrees with the published grades, what link draws of each rule
and the limits. Link's GeoParquet issue now describes the file it is to write and the grades it reads, column by column.

What was learned is in the wording more than in the numbers. The run repeated its rehearsal to the last figure, and the
review's findings were all in how it was described: a bull trout spawning grade has another base than a rearing grade (visits
that already caught bull trout), westslope cutthroat has a status and no lines in these groups, and `no response` means that
the tuning reads evidence of spawning for bull trout only, not that no record of spawning exists.

## Measurement

902,391 rows, 227,550 graded, 58,816 km, 14 keys, from one run of 1.5 min and an identical second build that was uploaded. The
published grades came back on the published build. Against them, the largest move in a species, stage and group's mean grade
is 0.016 (limit 0.1), and graded km agree to the km in all 15 (limit 10 %). Every row joins to one row of link's export. All 9
files were read back with their checksums, and a request with no credentials is refused. The figures confirmed the
rehearsal's, on the build that link has now merged.

## Evidence

`scripts/logs/habitat/20261226_review_grade*.txt`; `review-round*.md` and `review-verdict.md` here.

## Owed

- Once the merge is in, list what the run's worktree holds on the other machine and remove it with the rehearsal's
  scratch files, on the owner's word. Its large tables are copies the run archive keeps

Closed by: the pull request for branch 301-tune-the-habitat-definitions-and-review
