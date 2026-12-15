# /code-check round 3 (branch, #309)

## Checklist read

- code-check-python.md: index of all 9 headings; none read in full (the diff has no Python).
- code-check-r.md: index lines of all 136 headings; none read in full. The only R change is one vector in
  `QUOTED_DEFAULT`, unchanged since round 1.
- code-check-shell.md: 0 of 77 read in full; the diff has no shell.
- code-check-spatial.md: 0 of 101 read in full; the diff has no spatial code.
- code-check.md: the opening prose of all 14 H3s under `## Mechanisms` (table rows skipped), and "Documentation
  Staleness" by its index line.
- index, diff and changed files read from file. The branch has moved on since the diff was cut: 1e05907f adds four
  lines to `CLAUDE.md` and a progress entry. Both were read from the tree and are in the enumeration below.

## The mechanism

Two habits produced round 2's five fixes, and every failure below.

1. A fact about the record is typed from a summary instead of recomputed from the artifact it describes. The summary
   is a commit message (dca6bc20's "34 findings folded" became "120"), a reviewer's tag ("3 inside round 1's fixes"),
   or the plan's own intent (a file name, "lists every statement").
2. Each fact is restated in several places: the plan, progress, the enumeration, NEWS, issue bodies and titles,
   commit messages, the query log. A fix goes to the copy the reviewer pointed at, so the sibling copies keep the old
   value or the old scope.

A fix also rewords the single instance it was shown. It does not re-derive the set the sentence quantifies over: "the
one place", "every", "only", "all N".

## Findings

- **[severity: bug]** scripts/logs/rag/20261215_query_coho_287.log:235-238. The verdict block's "Reading" says that
  the returns that were not expected ("the 1998 Coho Response Team report, Sheffield's survey, the Bulkley
  overwintering studies") "are read as further BC sources". Sheffield's survey is the Alaska Department of Fish and
  Game's survey of 16 southeast Alaska watersheds (`texts/sheffieldREARINGCOHO.txt`, PDF page 1). The research files
  themselves call it southeast Alaska (`coho_spawning.md:247`, `coho_rearing.md:251`). The Bulkley studies were not
  "not expected" either: W3 expected all five and the log scores it a 5-of-5 hit (line 228). They came back
  unexpected only in W2 and M1. Suggested: "(the 1998 Coho Response Team report, a BC source, and Sheffield's
  southeast Alaska survey) are read too, and the Bulkley studies also came back for W2 and M1."
  - **Rule:** none

- **[severity: bug]** planning/active/progress.md:39. "42 documents at one page offset each" is wrong. The enumeration
  it summarises has 43 citation-key rows (`audit-enumeration.md:12-54`), and its own line 7 says every document has
  one offset. I recomputed from the research log's 245 coho rows: 43 keys, each with a single offset. The exceptions
  are COSEWIC 2002, offset 0 with one quote also matching PDF page 35, and Schweigert et al., whose second match is
  on a roman page. Round 2 counted 43 keys too ("All 43 quoted citation keys"). The 42 comes from round 1's fix
  (round1_fixes.diff line 42), and round 2's fix kept it while rewording the rest of the line. Suggested: "43
  documents at one page offset each".
  - **Rule:** code-check.md "One fact derived twice"

- **[severity: fragile]** planning/active/progress.md:49-50, review-round2.md's triage ("Three of the five sat inside
  round 1's fixes") and commit 3f19c8ce's message all say three of round 2's findings sat inside round 1's fixes. In
  fact all five sat in text that round 1's fixes wrote, per round1_fixes.diff. That diff added progress.md's "120, 41,
  16, 3 and 3" (diff line 38), progress.md's "42 documents at one page offset each, one quote matching two PDF pages"
  (line 42) and the plan's "As landed: five rounds (120," (line 105). Those are round 2's findings 1 and 5. The
  three-of-five count is round 2's own "(inside round 1's fix)" tags, copied without checking. It matters because
  progress.md:50 uses that count as the reason the loop "ends only on an enumeration".
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** planning/active/task_plan.md:113 and #287's body (Plan, third box). The plan says the
  closing enumeration "lists all 245 quotes with their gate status and page offsets". #287's box says it closes "on an
  enumeration of all 245 quotes and their page offsets". `audit-enumeration.md` lists none of the 245 quotes. It
  lists 43 documents, each with a quote count, an offset and a roman-page count, and it gives the gate status once,
  as a total ("all `verified_text`"). Round 1 described it correctly ("enumerates the 245 quotes by document").
  Suggested: "tallies all 245 quotes by document (43), with their page offsets; all `verified_text`".
  - **Rule:** none

