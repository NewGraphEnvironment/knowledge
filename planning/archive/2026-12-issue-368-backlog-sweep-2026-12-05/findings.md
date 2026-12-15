# Findings — Backlog sweep 2026-12-05 (#368)

## Issue context

**If we do it:** this repo's `planning/backlog.md` places every open issue in a move again, so the next move can be started. **If we never do:** the issues filed since the last sweep stay in no move, and nothing starts them.

A backlog sweep, run as planned work (`/backlog-sweep`, "At scale the sweep is planned work"). Its plan session runs the sweep's steps 0 to 4 and parks the report as its plan. The report goes to the owner, whose yes is the go. The build then writes `planning/backlog.md`, files the umbrella issues, comments each agreed closure's reason, and opens one pull request that closes this issue and the agreed closures when it merges. A no closes this issue, with the owner's words as its comment, and the next sweep reads them.

Start it with `/planning-init <this issue> park review`.

## What the read found (2026-12-05, `origin/main` 2dfe4d75)

- 87 open issues; the file names every one but #355, #359, #365 and this sweep's own #368
  (`backlog_moves.sh unplaced`). #361 is named only in passing (the baselines track's "#361's open terms"), so it is
  placed on purpose this pass.
- **#355**: confirmed. `R/compare_rules.R:164-168` calls `fresh::frs_habitat_predicates(near_river_table = )` with no
  `near_river_lfid`; `DESCRIPTION` lists `fresh` with no floor; fresh 0.57.1 installed, 0.60.1 released. Only
  `R/known_spawning.R:112` (#323) passes `near_river_lfid = TRUE`. No open move's umbrella mentions `0330`; the speed
  track's #85 would run it only if it rides move 8's retune (move 8's gate). fresh's open work: a backlog move on its
  connectivity step and parameter reads edits `R/frs_habitat_predicates.R` (its lake area join) and the connectivity
  step `knw_compare_rules()` calls; nothing open in fresh on `near_river_lfid` itself.
- **#359**: its premise holds: the file is 3,985 prose words; batch 45's #346 rewrites its workbook-effort sentences,
  and move 32 already Touches `research/grayling_habitat.md`, so the fold joins move 32 after batch 45.
- **#365**: in flight on its own branch (`track:habitat-map`), a member of #301 that comes before #219's
  `knowledge/fdis/v3` upload: named on the habitat-map track.
- **#361**: no label; holds the terms deleted #76 held (the 2026-11-30 pass named #76 on the publish track). Named on
  the habitat-map track in #76's place.
- **Research-file check**: eleven files flagged for length. Ten are carried (#263, #264, #266, #267, #292, #329, #359,
  and #211's generated pages for the three `*_tuned.md` files). New: `research/parameter_sets.md`, 5,125 prose words
  (2,750 at `13150337^1`, before PR #362 added #323's spawning sections). No issue names the file (search 2026-12-05);
  a fold issue is proposed. `research/fdis_export.md` also reads `age` (verified 2026-09-26): #266's fold re-dates it.
- **Lanes**: the draft adds `research/README.md` to move 32 (batch 51), a new pair with move 30; move 32 waits on 30.
  The other new `LANES-NEW` lines (13, 23, 25, 26, 29 against 32) are pairs already ordered by `waits on`; they print as
  new only because the clash text gained `research/README.md`.

## Draft of the `planning/backlog.md` change

Applied to `origin/main`'s file at 2dfe4d75 (`patch -p0` style hunks, no context; the build re-applies it by hand if
`main` moved):

```diff
@@ -83,0 +84,10 @@
+**Verified:** 2026-12-05 against 87 open issues · **Produced by:** a read of the 3 open issues the file did not name
+(#355, #359, #365) and their comments; each premise checked against `origin/main` 2dfe4d75 (`knw_compare_rules()` passes
+`near_river_table` to `fresh::frs_habitat_predicates()` with no `near_river_lfid` and `DESCRIPTION` sets no `fresh`
+floor, while fresh 0.57.1 is installed; `research/grayling_habitat.md` still holds the workbook-effort sentences #346
+rewrites); the research-file check, which flagged eleven files: one new issue, for `research/parameter_sets.md`, at 5,125
+words since #323 added to it (2,750 before PR #362), filed for the next pass to place, and the other ten carried as
+before · the pass's own issue, #368 · #355 joins move 8 as batch 50; #359 joins move 32 as batch 51; #365 named on the
+habitat-map track; #361, named only in passing since #76 was deleted, named on the habitat-map track in #76's place; no
+closures, no new move
+
@@ -108 +118 @@
-| - [ ] 8 | #177 | 13, 23, 46: promotion cargo, tuning-code fixes, retunes on wet's discharge and link's full network (6 issues) | open: the owner's word for the next full retune came at the 2026-12-04 pass's gate; #349's run waits on link's re-model of its full build, and the promotion on the owner's word after the candidates | E | 12, 13, 19, 27, 32 | fable then opus |
+| - [ ] 8 | #177 | 13, 23, 46, 50: promotion cargo, tuning-code fixes, retunes on wet's discharge and link's full network, the comparison on current fresh (7 issues) | open: the owner's word for the next full retune came at the 2026-12-04 pass's gate; #349's run waits on link's re-model of its full build, and the promotion on the owner's word after the candidates | E | 12, 13, 19, 27, 32 | fable then opus |
@@ -132 +142 @@
-| - [ ] 32 | #345 | 45: the workbook second source, its effort read (2 issues) | open | I | 23, 29 | opus |
+| - [ ] 32 | #345 | 45, 51: the workbook second source, its effort read, `research/grayling_habitat.md` folded after it (3 issues) | open | I | 23, 29, 30 | opus |
@@ -138 +148 @@
-#101; its umbrella is in the skills repository), provenance (`track:provenance`: #162, then #246, the placement ties a rerun of `0230` meets on another database; #165 done in PR #206, #197 in PR #207; umbrella likewise) and
+#101, which when un-parked comes after move 8's batch 50, since both edit `R/compare_rules.R`; its umbrella is in the skills repository), provenance (`track:provenance`: #162, then #246, the placement ties a rerun of `0230` meets on another database; #165 done in PR #206, #197 in PR #207; umbrella likewise) and
@@ -140 +150,6 @@
-`track:habitat-map`, formerly `track:publish`, which folded in #220: #219's code merged in PR #319, `knowledge/thresholds/v1` uploaded 2026-12-04, and its `knowledge/fdis/v3` upload waits on Al's word, one of its two routes being move 8's evidence rebuild; #276
+`track:habitat-map`, formerly `track:publish`, which folded in #220: #219's code merged in PR #319, `knowledge/thresholds/v1` uploaded 2026-12-04, and its `knowledge/fdis/v3` upload waits on Al's word, one of its two routes being move 8's evidence rebuild; #365, in
+flight, makes `0299` publish v3 from the restored published build, the route batch 46's gate names as going up
+first, so it comes before that upload; #361, the terms of
+the sources `inst/NOTICE.md` lists as unsettled, in deleted #76's place, ordered against nothing but the moves that edit
+`inst/NOTICE.md` (moves 25 and 26), whichever merges second merging `main` in; a removal of any file it lists is a
+stored-data decision of its own, which becomes a batch at the next pass; #276
@@ -222,0 +238,2 @@
+| 50 | #177 | the comparison on current fresh: #355 | 1 | — | likely | the move's candidate comparison (`0330`) is the first run that needs it; a unit test checks the fix |
+| 51 | #345 | `research/grayling_habitat.md` folded: #359 | 1 | — | likely | batch 45's #346 rewrites the file's workbook-effort sentences first; one read of the file serves both |
@@ -896,0 +914,32 @@
+### 50. The comparison on current fresh
+
+- [ ] Carried by move 8, #177
+
+#355 (found by the Plan review of #323's plan, 2026-12-04): `knw_compare_rules()` builds each predicate through
+`fresh::frs_habitat_predicates(near_river_table = )` and passes no `near_river_lfid`, which fresh 0.54.0 and later
+require, so `0330` stops for chinook, and any species whose `default` resolves a near-river pair, before it compares
+anything. The fix passes `near_river_lfid` as `frs_habitat_classify()` does, raises `DESCRIPTION`'s `fresh` floor to
+match, and adds a test that compiles the predicates for a species with a near-river pair under the installed fresh:
+the compile is a closure inside `knw_compare_rules()`, so it moves into a helper in `R/compare_rules.R`, and the test
+builds its own near-river parameter list, so it runs without link's configs or the database. `R/known_spawning.R`
+(#323) already passes it. It joins this move because the move's candidate comparison is the first run that needs it;
+the unit test checks the fix. fresh's open work: a backlog move on its connectivity step and
+parameter reads edits `R/frs_habitat_predicates.R` and the connectivity step this function calls, so the fix is read
+against fresh as it stands when the move runs (0.57.1 installed here, 0.60.1 released).
+
+**Touches:** `R/compare_rules.R`, `tests/testthat/test-compare_rules.R`, `DESCRIPTION`
+
+### 51. `research/grayling_habitat.md` folded
+
+- [ ] Carried by move 32, #345
+
+#359 (filed by the 2026-12-04 second pass): `research/grayling_habitat.md` is 3,985 prose words against the
+research-file check's 3,000, since #280's baseline and retune (PR #341) and #281's workbook records (PR #347). The fold
+keeps the path and every heading another file cites (`research/README.md`, `research/baseline_anchoring.md`,
+`CLAUDE.md`, `data-raw/README.md`, `inst/NOTICE.md` and `NEWS.md` name it), leads with what is now known, and drops the
+sections stacked by the issue that added them; `research/README.md`'s row says what the file now covers. It comes after
+batch 45 in the same move, because #346 rewrites the file's workbook-effort sentences: one read of the file serves both. It
+brings `research/README.md` into the move, which move 30's folds also edit, so move 32 now waits on move 30 as well.
+
+**Touches:** `research/grayling_habitat.md`, `research/README.md`
+
```

## Frozen set

#1
#3
#4
#11
#15
#16
#33
#51
#63
#64
#70
#71
#72
#85
#90
#101
#131
#132
#139
#148
#162
#177
#180
#186
#199
#203
#209
#210
#211
#219
#227
#228
#232
#238
#239
#241
#242
#243
#246
#263
#264
#266
#267
#275
#277
#285
#287
#289
#291
#292
#295
#299
#301
#302
#303
#304
#307
#309
#310
#312
#313
#315
#318
#320
#322
#329
#331
#333
#334
#337
#338
#343
#344
#345
#346
#348
#349
#351
#352
#353
#355
#357
#358
#359
#361
#365
#368

## Errors Encountered

| Error | Resolution |
|-------|------------|
| The shell's `diff` is git's, coloured, so a diff of the draft carried escape codes | `/usr/bin/diff` |

## The build, 2026-12-06

- Re-list at the go: 80 open against 87 frozen; `GO-CLOSED` #263, #266, #267, #343 (PR #364), #304, #307 (PR #363),
  #331 (PR #367); no `GO-NEW`; no row waits on a PR. Coverage: all 87 placed once #275 became a single.
- Filed #369 (`research/parameter_sets.md` fold), for the next pass to place; labelled #361 `track:habitat-map`; edited
  #177 (batch 50) and #345 (batch 51, and its waits sentence: move 30, and moves 23 and 29 merged).
  `members_check.sh --list` reads #355 in batch 50 and #359 in batch 51.
- Public scan (`public_leak_scan`) of `planning/backlog.md`, both umbrella bodies and #369's body: clean.
- Tick check: every open move ticks cleanly on a copy. `lanes`: new pairs 30/32 (32 waits on 30), and 13, 25, 26
  against 32, each already ordered by `waits on`. Model read: every open move in the rubric.
- Code-check rounds 1 to 3 found one mechanism: facts drafted against the report's snapshot (2dfe4d75) applied at the
  go without re-measuring, while PRs #367, #363 and #364 merged between. Re-measured on the merged tree, 2026-12-06:
  `research/grayling_habitat.md` 3,985 words and cited by the same six files; `research/parameter_sets.md` 5,125 words,
  cited also by `research/habitat_literature.md` ("Spawning", added by PR #367), now in #369's body;
  `R/compare_rules.R:167` still passes no `near_river_lfid`, `R/known_spawning.R:112` does; `DESCRIPTION` has no
  `fresh` floor. Stale move-status prose fixed in the gradient track line, batch 49 and #358's body.
- Round 4: moves 30, 32, 33 and 34 were claimed during the go (in-flight labels 05:53 to 05:55 UTC, 2026-12-06). Move
  32's parked plan (`0e40df6f`, after #345's body gained batch 51 at 05:55:57) carries batch 51 and waits on move 30
  in its Phase 0, so the drafted order holds; the file's `**Verified:**` line now records the claims, and #345's body
  says its plan is parked and builds once move 30 has merged.
