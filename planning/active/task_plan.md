# Task: Tune the habitat definitions and review them on a map (#301)

**If we do it:** the tuned fish habitat definitions for bull trout, chinook, coho, grayling, sockeye and westslope
cutthroat are drawn on the network link draws, as GeoParquet and PMTiles that a review map reads, first for a few
target watershed groups. [...] **If we never do:** the tuned definitions stay in this repo's tables and articles,
viewing the habitat they draw needs QGIS, a database and a clone, and errors in them surface only when someone happens
to look.

#301 is the habitat-map track's umbrella. Members are planned and run one at a time. Member states, read 2026-12-22:

- Closed: #339 and #365 (here), and link's thresholds-read move, link's study-area runs move and link's PMTiles
  member. #276 was done in PR #325. link's PMTiles member closed on 2026-12-01 before the habitat export it waited
  on. It delivered province-wide tiles per configuration, built from published parts. It did not deliver the
  target-group tiles carrying grades and status that the umbrella row describes (Open decision 2).
- Open and waiting on link: link's target-group tuned build, then #302, then link's habitat export member. The
  target-group build's two waits are both closed, so it is free in link. Its piece text still says link's runs stop
  at recompute, and that is out of date. The habitat export's issue title says GeoPackage, while the umbrella row
  says GeoParquet. #303 waits on link's province-wide `default_parent` build.
- Open and free here: one item, #219's last box, the `knowledge/fdis/v3` upload. Its code wait (#365 merged) is met.
  Its route is not settled: #491's plan gate and #277's gate both hold whether v3 goes up now from the published
  build or after #491's evidence rebuild (Open decision 1).

So this plan builds that one item, and brings the umbrella's member table level with the member states.

## Decided at the gate

No plan gate ran in this pane. The coordinator dispatched this park, so its plan gate decides at the resume. These
mechanism choices were made while drafting (2026-12-22), and the Plan review's corrections are folded in
(`review-plan.md`).

- **The recipe runs in a detached worktree at `origin/main`'s tip, not in this branch's tree.** #219's recipe asks
  for a checkout of `main`, and `0299` records `published_from_commit` from the tree it runs in (the first 7
  characters of its HEAD). That commit then names a commit on `main`, with no planning files in it. The ledgers the
  rebuild writes are untracked there, so they do not trip `0299`'s clean-tree check. They are copied into this
  branch and committed here.
- **The database's host is the machine this session runs on.** Its default database holds the published minimal
  build: `fresh_default_minimal`, 4,987,761 segments, probed 2026-12-22. `0294` reads the schema from the evidence
  ledger and refuses a schema built by any run other than `20261102_203300-60ab009d`. It takes no `SCHEMA`.
- **crate is brought to its current release before `0299` writes the receipt.** 0.25.0 is installed and 0.26.0 is
  current. crate writes the receipt, and an outdated first-party package counts as a missing one. The install is
  reported. If 0.26.0 fails `test-receipt.R` or changes the receipt's form, nothing is written: the build stops and
  writes the question under the Open decisions section.
- **The version is left to the merge.** No version changes. The PR body carries `Bump: patch`, or `Bump: none` on the
  first open decision's (c). `NEWS.md` gains a development heading for the bullet. The PR body says `Relates to #301`
  and never closes the umbrella.
- **The bucket's `fdis/README.md` is not edited by this branch.** It is the provenance note the Province asked for,
  and `0299` uploads it from the run worktree's `data/fdis_README.md`. So `data/fdis_README.md` stays as `main` has
  it, before and after the upload. A wording change to it would be work of its own.

## Phase 1: Check the bucket, then restore the published build and rebuild v3's inputs

- [ ] Before building: read the owner's answers in #301's body, in its last `### Answered at the plan gate`
      subsection. Record them, and move them out of the Open decisions section. On Open decision 1's (c), build nothing of
      Phases 1 to 3: go to Phase 4.
- [ ] Check `knowledge/fdis/v3/` in the bucket first, unsigned, with a HEAD request or HTTPS GET of its
      `manifest.json`. On 2026-12-22 the GET answered 403, against 200 for v2's. The bucket grants exact-key reads
      but no listing, so a 403 means no such object. If anything is there, stop, and put the question under
      the Open decisions section: `knw_publish()` refuses an existing version whose tables differ.
- [ ] Install crate 0.26.0 (`pak::pak("NewGraphEnvironment/crate")`). Read its NEWS between 0.25.0 and 0.26.0 for
      changes to the receipt. Run `tests/testthat/test-receipt.R` with `NOT_CRAN=true` on this branch.
