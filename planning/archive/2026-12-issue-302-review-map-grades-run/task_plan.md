# Task: Tune the habitat definitions and review them on a map (#301)

The tuned fish habitat definitions are drawn on the network link draws and shown on a review map, first for four
watershed groups: MORR, BULK, PINE and SETN. This is the umbrella. Its next piece in this repo is the rest of #302: run
the grading that merged in PR #533 on link's tuned build, upload the grades to their private path, and hand link the
path, the columns and what each word in them means.

This move finishes #302. The pull request says `Closes #302` and `Relates to #301`. It never says it closes #301, whatever
the resume block's check of the pull request asks: #301 stays open for link's GeoParquet, the review and the release.

## What exploration found

- **Nothing holds the run any more.** Link's build for the four groups merged on 2026-12-26 (link v0.117.0). #302's body
  names the build: config `default_tuned_parent`, schema `fresh_default_tuned_parent`, run `20261226_011920-2e8703f0`,
  link commit `ec033c70`.
- **The build is still the one that was rehearsed.** Read on 2026-12-26: the four groups and no other, all finished by that
  run at that commit, clean, 199,189 segments; the flow load is the one the grade records name (built 2026-10-24); and link's
  published export of the config is still that run's.
- **Only one database holds it,** on another machine than this checkout's. The run has to happen there. That machine has a
  spare worktree with the published curves and grade tables already restored.
- **No grading code has changed since the last rehearsal** (`19b6538f`), but `DESCRIPTION` has, with the releases since. A
  recorded pass names every file the grading reads, `DESCRIPTION` among them, so the rehearsal's passes do not count and
  every check runs again. In the rehearsal the grading took about a minute and each
  check about as long.
- **The upload path is empty,** so this first upload replaces nothing.
- **What the rehearsal gave, to read the run against:** 902,391 rows, 227,550 graded, 58,816 km; the largest move in a mean
  grade 0.016 (steelhead, Bulkley); every row joined to link's export one to one.
- **The grading calls no function of the link, fresh or wet packages** (the only wet calls are in the window walk, which it
  does not use), so an old install of one cannot change a grade. No install is needed.
- **Link's GeoParquet issue still describes a GeoPackage.** The format was decided as GeoParquet on 2026-11-29 (#301), so
  its title and its format lines are out of date, and it says nothing of the grades.

## Decided at the gate

No one approved this plan in the pane; these are mechanism choices made while drafting (2026-12-26).

