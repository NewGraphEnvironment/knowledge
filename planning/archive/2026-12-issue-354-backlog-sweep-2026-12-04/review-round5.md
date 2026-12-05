# Code-check round 5 of #354

## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of all 14 H3s under `## Mechanisms` (table rows skipped), and "Documentation Staleness";
  24 other headings not read.
- code-check-r.md: none of its 136 headings read; the diff is Markdown only (a backlog file, PWF files, review files),
  with no R, so no heading names a tool, shape or pattern it uses.
- code-check-shell.md: none of its 77 headings read, for the same reason.
- code-check-spatial.md: none of its 101 headings read, for the same reason.

Index, diff and changed files read from file.

Sources this round: `origin/main` 3f725956 (fetched; 09fd5291 for the Verified paragraph's code claims); move 23's
branch `origin/307-backlog-move-23-two-new-literature-store` (its log, diff, `planning/backlog.md` and
`planning/active/task_plan.md`); a `git merge-tree` of this branch with move 23's; the parser (`list`, `next`, `free`,
`prwaits`, `lanes`, `unplaced`) on this branch's file and on the merged file; `gh` bodies and comments of #132, #177,
#180, #211, #219, #232, #281 (and its close and reopen events), #301, #304, #307, #309, #312, #313, #318, #333, #334,
#337, #338, #339, #345, #346, #348, #349, #351, #352, #353, #354, #357, #358, #359, PRs #319, #325, #340, #341, #347,
#356, #132's edit history; link's and wet's and cred's open issues and PRs (link#343, link#346, link#389, link#480,
link#490, link#502, link#540, wet#266, wet#279 read in full); the research-file check run over `origin/main`'s
`research/` and over `research/grayling_habitat.md` either side of PRs #341 and #347; a read-only copy of the local
Zotero database for the duplicate items' citation keys and trash state; `inst/vignette-data/method.rds` on `origin/main`.

## Enumeration

Every claim the pass makes about the state of an issue, a PR, an upload or another repo's work, with the record read.

### `planning/backlog.md`, the second Verified paragraph (`:69`-`:83`)

| claim | record read | verdict |
|---|---|---|
| against 88 open issues | open issues now 92, of which #355, #357, #358, #359 were filed after the frozen set; #281 closed 17:30Z, before #354 was filed (21:22Z) | holds |
| the 10 open issues the file did not name | `unplaced` over every open issue now names only #354, #355, #359 (all accepted) | holds |
| `knw_fiss_visits()` keeps only `EF` rows and sums seconds over every Step 2 row | `R/fiss_visits.R:49`, `:63` | holds |
| `0280` keeps its own `snapshot()` | `scripts/0280-literature-verify.R:148`, `:176` | holds |
| `0153`'s `existing_report_ids()` reads `numChildren` | `scripts/0153-reports-to-zotero.py:171`, `:189` | holds |
| `data/zotero_key_map.csv` holds 49 rows | 50 lines with the header | holds |
| archive's latest batch (2026-11-29) holds `fdis_sites.csv` at `081ef5be…`, the seven before it `2de46c60…`; the bundle pins `081ef5be…` | `data/archive_index.csv` lines 37, 80, 115, 140, 175, 200, 235 (seven, `2de46c60…`) and 271 (`081ef5be…`, batch `20261129T005822Z-df34a038`); `method.rds` `meta$md5_local` | holds |
| the evidence build already reads wet's discharge; `v0.7.0`'s fwapg reading is link's build token | `scripts/0310-evidence-build.R:303`-`:311` (`knw_link_flow()` on `discharge.fwa_v1_segment_monthly`); grade records' `token_flow` `q-fwapg`; `data/thresholds.csv` unchanged since `v0.7.0` | holds |
| link's open work: its retune of GR, RB, KO MAD minima on wet's; its province-wide parent-gradient build | link#343 open; link#490 open, in link's move 17 (link#502, waiting) | holds (link#540 and link#346 are also open link work on the thresholds; neither changes an order here) |
| wet's: an issue on MAD on link's minimal network; its republish of its balance, in flight | wet#279 open; wet#266 open with an `in-flight` branch comment (2026-12-03) | holds |
| cred's on the new batches' subjects: none open | cred's only open issue is a vignette screenshot issue | holds |
| research-file check flagged fourteen files; `research/grayling_habitat.md` at 3,985 words since #280 and #281 | the check over `origin/main`: 14 FLAG lines; the file at 2,421 before PR #341, 3,305 after, 3,985 after PR #347 | holds |
| the other thirteen carried as before | five folds (moves 29, 30), four re-verifies (move 31), #329, three `_tuned.md` files under #211 (two of them only in #211's "Next, filed when this lands") | holds as before (unchanged from `main`'s pass) |
| #281 done in PR #347; no closures | #281 closed 2026-12-04T17:30:00Z, four seconds after PR #347 merged (its earlier close by PR #350 was reopened) | holds |
| move 8 opens on the owner's word at this pass's gate (2026-12-05), after moves 13 and 27 | #354's `## Decisions`: answered 2026-12-05, option a | holds |