- [ ] Add a detached worktree at `origin/main`'s tip beside this one. It holds the tracked `data/` files (grade
      records, `data/archive_index.csv`, the FDIS READMEs and code tables) and none of the ignored ones. `0336` and
      `0230`'s sync read the bucket with the environment's AWS credentials. Run every command below from the
      worktree's root.
- [ ] `PULL=TRUE Rscript scripts/0336-archive.R`. Check what it restores against the published build
      (`data/archive_index.csv`):
  - evidence build `cf4f0020…`
  - `visits_link`, `visits_species` and `walks` at `c746c582…`, `6a2e28f1…` and `2e0f0f41…`, which every
    `data/tune/*_grades_record.csv` names as `evidence_md5`
  - `fdis_sites.csv` at `081ef5be…`, the copy decided for v3 on 2026-12-02
  - `bcfishobs_fdis_match.csv` at `e39563a1…` and `access_check.csv` at `29371f22…`
  `0336` prints absolute paths: record md5s and repo-relative paths only.
- [ ] `PLACE=FALSE Rscript scripts/0230-fdis-load.R`, then `ONLY=passes Rscript scripts/0240-fdis-evidence.R`. This
      writes the pass and age tables before placement, with no database. `0230` refuses a `fish.rds` (and any
      catch, pass or age table present) whose contents differ, and never reads the restored `sites.rds`.
- [ ] `Rscript scripts/0290-bt-use-build.R`, `Rscript scripts/0294-ch-mad-build.R` (reads the database),
      `Rscript scripts/0296-ch-rule-build.R`. Diff the three new ledgers against
      `scripts/logs/habitat/20261205_*_build_ledger.csv`, the run on #365's branch. `0294`'s `ambiguous` count reads
      the live flow table, which can move between runs. On any difference, stop and put it under
      the Open decisions section.
- [ ] Copy the three new ledgers (`<date>_{bt_use,ch_mad,ch_rule}_build_ledger.csv`) into this branch's
      `scripts/logs/habitat/` and commit them.

## Phase 2: Write v3 locally and read it

- [ ] `Rscript scripts/0299-fdis-publish.R` (local, `VERSION=v3` by default). All 16 tables must pass `knw_publish()`'s
      column-by-column check.
- [ ] Compare all 16 tables' row counts with the 2026-12-05 write (#365's archived `findings.md`), from `fdis_sites`
      51,587 to `fdis_age_codes` 126. On any difference, stop and put it under the Open decisions section.
- [ ] Read `data/fdis/publish/manifest.json`:
  - 16 tables, each with its schema
  - `published_from_commit`, a commit on `main`
  - each source CSV's sha256
- [ ] Read `receipt.json`:
  - the evidence is named by the visit tables' md5s, `c746c582…;6a2e28f1…;2e0f0f41…` (a build from before receipts)
  - the FDIS extract is named by its `MANIFEST.md5`
- [ ] Compare the bucket's `fdis/README.md` (the copy `0230`'s sync puts at `data/fdis/README.md`) with
      `data/fdis_README.md`, which `PUBLISH=TRUE` uploads in its place.
- [ ] Record the reading in `findings.md`. It is the reference the upload is checked against:
  - each table's rows, bytes and sha256
  - the receipt's evidence and `recipe_id`
  - the README comparison

## Phase 3: Upload v3, on Open decision 1's (a)

- [ ] On (b), skip this phase: #219's box stays owed in its body. On (c), Phase 1's first box has already sent the
      build to Phase 4.
- [ ] `PUBLISH=TRUE Rscript scripts/0299-fdis-publish.R` from the run worktree, with nothing changed since Phase 2. It
      writes the set again, and so rewrites the local manifest's build time, before it uploads. If auto mode refuses
      it as a production write, say so once and offer the owner both routes: leave auto mode for that step, or run
      the bare command themselves.
- [ ] Verify what landed against Phase 2's record in `findings.md`, never against the local manifest the publish just
      rewrote:
  - read the bucket's `knowledge/fdis/v3/manifest.json` unsigned, and compare every table's sha256, bytes and rows
    with the record
  - check that `receipt.json` is in the bucket
  - run `PULL=TRUE NO_SIGN=TRUE VERSION=v3 Rscript scripts/0299-fdis-publish.R` in a scratch worktree; it checks each
    Parquet file's sha256 and row count against the bucket's manifest
- [ ] Tell the private detection package's issue that the pass tables are up, with the version's path. That issue is
      named in no public text.
