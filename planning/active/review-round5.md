# Code-check round 5: #332's backlog pass (branch at a7423790)

## Checklist read

- `code-check-python.md`: in full.
- `code-check-r.md`: 0 headings read in full; no index line names a tool, shape or pattern this diff uses (markdown
  read by a shell parser, and plan files). I ran one R script unchanged, `data-raw/bayesian_alignment_check.R`, on a
  scratch worktree of `origin/main`.
- `code-check-shell.md`: 1 heading read, "Reading a file line-by-line drops the last line without a trailing newline"
  (the parser reads `planning/backlog.md` by line); the rest not read (none names a tool the diff uses).
- `code-check-spatial.md`: 0 headings read (no spatial tool, shape or pattern).
- `code-check.md`: the prose of the fourteen H3s under `## Mechanisms`, without the `|` rows or the evidence blocks;
  under "Rules that stand alone", the index lines only.

Index, diff and changed files read from file.

## Method

Read on 2026-12-04, about 17:05 UTC, after `git fetch` (`origin/main` 15a08d58, branch a7423790). The bodies are from
`gh issue view` at that time: #322, #329, #33, #228, #131, #277, #281, #238, #186, #70, #132, #139, #333, #346, #342 to
#345, #307, #348 and #349. The parser (`list`, `next`, `free`, `prwaits`, `lanes`) was run on the branch's
`planning/backlog.md`. `data-raw/bayesian_alignment_check.R` was run on a scratch worktree of `origin/main`, and its
callers and citers were grepped there with `git grep`.

## Re-check of round 4's table for changes since 16:51 UTC

- **Issues.** None was filed after #349 (16:51:40 UTC). Two bodies changed after 16:51: #343 and #345, both by this
  commit; #131, #186, #238 and #277 gained order lines at 17:03. There are 86 open issues, as in round 4. The
  `in-flight` label is on #332, #307 and #281, the same as in round 4.
