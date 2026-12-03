# Code-check round 3: backlog pass #324 (branch diff 490c089a...db2c2ba8)

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all fourteen H3s under `## Mechanisms` (tables and evidence blocks skipped). No
  `## Rules that stand alone` heading names a tool or shape this diff uses; 0 of them read.
- `code-check-shell.md`: `` `gh` CLI `` (the diff's claims rest on `gh api` reads); 76 headings not read (no shell code
  in the diff).
- `code-check-r.md`: 0 headings read, 136 not (no R in the diff).
- `code-check-spatial.md`: 0 headings read, 101 not (no spatial code in the diff).

index, diff and changed files read from file.

## Mechanism

The same one as rounds 1 and 2. A sentence about live state, or about a tool's output, was written from what the
writer meant to do or from an earlier read, not from the artifact as it stood. It was then copied into two or three
planning files, so fixing one copy left the others wrong. This round's four FALSE rows each show one way that
happens:

- **Intent stated as a result.** "every piece stays word for word" describes the rewrite as planned. The shape drafted
  in `findings.md` right below it changes three pieces, and the live #70 body has those changes.
- **A reading that predates a body edit.** "reads every row of #70 as `?`" was written when #70 already had a row whose
  first cell is `#322`. That row was added by hand at 2026-12-02 17:25 UTC, before the plan.
- **A narrow probe reported with a wide quantifier.** "no issue, open or closed, names any of the four files" reports
  what looks like a title search. Five other issues name the files in their bodies.
- **A keyword search reported as an absence.** "No open `link` issue or PR on known spawning habitat" came from a
  search on the phrase. link#132 is about the same bcfishpass file, `user_habitat_classification.csv`, under the word
  `known_habitat`.

Every claim in `planning/backlog.md`'s added lines measured TRUE. All four FALSE rows are in the planning records, and
each is written in two or three of them.

## Findings (FALSE rows only)

- **[severity: fragile]** `planning/active/task_plan.md:33-35`, with copies at `findings.md:147-148` and
  `review-plan.md:20`: "Only the column order and the `waits on` cells change …; every piece stays word for word".
  The live #70 body contradicts it. Measured against the revision before the build edit (GraphQL `userContentEdits`,
  edit of 2026-12-02T17:25:31Z):
  - row 4's piece gained "; waits on NewGraphEnvironment/fresh#257's lidar sampling and coverage flag";
  - row 5's piece gained ", after 1 to 4";
  - the `#322` piece gained "; its FDIS block edits `research/fdis_export.md`, which move 20 folds";
  - the FISS-harvest row's order changed from `2b` to `2c`.

  The shape drafted at `findings.md:150-162` makes these same changes, so the sentence also contradicts the file it
  sits beside. A reader auditing #70 against the plan would take these edits for unplanned ones.
  - **Rule:** `code-check.md`, "A guard's scope, escape hatches, and remedies" (compression runs both ways: a sentence
    that gained a quantifier is unsupported until checked against its source).