### `planning/backlog.md`, Moves rows and tracks

| claim | record read | verdict |
|---|---|---|
| row 8 state: the owner's word came at the gate; #349's run waits on link's re-model; promotion on the owner's word | #354; #349 ("once re-modelled"); link#502 (waiting) | holds |
| row 8 waits on 12, 13, 19, 27, 32; row 11 gains 34, row 25 gains 34, row 28 gains 33, 34 | #177 body ("12, 13, 19, 27 and 32"); #357 (move 28 waits on it); #358 (moves 11, 25 and 28); parser: no cycle, every CLASH a changed or new move takes part in is ordered | holds |
| row 32 open (no longer waiting on #346) | #346 is now a member of batch 45; #345 body | holds |
| rows 33, 34 wait on 23 | #357, #358 bodies | holds as an order; see Finding 1 for the reason given |
| track line: #219's code merged in PR #319, `knowledge/thresholds/v1` uploaded 2026-12-04, `knowledge/fdis/v3` waits on Al's word | #219: ticked upload task, "Uploaded 2026-12-04"; v3 task "Blocked (2026-12-04) … Al to decide which" | holds as worded; see Finding 2 for what it leaves out |
| #339's asks look met; #219 records a fresh restore that gave `081ef5be…` (2026-12-04); open on the owner's word | #219's Blocked note; `data/archive_index.csv:271` | holds (round 4's fix) |
| #351: appended rows only, ordered against nothing | no other open move's Touches carries `data/literature_evidence.csv`; move 23's branch does not edit it; appending moves no existing data row's number | holds |

### `planning/backlog.md`, batch sections 45 to 49

| claim | record read | verdict |
|---|---|---|
| #346 filed 2026-12-04 from #281's code review; #333's body names it as its first task | #346 body; #333 body (its only checkbox) | holds |
| #346 brings current `data/gr_use_workbook.csv` (from `data-raw/grayling_workbook_use.R`) and the sentences of `research/grayling_habitat.md` that cite #346 | `data-raw/grayling_workbook_use.R:27`, `:270`; `research/grayling_habitat.md:234` | holds |
| #281 landed in PR #347, move 32 takes `0250` as it stands | PR #347 merged 2026-12-04T17:29:56Z | holds |
| #348, #349 filed at the owner's ask at link's plan gate (2026-12-04) | #348, #349 bodies (link#480's plan gate) | holds |
| batch 46: the evidence's flows already from wet's table | as above | holds |
| batch 46: #339 only reads `data/archive_index.csv` | #339 asks look met | holds; see Finding 2 for #219's v3 |
| #353, #352 split from #304 in move 23 (2026-12-04); #318 a single since the 2026-12-03 pass | #352, #353 ("Relates to #304", from #304's build and inventory); `main`'s Singles | holds |
| #353's six works, #352's seven scans, #318's six captures | issue bodies | holds |
| none of #352, #353, #318 already done | none of the seven scans has a row in `data/zotero_attachment_verdicts.csv` on `main` or move 23's branch; every duplicate item in #353 and #318 is live in the local Zotero copy | holds |
| batch 47 waits on move 23, which builds and pushes `sockeye_kokanee` | move 23's branch: build and push committed (219ab03f), branch not merged | holds |
| #337, #334 split from move 22; #337 asked cred 0.12.0; `0150`'s floor 0.13.0 and its retry | #337, #334 bodies; `scripts/0150-store.R:62`, `:89` | holds |
| none of #334, #337, #338 already done | `origin/main` code as above; no branch for any | holds |
| batch 49: move 23, in flight, edits `0150` | move 23's branch | **fails**: Finding 1 |
| batch 49: 49-row map, eleven filename-named documents, `peace` key-named | #338 body; `data/zotero_key_map.csv` | holds |
| batch 49: `0154` in move 11, whose #3 records the farm decision | batch 17; #3 body ("Record the farm/skip decision") | holds |

### Text the pass wrote on GitHub

| claim | record read | verdict |
|---|---|---|
| #357: waits on move 23, which builds and pushes `sockeye_kokanee`; move 28 waits on it | parser; move 23's branch | holds |
| #358: waits on move 23, "which edits `scripts/0150-store.R`"; moves 11, 25 and 28 wait on it | move 23's branch; parser | **fails** on the first clause: Finding 1 |
| #359: 3,985 words; #280 took it past (PR #341), #281 added the rest (PR #347); the files that cite it | research-file check at both merges; `git grep` on `origin/main` (CLAUDE.md, NEWS.md, `data-raw/README.md`, `inst/NOTICE.md`, `research/README.md`, `research/baseline_anchoring.md`) | holds |
| #177: answered 2026-12-05; waits on 12, 13, 19, 27, 32; #349 waits on link's re-model; link's and wet's open work | as above | holds |
| #345: waits on moves 29 and 23; #281 landed in PR #347; moves 13, 25, 26, 27, 28 wait on it | parser `list` | holds |
| #348's added paragraph: `0310` reads wet's table; `q-fwapg` is link's build token in the grade records | `scripts/0310-evidence-build.R:303`-`:311`; grade records | holds |
| #339's "Status at" paragraph | #219's Blocked note; `data/archive_index.csv` | holds |
| #301's #219 row (v1 uploaded, v3 remains, 16 tables since PR #336) and #339 row | #219 body | holds |

### The ten issues the pass placed: is any ask already done elsewhere?

| issue | where looked | verdict |
|---|---|---|
| #334 | `scripts/0153-reports-to-zotero.py:189` on `main`; no branch | not done |
| #337 | `scripts/0280-literature-verify.R:148` on `main`; move 23's branch touches only `QUOTED_DEFAULT` | not done |
| #338 | key map unchanged; no branch | not done |
| #339 | #219's Blocked note, `data/archive_index.csv:271` | done-looking, placed with that state (round 4) |
| #346 | `R/fiss_visits.R:49`, `:63`; no branch | not done |
| #348, #349 | no branch; `data/thresholds.csv` unchanged since `v0.7.0` | not done |
| #351 | no Katopodis row in `data/literature_evidence.csv` | not done |
| #352, #353 | verdicts table; local Zotero trash state | not done |

### Round 4's fix

`ae94e847` and the GitHub edits hold: #339's "Status at" paragraph, #301's #339 row and `planning/backlog.md:141`-`:143`
all state #219's recorded restore check (clean checkout of `main` at `15a08d58`, 2026-12-04, `081ef5be…`) and leave
#339 open on the owner's word. #339's third task ("after `PUBLISH=TRUE 0299` uploads v3, so the archive and the
published set hold the same file") is the one ask whose condition has not happened; #301's row keeps "#219's
`knowledge/fdis/v3` upload" as its wait, so the umbrella still records it. Finding 2 is where that upload meets move 8.

## Findings

- **[severity: fragile]** `planning/backlog.md:891` (batch 49: "this move waits on move 23, in flight, which edits
  `0150`") and #358's body ("It waits on move 23 (#307), which edits `scripts/0150-store.R`") — the claim is read from
  `main`'s move 23 Touches line (`planning/backlog.md:607`) and #307's body, but move 23's own record says otherwise.
  Its branch corrected batch 33's Touches on 2026-12-04 (commit 9c450f60, hours before this pass's commit): its
  `task_plan.md` says "`scripts/0150-store.R` is not edited on this branch", its diff against `main` leaves `0150`
  untouched, and its corrected Touches drops `0150` and adds `scripts/0280-literature-verify.R` (one line of
  `QUOTED_DEFAULT`) with the note "open #337 edits the same script". So move 34's wait on move 23 is right, but for a
  reason the pass does not name: batch 48 rewrites `0280`'s Zotero read (#337) and the instructions file's
  guarded-copy paragraph, and move 23 edits `0280` and `CLAUDE.md`. The `CLASH 23 34` the parser prints today comes
  from the stale Touches line; once move 23 merges, its corrected line replaces it, and batch 49's text then points
  at a clash on `0150` that does not exist while the real one (`0280`) is written nowhere in this file or in #358.
  Measured: in a `git merge-tree` of this branch with move 23's, the parser's `lanes` prints `UNKNOWN 23` (move 23's
  corrected line is written `**Touches** (…):`, a form the parser does not read) and no `CLASH 23 34`, so after that
  merge nothing mechanical shows why move 34 waits on move 23 either. Fix: give batch 49's and #358's reason as move
  23's edit of `0280` (and `CLAUDE.md`), naming #337 beside it, and drop "which edits `0150`".
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" ; code-check.md "The probe is broken before the world is"

- **[severity: fragile]** `planning/backlog.md:829` (batch 46: "A promotion appends to `data/archive_index.csv`,
  which the habitat-map track's #339 only reads") and the track line at `planning/backlog.md:141` ("its
  `knowledge/fdis/v3` upload waits on Al's word"); the same in #177's batch 46 — batch 46 rebuilds the evidence (#348's
  link run on wet's discharge and `0310` on it, carrying #346's recipe change) and publishes a new thresholds tag if a
  pick moves. Every row of the published `data/thresholds.csv` names `knowledge/fdis/v3` as its `evidence_version`,
  and #219's body records the v3 upload blocked at `0299`'s input check, with Al to choose between a source for the six
  missing tables and the evidence receipt "or a rebuild of the evidence, which moves what v3 names". The pass names
  #339 against batch 46 but not #219's v3, so neither the track line nor batch 46's gate records that the two decide
  each other: a v3 uploaded from the current build before the retune leaves the new tag's evidence without a
  published set (a new version, by the repo's own rule for a changed build), and a v3 held for the retune makes the
  habitat-map track's upload, and #339's third task, wait on move 8. Fix: name #219's v3 in batch 46 (and #177) as
  one of the gate's questions, and say in the track line that one of #219's two routes is move 8's evidence rebuild.
  - **Rule:** none

Outside the diff, for the owner (text this pass did not write):

- Move 23's branch writes its corrected Touches as `**Touches** (#304, corrected on #307's branch, 2026-12-04):`,
  which the parser reports as `UNKNOWN 23` once that file is on `main`; #307's body still lists `scripts/0150-store.R`.
- #132's `## Members` table carries #351 in a row whose cells are shifted one column left (the issue number in the
  `order` column), added when #351 was filed (2026-12-04T17:36Z), and its #234 row still reads "PR open" though PR
  #237 merged.
- #355 (left unplaced, accepted) reports that `knw_compare_rules()` stops on fresh 0.54.0 or later; move 8's
  promotion runs the comparison, so the next pass will want to order it before move 8.