- **The upload is part of this move and is not asked again.** #302's run steps list it after the checks, and on 2026-12-26
  the owner answered where the uploaded grades sit (#301, "Answered at the plan gate"). The path is private and empty, a
  replaced copy is kept for 30 days, and only files that passed the checks can go. The plan's review proposed asking once
  more; this is why it is not asked. Uploads to the public `knowledge/` folder stay on the owner's word; this is not one.
- **The run uses the tip of `origin/main`,** not this branch, so the commit the set names stays on `main`. If a check
  fails and the code has to change, the fix is committed and pushed here first, and every step starts again from that commit.
- **Two logs are kept:** the run's, and the checks'. The checks' lines are the evidence that the set was held to
  something.
- **The write-up is one short file,** `research/review_grades.md`, revised in place by each later build.
- **No package code changes,** so the release is a patch.

## Phase 1: Run it, check it, upload it

On the machine whose database holds link's build, in the spare worktree there that already holds the published curves and
grade tables. Each step stops when it fails, and nothing after it is run. The steps run one after another, never side by
side: each check rewrites the one file of recorded passes, so two finishing together can lose a pass.

The two logs are `CHECKS=scripts/logs/habitat/<date>_review_grade_check.txt` and
`RUN=scripts/logs/habitat/<date>_review_grade.txt`. `LOG=` is written on each command as below and never exported: the
check script adds to its log, and the grading script overwrites its own.

- [x] Read #302's body again, and check that no other session has taken it
- [x] In the spare worktree: `git status` clean, `git fetch`, `git checkout --detach origin/main`, and note the commit. The
      code the grading reads differs from the rehearsal's (`19b6538f`) only in `DESCRIPTION`; read anything else that moved
- [x] The environment answers: `PGSERVICE` (or `PG*`) reaches that machine's own database, `../link` holds commit
      `ec033c70`, and the bucket's credentials work
- [x] The build's run id and commit, its four groups and the flow load are the ones above, and link's published export of
      the config still names that run. If link has rebuilt it, stop and write it up: the plan is for this build
- [x] `KEYS=BT_rear,BT_spawn,CH_rear,GR_rear,ST_rear GRADES=TRUE PULL=TRUE Rscript scripts/0336-archive.R`, always. It keeps
      each file that has the archive's checksum, fetches a missing one and refuses one that differs. A refused file is
      moved aside, not deleted, and the command run again
- [x] `STAGE=known LOG=$CHECKS Rscript data-raw/review_grade_check.R`
- [x] `Rscript scripts/0326-review-grade.R`, with no `LOG` and nothing uploaded. Its rows, graded rows and km are the
      rehearsal's (902,391; 227,550; 58,816 km), since neither the build nor the code has moved. Read its line for every key
      and group: km graded, km with no grade and why, km link draws and how much of it is graded, and the mean grade on and
      off the lines link draws. `findings.md` has the rehearsal's. Any difference is explained before going on
- [x] Read `data/publish/review_grade_keys.csv` against #301. For the six tuned keys, `drawn` and every number in
      `difference` agree with its table "What link draws of the tuned rules". For the other eight, `drawn` is `default` and
      `status` agrees with "What is published"
- [x] `STAGE=published LOG=$CHECKS Rscript data-raw/review_grade_check.R`, then the same with `STAGE=export`. The upload
      stops, and is reported, if a mean grade moves by more than 0.1 or graded km by more than 10 % in any key and group
- [x] `PUBLISH=TRUE LOG=$RUN Rscript scripts/0326-review-grade.R`. It builds the set again and refuses unless every part has
      the bytes that were checked. The rehearsal's two builds did, but the query sets no row order, so it is not promised.
      If it refuses for that, run `published` and `export` on the set now on disk and upload once more; a second refusal is
      reported, and the file of passes is never edited. If the session is refused the upload as a production write, it is
      not tried another way: the command is handed to the owner
- [x] `STAGE=readback LOG=$CHECKS Rscript data-raw/review_grade_check.R`: every file's checksum matches, and a request with
      no credentials is refused. If it fails, report it, and do not give link the path
- [x] On that machine, check that the run id, the commit and the row count in the two logs are the uploaded manifest's

If the code has to change, or a step is started over, a new checks' log is begun and the failed one kept under another name.

## Phase 2: Keep the evidence and write it up

- [x] Bring the two logs here, under the same names, and read them before the commit for home paths, host names, database
      addresses, ports, logins and credential paths: the public sweep does not read `scripts/logs/`
- [x] `research/review_grades.md`, with its row in `research/README.md`. It says, each number
      taken from the logs, or from the source named beside it:
      - what a grade is: expected use per standard electrofishing visit, against the published reference rate. It is not
        habitat quality
      - what was graded and with what: the build, the published curves, the reference rates, the flows
      - graded km by species, stage and group, and why the rest has no grade
      - how the grades compare with the published ones
      - for each key, how much of its published rule link draws, and that coho rearing's grades are withheld
      - two limits. Bull trout spawning: the grades run higher off the lines link draws than on them, given per group from the
        run's log (in the rehearsal in all four, 0.57 to 0.61 on and 0.61 to 0.68 off), because link stops at 5.49 % and
        the curve still expects use above it. And the near-river distances: this build measures them from its own segments,
        for the rule and for the grade alike, where the published grades were measured from the minimal network's. For the
        grade, the comparison with the published ones measures the effect on each group's mean, with that of the
        new cuts and of the newer minimal build the slopes come from. For the lines, link's measurement
        (`data-raw/logs/tuned_parent_540/README.md` in link, cited and checked there) is an upper bound of what the minimal
        network's distances would let in: 175 km steelhead rearing, 106 km chinook rearing, 91 km bull trout spawning,
        36 km coho rearing, which has no grades to affect
      - how to read the set: by its manifest, and how the next build replaces it
- [x] `NEWS.md` under a development heading, one bullet: the grades exist for the four groups, privately, and where they are
      described
- [x] `CLAUDE.md`'s paragraph on grading a few groups gains a pointer to the research file

## Phase 3: Hand it to link, and bring the issues up to date

- [x] Link's GeoParquet issue, in its body, posted only after a read-back that passed:
      - the path, and that it is read by its manifest
      - both tables' columns, and the exact join to link's export
      - only six keys have rows in `grades/`, coho rearing's all `withheld`, each in the groups the build models the species
        in. Every key's status and `drawn` come from `keys.parquet`, by `species_code` and `stage`: that is the one place
        the other eight have them
      - the four status words, the three `drawn` words, the `no_grade` reasons, and the two limits
      - its title and the lines that still describe a GeoPackage (one file per group, a layer per config and species or one
        long layer, the writer) follow #301's row: one row per segment, species and stage for the target groups, as
        GeoParquet, to a private working path each build overwrites. What becomes of its `scenarios` layer is left as link's
        open choice, and its measurements on cutting lines stay
- [x] #302's body: its boxes, and the uploaded set's run, commit and row count
- [x] #301's body: link's build row (done, merged 2026-12-26) and #302's (done in
      this pull request, by its number); link's GeoParquet is the next piece.
      The coordinator's subsections under "Decisions" are left as they are
- [x] `planning/backlog.md`'s habitat-map track: link's build done, #302 done in this pull request, link's
      GeoParquet next
- [x] After the last commit and before the push, `data-raw/public_sweep.py tree` and `commits`: no hit beyond the three
      `password_manager` ones already on `main` in `.gitleaks.toml` (lines 28, 46 and 64), which are left alone. It reads
      only committed text, so each issue edit, link's included, is read by eye before it is posted

## Owed at the end (reported, done after merge)

- [ ] Once the merge is in, list what the run's worktree holds on the other machine and remove it with the rehearsal's
      scratch files, on the owner's word. Its large tables are copies the run archive keeps

## Validation

- [x] Tests pass
- [x] `/code-check` clean (each commit, or once over the branch with `/code-check branch`)
- [x] PWF checkboxes match landed work
- [x] `/planning-archive` on completion

How each change is proved: the code by the known answers; the set by the comparison with the published grades and by the
join to link's export; the upload by the read-back; the write-up by reading each number in it back from the logs. No code
changes, so the test suite is run once, split into independent processes, for the documents the tests read.
`Bump: patch`.
