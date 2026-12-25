# Task: Tune the habitat definitions and review them on a map (#301)

The tuned fish habitat definitions are drawn on the network link draws and shown on a review map, first for four
watershed groups: MORR, BULK, PINE and SETN. This is the umbrella. Its next piece in this repo is #302: grade link's
tuned build for those four groups, and hand link the grades and each key's status, privately.

This move builds #302. It closes #302; #301 stays open. So the pull request says it closes #302, once the Phase 3 run is
in it, and that it relates to #301. It never says it closes #301, whatever the resume block's check of the pull request asks.

## What exploration found

- **Link's build is under way and not finished** (2026-12-25). Its bundle and guards are written; its database runs,
  proof and export are still to come. The code here can be written and tested without it. The run cannot.
- **The published curves can be applied as they are.** They were fitted on the gradient of link's minimal-network
  segments. Link's new bundle stores the same measure, the minimal parent's gradient, in the segment's own `gradient`
  column. So no new gradient setup is needed. The minimal network has been rebuilt since, with a newer cut and access
  rule, so it is nearly the network the curves were fitted on and not the same one.
- **A new tuning run on the four groups is not possible.** A key needs five groups with both outcomes, on five folds.
- **The scale has to come from the published run.** A grade is a segment's rate over the 95th percentile of the rates
  in all the species' groups. `knw_grade_species()` takes that percentile over whatever groups it is given, so four
  groups alone would move the scale. The published value is only printed in a log, to four decimals.
- **Only bull trout rearing is drawn by its whole published rule.** Compared cell by cell on link's build branch:
  - bull trout spawning keeps link's 5.49 % gradient (published 25 %; the owner's choice of 2026-12-04, pending a refit)
    and is sized by flow, not by its published width; only its near-river pair is the published one;
  - grayling rearing is sized by flow, and its row is the same as link's `default`, so its lines are the `default`'s;
  - chinook, coho and steelhead rearing follow the published floor, gradient and near-river pair, but link also stops
    them above 100, 40 and 60 m³/s, limits the published rules do not have.
- **Many drawn lines will have no grade for the two keys fitted on width.** The published run graded 1,074,054 of
  1,921,021 accessible segments for bull trout spawning and 469,172 of 799,926 for grayling rearing; most of the rest
  have no channel width. Link sizes those streams by flow and can draw them.
- **Coho rearing has a tuned rule and no grade.** Its curve predicts held-out groups no better than no rule, so its
  grades are withheld, as westslope cutthroat rearing's are. Five keys have grades: bull trout rearing and spawning,
  chinook, grayling and steelhead rearing.
- **A checkout can hold an older run's curves.** The curve files are ignored by git, and one checkout still has
  October's. The published ones come back with `0336 PULL=TRUE` and are held to the tracked records.

## Decided at the gate

No one approved this plan in the pane; these are mechanism choices made while drafting (2026-12-25).

- **Apply the published curves; do not retune.** The first and third findings leave no other route.
- **Use the published reference rates,** so a grade on the review map means what a published grade means.
- **Key the rows as link's habitat export does:** `blue_line_key`, `downstream_route_measure`,
  `upstream_route_measure`. Link's segment ids change from build to build.
- **Keep every segment of the four groups, graded or not,** with the reason a grade is missing (not accessible, no size,
  no gradient, withheld). Link's export holds every segment too, so the two can be joined both ways.
- **One receipt for the set, not one per key.** The set is written and replaced whole, and its key table carries each
  key's rule and reference. #302's box, which asks for one per grade table, is reworded to say so.
- **A new script, `scripts/0326-review-grade.R`,** not a mode of `0320`, which tunes, or of `0325`, which publishes.
- **If link's build is not merged when Phase 2 is done,** the pull request carries Phases 1 and 2 and the body updates,
  #302 stays open, and the run is owed.

## Open decisions

