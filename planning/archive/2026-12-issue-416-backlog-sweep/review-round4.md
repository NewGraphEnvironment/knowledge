# Code-check round 4: branch `416-backlog-sweep-2026-12-14` (#416)

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all 14 H3s under `## Mechanisms`, with the `|` table rows skipped. I read closely "A
  guard's scope, escape hatches, and remedies" (the six ways a restatement names its population, "Compression runs both
  ways") and "One fact derived twice". No heading under Rules that stand alone, Security or Spreadsheets and PDFs was
  read: none names a tool, shape or pattern in this diff, which is Markdown planning text only.
- `code-check-r.md`, `code-check-shell.md`, `code-check-spatial.md`: 0 headings read. No R, shell or spatial code
  changed, so none names a tool, shape or pattern this diff uses.

## Round 3's fixes (6307afbe)

- **Batch 63's new sentence** ("It draws figures on the six pages move 46 (#413) generates, so it waits on move 46 as
  well"): true. Move 44's row carries 46, #398's task list carries the same wait, and `lanes` prints `CLASH 44 46:
  research/tuning`.
- **Batch 58's "move 35 was in flight … (done in PR #418)"**: true. PR #418 merged at 2026-12-14T16:37:58Z and closes
  #372, #373, #375, #376 and #382. Move 35's row is ticked with that PR (from `main`, f6205547), and `free` lists #395.
- **findings.md's private-repo list with `research/run_archive.md`**: it now matches batch 67.
- **Batch 65's nine research files**: the count is exact. At d18f13c3 and at `origin/main` 81ced794, outside
  `planning/`, `research/habitat_thresholds_tuned.md` is named by `CLAUDE.md`, `NEWS.md`, `data-raw/vignette_chinook.R`,
  `tests/testthat/test-tune_repick.R` and nine research files: `research/README.md`, `research/bull_trout_tuned.md`,
  `research/coho_rearing_tuned.md`, `research/grayling_rearing_tuned.md`, `research/rainbow_rearing_tuned.md`,
  `research/steelhead_rearing_tuned.md`, `research/westslope_cutthroat_rearing_tuned.md`, `research/habitat_weights.md`
  and `research/minimal_network_tuning.md`. The member description is wrong, though: see the first finding.
- **The draft diff still applies.** `sed -n 153,357p findings.md` given to `patch --dry-run` against
  `git show d18f13c3:planning/backlog.md` applies cleanly. The patched file differs from the branch's backlog only by
  the go's additions, the tick of move 35 from `main` and rounds 2 and 3's backlog fixes.

## Findings

- **[severity: fragile]** planning/backlog.md:1362 (and findings.md:273, the draft's copy): "nine research files (the
  six other `*_tuned.md` files, …)" describes a set of seven as six.
  - Beside `research/habitat_thresholds_tuned.md` there are seven `*_tuned.md` files in `research/`, at d18f13c3 and
    now. The seventh is `research/chinook_rearing_tuned.md`, #232's 42-word pointer, which does not name the cross-key
    file.
  - So the nine are right by count, but "the six other `*_tuned.md` files" reads as every other one. A planner who
    takes it literally adds the chinook pointer to the files to edit, or drops one of the six to make the count fit.
    This is round 3's fix rewording a member list, and the reworded list is not exact. It is the "member list"
    restatement the rule names.
  - Fix: write "six of the seven other `*_tuned.md` files (all but the chinook pointer)", or name the six.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** planning/backlog.md:1367–1368 (and findings.md:278–279, the draft's copy): "Move 8's
  promotion reruns every page under `research/tuning/` through `0335`" is false.
  - `scripts/0335-promote.R`'s header (lines 31–34) lists the pages under "NOT DONE HERE": "the generated pages of
    research/tuning/ are rerun, `Rscript data-raw/tuning_reports.R` (#232), and tests/testthat/test-tuning-report.R fails
    until they are". Neither 0335 nor any `R/` file it calls runs `tuning_reports`.
  - CLAUDE.md agrees: the pages are rerun by `data-raw/tuning_reports.R` after the promotion. Batch 63 (line 1321) keeps
    "whether `0335` redraws the figures on a promotion" as an open gate question. Neither #177's body nor batch 13
    says 0335 reruns the pages.
  - The rest of the sentence holds: a promotion means seven pages to regenerate and six more blocks' expectations to
    hold, by hand or by a later change to 0335. But a move-46 or move-8 planner who trusts "through `0335`" expects the
    promotion script to do a step it does not do, and `test-tuning-report.R` stays red until someone runs the generator.
  - task_plan.md's copy ("move 8's promotion regenerates seven pages") names no mechanism and is not wrong.
  - Fix: "Move 8's promotion then reruns `data-raw/tuning_reports.R` over seven pages, not one (0335 does not run it),
    and holds six more blocks' expectations".
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" (a claim about another system's behaviour
    is settled by reading that system's own account)

## Enumeration: every sentence the branch added or changed in `planning/backlog.md`

Checked against the repo at d18f13c3 and `origin/main` 81ced794, git, GitHub, and `backlog_moves.sh` `list`, `lanes`,
`next`, `free` and `unplaced` (86 issues open now).

### The `**Verified:**` paragraph (lines 150–163)

| claim | verdict |
|---|---|
| against 89 open issues | true (88 at step 1, plus #417; 86 now = 89 − 5 + #419 + #420) |
| a read of #411–#414 and #417, filed during the read, and their comments (none) | true: each has 0 comments; #417 was created 02:38Z, before the park at 02:54Z |
| `research/tuning/` holds chinook rearing's page and block alone | true (besides the README and `_opening.md`, which belong to the README) |
| the five hand-written files #413 replaces are all present | true |
| `inst/vignette-data/` holds no bundle per key beside `chinook_rearing.rds` | true (`bulk_*`, `cut_points*` and `method.rds` are not per-key) |
| 38 `instream_flow`/`depth`/`velocity` rows from data row 1146 on, 33 grayling and 5 FISH | true (GR depth 17, GR velocity 16, FISH `instream_flow` 5; 1,304 rows) |
| `data/flow_members.csv` lists 26 items | true |
| the sweep's `tree` scan reports 51 hits in 17 files and 9 in the conventions | true by round 3's measurement, not re-run here |
| the open work of wet, link, fresh and the skills repository: none bears on them | consistent with findings (one fresh hit, judged unrelated) |
| the research-file check flagged four files, all carried as stated | true (#329 open) |
| no new research issue; the pass's own issue #416 | true |
| moves 46 to 49; #417 joins batch 58; 44 waits on 46, 26 on 47; no closures | true (rows and `list`) |
| at the go, #372, #373, #375, #376 and #382 closed, done in PR #418 (move 35) | true |
| #419 and #420, filed since the report, left for the next pass | true (created 03:31Z, after the park); `unplaced` prints #419, #420 and #416 only |

### The Moves rows

| row | verdict |
|---|---|
| 26 waits gain 47 | true; parses; matches #310's task |
| 39 renamed, 4 issues | true (#385, #318, #397, #417); matches #395's title |
| 44 waits gain 46 | true; matches #398's task and the 44–46 clash |
| 46 #413, lane E, no waits, opus | parses; 44–46 and 46–49 are ordered by 44's and 49's waits |
| 47 #412, lane AA, no waits, sonnet | parses; no clash |
| 48 #411, lane AB, no waits, sonnet | parses; no clash |
| 49 #414, lane E, waits on 8, 27, 38, 44, 46, fable then opus | parses; each of its five clashes is a wait |

### The `## Order` rows