- **[severity: fragile]** `planning/active/task_plan.md:32-33`, with a copy at `findings.md:147`: "today it reads every
  row of #70 as `?`" and "today `members` prints every row as `?`". This was false when written. The 17:25 UTC revision,
  live at the plan (~00:53 UTC), ended with the hand-added row `| #322 | Sample-site gradient follow-ups… | | - |`.
  `umbrella.sh`'s `data_cells` takes each row's first cell, so `members` printed `?` for 8 rows and
  `NewGraphEnvironment/knowledge#322` for the ninth. The build later recorded that row (`findings.md:237-238`), but the
  plan's sentence was not revised. The conclusion beside it, that `next` would never offer #320 or #322, still holds,
  because the first row `? 1` stops `next` at `TOFILE 1`.
  - **Rule:** `code-check.md`, "The probe is broken before the world is" ("Fetch the authoritative copy of anything a
    claim rests on"; a reading made before the body changed is a replica).
- **[severity: fragile]** `planning/active/task_plan.md:104`, with a copy at `findings.md:19`: "Duplicate search: no
  issue, open or closed, names any of the four files" and "Duplicate search over all states for each new file's name:
  no hit". A scan of all 225 issue titles and bodies, excluding #326-#329, finds:
  - `bt_spawning`: #33 (open), #194 and #198;
  - `habitat_weights`: #28 and #52;
  - `ip_models`: #64 (open) and #29;
  - `field_gradient`: #70, #320 and #322 (open), #235 and #317.

  None of them asks for the re-verify or the fold, so there is still no duplicate. The claim as written, though, is
  false, and #33 is the open issue whose answer is `research/bt_spawning.md`. The research body for #326 does name it
  ("The rest of #33 … is not this issue's").
  - **Rule:** `code-check.md`, "A proxy is not the property" (a title search stands in for "names").
- **[severity: fragile]** `planning/active/findings.md:46`: "No open `link` issue or PR on known spawning habitat
  (#323)". NewGraphEnvironment/link#132, "Thread known_habitat through lnk_pipeline_classify once fresh#189 ships", is
  open. It threads bcfishpass's `user_habitat_classification.csv` into link's classification, including the known
  spawning trigger `spawning_st`. #323 scores rules against that same file ("bcfishpass keeps a known-habitat file,
  `data/user_habitat_classification.csv`"). Whether #323's scoring should wait on it, or name it, is a question the
  record now hides.
  - **Rule:** `code-check.md`, "A guard that fails toward pass" ("Before you believe a result": a search that has never
    returned a hit has proven nothing until it is run against a known positive).

## Enumeration

Measurements were taken 2026-12-03 02:18-02:40 UTC. "Main" means `origin/main` 490c089a. `bm` is
`backlog_moves.sh`; `um` is `umbrella.sh`.

| file:line | claim | verdict | measurement |
|---|---|---|---|
| backlog.md:44 | against 81 open issues | TRUE (as of plan) | live open 85 = frozen 81 + #326-#329 filed by this pass |
| backlog.md:44-45 | the 6 open issues the file did not name: #311 #315 #318 #320 #322 #323 | TRUE | `bm unplaced` on main's file over the frozen set: those 6 + #324 |
| backlog.md:45 | and their comments | TRUE | `comments` = 0 on all six |
| backlog.md:45-46 | `CH_spawn` is `no_response` in `CH_spawn_summary.csv` | TRUE | main: `CH,spawn,S,no_response` |
| backlog.md:46 | #276's parameter-set tables not yet on `main` | TRUE | `git ls-tree -r 490c089a`: no `parameter_sets` path |
| backlog.md:47 | sample_site check classes 0 m under 50 m | TRUE | main line 465 `cut(surveyed_length_m, c(0,50,…), right = FALSE)` |
| backlog.md:47-48 | no tracked file cites the duplicate Site Card key | TRUE | `git grep Reconnaissance1a 490c089a`: empty |
| backlog.md:48 | the article's prose names neither network's cut tokens | TRUE | only `token_cut == "cut-full-top"` at line 99, a code chunk; no `cut-min` |
| backlog.md:48-49 | link's open work on its minimal network and province-wide parent-gradient build | TRUE | link search: #377, #490, #540 open |
| backlog.md:49-51 | research check flagged thirteen: four new (3 age, 1 length), five by batch 29, three by #211, one by #311 | TRUE | `research_check.sh` on main: 13 FLAG; 5+3+1+4 |
| backlog.md:51-52 | batch 41 joins move 27; #311, #318 singles; #320, #322 gradient; #323 baselines; no closures | TRUE | the diff; `bm list` row 27; #70 and #139 live tables |
| backlog.md:97 | move 27 is 38, 39, 41 … (4 issues) | TRUE | Order rows 38 (2), 39 (1), 41 (1) = 4 |
| backlog.md:99 | baselines #280 next, then #281, then #323 | TRUE | `um next` #139: `NEXT #280`; members 141, 140, 280, 281, 323 |
| backlog.md:99-101 | #323 extends #276's parameter-set tables (bcfishpass-derived, under #76) | TRUE | #323 body: report beside #276 in `research/parameter_sets.md`; CLAUDE.md lists bcfishpass-derived files under #76 |
| backlog.md:104 | #219's code merged in PR #319 | TRUE | PR 319 merged 2026-12-02T15:48:51Z |
| backlog.md:104 | its two uploads wait on Al's word | TRUE | #219 body "Owed after the merge (each upload on Al's word…)", two boxes |
| backlog.md:105 | #276 (in flight) | TRUE | label `in-flight`; PR #325 open |
| backlog.md:105 | #302, #303, #76 in #301's order | TRUE | `um members` #301: 219, 276, …, 302, …, 303, 76 |
| backlog.md:106 | #235 done in move 15 and #317 in PR #321 | TRUE | #235 closed 2026-11-29; PR 321 merged, #317 closed |
| backlog.md:106-107 | #320 next | TRUE | `um next` #70: `NEXT #320` |
| backlog.md:107 | #320's two files, which no open move holds | TRUE | #320 Plan names both; no Touches line holds them (awk over Touches) |
| backlog.md:107-108 | #322 also edits `site_gradient_check.R`, `CLAUDE.md`, `fdis_export.md` | TRUE | #322 body names all three |
| backlog.md:108-109 | `fdis_export.md` is in moves 18 and 20 | TRUE | Touches: batches 10 (move 6, done), 27 (move 18), 29 (move 20) |
| backlog.md:109 | `CLAUDE.md` in every open move but 18 | TRUE | `bm list` open: 13 18 20 22 23 25 26 27 28; `lanes` CLASH on CLAUDE.md among all but 18 (8 and 11 are `waiting`) |
| backlog.md:109 | follows move 20 and runs beside no open move | TRUE | the two lines above |
| backlog.md:167 | row 41: one issue, headless `—` | TRUE | 9 fields like every row; header `headless` is cell 6 |
| backlog.md:647-653 | the cut kinds, the build sentence, the parent-gradient link | TRUE | matches #315's Proposed; heading "Why does a cut at a catch matter?" at Rmd line 340 |
| backlog.md:652 | `cut_points.rds` is not rebuilt | TRUE | #315: "The bundle (`cut_points.rds`) is not rebuilt" |
| backlog.md:679-680 | #311 now that the gate passes again (move 24) | TRUE | #282 closed by PR 316; #308 closed |
| backlog.md:681-682 | #318: six repeated catalogue captures | TRUE | #318 body: 4 + 2 item keys |
| backlog.md:682 | #318: no tracked file changes | TRUE | #318 body: Web API merge only |
| task_plan.md:6 | 0 moves, 1 batches, 0 closures, 81/81 placed | TRUE | the diff; `bm unplaced` on HEAD over the frozen set: #324 only |
| task_plan.md:15-16 | the article is edited by batches 38 and 39 | TRUE | both Touches lines hold `vignettes/tuning-stream-splits.Rmd` |
| task_plan.md:17-18 | a chain every open move already waits in | TRUE | `bm list`: every open move but 20 names 20; 20 heads the chain |
| task_plan.md:19-20 | no Touches path, so `lanes` reads the move UNKNOWN | TRUE | `backlog_moves.sh` header: "a move with a batch that has no Touches line is UNKNOWN" |
| task_plan.md:20 | needs Zotero and the key with a person present, as moves 22 and 28 do | TRUE (weak) | batch 40: "Al present"; move 22's batch 31 makes a live `0270` Web API run, but neither batch 31/32 nor #306 says a person must be present |
| task_plan.md:21 | move 20 in flight with its three PRs decided | TRUE | #272 label `in-flight`; body "are three PRs" (2026-11-28) |
| task_plan.md:22-23 | the pass does not place what it files (step 7) | TRUE | soul `backlog-sweep/SKILL.md:598`, in step 7 |
| task_plan.md:24 | #70's table lists #320 and #322 | TRUE | 17:25 revision: row 2a #320, foot row #322 |
| task_plan.md:25 | #139's table does not list #323 (pre-edit) | TRUE | pre-build `um members`: 141, 140, 280, 281 (findings:22) |
| task_plan.md:27-30 | three for #211, five for batch 29, one for #311 | TRUE | `research_check.sh`; #263/#264/#266/#267/#292 titles name those files |
| task_plan.md:31 | PR #319 left #219 open; two uploads owed | TRUE | PR body "Relates to #219 (left open…)"; #219 body two boxes |
| task_plan.md:32-33 | `um` reads the member from the first cell | TRUE | `data_cells()` in `umbrella.sh` |
| task_plan.md:33 | today it reads every row of #70 as `?` | **FALSE** | the foot row's first cell was `#322`; 8 of 9 rows read as `?` |
| task_plan.md:33 | would never offer #320 or #322 | TRUE | first row `? 1` stops `next` at TOFILE 1 |
| task_plan.md:33-35 | only order and waits change; every piece word for word | **FALSE** | live #70: rows 4, 5 and #322 pieces gained text; 2b became 2c |
| task_plan.md:35 | #132 has the same shape | TRUE | `um members` #132: six `?` rows; header `order | issue` |
| task_plan.md:36 | #139's table has no `waits on` column | TRUE | header `| issue | piece |` |
| task_plan.md:44 | each premise holds on main | TRUE | premise rows below |
| task_plan.md:53-54 | link has open issues on that build and on the review map | TRUE | link #490, #540 open |
| task_plan.md:56-57 | the bundle carries each setup's `link_run` and `token_cut` | TRUE | `vignette_cut_points.R:118`; bundle `$setups` columns |
| task_plan.md:59 | move 27 keeps `fable then opus` | TRUE | `bm list` row 27 model |
| task_plan.md:65 | move 24, PR #316 | TRUE | PR 316 merged |
| task_plan.md:66-67 | six captures; no tracked file | TRUE | #318 body |
| task_plan.md:71-74 | gradient track sentence | TRUE | as backlog.md:106-109 |
| task_plan.md:75-77 | #280, #281, #323 after #276 lands tables and `parameter_sets.md` | TRUE | #139 live table; tree 0ddd7fb6 holds `research/parameter_sets.md` |
| task_plan.md:78-80 | #219's uploads v3 and thresholds/v1 on Al's word; batch 18 done; #219 counts pass tables | TRUE | #219 body lines 20-21; batch 18 in move 6 (done, PR 247) |
| task_plan.md:84-85 | every other open move names move 20; #322 waits on it | TRUE | `bm list`; #70 row `#272 merged` |
| task_plan.md:86 | moves 23 and 25 build their stores on move 22's fixes | TRUE | batch 33 runs `0270`/`0150` "after move 22 fixes…"; batch 35 touches `data/coho_additions.csv`; both wait on 22 |
| task_plan.md:87 | move 18 frees too and `next` names it first | TRUE | copy with 20 ticked: `next` → `#270`; `free` → #270, #306 |
| task_plan.md:88-89 | move 18's gate turns on v3 before #219's upload | TRUE | batch 27 gate: "whether they join `knowledge/fdis/v3` before its first upload (#219)" |
| task_plan.md:90-91 | #320 edits only the two files #317 just wrote; no open move holds them | TRUE | PR 321 files: script added, `field_gradient.md` modified; no Touches holds them |
| task_plan.md:97-98 | lanes identical; batch 41's path already in move 27; no waits change | TRUE | `lanes` HEAD vs main: `cmp` same; batches 38/39 hold the article |
| task_plan.md:98 | moves 8 and 11 wait on Al's word | TRUE | `bm list` states |
| task_plan.md:99-100 | 18 and 22 clash on nothing; `free` names both | TRUE | `lanes`: `FREE 18 22`; `free` on the ticked copy |
| task_plan.md:104 | no issue, open or closed, names any of the four files | **FALSE** | body scan: #33, #64, #70, #320, #322 (open) and #28, #29, #52, #194, #198, #235, #317 (closed) |
| task_plan.md:107-111 | ages and word counts | TRUE | `research_check.sh`: 1145/10-02, 1674/10-02, 1025/10-01, 4903/12-02 |
| task_plan.md:111 | #320 and #322 add to `field_gradient.md` | TRUE | both bodies name edits to it |
| task_plan.md:115-116 | #312: "(batches 38, 39 and 41)" and a `## 41.` section | TRUE | live #312 line 3 and line 32 |
| task_plan.md:117 | #139 gains #323 after #281 | TRUE | live table |
| task_plan.md:123-126 | 32 + 11 + 13 + 24 + #324 = 81; none open in a ticked batch | TRUE | Order rows of open moves: 36 members, 4 closed (#261 #265 #268 #269) = 32; 11 umbrellas; 13 singles; every open member of a ticked batch is placed elsewhere |
| task_plan.md:130-131 | #219 carries `in-flight`; PR 319 said "Relates to" | TRUE | labels; PR body line 9 |
| task_plan.md:132-133 | #132 reads every row as `?` | TRUE | `um members` #132: 6 of 6 `?` |
| task_plan.md:134-135 | #276 at tip 0ddd7fb6, archived, result in body, PR #325 opened 12-03, `in-flight` | TRUE | `ls-remote`; commit message; body `## Result (2026-12-02)`; PR created 00:59:22Z |
| task_plan.md:136-137 | #219's upload waits only on Al's word | TRUE | #219 body |
| task_plan.md:182-185 | validation checks | TRUE | `um` on #139 → NEXT #280, members incl. #323; on #70 → members 235, 317, 320, 322, 71; NEXT #320 |
| findings.md:13-14 | 81 open; six unnamed; none has a comment | TRUE | as backlog.md:44-45 |
| findings.md:15-19 | the 13 flagged files and their reasons | TRUE | `research_check.sh` FLAG words/sections/age per file |
| findings.md:19 | duplicate search over each new file's name: no hit | **FALSE** | see task_plan.md:104 |
| findings.md:20-21 | only #272 claimed (branch not on origin); #219, #276 `in-flight`; #219's branch merged | TRUE | labels of the 11 move umbrellas; `ls-remote` no `272-*`; PR 319 |
| findings.md:22 | #139 lists 141, 140, 280, 281 (next #280) | TRUE (pre-edit) | now the same plus #323 |
| findings.md:22 | #70 and #132 read as `?` rows | TRUE (unquantified) | #132 all; #70 eight of nine |
| findings.md:23 | #301 waits on #219 and link; #243 next #241 | TRUE | `um next` #301: RUNNING #219, WAITING link rows; #243: NEXT #241 |
| findings.md:27-30 | #323 premise: summary row; no tables on main; branch holds them; PR #325 open; `in-flight` | TRUE | as above; tree 0ddd7fb6 lists both scripts, 7 csv, research file |
| findings.md:31-32 | lines 465, 467, 471 | TRUE | `grep -n` on main |
| findings.md:33 | #320's log and file on main | TRUE | `git cat-file -e` both |
| findings.md:34-36 | `…1a` uncited; kept key in three places | TRUE | `git grep -l` on main: 3 files |
| findings.md:37-39 | line 368 wording; no `cut-min`; line 99; line 118 | TRUE | on main |
| findings.md:40 | `**Verified:** 2026-09-30`; #282 closed in PR #316 | TRUE | main line 3; #282 closed 04:25:47Z after PR merge 04:25:44Z |
| findings.md:44-45 | link's open issues: speed-up, parent build, review map | TRUE | link #377, #490, #540 |
| findings.md:46 | no open link issue or PR on known spawning habitat | **FALSE** | link#132 open: threads `user_habitat_classification.csv` (incl. `spawning_st`) |
| findings.md:50-55 | the placed-count lists | TRUE | recomputed from the Order table and Singles |
| findings.md:59-61 | lanes same on draft and file; `unplaced` printed only #324 | TRUE | measured on HEAD |
| findings.md:146-148 | #70: `members` prints every row as `?`; every piece word for word | **FALSE** | see task_plan.md:33 and :33-35 |
| findings.md:164 | the build checks members and `NEXT #320` | TRUE | measured |
| findings.md:234-236 | 81 against 81; draft diff exactly the eight edits; coverage 81; lanes same | TRUE | the backlog diff has 8 replacements matching edits 1-8; `cmp` lanes |
| findings.md:237-238 | #70 held a hand-added #322 foot row, folded into 2b | TRUE | 17:25 revision; live row 2b is #322 |
| findings.md:239-243 | bodies read back equal; #326-#329 filed; checks | TRUE | the four research drafts equal live title and body (Python compare); `um` output as stated |
| review-plan.md:14 | `planning/backlog.md:446`; #322 has 2 `CLAUDE.md` mentions | TRUE | main line 446 holds the `fdis_export.md` Touches line; `grep -o` = 2 |
| review-plan.md:18-19 | `members` prints `?` rows, `next` TOFILE 1 | TRUE | unquantified |
| review-plan.md:20 | every piece kept word for word | **FALSE** | see task_plan.md:33-35 |
| review-plan.md:22-23 | tip 0ddd7fb6 holds 11 paths | TRUE | tree: 2 R + 7 csv + 1 md + 1 log |
| review-plan.md:24 | PR #325 opened at 00:59 UTC | TRUE | created_at 00:59:22Z |
| review-plan.md:39-40 | the bundle carries the `link` version, run and token | TRUE | `cut_points.rds$premise$link`: 0.66.0, 0.78.2, 0.78.1; `$setups` `link_run`, `token_cut` |
| review-plan.md:44-45 | 81 of 81; each old text once; row widths right | TRUE | as above; every Order row 9 fields |
| progress.md:6 | branch created off origin/main | TRUE | merge-base 490c089a |

Not measurable from here and not counted: the plan review's spawn time and its one write (review-plan.md:6-9); "No
recurrence found" (task_plan.md:93, a judgement); the coordinator's gate (task_plan.md:10-11).
