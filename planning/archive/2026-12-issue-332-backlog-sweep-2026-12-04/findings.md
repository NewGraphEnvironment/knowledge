# Findings — Backlog sweep 2026-12-04 (#332)

## Issue context

**If we do it:** this repo's `planning/backlog.md` places every open issue in a move again, so the next move can be started. **If we never do:** the issues filed since the last sweep stay in no move, and nothing starts them.

A backlog sweep, run as planned work (`/backlog-sweep`, "At scale the sweep is planned work"). Its plan session runs the sweep's steps 0 to 4 and parks the report as its plan. The report goes to the owner, whose yes is the go. The build then writes `planning/backlog.md`, files the umbrella issues, comments each agreed closure's reason, and opens one pull request that closes this issue and the agreed closures when it merges. A no closes this issue, with the owner's words as its comment, and the next sweep reads them.

Start it with `/planning-init <this issue> park review`.

## What the read measured (2026-12-04, against `origin/main` 8bb4b42a)

- 84 open issues; 11 the file does not place outside provenance (`backlog_moves.sh unplaced`): #263, #264, #266, #267
  and #292 (named only in batch 29, ticked when move 20 merged PR #293, which closed the other four of its nine), and
  #326, #327, #328, #329, #331 and #333, filed since the 2026-12-03 pass. None of the eleven has a comment.