| row | verdict |
|---|---|
| 58: four members, "every `replace` and `patch` row" | true (`0275` takes `patch`, round 3) |
| 65: gate and why | true against #413's body |
| 66: "no open move edits the file" | true: no Touches line names `research/flow_requirements.md` but 66's own |
| 67: gate and why | true against #411 |
| 68: gate and why | true against #414 |

### Batch 37 (line 776)

| claim | verdict |
|---|---|
| #227's flags read their thresholds from `research/flow_requirements.md` | true (#227's body: "against `research/flow_requirements.md`") |
| so this move waits on move 47 | true (the row) |

### Batch 58

| claim | verdict |
|---|---|
| the heading's new name | true; matches the row, the Order row and #395 |
| move 35 was in flight; waits on move 35 (done in PR #418) | true |
| `0275` over all four issues' rows | true |
| #417 filed 2026-12-14 (UTC) by move 35, #382, split from it | true (#417's body: "Found by backlog move 35 (#382, decision 3)") |
| four Peace fish-passage reports take title, authors and date from `CITATION.cff` | true |
| the source the owner named on #382 | true (#417: "decision 2(a)") |
| one `patch` row each, keys unchanged, relations and fields read first | true |
| same sitting and `0275` run, before the sync and the `peace` update | consistent with #395 |
| the fifth report, with no citation file, stays out | true (the 2020 Parsnip report) |

### Batch 63 (line 1316)

| claim | verdict |
|---|---|
| draws figures on move 46's six pages, so waits on move 46 | true |

### Batch 65

| claim | verdict |
|---|---|
| #413 filed 2026-12-13, after PR #410 landed the template, generator and register | true (PR #410 merged 02:22:56Z, #413 created 02:24:58Z) |
| the six other keys `0320` fits, named | true against #413's body |
| a pointer per replaced file, every reference updated in one pass | true against #413 |
| `bull_trout_tuned.md` cited by five other BT files, `habitat_weights` and `habitat_thresholds_tuned` | true (the README also cites it and is named in words below) |
| 5,913 and 3,159 words, both flagged | true by round 3's `research_check.sh` |
| `habitat_thresholds_tuned.md` named by CLAUDE.md, NEWS.md, the bundle script, a test and nine research files | count true; "the six other `*_tuned.md` files" **false** (seven exist), finding 1 |
| a pointer stays, so the bundle script and the test, which move 8 edits, do not change | true (batch 13's Touches names both) |
| move 44 draws on and redraws `research/tuning/`, waits on 27; this move waits on none; figures then cover seven pages | true |
| move 8's promotion reruns every page through `0335` | **false**, finding 2 |
| holds six more blocks' expectations; no row changes | true |
| own umbrella; may split by key | true |
| gate | true against #413 |
| Touches | complete for the files the move edits, the README and CLAUDE.md excluded by the pass's rule |

### Batch 66

| claim | verdict |
|---|---|
| #412 filed by the 2026-12-12 pass from the research-file check | true (that pass's Verified line) |
| 2,226 prose words, verified 2026-10-09, flagged for age | true |
| 38 rows the file does not name, data rows 1146–1304: 33 GR, 5 FISH, among them the 2022 standard | true (4 of the 5 FISH rows are `ministryofforests2022Environmentalflow`); the file names rows up to 1070 |
| the generic floor from Ptolemy's standards | true (the file's "BC (Ptolemy's standards)") |
| header says 40 items; members file 26 | true |
| move 26 edits no line of the file; waits on this move | true |

### Batch 67

| claim | verdict |
|---|---|
| #411 filed 2026-12-12 while checking move 13's branch | true (#232's branch) |
| 51 hits in 17 files (33, 12, 5, 1) and 9 in the conventions | true by round 3 |
| host hits in two tests and one check script | true by round 3 |
| private-repo hits name a package of ours now public, in `DESCRIPTION`, comments, errors and `research/run_archive.md` | true (`crate` is PUBLIC) |
| project-repo hits in three additions tables; database hit in the class table | true by round 3 |
| a removal edits a file moves 25, 38 and 43 also edit | true (25: `coho_additions.csv`; 38 and 43: `fiss_bcfishobs_class.csv`; no open move names the other two tables) |
| the recurrence rule puts it first in the ranked list | true (task_plan's top three) |
| Touches | the path exists |

### Batch 68

| claim | verdict |
|---|---|
| #414 filed 2026-12-13, item 7 of #90, left open by move 13 | true (#211, a member of move 13's batch 20, PR #410) |
| scope: bundles, `identical()` rebuild, readiness test, settings rows, example groups | true against #414 |
| up to three pull requests | true |
| edits files moves 8, 27 (batch 39), 44 and 38 (batch 57) edit; waits on those and on 46 | true (`lanes`: 8–49, 27–49, 38–49, 44–49, 46–49) |
| move 8 waits on the owner's word and on link | true (its state cell) |
| move 44 keeps its order and shows no map for keys without a bundle | true (#398's body) |
| Touches | `data-raw/vignette_chinook.R` and `inst/vignette-data/chinook_rearing.rds` exist |

### Closed and transferred

| claim | verdict |
|---|---|
| #372, #373, #375, #376 closed, done in PR #418 (move 35) | true |
| #382 closed, move 35's umbrella, done in PR #418 | true |

## Enumeration: issue bodies and titles

| issue | change | verdict |
|---|---|---|
| #395 | title and `## Batch 58:` heading renamed | true; match task_plan and the backlog |
| #395 | If-we-do line gains the Peace items | true; matches task_plan |
| #395 | `replace` and `patch` row; the #417 sentence; the members row | true; match task_plan and #417 |
| #398 | blocked by move 46 | true; matches task_plan and the row |
| #310 | blocked by move 47 | true; matches task_plan and the row |
| #414 | blocked by moves 8, 27, 38, 44 and 46 | true; matches task_plan, the row and the clashes |

Public text: the added backlog lines, the four bodies and the diff's other added lines hold no home path, host name,
machine label, service entry or private repository name. Greps for those were empty, and the skills repository is named
in words.

## Parser

- `list` parses every row.
- `lanes` prints the six new clashes and no `UNKNOWN`.
- `free` lists #394, #395, #407, #413, #412 and #411.
- `next` is #394.
- `unplaced`, on the 86 open issues, prints #416, #419 and #420.

index, diff and changed files read from file