- **Branches.** The remote heads are the same six. `281-grayling-read-the-fiss-workbook-records` (PR #347) last moved
  at 16:05 UTC, before round 4. Its diff touches `scripts/0250-fiss-evidence.R`, `scripts/README.md`, `inst/NOTICE.md`,
  `NEWS.md` and `research/grayling_habitat.md`, all known. PR #347 names #346 as outside it, with no fix inside.
  `307-backlog-move-23-...` has no diff outside `planning/`. `11-...`, `94-...` and `flows-shared-workflows` are
  months old.
- So nothing new reaches a file of moves 29 to 32.

## Enumeration: every pair, with its verdict

"Backlog" means `planning/backlog.md` on the branch. "Body" means the target issue's body on GitHub. "Consistent" means
no cycle, nothing that cannot be met, and no conflict with the owner's decisions. The edges are 31 → 29 → 30; 23 → 32;
29 → 32; #346 → 32; 32 → 13, 25, 26, 27, 28; 29 → 27, 13; 27 → 8. There is no cycle.

| pair (round) | backlog | body | consistent |
|---|---|---|---|
| #322 × move 32, `research/fdis_export.md` (1) | Tracks :133 and batch 45 :767, "one after the other" | #322 :15; #345; #70's row | yes |
| #322 × move 29 (1) | Tracks :132-133 and batch 42's gate: move 29's gate decides | #322; #343's "To decide"; #70's row | yes |
| a home path in `progress.md`; a private repo's name (1) | fixed in 78781627 | — | — |
| #281 × move 32, `0250` (2) | Tracks :118; batch 45 :761 | #281 :24; #345 | yes (#281 in flight, goes first) |
| batch 44's `0290` claim (2) | fixed in 5af68f7f | #342 | — |
| move 23 × moves 29, 30, 31 (3) | Verified :63-65: beside them | #342, #345 | owner's decision; accepted |
| move 23 × move 32 (3) | `waits on` 23 | #345 | yes |
| move 32 × moves 13, 25, 26, 28, on `CLAUDE.md` and `scripts/README.md` (3) | `waits on` 32 in each row; every `lanes` CLASH has an edge except 23 × 29/30/31 | — | yes |
| #277 × move 29 (3) | Singles :796-800 | #277 :23 | yes |
| #277 × #281 (3) | Singles | #277 | yes |
| #320, #323, #331, #238, #241, #242 × moves 29 to 31, on `research/README.md` (3) | the index-file sentence, Tracks :134-136 | — | accepted (the file's rule) |
| orders written into bodies: #322, #329, #33, #228, #131, #277, #281, #70's row (3) | — | each present (lines above) | yes |
| #329 × #320, #322, moves 29 to 31 (3) | Singles :801-803 | #329 :15 | yes |
| #33 × move 31 (3) | Singles :780-781 | #33 :100 | yes |
| #228 × move 32 (3) | Singles :783-785 | #228 :20 | yes |
| #346 × move 32 (4) | move 32's state cell `**waiting** on #346`; Verified :66 | #345 ("once #346 is fixed"); #333's task | yes as written, but see finding 2 |
| #131 × move 32 (4) | Tracks :125-126 | #131 :44 | the order holds; its reason does not (finding 1) |
| #131 × move 29 (4) | Tracks :125-128 | #131 :44 | yes |
| #238 × move 32 (4) | Tracks :124-125 | #238 :22 | yes |
| #186 × move 29 (4) | Singles :786-788 | #186 :27 | yes |
| #277 × move 32; #277 × #322 (4) | Singles :799-800, "one after the other" | #277 :23 | yes |
| the second matcher caller × move 32 (4) | batch 45 :763-765 and Touches :774 | #345 | yes; no other move or open issue edits `data-raw/fdis_downstream_end_check.R` |
| the seven `research/*_tuned.md` × move 29 (4) | batch 42 :709-711 | #343 | yes; their other editors are move 13 (waits on 29) and promotions (move 8, waits on 27 → 29). PR #341 edited none of them |
| the alignment check's drifted anchors × move 29 (4) | batch 42 :707-709 | #343 | yes for the fold's own state |
| #331, #323, #85 × move 29, through the anchors in `R/tune_*.R` and `R/grade.R` (4) | not ordered | not ordered | the coupling runs both ways: an edit before the fold is absorbed by it (it "runs the check last"), and an edit after it stales the file again. No order between moves can close that; only running the check in CI could. Stated once at :708-709; no finding |
| moves 8 (#203, #72, #63), 13 (#211), 27 (#299) × move 29 (4) | edges 8 → 27 → 29; 13 → 29; 27 → 29 | #343 | yes |
| #263, #266, #267; #264, #292; #311, #326, #327, #328 (4) | members of batches 42, 43 and 44 | the umbrellas | yes |
| #219's owed upload, #246, #209, #199 × the research files (4) | no edit planned | — | no order needed |
| #70 step 3, #132 member 4 × `research/minimal_network_tuning.md` (4) | not filed | — | no order needed |
| #348, #349 (4) | Verified :66, next pass | — | accepted (GO-NEW) |
| index files (`data-raw/README.md`, `NAMESPACE`, `_pkgdown.yml`) × moves 23, 26, 27 and the rest (4) | edges for the moves; the index-file sentence for the rest | — | yes / accepted |

## a7423790's own claims, checked

- **15 drifted anchors, from PRs #325 and #341.** They hold. On `origin/main` the check prints `FAILED: 15 problems`:
  3 anchors in `R/tune_run.R` (+8 lines, 5a376654, #280, merged in PR #341) and 12 in `R/tune_score.R` (+6 lines,
  741d2ed6, #276, merged in PR #325). The quote checks pass.
- **Seven `*_tuned.md` files.** These hold. "The method and the cross-species table are `habitat_thresholds_tuned.md`"
  is in the bull_trout, chinook_rearing, coho_rearing (over lines 10-11), grayling_rearing, rainbow_rearing,
  steelhead_rearing and westslope_cutthroat_rearing files.
- **The second caller.** It holds. `git grep` finds two calls, `scripts/0310-evidence-build.R:453` and
  `data-raw/fdis_downstream_end_check.R:84`. `research/fdis_export.md:284-288` ("The site span") names the second.
  `inst/method/pipeline.csv` lists the function by name, but no test reads that column.
- **#186 in `research/bayesian_alignment.md`.** It holds. #186 appears at :3, :45, :160, :185, :236, :359 and :436, and
  :436 lists it under what to try.
- **#238's reading.** It holds. #238's first task gives each record "the survey behind it, from bcfishobs and the FDIS
  and FISS tables". Move 32's class 2 joins a workbook survey to its bcfishobs record.
- **#131's own part.** It does not hold (finding 1).
- **The parser.** `list` prints move 32 `waiting`. `next` gives #307. `free` gives #307 and #342. `prwaits` prints
  nothing. The note names no move, so by the parser's rule it never reads `open` by itself; only an edit opens it. That
  is what the cell says ("the next pass places it"). `lanes` reads `data-raw/fdis_downstream_end_check.R` as a path
  (it exists), and it clashes with nothing.

## Findings

- **[severity: fragile]** planning/backlog.md:125-126 and #131's body (the order line, body line 44): the claim that
  "this issue's own part, matching a visit to its observation records, is move 32's new match by species, date and
  distance ... so it reads that matcher rather than building a second one" does not hold against the code.
  - The tuning's visits are FDIS visits: no file in `R/tune_*.R` reads a workbook row.
  - Each FDIS visit already has its own bcfishobs records, matched exactly by collection id, species and date
    (`R/bcfishobs_match.R:1-11`). `scripts/0310-evidence-build.R:453-467` writes that match as
    `bcfishobs_fdis_match.csv`.
  - Move 32's new match by species, date and distance exists for workbook records, which lack the collection id
    (#333's body; batch 45).
  - Followed as written, #131's leave-one-out would swap the exact match for a tolerance match. A neighbouring survey's
    record inside the tolerance would then be recounted as the visit's own, and that changes which override lifts
    survive.
  - The order itself still stands, on #228's ground: #131 reads `knw_bcfishobs_match()`, and move 32 may change it.
  - Remedy: reword the reason in both places, along the lines of "reads `knw_bcfishobs_match()`, the exact match by
    collection id, whose signature move 32 may change".
  - **Rule:** code-check.md "A proxy is not the property"

- **[severity: fragile]** planning/backlog.md:117 (move 32's state cell) and #345's body ("once #346 is fixed"): the
  wait does not say which part of #346 move 32 needs, and the other part leads into a cycle.
  - #346's body says its fix "moves the evidence build's recipe: a new evidence build, which is a retune decision".
  - The backlog puts retune-bound work in move 8's promotion cargo, which waits on Al's word (:166, :320). Move 8 waits
    on 27, and 27 waits on 32.
  - So if the next pass places #346 with move 8, or reads "fixed" as including the rebuild, the order becomes 32 → #346
    → 8 → 27 → 32: a cycle, or move 32 held until the next retune.
  - Move 32 needs only the code fix. #333's task reads the workbook effort "through a fixed `knw_fiss_visits()`", which
    does not depend on a rebuilt published evidence.
  - It can be met today, because #346 is unplaced. What is missing is the sentence that keeps the next pass from
    closing the cycle.
  - Remedy: write "waits on #346's code fix (not the evidence rebuild, which is a retune decision)" in the cell and in
    #345's body.
  - **Rule:** none

No other defect was found. Every pair from rounds 1 to 4 is ordered in the backlog and in the target body, or covered
by a decision on record (the owner's, or the accepted list). There is no cycle, and the parser reads the file as the
pass intends.

index, diff and changed files read from file
