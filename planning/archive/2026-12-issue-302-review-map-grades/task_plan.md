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
  - grayling rearing is sized by flow, and its row is the same as link's `default` (its lines are not quite the
    `default`'s: see the correction of 2026-12-26 below);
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

### Answered at the plan gate, 2026-12-26

1. **What the review map says where link does not draw the published tuned rule in full:** (a). Each key keeps its status
   word (tuned, underpowered, no response, no stream rule) and gains a second field for what is drawn (the published
   rule, part of it, or link's `default`), with the difference in words. Nothing published changes, and the field can be
   dropped later.
2. **Where the private grades sit:** (a), `habitat/review_grade/`. No bucket setting changes.

### Found at the resume, 2026-12-26

- Of the files the plan names only `planning/backlog.md` moved on main, outside this track: the plan stands.
- Link's build is made and its pull request open (NewGraphEnvironment/link PR #680, run `20261226_011920-2e8703f0`,
  schema `fresh_default_tuned_parent`, not merged at the resume). The build logs its thresholds and its near-river scope
  by config, so only the sizing method and `default`'s own files are read from link's repository.
- **Correction:** `default` sizes all four target groups by channel width and the tuned build sizes them by flow. So a
  key with `default`'s thresholds draws `default`'s flow limits there, not the lines `default` itself draws. Grayling
  rearing is one, and so is every key with no tuned rule but sockeye rearing, which rears in lakes alone in both. The key
  table's words say so.

## Phase 1: The published reference rates, and grading against them

- [x] Check #302 is still free and re-read its body and link's target-group build issue before starting
- [x] Read which flow load the build's database holds (the table comment). The grade records name the one built
      2026-10-24. If it is another, stop and report: the grades would be read on other flows than the curves were
- [x] Tests first, failing: a grade given a reference uses it and returns it; without one, today's result is unchanged;
      a reference that is missing, zero or negative is refused; a four-group subset graded with the full set's reference
      gives those segments the same grades as the full set does
- [x] `knw_grade()` and `knw_grade_species()` take `reference = NULL`. `inst/method/settings.csv` anchors phrases in both
      files, so those lines stay as written
- [x] `data-raw/grade_reference.R`: from the published grade tables, restored with `0336 PULL=TRUE GRADES=TRUE` and
      checked against their records, recover each graded key's reference. Both columns were rounded to five figures
      separately, so each row allows the reference an interval: it is the middle of the interval every row shares, which
      must not be empty (the median of `rate / grade`, first planned, fell just outside it for bull trout spawning).
      Then check it a second way, from the definition: the 95th percentile of the written `rate` over accessible rows on
      the reference edge types. Writes tracked `data/tune/grade_reference.csv` with each table's md5
- [x] A test holds each row of that table to its key's tracked grade record, so a promotion stales it

## Phase 2: The script, tested with no database

- [x] `R/review_grade.R`: the table of keys for the seven species, 14 rows: status in #301's four words, the published
      rule, what link draws and how it differs, whether the key has grades (graded, withheld, none), and its reference
      rate. What link draws is worked out, never typed, from the thresholds the build logged, the sizing method and
      near-river scope at the build's commit, and `default`'s own row. Lower and upper limits are both compared. A key
      equal to `default` reads as `default` even where its values also match part of the published rule
- [x] Tests on made-up tables: a withheld key, a key with no stream rule, a rule drawn in full, one with an upper limit
      the published rule lacks, one with another near-river scope, one equal to `default`, and an unknown status, refused
- [x] `inst/receipt/review_grade.yaml`: the reference table is an input and the key table is fingerprinted, so a changed
      reference shows as a changed recipe
- [x] `scripts/0326-review-grade.R`. It refuses unless the finished recompute rows and `streams` each hold exactly the four
      groups, from one run; the config is link's tuned parent bundle and its gradient token a parent-gradient one; the flow load and the walk are the ones the records name; each curve
      is the record's (rule, run, evidence md5s); the tree is clean; and the database is local (`knw_db_latency_check()`)
- [x] It grades each of the five keys in the target groups where the build models the species, checks that every graded
      row has one unique key, and writes Parquet, a manifest and a receipt through `knw_publish()`, into an emptied
      directory, with both tables' column types declared
- [x] `PUBLISH=TRUE` uploads with `republish = TRUE`, since `knw_publish()` otherwise refuses changed contents; tested by a
      second, different upload on the mocked calls. A part a later build drops stays in the bucket, so readers go by the
      manifest. Without `PUBLISH` nothing leaves the machine. Its header and `scripts/README.md`
      follow (`_pkgdown.yml` does not: the helpers are internal)
- [x] `data-raw/review_grade_check.R`: Phase 3's checks as stages (known answers, the published grades, link's export,
      the read-back), written here so that the run needs no new code
- [x] A rehearsal on the database that holds link's build, nothing uploaded: it finds what tests with no database
      cannot. It is not the Phase 3 run, which waits for link's merge
- [x] `/code-check` on Phases 1 and 2 (`/code-check branch`)

## Phase 3: Run it on link's build

Starts only when link's target-group build is merged and its run id is recorded. **Not run here: the build was not merged,
so every box below is owed under #302, whose body lists the steps.** The checks were rehearsed on that build with nothing
uploaded, and passed (`findings.md`).

- [ ] Restore the published curves and grade tables with `0336 PULL=TRUE GRADES=TRUE` on the machine whose database holds the build
- [ ] Check the code on known answers first: on the published minimal build in the same database, grade one of the four
      groups with the published reference. Every grade must equal the published one where the walked distance
      and size do, and at most 0.5 % of distances may differ (#162's ties move about 0.1 % between databases), or
      nothing is run further. (Corrected 2026-12-26: a size may differ on at most 0.1 % of segments, and only where one
      takes its parent line's flow, since the published grades predate #161's rule for a tie)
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

Link's build was not merged when Phase 2 was done, so this pull request carries Phases 1 and 2 and the updates below, as
decided. Phase 3 and the hand-over of the path to link's issue stay with #302, whose body lists them.

- [ ] (owed with the run, #302) #302: its boxes, the path, the columns and what each status means. Link's GeoParquet issue gets the same in its body
- [x] #301: the row for link's build (in progress, then done) and #302's; the Roadmap's open-work line, whose grayling and
      cutthroat issues are closed; the sentence that the four groups put every tuned rule on the map, which holds for the
      records and not for what link draws; coho's missing grade
- [x] `planning/backlog.md`'s habitat-map track, `NEWS.md` under a development heading, `CLAUDE.md`
- [x] `data-raw/public_sweep.py tree` and `commits`

## Validation

- [x] Tests pass
- [x] `/code-check` clean (five rounds over the branch, ended by enumeration: `review-verdict.md`)
- [x] PWF checkboxes match landed work
- [x] `/planning-archive` on completion

How each change is proved: the reference by reproducing every published grade from it; the grading change by the
unchanged result without a reference and the subset test with one; the refusals each by a test that fails with the
refusal removed; the run by the join to link's export and the read-back. The full suite runs split into independent
processes. `Bump: minor`.