- **[severity: fragile]** planning/active/audit-enumeration.md:57-58. Round 5's three findings are said to sit in
  "the read-and-not-quoted bullets, the one place where a file summarises a document without quoting it". That is
  not the one place. Other gaps bullets also summarise documents without a quote:
  - `coho_interior_fraser.md:202-204`: irvineInteriorFraser "summarizes it, adding that declines were not related to
    recent logging".
  - `coho_smolts.md:232-233`: Holtby 1988 as "the growing-season explanation Bradford et al. cite".
  - `coho_rearing.md:245-249`: Bisson, Beechie and Bramblett, each summarised in a parenthesis.
  - `coho_incubation.md:226-227`: the Coho Response Team's figure, which "names no place".

  Suggested: "...sat in the read-and-not-quoted bullets, where a file summarises a document it does not quote".
  - **Rule:** none

- **[severity: fragile]** Issue #287's title and #309's body. #287 is still titled "Coho life history: one research
  file quoted from the coho store", though its body and the branch deliver six files. The PR will close it under that
  title. #309's body says "coho life history reads as one quoted research file" (its "If we do it"). Its batch 35
  section still reads "Touches: a new `research/coho_life_history.md`, ... `data/coho_additions.csv`", and its member
  table repeats the old title. Batch 35's section in `planning/backlog.md` was revised on this branch, to six files
  and coho_additions not touched, so the copy in #309's body now disagrees with the backlog it was cut from. The
  plan's frame (`task_plan.md:3`) and findings.md:5 and 21 quote that stale text as the issue context. Suggested:
  retitle #287 ("Coho life history: six research files quoted from the coho store"), and in #309's body carry batch
  35's revised Touches and a "six files" in the "If we do it".
  - **Rule:** code-check.md "Documentation Staleness"

- **[severity: fragile]** planning/active/task_plan.md:104-105. Round 1 is said to "write findings to
  `planning/active/audit-round-1.md`". No such file exists. Round 1 wrote `audit-round-1-a.md`, `-b.md` and `-c.md`,
  one per share of the files, and later rounds follow the same split (2-a to 2-c, 3-a and 3-b). The box is ticked, so
  it reads as what landed. Suggested: "`planning/active/audit-round-1-<share>.md`".
  - **Rule:** code-check.md "Documentation Staleness"

- **[severity: fragile]** planning/active/task_plan.md:22 (from review-plan.md:13). "A split is recorded the way
  moves 4, 7, 10 and 23 were, never in the state cell". Move 4 recorded its split in the state cell:
  `planning/backlog.md`'s move 4 row reads "done: https://github.com/NewGraphEnvironment/knowledge/pull/212 (batch 6;
  batch 7 split to #211)". Moves 7, 10 and 23 put theirs in the batches cell. Move 4 matches only in its carry line
  (backlog.md:418). Suggested: "the way moves 7, 10 and 23 were".
  - **Rule:** none

- **[severity: fragile]** planning/active/progress.md:43 against progress.md:37-38. Line 43 says the "3 drafters ...
  also folded rounds 1 and 2 of their files". Lines 37-38 say "I folded rounds 2 (interior Fraser and smolts) to 5
  myself". The two lines disagree on who folded round 2 for two of the six files. Suggested for line 43: "(who also
  folded round 1, and round 2 of four files)".
  - **Rule:** none

- **[severity: fragile]** planning/active/task_plan.md:110-111, progress.md:35, audit-enumeration.md:57 and #287's
  body: "130, 41, 16, 3, 3". Round 2 corrected round 1's count to the number its files' headers print (44 + 47 + 39).
  `audit-round-4.md:1` prints "findings: 4", but the record keeps 3, the accepted count, leaving out the [style]
  rewrap. So round 1 is counted from its file and round 4 from its verdict. The record also still does not say
  whether all 130 of round 1's findings were folded. Commit dca6bc20 says 34 of round 1-a's 44 were folded, and no
  round file has a verdicts section for round 1. Suggested: count every round the same way, e.g. "130, 41, 16, 4
  (one a rewrap), 3".
  - **Rule:** code-check.md "One fact derived twice"

- **[severity: fragile]** planning/active/task_plan.md:157. "4 skipped for data not on this machine". In the test
  log (`tests.out`'s Skipped block), two of the four skips have other reasons. `test-build_record.R:144` skips
  because a link schema is not in the database. `test-vignette-data.R:140` skips because it is opt-in
  (`KNW_CHECK_GRADES=TRUE`). Suggested: "4 skipped (two for data not on this machine, one for a schema not in the
  database, one opt-in)".
  - **Rule:** none