- [ ] Remove the run worktree and the scratch worktree with `git worktree remove` once verified.

## Phase 4: The text and the umbrella follow the decisions

- [ ] On (a), update the text that says v3 is unpublished:
  - `CLAUDE.md`'s `data/fdis/` paragraph, which says v3 "is not yet uploaded" and that `PULL=TRUE` restores only
    `VERSION=v2`
  - `CLAUDE.md`'s FDIS section, which says the visit tables are published under `knowledge/fdis/v2/`
  - `scripts/0299-fdis-publish.R`'s header, which says "v3, unpublished … has not been published"
  - `research/fdis_export.md`
  - any other copy a grep of `research/` and `README.md` finds
  On (b), leave them all as they are.
- [ ] Add a `NEWS.md` development heading and a bullet (on (b), a bullet only if the branch changes code).
- [ ] Edit #219's body: tick its box and record the upload there (date, commit, 16 tables, sha256s matched); the PR
      closes #219. On (b), record the local write's reading under the box and leave it open.
- [ ] Settle the route question everywhere it is held, per Open decision 1's answer:
  - #491's body
  - `planning/backlog.md` lines 428, 1085 and 1909 (row 46, its batch and #277's gate)
  - the habitat-map sentence in the backlog's tracks paragraph
- [ ] Edit #301's `## Members` table. Put the status in each row's piece cell ("done in PR #N", "closed <date>",
      "uploaded <date>; closes with PR #N"), and keep each `waits on` cell in the grammar `umbrella.sh` reads
      (`<member> merged`, `owner: …`, `release`, `public` or `-`). Rows:
  - #339, #365, #276 and link's thresholds-read move: done
  - #219: uploaded, closes with this PR (on (a))
  - link's target-group build: piece text refreshed now that link's study-area runs move has closed
  - link's PMTiles member: per Open decision 2
  - link's habitat export: its issue's title says GeoPackage where the row says GeoParquet; note the mismatch

## Open decisions

1. **Publish the fish record set (`knowledge/fdis/v3`) now, from the build the tuning was published on, or wait for
   #491's rebuild?** The thresholds already public (`knowledge/thresholds/v1`) name this set, and the exact copy of
   it, as the fish records they were tuned on. Nothing is there yet, so that pointer currently leads nowhere. #491
   and #277 left this route open at their gates.
   - (a) Recommended: publish it now, from the published build. The thresholds' pointer becomes true, and anyone can
     read the 16 tables. A published version is kept for good. Once up it is not overwritten without a deliberate
     override, so a correction becomes a new version. The public note the Province asked to accompany the FDIS
     extract is replaced by the repo's current copy; Phase 2 lists any differences before anything goes up. #491's
     rebuild would then publish as a later version.
   - (b) Rebuild and check it, but do not upload in this build. Nothing public changes. The thresholds keep pointing
     at a set that is not there, and the upload stays owed in #219, by the same route.
   - (c) Wait for #491's evidence rebuild. Nothing is built here. v3 is published from the new build after #491's
     regrade and promotion, and the published thresholds name evidence that then differs from it until they are
     republished.
   If not answered: the build rebuilds and checks the set but uploads nothing, as (b).
2. **link's PMTiles member closed on 2026-12-01 with province-wide tiles per configuration, not the target-group
   tiles carrying grades and status that #301 describes. How should the umbrella count it?**
   - (a) Recommended: record it as closed with what it delivered, and add the grade-bearing target-group tiles to
     #301's "To file when reached". Nothing is lost, and the review map's tile piece shows as still to come.
   - (b) Count it done as delivered. The umbrella then has no tile piece left, and grade-bearing tiles are nobody's
     work until someone notices.
   If not answered: it is recorded as closed with what it delivered, and the grade-bearing tiles are added to "To
   file when reached", as (a).

## Validation

- [ ] Tests pass (`devtools::test()`, with `test-receipt.R` read on its own after the crate install)
- [ ] `/code-check` clean (each commit, or once over the branch with `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

How each change is proved:

- The bucket check is proved by the unsigned request's status code.
- The restore is proved by each restored file's md5 against the archive index.
- The rebuilt species tables are proved by their ledgers diffed against the 2026-12-05 run.
- The local write is proved by `knw_publish()`'s column check, all 16 row counts against 2026-12-05, and a read of
  the manifest and receipt.
- The upload is proved by the bucket's manifest compared with Phase 2's recorded sha256s, rows and bytes, and by a
  credential-free `PULL=TRUE` of v3 into a scratch tree, which checks every sha256.
