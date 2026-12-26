## Outcome

Planned from #301 (its frame and the owner's answers), this builds #302: grades for link's tuned build of four watershed
groups (MORR, BULK, PINE, SETN), read on the published scale. A grade is a rate over the 95th percentile of the rates in
every group given, so four groups graded alone would read on another scale. The published run's own reference rates were
recovered from its grade tables (`data/tune/grade_reference.csv`), and `knw_grade_species()` takes one.
`scripts/0326-review-grade.R` grades a build with them into one row per segment and key, with the reason beside every
missing grade, and `data-raw/review_grade_check.R` holds the code to known answers and the set to the published grades and
to link's export. An upload goes only when those checks passed on the same code and the same bytes.

What was learned: a tuned key that draws `default`'s thresholds does not draw `default`'s own lines in these groups, since
`default` sizes them by channel width and the tuned build by flow (sockeye rearing, in lakes alone, is the exception). And
a check that passes on one build of a set says nothing about a rebuilt one: the gate now runs on the files about to be
sent.

## Measurement

Rehearsed on link's build with nothing uploaded: 902,391 rows, 227,550 of them graded (58,816 km), in 0.7 to 1.1 min with
the walks cached. The known answers came back on the published build. Against the published grades the largest move in a
key and group's mean grade was 0.016 (steelhead in the Bulkley, 0.154 against 0.170), with graded km within 1 km, against
limits of 0.1 and 10 %. Two builds of the set had the same sha256 on every part. Wrong turns are in `findings.md`: a median
that fell outside the interval the reference must lie in, and a known-answer check that first refused one segment whose
flow was a tie.

The review's last step was measured rather than read: with every tracked file's access time reset, the grading and its
three checks opened 94 tracked files of their own, all of them in the set a recorded pass is keyed to. Two earlier traces
were discarded, because the host's file indexer was reading the files too.

## Evidence

`findings.md` (the rehearsals' figures), `review-round*.md` and `review-verdict.md`. The run's own log comes with the run.

## Owed

- The run on link's build, its upload and read-back, its log and `research/review_grades.md`, and the path, columns and
  status words in link's GeoParquet issue. They wait for link's build to merge and stay with #302, whose body lists the
  steps.

Closed by: the pull request for branch 301-tune-the-habitat-definitions-and-review