## Enumeration

Every count, quantifier, list, issue number and attribution that the branch wrote or changed in the named places,
outside the six files' quoted statements. The set was taken by reading each place whole, not by a word filter.
"Producer" is what I checked each claim against. Where a line holds several claims, each has its own row.

| claim (file:line) | producer | verdict |
|---|---|---|
| NEWS.md:3 six file names | `git diff --stat`, QUOTED_DEFAULT | holds |
| NEWS.md:3 "(#287, move 25 of #309)" | gh titles, backlog row 25 | holds |
| NEWS.md:3 "245 quotes" | research log, 245 coho rows | holds |
| NEWS.md:3 "evidence and registry logs unchanged" | full.out against 20261214 (1,304 / 117 rows; cmp per brief) | holds |
| NEWS.md:3 "five rounds ... read every statement" | audit-round-1-* headers 101+106+108 = 315; later rounds read changed lines | holds |
| NEWS.md:3 "NuSEDS corrections and our eDNA records (#285, #289)" | gh titles | holds |
| research/README.md:35-40 six rows, topics, "(#287)", "every quote checked by `0280`" | each file's In brief and headings; QUOTED_DEFAULT; research log | holds |
| research/README.md:35 "the interior Fraser late, into January" | coho_spawning.md In brief | holds |
| inst/NOTICE.md:76 "bull trout, grayling and coho life history files" | QUOTED_DEFAULT | holds |
| research/habitat_literature.md:17-18 the coho files named | the tree | holds |
| scripts/0280-literature-verify.R:78-79 six files | the tree | holds |
| backlog.md:223 "35 ... (1 issue; batch 36 left unplaced ..., recorded in #309's body)" | #309 body | holds |
| backlog.md:328 batch 36 "(left unplaced at move 25's gate)" | #309 body | holds |
| backlog.md:764-765 "six `research/coho_<topic>.md` files, decided at move 25's gate" | #309 decision 2 a | holds |
| backlog.md:769-770 Touches incl. "coho_additions.csv ... which the gate declined" | decision 3 a | holds |
| backlog.md:774 carry line "left unplaced at its gate (2026-12-15)" | #309 body | holds |
| six files:3-6 header: query log, "every quote checked", "Status: complete" | log exists; research log | holds |
| six files:8-10 method: "Where a source reports another study, the sentence names it" | audit rounds (not re-derived here) | not re-derived |
| six files:8-10 "every measured claim says where, BC first, or that the source does not say" | a sample: the 40 quote lead-ins in spawning and incubation that name no place in their last line; the four I read in context (spawning 136, incubation 65, 104, 109) each name a place nearby or are not a measurement | holds in the sample; not re-derived for the rest |
| six files:12-17 "read in six files" and the pointers | the tree | holds |
| interior_fraser.md:9-10 "COSEWIC 2002 and DFO's listing summary have no printed numbers" | enumeration offsets 0 | holds |
| spawning.md:228-229 "The one study ... compares used and unused sites is from northern California" | not re-derived | not re-derived |
| spawning.md:231-232 "only interior Fraser stream with dates is Louis Creek" | not re-derived | not re-derived |
| spawning.md:236 "None of the works the coho files list as not held bears on spawning" | the gaps sections list Brett 1952 and Konecki 1995 as not held (rearing) | holds by construction; Pess 2002 is in no file (findings.md:116) |
| incubation.md:228-229 "the only coho spawning-to-emergence degree-day value found in the store"; rows 664, 665 | grep of all 55 texts for degree-days, ATU, thermal units; data rows | holds |
| incubation.md:233-234 Holtby 1988, "data row 1138 quotes its abstract" | literature_evidence row 1138 | holds |
| rearing.md:245-249 Bisson, Beechie, Bramblett held without a file; Brett, Konecki not held | findings.md:116-119; round 2's zotero check | holds |
| overwintering.md:233-234 data rows 667, 873 | literature_evidence | holds |
| overwintering.md:238-239 data rows 431-435 Mat-Su | literature_evidence | holds |
| overwintering.md:240-242 Swales 1986, Holtby, Bramblett, Brakensiek held without a file; Peterson 1982 abstract | findings.md:116-118 | holds |
| overwintering.md:248 data row 1035 | literature_evidence (ocr row) | holds |
| smolts.md:230-231 "the only interior trap record ... Coldwater ... 1986" | round 1 and 2 checks | holds |
| smolts.md:232-233 Holtby 1988 and Beechie 1994 held without a PDF | findings.md | holds |
| smolts.md:236 data row 1134 | literature_evidence | holds |
| interior_fraser.md:201-202 "Bradford and Irvine 2000, cited by Irvine et al. and both COSEWIC reports" | grep of the three texts | holds |
| interior_fraser.md:202-204 "declines were not related to recent logging" (irvineInteriorFraser) | text | holds |
| query log:1 "10 hits, 4 partial, 1 miss of 15" | verdict lines 216-234 | holds |
| query log:216-234 each verdict's "k of n" and the missing keys | recomputed from each run's logged rows | holds (all 15) |
| query log:219 "(richter_kolmes2005 did)"; 233-234 F3's returns | logged rows | holds |
| query log:235-238 "read as further BC sources" | sheffield text; W3 expectations | **fails** (finding 1) |
| task_plan.md:3, findings.md:5 "one quoted research file" | #309 body, quoted | quote of a stale issue body (finding 6) |
| task_plan.md:10-11 "Every move ... (13 ... 39) is done"; "55 documents" | backlog ticks; PR 424 "53 to 55" | holds |
| task_plan.md:20 "#198: 170 quotes, three audit rounds" | #198 archive README | holds |
| task_plan.md:22 "moves 4, 7, 10 and 23 ... never in the state cell" | backlog rows 4, 7, 10, 23 | **fails** for move 4 (finding 8) |
| task_plan.md:42-43 "#198: 36, 7, 1", "#198 used 11" | #198 archive README | holds |
| task_plan.md:48-52 decisions 1 a, 2 a, 3 a | #309 body | holds |
| task_plan.md:62 md5 03b9f042, 55 documents | findings table, 55 rows | holds |
| task_plan.md:63-64 "six member rows held without a file", "two abstract-only additions rows" | findings.md:116-118 (six, two) | holds |
| task_plan.md:98-100 1,304 rows, 117 rows, research log 446 + new | committed logs (1305 and 118 lines with header; 691 = 446 + 245) | holds |
| task_plan.md:104-105 "audit-round-1.md" | the tree | **fails** (finding 7) |
| task_plan.md:110-111 "130, 41, 16, 3, 3" | round headers 44+47+39, 21+11+9, 8+8, 4, 3 | 130, 41, 16 and 3 hold; round 4 is counted on another basis (finding 10) |
| task_plan.md:111-112 "/code-check's round 1 checked two ... the third in round 2" | review-round1.md, review-round2.md | holds |
| task_plan.md:113 "lists all 245 quotes with their gate status" | audit-enumeration.md | **fails** (finding 4) |
| task_plan.md:113 "the round files hold each round's findings and the number of statements it read" | first line of all 11 round files | holds |
| task_plan.md:157 "576 blocks, 0 failed, 0 errors" | tests.out | holds |
| task_plan.md:157 "4 skipped for data not on this machine" | tests.out Skipped block | **fails** for 2 of 4 (finding 11) |
| task_plan.md:166-167 the audit's end as landed | rounds and enumeration | holds |
| findings.md:35 "Move 39 (PR #424) took coho from 53 to 55" | PR 424 body | holds |
| findings.md:37 "None of the three has comments" | gh: #287, #289, #285, 0 comments each | holds |
| findings.md:38-40 QUOTED_DEFAULT at line 76; NOTICE names the same set | origin/main script and NOTICE | holds |
| findings.md:41-44 #198: 170 quotes, 14 queries, 36, 7, 1, four files; grayling six files | #198 archive; QUOTED_DEFAULT | holds (word range 2,097-2,921 by `wc -w` today against 2,095-2,919, a counting difference) |
| findings.md:45 #285's log name against the real file | #285 body; scripts/logs/coho/ | holds |
| findings.md:46 coho_upper_fraser.md 2,081 words, 31 records, four verdicts | `wc -w`; file text | holds |
| findings.md:53-114 the 55-document table | 55 rows | holds |
| findings.md:116-119 not-held list, "each file's gaps section lists those that bear on its topic", "Pess ... named in none" | the six gaps sections | holds |
| progress.md:12 merge "v0.14.0: #374, #413, #411, #425" | merge commit 6dffae98 | holds |
| progress.md:19 "55 documents, 10,519 chunks" | manifest (not re-read) | not re-derived |
| progress.md:25 "Fifteen ... 10 hits, 4 partial, 1 miss" | query log | holds |
| progress.md:28 "269 quotes", "3 match on more than one PDF page" | full.out 715 - 446; several-page rows 13 → 16 | holds |
| progress.md:29 "Words 2,668 to 2,971" | `wc -w` at 48685975 | holds |
| progress.md:35 "130, 41, 16, 3 and 3"; "all 315 statements" | round headers | as task_plan:110 (finding 10); 315 holds |
| progress.md:37-38 drafters folded rounds 1 and 2 / I folded round 2 for two files | against progress.md:43 | **fails** (finding 9) |
| progress.md:39 "245 quotes, all `verified_text`" | research log | holds |
| progress.md:39 "42 documents" | enumeration, 43 rows; recomputed 43 | **fails** (finding 2) |
| progress.md:39 "two quotes matching two PDF pages each, their own page among them" | research log several_pages rows (COSEWIC 6;35, Schweigert iii 3;8) | holds |
| progress.md:40 "446 + 245"; logs byte-identical | logs | holds |
| progress.md:43 "10 auditors (3, 3, 2, 1, 1 by round)" | round files 1-a..c, 2-a..c, 3-a, 3-b, 4, 5 | holds |
| progress.md:49 "Round 1: 5 findings, all fixed" | review-round1.md | holds |
| progress.md:49-50 "Round 2: 5 findings, 3 inside round 1's fixes" | round1_fixes.diff | **fails**: 5 of 5 (finding 3) |
| progress.md:53 "CLAUDE.md gains one line" | 1e05907f: 3 lines, one paragraph | holds as one paragraph |
| CLAUDE.md:571-573 `EVIDENCE=`, `REGISTRY=`, "exits 1 on coverage", "its `_research` log is the verdict" | 0280 lines 71-72 and 789; t1.out (ev1/reg1 header + 1 row) | holds |
| CLAUDE.md:573 "about 3 s against 9 min" | no timing log kept | not re-derived |
| audit-enumeration.md:4 per-file counts 43, 37, 37, 47, 44, 37 | research log | holds |
| audit-enumeration.md:7 the two two-page matches | research log | holds |
| audit-enumeration.md:8 roman pages: Donas and Saimoto ii, iii → PDF 2, 3; Schweigert iii → PDF 3 | research log | holds |
| audit-enumeration.md:12-54 every row's quote count, offset and roman count | recomputed from research log (page ranges 414-415 and 94-95 read by their first page) | holds, all 43 |
| audit-enumeration.md:56 "315"; "rounds 2 to 5 read every line their predecessor changed" | round headers; round 4's scope line | holds |
| audit-enumeration.md:57 "130, 41, 16, 3, 3" | round headers | as task_plan:110 (finding 10) |
| audit-enumeration.md:58 "the one place where a file summarises a document without quoting it" | the six gaps sections | **fails** (finding 5) |
| audit-enumeration.md:59 "Peterson 1982 citation checked in all three documents" | review-round2.md (Decker and Irvine, Arbeider, Schweigert) | holds |
| review-round2.md triage "Three of the five sat inside round 1's fixes" | round1_fixes.diff | **fails** (finding 3) |
| #287 body: "55 documents", the six topics, six file names, "Pess ... named in none", "130, 41, 16, 3 and 3" | findings, tree, round headers | holds, except the round-4 basis (finding 10) |
| #287 body box 3: "enumeration of all 245 quotes" | audit-enumeration.md | **fails** (finding 4) |
| #287 title "one research file" | the branch's six files | **stale** (finding 6) |
| #289:21, #285:55 "carried by move 25 (#309) as batch 36 with #285 and #289; ... carried only batch 35 (#287)" | backlog rows 25 and 36 | holds |
| #309:89 split line, "recorded in planning/backlog.md and in both issues' bodies" | backlog; #289 and #285 bodies | holds |
| #309:81, 95, 101 "one quoted research file", Touches, member title | backlog batch 35 as revised | **stale** (finding 6) |
| #309:116-125 decisions 1 to 6 a | task_plan.md:48-52 | holds |

planning/active/review-round3.md

## Triage (parent session)

Mechanism accepted: facts typed from a summary and restated in several places. The fix cuts the copies rather than
rewording each. Round counts now appear only in the round files (plan, progress, the enumeration and #287's body point
to them); progress says 43 documents and that all five of round 2's findings sat in text round 1's fixes wrote; the
plan and #287 say the enumeration tallies the quotes by document; the enumeration no longer says "the one place"; #287
is retitled and #309's body names files, not one file; the plan names round 1's three files and moves 7, 10 and 23;
progress says who folded which round; the tests line names what each skip lacks; `CLAUDE.md`'s line drops its
unlogged timing; the query log's Reading line names Sheffield's survey as southeast Alaska and drops the Bulkley
studies, which W3 expected. Closing check by construction: a grep of the tracked tree (archive and round files aside)
for every failing phrase finds only `review-plan.md` (the pre-park record) and the plan's account of #287 as filed;
the research log recounts 245 quotes and 43 keys.
