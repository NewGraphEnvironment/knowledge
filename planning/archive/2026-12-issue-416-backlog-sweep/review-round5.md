# Code-check round 5 of #416: the enumeration

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all 14 H3s under `## Mechanisms`, with the `|` table rows and evidence blocks skipped;
  read closely: "A guard's scope, escape hatches, and remedies" (the six ways a restatement names its population,
  "Compression runs both ways", terminating by enumeration) and "One fact derived twice". No heading under Rules that
  stand alone, Security or Spreadsheets and PDFs: none names a tool, shape or pattern in this diff (Markdown planning
  text only).
- `code-check-r.md`, `code-check-shell.md`, `code-check-spatial.md`: 0 headings read. No R, shell or spatial code
  changed.

## Verdict

Clean. Every claim in the candidate set below reads TRUE against the file, script, commit or issue it names. Round 4's
two fixes (2c935f00) hold.

## Candidate set

Built by construction, not by a word filter:

- (a) `planning/backlog.md`, every `+` line of `git diff 81ced794...HEAD`: 53 prose sentences or `·`-separated clauses,
  and 12 table rows (7 Moves rows, 5 `## Order` rows) carrying 45 fact cells. 98 claims.
- (b) the four issue bodies against task_plan.md's "Umbrella bodies": 9 changed lines (#395: title, `## Batch 58:`
  heading, the If-we-do line, the `replace` and `patch` sentence, the #417 sentence, the members row; #398: 1;
  #310: 1; #414: 1).
- (c) task_plan.md "## The report" (about 60 sentences and table cells) and findings.md "## Measurements" (11 bullets,
  about 35 sentences). About 95 claims.

## Instruments

- A scratch clone outside the repo, checked out at d18f13c3 and then at the branch head.
- `backlog_moves.sh` `list`, `lanes`, `next`, `free`, `unplaced` on the branch's file; `unplaced` on
  `git show d18f13c3:planning/backlog.md` and on the draft; `tick` of moves 39, 46–49 on a scratch copy (each
  `TICKED`, each then `done` in `list`).
- `research_check.sh` at d18f13c3 with `RESEARCH_NOW=2026-12-14`.
- `public_sweep.py tree` at d18f13c3 and at the branch head, in the clone.
- `gh` reads of #227, #310, #329, #382, #395, #398, #411–#414, #416, #417, #419, #420, PRs #410 and #418, and an
  all-issues list (created and closed times) to rebuild the open set at 02:30Z and 02:54Z on 2026-12-14.
- Python over `data/literature_evidence.csv`, `data/flow_members.csv`, the additions tables and the backlog's tables at
  d18f13c3.

## (a) `planning/backlog.md`

### The `**Verified:**` paragraph