- In flight (an `in-flight` claim or a pushed branch): move 18 (#270, branch `270-backlog-move-18-…`, whose gate split
  #333 off), move 22 (#306), #280 (baselines track) and #219 (habitat-map track). No open pull request.
- The research-file check flags 13 files: for length `bayesian_alignment.md` (4,836 words, #263),
  `bull_trout_life_history.md` (8,745, #264), `fdis_export.md` (4,494, six sections, #266), `habitat_thresholds_tuned.md`
  (7,275, eight sections, #267), `grayling_life_history.md` (12,690, #292), `field_gradient.md` (4,903, #329), and
  `bull_trout_tuned.md`, `chinook_rearing_tuned.md` and `grayling_rearing_tuned.md` (carried by #211); for age
  `bt_spawning.md` (#326), `habitat_literature.md` (#311), `habitat_weights.md` (#327), `ip_models.md` (#328). Every
  flag has its issue, so no research issue is proposed.
- #331's register, `inst/method/baselines.csv`, does not exist on `main`: #280 starts it. `data/literature_evidence.csv`
  holds 296 chinook rows (the issue says 292, written before the latest additions). #139's members table already lists
  #331 after #323, and its Decisions (2026-12-03) settle that this tuning's pick sets link's flow numbers.
- #333's premises hold: `R/bcfishobs_match.R` exists and matches by the FDIS collection id; `R/fiss_visits.R` and
  `tests/testthat/test-fiss_visits.R` exist; `scripts/0310-evidence-build.R` writes `workbook_sites.csv`.
- Who cites each file a batch edits: first read with `git grep -l` including `scripts/logs/`, which the Plan review
  corrected (`review-plan.md`, section 1). The pins that matter: `research/fdis_export.md`'s "Placement" (`CLAUDE.md`,
  `scripts/0230-fdis-load.R`) and "The site span" (`research/discharge_resolution.md`);
  `research/habitat_thresholds_tuned.md`'s "Limits" (`research/bull_trout_tuned.md`, `research/chinook_rearing_tuned.md`),
  its first results section (`research/minimal_network_tuning.md`) and its 1.96-SE table (`tests/testthat/test-tune_repick.R`);
  `research/bayesian_alignment.md`'s three tables found by heading and its `n_quotes = 23` pin
  (`data-raw/bayesian_alignment_check.R:54`); `research/habitat_literature.md`'s heading "Bull trout: what the literature
  does and does not give" (`research/bull_trout_life_history.md:305`). `research/README.md`'s rows describe each file's
  sections (rows 9, 15, 28), and PR #293's folds edited it.
- Move 18's plan (`origin/270-…`, `planning/active/task_plan.md`) edits `0230`, `0240`, a new `R/fdis_age_catch.R` and
  its test, a new `data/fdis_age_codes.csv`, `data/fdis_README.md`, `inst/receipt/fdis.yaml`, `test-receipt.R`,
  `inst/NOTICE.md`, `_pkgdown.yml`, `scripts/README.md`, `CLAUDE.md` and `research/fdis_export.md`; not `0220` or `0250`,
  which batch 27's Touches named.
- #76 was deleted: `gh api repos/NewGraphEnvironment/knowledge/issues/76` answers 410.
- Peer repos: link's open work on a table of its own fish observations (records the provincial database lacks, its
  first row a snorkel sighting) bears on #333's class-3 records; link's open threshold-table work (MAD everywhere, the
  table link reads) is what #331's baselines feed. fresh's open bcfishobs items are about its local database load, not
  the observations table's content.
- Recent merges the 2026-12-03 pass predates: PR #325 (#276, the parameter sets), and #301 relabelled
  `track:habitat-map`.

## Frozen set

#1
#3
#4
#11
#14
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
#130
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
#245
#246
#263
#264
#266
#267
#270
#275
#277
#278
#280
#281
#285
#286
#287
#289
#290
#291
#292
#295
#299
#301
#302
#303
#304
#306
#307
#309
#310
#311
#312
#313
#315
#318
#320
#322
#323
#326
#327
#328
#329
#331
#332
#333

## Draft of the pass

The diff from `planning/backlog.md` at 8bb4b42a to the draft the lanes ran over (stand-in umbrellas #9001 to #9004
for moves 29 to 32). Step 5 writes the file from it, with the owner's answers.

```diff
@@ -51,6 +51,17 @@ check, which flagged thirteen files: four new issues (three for age, one for len
 three by #211 and the pages it files when it lands, one by #311 · the pass's own issue, #324 · batch 41 joins move 27;
 #311 and #318 are singles; #320 and #322 are named on the gradient track and #323 on the baselines track; no closures
 
+**Verified:** 2026-12-04 against 84 open issues · **Produced by:** a read of the 11 open issues the file did not name
+(#263, #264, #266, #267 and #292, left open in batch 29 when move 20 merged; #326 to #329, #331 and #333) and their
+comments; each premise checked against `origin/main` 8bb4b42a (the research-file check still flags the five folds'
+files for length, the three re-verifies' for age and `research/field_gradient.md` at 4,903 words; `inst/method/baselines.csv`,
+which #331 writes chinook's rows into, does not exist until #280 lands; `R/bcfishobs_match.R` matches by the FDIS
+collection id alone, which a workbook record lacks); link's open work on the threshold table chinook's baselines feed
+and on a table of its own fish observations, which workbook records the provincial database lacks could feed · the
+pass's own issue, #332 · moves 29 to 32; #311 leaves the singles for batch 44; #329 is a single; #331 is named on the
+baselines track; #276 done in PR #325; #301 now carries `track:habitat-map`; #76 deleted (GitHub answers 410); batch 27 gains the split note and the
+Touches move 18's plan edits; moves 13, 23, 25, 26, 27 and 28 gain waits on the moves this pass adds and on move 18; no closures
+
 How to use this file: `/backlog-sweep` writes it. Take the first move in **Moves** that is not
 ticked and not **waiting**; `/planning-init <umbrella>` plans it, one phase per batch, one PR.
 When the plan finds that a batch, or one of its members, is more than one PR's work, it carries the first piece and
@@ -80,7 +91,7 @@ split piece, or one filed since the last pass): run `/backlog-sweep` to place it
 | - [x] 10 | #179 | 16, 22: library, keys and our own prose; OCR of the scanned PDFs (2 issues; two of batch 16's members and the rest of #13 left unplaced at the gate, recorded in #179's body) | done: https://github.com/NewGraphEnvironment/knowledge/pull/252 | C | 9 | opus |
 | - [ ] 11 | #180 | 17: report-priority pipeline for any group (3 issues) | **waiting** on Al's word to resume the report-priority work, parked 2026-09-04 | C | 10 | opus |
 | - [x] 12 | #231 | 19: article wording and one method-bundle rebuild (3 issues) | done: https://github.com/NewGraphEnvironment/knowledge/pull/300 | E | — | opus |
-| - [ ] 13 | #232 | 20: one research page per key (3 issues) | open | E | 10, 12, 20, 22, 23 | fable then opus |
+| - [ ] 13 | #232 | 20: one research page per key (3 issues) | open | E | 10, 12, 18, 20, 22, 23, 29, 30, 31 | fable then opus |
 | - [x] 14 | #233 | 21: window flow follow-ups (2 issues) | done: https://github.com/NewGraphEnvironment/knowledge/pull/257 | G | — | fable then opus |
 | - [x] 15 | #236 | 24: PSCIS stream slope against link's gradient, the gradient track's first piece (1 issue) | done: https://github.com/NewGraphEnvironment/knowledge/pull/297 | F | — | opus |
 | - [x] 16 | #244 | 25, 26: NuSEDS windows for every group, the timing track's first piece; a publish that runs as documented (2 issues) | done: https://github.com/NewGraphEnvironment/knowledge/pull/250 | H | — | opus |
@@ -90,23 +101,28 @@ split piece, or one filed since the last pass): run `/backlog-sweep` to place it
 | - [x] 20 | #272 | 29: research files folded into topic statements (9 issues; PR #293 closed four) | done: https://github.com/NewGraphEnvironment/knowledge/pull/293 | K | — | sonnet |
 | - [x] 21 | #273 | 30: dormant Zotero libraries merged, personal library triaged (1 issue) | done: https://github.com/NewGraphEnvironment/knowledge/pull/298 | L | — | opus |
 | - [ ] 22 | #306 | 31, 32: `0270`'s uploads and entities, `0150` on cred's item record and WAL read (5 issues) | open | M | 20, 24 | opus |
-| - [ ] 23 | #307 | 33: two new literature stores, kokanee and sockeye, beaver and floodplain (2 issues) | open | N | 20, 22 | fable then opus |
+| - [ ] 23 | #307 | 33: two new literature stores, kokanee and sockeye, beaver and floodplain (2 issues) | open | N | 18, 20, 22, 29, 30, 31 | fable then opus |
 | - [x] 24 | #308 | 34: the evidence gate passes again (1 issue) | done: https://github.com/NewGraphEnvironment/knowledge/pull/316 | O | — | sonnet |
-| - [ ] 25 | #309 | 35, 36: coho life history, upper Fraser coho records (3 issues) | open | P | 13, 20, 22, 23, 24 | opus |
-| - [ ] 26 | #310 | 37: low flow in life-stage windows (1 issue) | open | Q | 13, 20, 22, 23, 25 | opus |
-| - [ ] 27 | #312 | 38, 39, 41: articles as hubs and spokes, the planning-method article, the terms a readability pass finds, where each network cuts (4 issues) | open | R | 13, 20, 22, 23, 25, 26 | fable then opus |
-| - [ ] 28 | #313 | 40: personal Zotero library triaged (1 issue) | open | S | 13, 20, 22, 23, 25, 26, 27 | opus |
+| - [ ] 25 | #309 | 35, 36: coho life history, upper Fraser coho records (3 issues) | open | P | 13, 18, 20, 22, 23, 24, 29, 30, 31 | opus |
+| - [ ] 26 | #310 | 37: low flow in life-stage windows (1 issue) | open | Q | 13, 18, 20, 22, 23, 25, 29, 30, 31 | opus |
+| - [ ] 27 | #312 | 38, 39, 41: articles as hubs and spokes, the planning-method article, the terms a readability pass finds, where each network cuts (4 issues) | open | R | 13, 18, 20, 22, 23, 25, 26, 29, 32 | fable then opus |
+| - [ ] 28 | #313 | 40: personal Zotero library triaged (1 issue) | open | S | 13, 18, 20, 22, 23, 25, 26, 27 | opus |
+| - [ ] 29 | #9001 | 42: research files folded, the second PR (3 issues) | open | I | 18, 31 | sonnet |
+| - [ ] 30 | #9002 | 43: research files folded, the last PR (2 issues) | open | T | 29, 31 | sonnet |
+| - [ ] 31 | #9003 | 44: research files re-verified (4 issues) | open | U | — | sonnet |
+| - [ ] 32 | #9004 | 45: the workbook second source (1 issue) | open | I | 18, 29 | opus |
 Tracks are separate efforts, not moves: baselines (#139, `track:baselines`: #280 next, then #281, then #323, chinook spawning scored against bcfishpass's known
-spawning reaches, once the publish track's #276 lands the parameter-set tables it extends (bcfishpass-derived, so under
-#76's open terms); #140 done in PR #283), speed (`track:speed`: #85,
+spawning reaches, extending the parameter-set tables the habitat-map track's #276 landed in PR #325 (bcfishpass-derived, and
+so under terms not yet settled), then #331, chinook's baselines, written into the register #280 starts; #140 done in PR #283), speed (`track:speed`: #85,
 #101; its umbrella is in the skills repository), provenance (`track:provenance`: #162, then #246, the placement ties a rerun of `0230` meets on another database; #165 done in PR #206, #197 in PR #207; umbrella likewise) and
-minimal-run (#120, `track:minimal-run`: closed 2026-11-18, its waiting setups owed in #132 and #70) and publish (#301,
-`track:publish`, which folded in #220: #219's code merged in PR #319 and its two uploads wait on Al's word; then #276
-(in flight), #302, #303 and #76, in #301's order), access (#132, `track:access`: #234 first, in move 9, then #238, the records above modelled gradient barriers; #131 a member) and gradient (#70,
+minimal-run (#120, `track:minimal-run`: closed 2026-11-18, its waiting setups owed in #132 and #70) and habitat-map (#301,
+`track:habitat-map`, formerly `track:publish`, which folded in #220: #219's code merged in PR #319 and its two uploads wait on Al's word; #276
+done in PR #325; then #302 and #303, in #301's order), access (#132, `track:access`: #234 first, in move 9, then #238, the records above modelled gradient barriers; #131 a member) and gradient (#70,
 `track:gradient`: #235 done in move 15 and #317 in PR #321; #320 next, on
 `data-raw/sample_site_gradient_check.R` and `research/field_gradient.md`, which no open move holds; then #322, which
 also edits `data-raw/site_gradient_check.R`, `CLAUDE.md` and `research/fdis_export.md` (`research/fdis_export.md` is in
-moves 18 and 20, `CLAUDE.md` in every open move but 18), so it follows move 20 and runs beside no open move; #71 a member; its windows and lidar wait on fresh#257). Move 9 split into the
+moves 18, 29 and 32, `CLAUDE.md` in every open move but 29 to 32), so it follows move 18, and move 29's gate settles whether
+#322 or #266's fold of `research/fdis_export.md` goes first; #71 a member; its windows and lidar wait on fresh#257). Move 9 split into the
 two on 2026-11-18, at its gate. Timing (#243, `track:timing`, 2026-11-19): #240 first, in move 16; then #241 (Skeena
 groups, the BULK and MORR chinook rows among them) and #242 (Fraser and Thompson groups), each after #240.
 
@@ -165,6 +181,10 @@ link's own pass: link#468, a backlog pass for link that carries the link issues
 | 39 | #312 | terms the second readability pass finds: #299 | 1 | rebuild the method bundle with this move or with move 8's promotion | — | after the hubs settle where each term is first used; one bundle rebuild, one blind readability pass |
 | 40 | #313 | personal Zotero library triaged: #295 | 1 | whether a personal item that is only reading is discarded or kept where it is | — | one sitting with Zotero and the Web API key, Al present |
 | 41 | #312 | where each network cuts, in the stream-splits article: #315 | 1 | which `link` release the token links point at; how the parent-gradient sentence reads while `link`'s province-wide parent-gradient build is open | — | the same article and site build as batch 38, after it settles the article's sections |
+| 42 | #9001 | research files folded, the second PR: #263, #266, #267 | 3 | whether `research/habitat_thresholds_tuned.md` keeps each key's numbers until #211's pages carry them; whether #266's fold of `research/fdis_export.md` goes before or after the gradient track's #322, which adds to it | — | the second of the three PRs #272's plan decided (2026-11-28); one research-file check, one quote check and one citation sweep over three files |
+| 43 | #9002 | research files folded, the last PR: #264, #292 | 2 | — | likely | the last of #272's three PRs; both are quoted literature reviews, so one `0280` quote check covers both |
+| 44 | #9003 | research files re-verified: #311, #326, #327, #328 | 4 | — | likely | four files past the research-file check's age limit, each re-read against the rows, tables and `0280` logs it cites; one `0280` run, now that the gate passes (PR #316) |
+| 45 | #9004 | the workbook second source: #333 | 1 | the date and distance tolerances of the match; whether the classes are a tracked table or a research file only; which new bcfishobs load the class-3 rate is read against | — | split from #245 at move 18's gate; reads the workbooks and the database's bcfishobs snapshot in one sitting on the database's host |
 
 ### 1. Evidence-build and test fixes
 
@@ -456,10 +476,14 @@ goes outside the repo and is copied in after the run (keeps the check whole), or
 #245 (split from #23 at move 6's gate, and from move 7 at its gate): keep the export's age split in the visit and pass
 counts, and class each Fish Data Submission workbook site against bcfishobs (in the export, in bcfishobs only, or
 new). Gate: one PR or two; the age tables are rebuilt through `PLACE=FALSE 0230`, never a full rerun, whose placement
-does not reproduce (#246); whether they join `knowledge/fdis/v3` before its first upload (#219).
+does not reproduce (#246); whether they join `knowledge/fdis/v3` before its first upload (#219). Move 18's gate
+(2026-12-03) chose two PRs: this batch carries the age split, and the workbook second source was split off for the next
+pass to place.
 
-**Touches:** `scripts/0230-fdis-load.R`, `R/fdis_passes.R`, `scripts/0220-fiss-xls-parse-nfc.R`,
-`scripts/0250-fiss-evidence.R`, `research/fdis_export.md`
+**Touches:** `scripts/0230-fdis-load.R`, `scripts/0240-fdis-evidence.R`, a new `R/fdis_age_catch.R`, a new
+`tests/testthat/test-fdis_age_catch.R`, a new `data/fdis_age_codes.csv`, a new `data-raw/fdis_age_codes.R`,
+`data/fdis_README.md`, `inst/receipt/fdis.yaml`, `tests/testthat/test-receipt.R`, `inst/NOTICE.md`, `_pkgdown.yml`,
+`NAMESPACE`, `NEWS.md`, `scripts/README.md`, `CLAUDE.md`, `research/fdis_export.md` (from move 18's plan)
 
 ### 28. Link-helper temp tables, the score cache's reading
 
@@ -656,6 +680,80 @@ token links point at; how the parent-gradient sentence reads while `link`'s prov
 
 **Touches:** `vignettes/tuning-stream-splits.Rmd`
 
+### 42. Research files folded, the second PR
+
+- [ ] Carried by move 29, #9001
+
+#263 (`research/bayesian_alignment.md`), #266 (`research/fdis_export.md`) and #267
+(`research/habitat_thresholds_tuned.md`), left open in batch 29 when move 20 merged its first PR: the second of the three
+PRs #272's plan decided on 2026-11-28. Each fold keeps every path and heading another file cites, so the citing files
+(`CLAUDE.md` among them) do not change; a heading that must change is updated in its citers in the same PR. The headings
+citers pin: in `research/fdis_export.md` "Placement" (`CLAUDE.md`, `scripts/0230-fdis-load.R`) and "The site span"
+(`research/discharge_resolution.md`); in `research/habitat_thresholds_tuned.md` "Limits" (`research/bull_trout_tuned.md`,
+`research/chinook_rearing_tuned.md`) and the 1.96-SE table `tests/testthat/test-tune_repick.R` names; in
+`research/bayesian_alignment.md` "The steps", "The settings" and "Choices with no settings key", which
+`data-raw/bayesian_alignment_check.R` finds by heading. `research/minimal_network_tuning.md` cites the thresholds file's
+first results section, which moves once the answer comes first. #263's quotes are rechecked with that script, whose
+`n_quotes` pin changes with any quote the fold removes. Each `research/README.md` row says what its folded file now covers. Waits on move 18, which edits `research/fdis_export.md`, and on move 31 (`research/README.md`). Move 27, whose batch 39
+edits `research/bayesian_alignment.md`, waits on this move; so does move 13, whose batch 20 moves
+`research/chinook_rearing_tuned.md` (described in the thresholds file) and adds settings keys the alignment file's
+settings table must carry.
+Gate: whether `research/habitat_thresholds_tuned.md` keeps each key's numbers until #211's generated pages (move 13)
+carry them; whether #266's fold goes before or after the gradient track's #322, which also adds to `research/fdis_export.md`.
+
+**Touches:** `research/bayesian_alignment.md`, `research/fdis_export.md`, `research/habitat_thresholds_tuned.md`,
+`data-raw/bayesian_alignment_check.R`, `research/minimal_network_tuning.md`, `research/README.md`
+
+### 43. Research files folded, the last PR
+
+- [ ] Carried by move 30, #9002
+
+#264 (`research/bull_trout_life_history.md`) and #292 (`research/grayling_life_history.md`): the last of #272's three PRs.
+Both are literature reviews whose quotes `0280` checks through `QUOTED`, so every quote that stays stays verbatim, the
+prose around them shortens, and the quote check is rerun. `research/bull_trout_life_history.md` cites
+`research/habitat_literature.md` by its heading "Bull trout: what the literature does and does not give", which move 31
+keeps. Each `research/README.md` row says what its folded file now covers. After move 29, as #272's plan ordered, and
+move 31 (`research/README.md`).
+
+**Touches:** `research/bull_trout_life_history.md`, `research/grayling_life_history.md`, `research/README.md`
+
+### 44. Research files re-verified
+
+- [ ] Carried by move 31, #9003
+
+#311 (`research/habitat_literature.md`, a single since the 2026-12-03 pass, which said the re-verifies it filed would
+join it) and #326 (`research/bt_spawning.md`), #327 (`research/habitat_weights.md`) and #328 (`research/ip_models.md`):
+each re-read against what it cites (`data/literature_evidence.csv` rows by data row, `data/ip_model_registry.csv`, the
+`0290` BT visit table, written from the current evidence build, the `0291` to `0293` tables frozen on the published v2
+visit tables, and the latest `0280` log), revised where it has moved,
+saying which build its figures are on, and given a current `**Verified:**` date. `access_bt = 2` stays out of any
+evidence claim. `research/habitat_literature.md` keeps its heading "Bull trout: what the literature does and does not
+give", which `research/bull_trout_life_history.md` cites. Each `research/README.md` row says what its file covers today
+(the habitat literature row still says CH and BT). Waits on nothing; moves 13, 23, 25, 26, 29 and 30, which also edit
+`research/README.md`, wait on it.
+
+**Touches:** `research/habitat_literature.md`, `research/bt_spawning.md`, `research/habitat_weights.md`, `research/ip_models.md`,
+`research/README.md`
+
+### 45. The workbook second source
+
+- [ ] Carried by move 32, #9004
+
+#333 (split from #245 at move 18's gate, 2026-12-03): class each Fish Data Submission workbook site × species × date
+against bcfishobs (in bcfishobs and the FDIS export, in bcfishobs only, or new), with a new match by species, date and
+distance on `bcfishobs.observations`, since `knw_bcfishobs_match()` matches by the FDIS collection id a workbook record
+lacks. Counts per class by year and species, deduped against FDIS as `0250` does, and the class-3 rate checked against a
+new bcfishobs load. Needs the database's host and the workbooks, which are ignored and held on one machine. The
+baselines track's #281 also edits `0250` (grayling records); link's open work on a table of its own fish observations
+could take class-3 records, so the class table names each record's source. `scripts/0310-evidence-build.R` calls
+`knw_bcfishobs_match()`, so a change to its signature reaches it; a new exported matcher goes into `_pkgdown.yml`'s
+reference index. Waits on move 18 (`research/fdis_export.md`, `_pkgdown.yml`, `NAMESPACE`) and move 29
+(`research/fdis_export.md`); move 27, whose batch 38 edits `_pkgdown.yml`, waits on this move. Gate: the match
+tolerances; a tracked table or a research file only; which new bcfishobs load.
+
+**Touches:** `R/bcfishobs_match.R`, a new `tests/testthat/test-bcfishobs_match.R`, `scripts/0250-fiss-evidence.R`,
+`scripts/0310-evidence-build.R`, `research/fdis_export.md`, a new `data-raw/workbook_bcfishobs_class.R`,
+`data-raw/README.md`, `NAMESPACE`, `_pkgdown.yml`
+
 ## Singles
 
 - #51: age-0 length against degree-days, its own analysis of FDIS lengths and station temperatures
@@ -676,8 +774,8 @@ token links point at; how the parent-gradient sentence reads while `link`'s prov
   questions are the owner's (whether EB joins group `char`, which would hide BT absences). After #281 on the baselines
   track, which edits the same table; any edit is a new evidence recipe, so before or after #219's `fdis/v3` upload is
   part of its gate (model: opus)
-- #311: re-verify `research/habitat_literature.md` against `data/literature_evidence.csv`, now that the evidence gate
-  passes again (move 24); the three re-verify issues this pass files join it at the next pass (model: sonnet)
+- #329: fold `research/field_gradient.md` into one topic statement once the gradient track's #320 and #322, which
+  both add to it, have landed, so the fold is done once (model: sonnet)
 - #318: merge the duplicate Site Card Field Guide item through the Web API, a person present, and read the six repeated
   catalogue captures before merging any; no tracked file changes, so it rides any Zotero sitting, move 22's or move 28's
   (model: sonnet)
@@ -693,3 +791,4 @@ token links point at; how the parent-gradient sentence reads while `link`'s prov
 - #81: closed: done in PR #212 (move 4): `0330` draws no maps, writes GeoPackages only when asked and the floodplain
   table as its own step; `data-raw/readme_figure.R` draws the example map; every PNG left in `research/fig/` is shown
   in a research file or an article
+- #76: deleted (GitHub answers 410); the sources `inst/NOTICE.md` lists under "Terms not yet settled" stay unsettled
```

## Code-check: items `lanes` cannot see, enumerated (round 2, 2026-12-04)

Round 1 found #322 and round 2 #281 unordered against move 32: a track item or a single is no move, so `lanes` never
pairs it with one, and an edge to it is prose only. The set the mechanism reaches, by construction: every open issue
the Tracks paragraph or `## Singles` names (36, read 2026-12-04), each body and comments (and an in-flight branch's
plan, #11 and #281) searched for the files moves 29 to 32 edit, then each hit read for whether it edits the file.

| issue | names | edits a file of moves 29 to 32? | written |
|---|---|---|---|
| #281 (in flight) | `0250`, `0310` | yes, `0250` (move 32) | goes first (round 2) |
| #322 | `research/fdis_export.md` | yes (moves 29, 32) | after or before 29 by its gate; one after the other with 32 (round 1) |
| #329 | `research/README.md`, `research/fdis_export.md` | yes, its README row and kept citations | after moves 29 to 31 |
| #33 | `research/bt_spawning.md` | yes, its write-up (Track 3, blocked on a layer) | after move 31 |
| #228 | `knw_bcfishobs_match()` | reads the matcher move 32 changes | after move 32 |
| #131 | `0310` (existing behaviour); a new settings key | yes: a key is a row of `research/bayesian_alignment.md`'s settings table | after move 29 |
| #85 | `inst/method/settings.csv` walk rows | moves rows' code, keys stay | no edge |
| #51, #186 | read `research/fdis_export.md`, `research/bayesian_alignment.md` | no (cited as sources) | no edge |
| #162, #301, #303 | `0310` | run it, or a stage that runs it | no edge |
| #70, #132, #139 | umbrellas citing member work | no | no edge |
| #266 | `research/fdis_export.md`, `data-raw/README.md` | it is batch 42's own member, named in the Tracks paragraph | — |
| the other 19 | none | no | no edge |

Round 3 found that table's population chosen by a word filter; round 4 (`review-round4.md`) rebuilt it by
construction: per substantive file of moves 29 to 32, every open issue and in-flight plan whose work changes what the
file states. Its additions, each written into the backlog and the target issue's body: #346 (filed after the go;
#333's first task, so move 32 is **waiting** on it), #131 and #238 after move 32 (both match records to surveys),
#186 after move 29 (its result revises the alignment file), #277 one after the other with move 32 and #322, the
second matcher caller `data-raw/fdis_downstream_end_check.R` in batch 45, and in batch 42 the alignment check's
15 drifted anchors and the seven `*_tuned.md` files citing the thresholds file's method section.

## Errors Encountered

| Error | Resolution |
|-------|------------|