1. **What should the review map say where link does not draw the published tuned rule in full?** Six keys count as tuned in #301. Link draws one as published, bull trout rearing. Bull trout spawning stops at gentler streams, grayling rearing is link's `default` unchanged, and chinook, coho and steelhead rearing leave out the largest rivers.
   - (a) Recommended: say so. Each key keeps its status word (tuned, underpowered, no response, no stream rule) and gains a second field for what is drawn (the published rule, part of it, or link's `default`), with the difference in words. Reviewers then know which lines test the tuning. Nothing published changes, and the field can be dropped later.
   - (b) keep the status word alone. All six read "tuned", and a reviewer's comment on the grayling lines would be taken as a comment on the tuning when it is about link's `default`. Adding the field later means replacing the files and changing link's reader.
   If not answered: the build adds the second field, as (a).
2. **Where in the bucket should the private grades sit?** Link's map files will read them from there, so moving them later means a change in link too.
   - (a) Recommended: `habitat/review_grade/`, inside the folder that holds link's habitat layers. It is private already, and a replaced copy is already deleted after 30 days, as #301 says. No bucket setting changes.
   - (b) a new folder, `review/`, kept apart from link's. It is private too, but replaced copies would be kept for good until you approve a new deletion rule for it.
   If not answered: `habitat/review_grade/`, as (a).

## Phase 1: The published reference rates, and grading against them

- [ ] Check #302 is still free and re-read its body and link's target-group build issue before starting
- [ ] Read which flow load the build's database holds (the table comment). The grade records name the one built
      2026-10-24. If it is another, stop and report: the grades would be read on other flows than the curves were
- [ ] Tests first, failing: a grade given a reference uses it and returns it; without one, today's result is unchanged;
      a reference that is missing, zero or negative is refused; a four-group subset graded with the full set's reference
      gives those segments the same grades as the full set does
- [ ] `knw_grade()` and `knw_grade_species()` take `reference = NULL`. `inst/method/settings.csv` anchors phrases in both
      files, so those lines stay as written
- [ ] `data-raw/grade_reference.R`: from the published grade tables, restored with `0336 PULL=TRUE GRADES=TRUE` and
      checked against their records, recover each graded key's reference as the median of `rate / grade` where
      `grade < 1`. Both columns were rounded to five figures separately, so recomputing a grade misses its last figure on
      about half the rows: instead require the value to lie inside every row's rounding interval. Then check it a second
      way, from the definition: the 95th percentile of the written `rate` over accessible rows on the reference edge
      types. Writes tracked `data/tune/grade_reference.csv` with each table's md5
- [ ] A test holds each row of that table to its key's tracked grade record, so a promotion stales it

## Phase 2: The script, tested with no database

- [ ] `R/review_grade.R`: the table of keys for the seven species, 14 rows: status in #301's four words, the published
      rule, what link draws and how it differs, whether the key has grades (graded, withheld, none), and its reference
      rate. What link draws is worked out, never typed, from the thresholds the build logged, the sizing method and
      near-river scope at the build's commit, and `default`'s own row. Lower and upper limits are both compared. A key
      equal to `default` reads as `default` even where its values also match part of the published rule
- [ ] Tests on made-up tables: a withheld key, a key with no stream rule, a rule drawn in full, one with an upper limit
      the published rule lacks, one with another near-river scope, one equal to `default`, and an unknown status, refused
- [ ] `inst/receipt/review_grade.yaml`: the reference table is an input and the key table is fingerprinted, so a changed
      reference shows as a changed recipe
- [ ] `scripts/0326-review-grade.R`. It refuses unless the finished recompute rows and `streams` each hold exactly the four
      groups, from one run; the config is link's tuned parent bundle and its gradient token a parent-gradient one; the flow load and the walk are the ones the records name; each curve
      is the record's (rule, run, evidence md5s); the tree is clean; and the database is local (`knw_db_latency_check()`)
- [ ] It grades each of the five keys in the target groups where the build models the species, checks that every graded
      row has one unique key, and writes Parquet, a manifest and a receipt through `knw_publish()`, into an emptied
      directory, with both tables' column types declared
- [ ] `PUBLISH=TRUE` uploads with `republish = TRUE`, since `knw_publish()` otherwise refuses changed contents; tested by a
      second, different upload on the mocked calls. A part a later build drops stays in the bucket, so readers go by the
      manifest. Without `PUBLISH` nothing leaves the machine. Its header, `scripts/README.md` and `_pkgdown.yml`
      follow
- [ ] `/code-check` on Phases 1 and 2

## Phase 3: Run it on link's build

Starts only when link's target-group build is merged and its run id is recorded.

- [ ] Restore the published curves and grade tables with `0336 PULL=TRUE GRADES=TRUE` on the machine whose database holds the build
- [ ] Check the code on known answers first: on the published minimal build in the same database, grade one of the four
      groups with the published reference. Every grade must equal the published one where the walked distance
      does, and at most 0.5 % of distances may differ (#162's ties move about 0.1 % between databases), or nothing is
      run further
- [ ] Run without `PUBLISH` and read the result before any upload: graded and ungraded km by key, group and reason, and
      the grades on lines link draws beside those it does not
- [ ] Compare with the published grades by stream position, on stretches accessible in both builds. Segment cuts and the
      distances walked from them differ, so grades will not be equal. Stop the upload, and report, if for any key and
      group the length-weighted mean grade moves by more than 0.1 or the graded km by more than 10 %
- [ ] Every row joins to one row of link's published export for that config, and none is left over in either direction
      for the graded species
- [ ] Upload; read back and compare checksums; confirm an unsigned request for the manifest is refused
- [ ] Commit the run's log and a short `research/review_grades.md`: what was graded, with what, and what it is not

## Phase 4: Hand over, and bring the issues up to date

- [ ] #302: its boxes, the path, the columns and what each status means. Link's GeoParquet issue gets the same in its body
- [ ] #301: the row for link's build (in progress, then done) and #302's; the Roadmap's open-work line, whose grayling and
      cutthroat issues are closed; the sentence that the four groups put every tuned rule on the map, which holds for the
      records and not for what link draws; coho's missing grade
- [ ] `planning/backlog.md`'s habitat-map track, `NEWS.md` under a development heading, `CLAUDE.md`
- [ ] `data-raw/public_sweep.py tree` and `commits`

## Validation

- [ ] Tests pass
- [ ] `/code-check` clean (each commit, or once over the branch with `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

How each change is proved: the reference by reproducing every published grade from it; the grading change by the
unchanged result without a reference and the subset test with one; the refusals each by a test that fails with the
refusal removed; the run by the join to link's export and the read-back. The full suite runs split into independent
processes. `Bump: minor`.