| claim | verdict | evidence |
|---|---|---|
| against 89 open issues | TRUE | open at 02:54Z (park, 56c1d300) = 89 = the frozen set exactly, both ways |
| a read of #411–#414, which the file did not place | TRUE | `unplaced` on d18f13c3's file with the 02:30Z open list prints #411–#414 and #416 |
| #417 filed during the read | TRUE | created 02:38:16Z, between #416 (02:18Z) and the park (02:54Z) |
| their comments (none) | TRUE | `comments` 0 on all five |
| `research/tuning/` holds chinook rearing's page and block alone | TRUE | d18f13c3 tree: README, `chinook_rearing.md`, `blocks/_opening.md`, `blocks/chinook_rearing.yml` |
| the five hand-written files #413 replaces are all present | TRUE | #413's table names five files; all five in d18f13c3 |
| `inst/vignette-data/` holds no per-key bundle beside `chinook_rearing.rds` | TRUE | the others are `bulk_*`, `cut_points*`, `method.rds` |
| 38 `instream_flow`/`depth`/`velocity` rows from data row 1146 on | TRUE | 38 such rows at rows ≥ 1146, first is 1146; none in 1071–1145 |
| 33 grayling rows and 5 coded `FISH` | TRUE | GR depth 17, GR velocity 16, FISH `instream_flow` 5 |
| `data/flow_members.csv` lists 26 items | TRUE | 26 data rows |
| the sweep's `tree` scan: 51 hits in 17 tracked files | TRUE | rc 1; 33 + 12 + 5 + 1 = 51 over 17 files |
| 9 in the generated conventions below the marker | TRUE | the scan's conventions line: 3 + 5 + 1 |
| open work of wet, link, fresh and the skills repository: none bears on them | TRUE | the seven searches findings names return one hit, a fresh design placeholder for non-Atlas networks |
| the research-file check flagged four files | TRUE | `research_check.sh`: exactly four `FLAG` lines |
| bull trout and grayling files carried by #413 (move 46) | TRUE | both in #413's table; move 46 is #413 |
| `flow_requirements.md` by #412 (move 47) | TRUE | row 47 |
| `field_gradient.md` by #329 | TRUE | #329 open, titled for that file; a single |
| no new research issue | TRUE | all four carried |
| the pass's own issue, #416 | TRUE | |
| moves 46 to 49 | TRUE | `list` |
| #417 joins batch 58 (move 39) | TRUE | Order row 58, row 39 |
| move 44 waits on 46, 26 on 47 | TRUE | `list` waits cells |
| no closures | TRUE | the report proposes none |
| at the go, #372, #373, #375, #376, #382 closed since the report, done in PR #418 | TRUE | PR #418 merged 16:37:58Z, closes exactly those five; go commit feb4ceb2 at 16:53Z |
| #419 and #420 filed since the report, left for the next pass | TRUE | created 03:31Z, after the park; `unplaced` now prints #416, #419, #420 only |

### Moves rows

| row | verdict | evidence |
|---|---|---|
| 26 waits gain 47 | TRUE | parses; matches #310's new task |
| 39 renamed, 4 issues | TRUE | #385, #318, #397, #417; matches #395's title |
| 44 waits gain 46 | TRUE | `lanes`: `CLASH 44 46: research/tuning` |
| 46: #413, batch 65, 1 issue, lane E, no waits | TRUE | parses; `free` lists #413 |
| 47: #412, batch 66, lane AA, no waits | TRUE | parses; no clash; `free` lists #412 |
| 48: #411, batch 67, lane AB, no waits | TRUE | parses; no clash; `free` lists #411 |
| 49: #414, batch 68, lane E, waits 8, 27, 38, 44, 46 | TRUE | its five clashes in `lanes` are exactly those five, each a wait |

### `## Order` rows

| row | cell | verdict | evidence |
|---|---|---|---|
| 58 | members #385, #318, #397, #417; 4 | TRUE | |
| 58 | one `0275` run over every `replace` and `patch` row | TRUE | `scripts/0275-zotero-attachments-tidy.py` lists `patch` in `ACTIONS` (line 62) |
| 65 | #413; 1; gate (two files' pointers, rainbow and cross-key file, one plan or per key) | TRUE | #413's "To settle at the plan" |
| 65 | one template and one generator write every page; the five hand-written files stop quoting numbers | TRUE | #413 |
| 66 | gate `—`, headless likely | TRUE (suggestion) | |
| 66 | no open move edits the file | TRUE | the only Touches line naming `research/flow_requirements.md` is batch 66's own |
| 67 | gate; one run of the scan on `main` | TRUE | #411's tasks |
| 68 | gate (where bundles live, pages read the bundle or a test, the split) | TRUE | #414's "To settle at the plan" |
| 68 | one bundle script for every key replaces the chinook one | TRUE | #414 |

### Batch 37

| claim | verdict | evidence |
|---|---|---|
| #227's flags read their thresholds from `research/flow_requirements.md` | TRUE | #227's body, line 16 |
| move 47 re-verifies it; so this move waits on 47 | TRUE | row 26 |

### Batch 58

| claim | verdict | evidence |
|---|---|---|
| the heading's new name | TRUE | same text in row 39, Order row 58, #395's title and `## Batch 58:` |
| move 35 was in flight; waits on 35 (done in PR #418) | TRUE | PR #418 merged; row 35 ticked |
| move 28 waits on this move | TRUE | row 28's waits include 39 |
| one `0275` run over all four issues' rows | TRUE | four members |
| #417 filed 2026-12-14 by move 35, #382, split from it | TRUE | created 02:38Z; body: "Found by backlog move 35 (#382 …)" |
| so it joins this move and not that one | TRUE | backlog-sweep SKILL.md 211–212: a split issue joins a move other than the one it came from |
| four Peace fish-passage reports take title, authors, date from `CITATION.cff` | TRUE | #417 |
| the source the owner named on #382 | TRUE | #382 "Decisions", 2 (a), answered at the plan gate |
| one `patch` row each, keys unchanged, relations and fields read first | TRUE | #417's plan |
| same sitting and `0275` run, before the sync and `peace` update | TRUE | consistent with #395 and the batch's recipe |
| the fifth report, with no citation file, stays out | TRUE | #417 |

### Batch 63

| claim | verdict | evidence |
|---|---|---|
| draws figures on move 46's six pages, so waits on 46 | TRUE | row 44; #398's new task |

### Batch 65

| claim | verdict | evidence |
|---|---|---|
| #413 filed 2026-12-13, after move 13 landed template, generator and register in PR #410 | TRUE | PR #410 merged 02:22:56Z, closes #211 and #232; #413 created 02:24:58Z |
| the six other keys `0320` fits, named | TRUE | #413 |
| block prose with no typed digit; cited rows read against PDFs | TRUE | #413 |
| each key's row gains its link in `research/tuning/README.md` | TRUE | #413 ("the README's row"; its table is that README's) |
| each replaced file a one-line pointer, references updated in one pass | TRUE | #413 |
| `bull_trout_tuned.md` cited by five other BT files, `habitat_weights.md`, `habitat_thresholds_tuned.md` | TRUE | `git grep` at d18f13c3 outside `planning/`: exactly those seven plus `research/README.md` |
| 5,913 and 3,159 words, flagged for length | TRUE | `research_check.sh` |
| `habitat_thresholds_tuned.md` named by CLAUDE.md, NEWS.md, the bundle script, a test, nine research files | TRUE | `git grep`: those, `test-tune_repick.R` the only test, nine research files |
| six of the seven other `*_tuned.md` files, all but the chinook pointer | TRUE | seven others at d18f13c3; all but `chinook_rearing_tuned.md` name it |
| `habitat_weights.md`, `minimal_network_tuning.md`, the research README | TRUE | same grep |
| a pointer stays; the bundle script and test, which move 8 edits, do not change | TRUE | batch 13's Touches (line 468) names both |
| move 44 draws and redraws every page under `research/tuning/`, waits on 27; this move waits on none; figures cover seven | TRUE | #398's If-done; rows 44, 46 |
| after move 8's promotion the pages are rerun by `data-raw/tuning_reports.R`; `0335` does not run it | TRUE | `scripts/0335-promote.R` lines 31–34, "NOT DONE HERE" |
| that rerun regenerates seven pages and holds six more blocks' expectations; no row changes | TRUE | 1 + 6 pages; `lanes` prints `FREE 8 46` |
| a literature row is appended only | TRUE | the repo's append rule |
| CLAUDE.md's and the research README's lines naming the old files change, named in words | TRUE | the README names all seven; CLAUDE.md names only `habitat_thresholds_tuned.md` (line 846), so its line changes only if the gate moves that file |
| own umbrella; may split by key | TRUE | #413 "Size" |
| gate | TRUE | #413 |
| Touches complete for the files the move edits | TRUE | every file citing a replaced file is listed (README and CLAUDE.md excluded by the pass's rule); `minimal_network_tuning.md` cites only the cross-key file, whose pointer stays |

### Batch 66

| claim | verdict | evidence |
|---|---|---|
| #412 filed by the 2026-12-12 pass from the research-file check | TRUE | that pass's `**Verified:**` paragraph (lines 144–146) |
| 2,226 prose words, verified 2026-10-09, flagged for age | TRUE | `research_check.sh` |
| 38 more such rows than the file names, data rows 1146–1304 | TRUE | the header names 687–1070 and seven earlier rows; 38 such rows fall outside them, all at 1146 or later, added after 2026-10-09 |
| 33 grayling depth and velocity rows, 5 FISH `instream_flow` | TRUE | as above |
| among them the Province's 2022 environmental flow standard | TRUE | rows 1146–1149, `ministryofforests2022Environmentalflow` |
| bears on the generic floor the file takes from Ptolemy's standards | TRUE | the file's "## The generic floor", first bullet "BC (Ptolemy's standards)" |
| header gives the flow collection 40 items; members file lists 26 | TRUE | header line 8; 26 rows |
| re-read against those rows, the collection, the store and the latest `0280` log | TRUE | #412 |
| README row a line edit named in words | TRUE | #412 |
| move 26 edits no line of the file; waits on this move | TRUE | batch 37's Touches; row 26 |

### Batch 67

| claim | verdict | evidence |
|---|---|---|
| #411 filed 2026-12-12 while checking move 13's branch | TRUE | created 16:14Z; #411 names #232, move 13's umbrella |
| 51 hits in 17 files (33 host, 12 private-repo, 5 project-repo, 1 database), 9 in conventions | TRUE | scan at d18f13c3 |
| host hits are variable and fixture names in two tests and one check script | TRUE | 23 in `test-tune_score.R` and 5 in the check script are variable or column names; 5 in `test-parent_read.R` are a fixture's run id |
| private-repo hits name a package of ours now public, in `DESCRIPTION`, comments, error messages, `research/run_archive.md` | TRUE | all 12 name `crate` (`gh repo view`: PUBLIC); messages in `R/receipt.R:80`, `scripts/0340`, `test-nuseds.R` |
| project-repo hits in the `pdf` and `url` columns of three additions tables | TRUE | per-cell match: 2 `pdf` (bull trout), 3 `url` (coho, sturgeon) |
| database hit is one data value of the workbook class table | TRUE | `data/fiss_bcfishobs_class.csv`, one row |
| a removal edits a file moves 25, 38 and 43 also edit | TRUE | `coho_additions.csv` in batch 35 (move 25); `fiss_bcfishobs_class.csv` in 56, 57 (move 38) and 62 (move 43); `sturgeon_additions.csv` only in ticked batch 4 |
| conventions fixed at their source in the skills repository | TRUE | the scan's own line says "fix in soul" |
| same hits again, so the recurrence rule ranks it first | TRUE | SKILL.md line 160; the hits #411 reported recur at d18f13c3; it is first in the ranked three |
| gate; CLAUDE.md names the sweep | TRUE | #411; CLAUDE.md "One discipline" |
| Touches path exists | TRUE | |

### Batch 68

| claim | verdict | evidence |
|---|---|---|
| #414 filed 2026-12-13, item 7 of #90, left open by move 13 | TRUE | created 02:24:59Z; body; #211 closed by PR #410 (move 13) |
| scope: bundles, `identical()` rebuild, guards kept, readiness test from `checks.csv`, settings rows, ranked groups | TRUE | #414 "Scope" |
| up to three pull requests; first piece alone if so | TRUE | #414 "Size" |
| edits the chinook bundle script (move 8), settings register and bundle test (move 27, batch 39), the generator (move 44), `data-raw/README.md`'s bundle lines (move 38, batch 57) | TRUE | batch 13, 39, 63 and 57 Touches; `data-raw/README.md` line 3 names `vignette_chinook.R` |
| waits on those four and on move 46 | TRUE | row 49 |
| move 8 waits on the owner's word and on link | TRUE | row 8's state cell |
| a per-key bundle is what move 44's maps lack for every key but chinook; move 44 shows no map, as its gate allows | TRUE | #398; batch 63's text |
| species articles come after; own umbrella; gate | TRUE | #414 |
| Touches: existing paths exist, new ones do not yet | TRUE | |

### Closed and transferred

| claim | verdict | evidence |
|---|---|---|
| #372, #373, #375, #376 closed, done in PR #418 (move 35) | TRUE | closed 16:38Z by PR #418 |
| #382 closed, move 35's umbrella, done in PR #418 | TRUE | row 35 |

## (b) Issue bodies against task_plan.md "Umbrella bodies"

| issue | change | verdict |
|---|---|---|
| #395 | title | TRUE, matches word for word |
| #395 | `## Batch 58:` heading | TRUE |
| #395 | If-we-do line gains the Peace items before its last full stop | TRUE |
| #395 | "every `replace` and `patch` row" | TRUE |
| #395 | the #417 sentence | TRUE |
| #395 | members row for #417 | TRUE, title matches #417's |
| #398 | blocked by move 46 | TRUE, matches row 44 |
| #310 | blocked by move 47 | TRUE, matches row 26 |
| #414 | blocked by moves 8, 27, 38, 44, 46 | TRUE, matches row 49 and `lanes` |

## (c) task_plan.md "## The report" and findings.md "## Measurements"

| claim | verdict | evidence |
|---|---|---|
| no closures; each new issue's premise holds | TRUE | the measurements below |
| report table: moves 46–49 and 39, lanes, waits | TRUE | `list` |
| batch 65: six keys, two flags, gate, pointers, move 8's files unchanged, seven pages after move 8's promotion | TRUE | as (a); the move reruns the generator after `0335` |
| batch 66: 38 rows filed since 2026-10-09 | TRUE | rows ≥ 1146 entered from 2026-10-15 on |
| batch 66: move 26 already waits on 25; move 47 free | TRUE | row 26; `free` |
| batch 67: 51 hits in 17 files, 9 in conventions; files moves 25, 38, 43 edit | TRUE | as (a) |
| batch 68: its five waits and their files; inherits move 8's waits | TRUE | as (a) |
| batch 58 gains #417, renamed in three places | TRUE | |
| ranked 1: move 48 by the recurrence rule, free | TRUE | SKILL.md 160; `free` |
| ranked 2: move 46 free, clears two flags | TRUE | |
| ranked 3: move 38 free; moves 43 and 8 wait on it | TRUE | rows 43 and 8 name 38 |
| lanes 44–46, 47–26, the five 49 pairs; no Touches narrowed; no `UNKNOWN` | TRUE | `lanes`; the diff changes no older Touches line |
| research issues: none new | TRUE | |
| umbrella bodies | TRUE | (b) |
| placed: 63 in an Order row, 13 singles, 12 track only, #416 | TRUE | literal count over the branch file: 63, 13, 12 and #416; `unplaced` on the draft with the frozen set prints #416 alone |
| none left open in a ticked batch | TRUE | `unplaced` at step 1 prints only #411–#414 and #416 |
| open: 88 at step 1, 89 at the re-list; unplaced at step 1 #411–#414, #416; #417 at the re-list | TRUE | open set rebuilt at 02:30Z (88) and 02:54Z (89); `unplaced` on d18f13c3's file |
| research check: four files, word counts, #329 a single | TRUE | `research_check.sh`; Singles list |
| #413's premise, citation lists | TRUE | `git grep` |
| #414's premise: only per-key bundle script | TRUE | other `vignette_*.R` are not per key |
| #412's premise: 1,304 rows, 38 from 14 sources, 26 against 40 | TRUE | 12 GR and 2 FISH citation keys |
| #411's premise and per-kind reading | TRUE | the scan; per-cell columns |
| #417 and its rule | TRUE | |
| reference graph | TRUE | the bodies as they were at d18f13c3 (#414 now also names #416, added by this pass) |
| lanes on the draft: six new clashes, no `UNKNOWN` | TRUE | `lanes` |
| other repos' open work: one hit | TRUE | searches rerun |
| the draft diff applies to d18f13c3's file | TRUE | `patch` exit 0; the result differs from the branch only by the go's additions, the tick of move 35 from `main` and rounds 2–4's fixes |

## Public text

Added lines of the branch (1,289) searched for home paths, the host and machine tokens the sweep knows, tunnels, service
entries, credential files, private repository names and the database port: none. The sweep at the branch head adds
only project-repo hits on the branch name's slug, in `progress.md` and in the four round files' first lines (and one
more line of round 1): the accepted slug false positive. The four bodies name no host, path or private repository.

index, diff and changed files read from file
