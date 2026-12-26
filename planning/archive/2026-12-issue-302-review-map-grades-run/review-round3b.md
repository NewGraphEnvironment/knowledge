## Checklist read
- code-check-python.md: in full.
- code-check.md: the prose of every H3 under `## Mechanisms` (table rows skipped; lines over 420 characters cut there), plus "Documentation Staleness", "A link to a repo-hosted artifact must be *tracked*, not merely present", "Secrets in Committed Files", ""Public bucket" ≠ listable: GetObject vs ListBucket" and "A stored value is not wrong just because the raw number looks wrong". The other 20 headings were not read.
- code-check-shell.md: "`aws s3 cp` cannot tell a missing key from a missing bucket"; 76 of 77 not read (the diff holds no script).
- code-check-spatial.md: "FWA `upstream_route_measure` misses the next segment's start"; 102 of 103 not read (the diff holds no spatial code).
- code-check-r.md: 0 read, 138 not read (the diff changes no R).
- index, diff and changed files read from file (the index's headings, not every line; the changed files that are not planning notes were read whole from the checkout).

## Mechanism
A sentence written from a summary of the thing (the key table's words, a sibling issue, the general definition of a grade) and not from the code or table that decides it, then widened to every member of a set ("every rearing key", "the other eight", "a grade is"). The summary is right for most members and wrong for the one that differs. So each sentence with a set in it was checked member by member against the uploaded key table, link's export manifest and the code. Where that mechanism reaches now:
- "the other eight ... draw `default`": wrong for the two westslope cutthroat rows (finding 1). The key table's `drawn` compares thresholds and does not ask whether link models the species in the groups; `groups` says that, and it is blank for both.
- "a grade is ... in one standard electrofishing visit": the rearing definition, written over all five graded keys; bull trout spawning's curve reads another set of visits (finding 2).
- The earlier rounds' places (near-river distances, `no response`, the slopes, coho, link's columns): each re-read against its code this round, and each holds.

## Enumeration
Read-only checks made for this list, beyond the files named in the brief: the uploaded manifest and key table; link's export manifest; link's exported bull trout rows for the four groups, joined to the uploaded bull trout spawning grades. "log" is `scripts/logs/habitat/20261226_review_grade.txt`, "check" its `_check.txt`.

### research/review_grades.md
1. :3-5 header: run, check script, commit, logs, uploaded and read back — log:2, last line; check:32-34; uploaded manifest `published_from_commit` — holds
2. :7 the map will draw the tuned definitions in four groups — #301 "Decided (2026-12-24)" — holds
3. :8 grades from the published tuning for five species and stages — log:3 — holds
4. :8-9 58,816 km, a stream counted once for each — log, last line; `0326`:238 — holds
5. :9 private address, for link's layers — check:33 (403) — holds
6. :9-10 agree; no mean moves by more than 0.016 — check:10-24; largest is steelhead, Bulkley — holds
7. :14-15 a grade is how much use to expect in one standard electrofishing visit — `R/grade.R`:3-10 for rearing; `R/spawner_evidence.R`:6-9 and `R/tune_run.R`:326-330 for bull trout spawning — false for bull trout spawning (finding 2)
8. :15 a curve fitted to electrofishing records across the province — `R/tune_run.R`:301-333; `data/fdis_README.md`'s export — holds
9. :15-16 a grade of 1 is the rate 95 % of accessible stream segments sit at or below — `R/grade.R`:82-86; `data-raw/grade_reference.R`:53 — holds
10. :17 expected use, not quality, not the rule — `R/grade.R`:9-10 — holds
11. :17-18 link draws where a segment passes the limits — `R/review_grade.R`:43-64 (the limits; connectivity also applies, not said) — holds
12. :20 a few groups alone would set their own top — `R/grade.R`:82-84 — holds
13. :20-21 read on the published rates; 0.5 means 0.5 — `0326`:99, 167-168 — holds
14. :25-26 build, config, run, commit — log:1-2 — holds
15. :26-27 slope from a newer build of the simpler network — link `tuned_parent_540/README.md` (runs), `builds.csv` — holds
16. :28 the curves' run — log:3 — holds
17. :28-29 not tuned again; five groups needed, four here — `R/tune_run.R`:187; `0320`:26 — holds
18. :30 the flows, wet's 2026-10-24 build — log:1; `R/review_grade.R`:313 — holds
19. :32 five of six have grades — log, key lines — holds
20. :32-33 coho: no better than no rule, withheld here as in the published run — `R/tune_run.R`:294; `CO_rear_grades_record.csv` `grade_withheld` TRUE — holds
21. :33-35 every segment in the set, with its reason; no slope none — `R/review_grade.R`:204-231; log `no_gradient=0` — holds
22. :35-36 width keys have most without a size, small streams have no width — log `no_size`; of bull trout spawning's 7,882 km without a size, 7,879 are first-order in link's export — holds
23. :38-54 first table, 15 rows — log — holds, every cell, by script
24. :56 km from the log — same — holds
25. :56 graded only in the groups link models — `0326`:145-160; uploaded key table `groups` — holds
26. :58-59 four rearing keys higher on the lines — table, 11 of 11 rows — holds
27. :59 bull trout spawning the other way — table, 4 of 4 — holds
28. :63-64 published grades on the simpler network, cut elsewhere; stretches accessible in both — check:1; `review_grade_check.R`:134-148 — holds
29. :66-82 second table, 15 rows — check:10-24 — holds, every cell, by script
30. :84-86 known answers: same rate and grade on all but one — check:2-6 (one in BULK for three keys, none for the other two); archive of #302, `findings.md`:145-146 — holds
31. :86-87 no flow of its own, a tie settled since — check:2-6 ("0 of them with a flow of their own"); the tie is the archive's finding, not this run's log — holds
32. :87 every row joins to one row, none left over — check:27-32 — holds
33. :91 published in full for bull trout rearing only — log, key lines; uploaded key table — holds
34. :91-92 the key table says so, from the logged limits — `R/review_grade.R`:139-198 — holds
35. :94-101 rule table, 6 rows — uploaded key table `rule_published`, `rule_drawn`, `difference` — holds, every number
36. :103 the other eight have no tuned rule — `data/thresholds.csv` `status` — holds
37. :103 the other eight draw link's `default` limits — uploaded key table `groups`; link's export manifest — false for the two westslope cutthroat rows (finding 1)
38. :103-105 flow against width, so not `default`'s own lines, but for sockeye rearing — log, key lines — holds for the six modelled there; the cutthroat pair has no lines (finding 1)
39. :109 bull trout spawning higher off the lines in all four — table — holds
40. :109-110 link stops at 5.49 %, the curve still expects use above it — uploaded grades joined to link's slopes: undrawn above 5.49 % the mean is 0.72 to 0.76, undrawn below it 0.46 to 0.56, drawn 0.57 to 0.61, in every group the steep ones make the difference — holds
41. :110 the grades and lines answer from different rules — rule table — holds
42. :111 near-river measured from this build's own segments, lines and grades — `R/grade_species.R`:112-125; link `tuned_parent_540/README.md` "The near-river distances" — holds
43. :111-112 the published grades from the simpler network's segments — `R/grade_species.R`:112-125 on `fresh_default_minimal` (check:1) — holds
44. :112-113 the three causes move no group's mean by more than 0.016 — check:10-24 — holds
45. :113-114 a single segment can move more, not measured — `review_grade_check.R`:140-148 logs means only — holds
46. :114-116 link's upper bound: 175, 106, 91, 36 km — link README table (175.0, 105.8, 91.3, 35.9) — holds
47. :117-118 lakes, wetlands, rivers by both banks reach past the visits — `R/tune_run.R`:301-304 — holds
48. :118 marked by `stream_branch` false — `R/review_grade.R`:229; in link's export every row on those edge types is false — holds
49. :122-123 private; manifest first; replaced; an old file can remain — `0326`:30-33 — holds
50. :123-125 one file per species and stage, six, one row per segment, keyed as the export — uploaded listing; check:27-32 — holds
51. :125-126 `keys.parquet` 14 rows, only place for the other eight — uploaded key table — holds
52. :126-127 columns in #302 and in `R/review_grade.R` — `R/review_grade.R`:14-24; i302.md:22-40 — holds
53. :129 next build, `scripts/README.md` 0326 — `scripts/README.md`:124-130 — holds
54. :129 replaced copy kept 30 days — archive of #302, `findings.md`:130-131; `0326`:30 — holds

### NEWS.md, research/README.md, CLAUDE.md, planning/backlog.md
55. NEWS: first grades made, groups, five keys, 58,816 km — log — holds
56. NEWS: no mean moves by more than 0.016 — check:10-24 — holds
57. NEWS: private address, for link's layers — check:33 — holds
58. NEWS: the write-up has the tables, what link draws, the limits — research/review_grades.md — holds
59. NEWS: no published definition or grade changes — the branch touches nothing under `data/` — holds
60. research/README.md row: curves, groups, km and means, 0.016, limits, how to read — research/review_grades.md — holds
61. CLAUDE.md: the set uploaded 2026-12-26, revised by each later build — bucket listing; task_plan "Decided at the gate" — holds
62. backlog: link's tuned build merged 2026-12-26 — link PR 680, merged that day — holds
63. backlog: #302 graded it, uploaded the same day — bucket listing — holds
64. backlog: GeoParquet next, then the tiles, filed when reached — #301 "Members", "To file when reached" — holds
65. backlog: #303 waits on link's province-wide build — #301 "Members" — holds

### l332.md (equal to the body as posted)
66. :1 If done / if never — a plan, no fact to check — holds
67. :3 member of #301; began as #308's optional GeoPackage; GeoParquet decided 2026-11-29 — l332.old; #301 "Decided (2026-11-29)" — holds
68. :7 one row per segment, species and stage, four groups, private path, overwritten — #301's outputs table — holds
69. :8 what each row carries — #301's outputs table — holds
70. :9 source, and both configs in `habitat/fwa/v1` — link's export manifest `configs` — holds
71. :10 geometry, 146,252 cuts, tolerances, helper, RUNBOOK §6d — l332.old, unchanged; link `R/lnk_segment_lines.R`; `RUNBOOK.md`:1513 — holds
72. :11 the open choices — l332.old "Decisions" and its `scenarios` and writer lines — holds
73. :15 path, private, config, run — uploaded manifest — holds
74. :15 manifest first, an old file can remain; `provenance.link_run_uid` — uploaded manifest — holds
75. :17 902,391 rows, six files, one per segment of the groups modelled — log; check:27-32 sum — holds
76. :21 position, join one key at a time, exact, none left over — check:27-32; `review_grade_check.R`:166-186 — holds
77. :22 `linear_feature_id`, `length_metre`, `accessible` as the export's — link's export columns; check "accessible differs on 0" — holds
78. :23 `species_code`, `stage`: path and flags — link's export columns and paths — holds
79. :24 `stream_branch` — as 47 and 48 — holds
80. :25 `grade`, `grade_class` — `R/grade.R`:49, 87; per visit is as 7 — false for bull trout spawning (finding 2); the fifth holds
81. :26 `no_grade` — `R/review_grade.R`:212-217 — holds
82. :27 `rule_id` joins — uploaded key table — holds
83. :29 the six files; coho all `withheld` — log; bucket listing — holds
84. :31 14 rows; eight keys have no grade rows — uploaded key table — holds
85. :35 `status` words — `data/thresholds.csv`; `R/tune_run.R`:166-184, 279-280, 326; `R/spawner_evidence.R`:44; six `no response`, all spawning — holds
86. :36 `drawn`: what link draws — `R/review_grade.R`:164-184 — false for the two cutthroat rows, which read `default` where nothing is drawn (finding 1)
87. :37 both rules and the difference — uploaded key table — holds
88. :38 `grades`: withheld for coho and cutthroat rearing — uploaded key table; `WCT_rear_grades_record.csv` — holds
89. :39 `groups` — uploaded key table; it is blank for cutthroat, which the row does not say (finding 1) — holds
90. :40 reference, run, config — uploaded key table — holds
91. :42 two limits, where they are — research/review_grades.md — holds
92. :44 bull trout spawning higher off the lines, and why — as 39 and 40 — holds
93. :45 own distances, not the parent's, lines and grades — as 42 — holds
94. :45 the four km — as 46 — holds
95. :45 no group's mean by more than 0.016, effect included; single segments not measured — as 44 and 45 — holds
96. :47 the columns are a contract — `0326`:31-33 — holds
97. :49 relations — the named issues — holds

### i302.md (lines that differ; equal to the body as posted)
98. :25 `linear_feature_id`, `length_metre`, `accessible` as link's — as 77 — holds
99. :26 `species_code`, `stage` — as 78 — holds
100. :36 `status` — as 85 — holds
101. :46 the run box — log; check — holds
102. :47 link has the path — link#332's body — holds
103. :51 commit, build, upload, rows, km, keys — log; uploaded manifest — holds
104. :51 checks passed before the upload; limits; graded km agree; joins — check order; `0326`:237 — holds
105. :51 nine files read back; refused without credentials — check:33 — holds
106. :51 where the tables and logs are — the branch — holds
107. :57-62 six ticked boxes — check; log; the branch (the restore has no log of its own, but both checks refuse other files) — holds

### i301.md (lines that differ; equal to the body as posted)
108. :25 six of 14 tuned; 22 keys, eleven species, four with none — `data/thresholds.csv`, by script — holds
109. :25 spawning tuned for bull trout only, and why — as 85 — holds
110. :63 link's build row: run, config, PR 680, closed the same day — link's issue 540 and PR 680 — holds
111. :64 #302's row — log; check — holds
112. :65 link#332's row — its body — holds

### planning/active/progress.md, from "Phases 1 and 2"
113. :98 commit, tip of main, only `DESCRIPTION` moved among what the grading reads — `git diff` over `.knw_review_reads` from the park commit — holds
114. :99-100 every line the rehearsal's; rows, km, 0.016 — findings.md table; archive of #302, `findings.md`:137-152 — holds
115. :100 the restore refused nothing — not logged — cannot tell
116. :101-102 key table against #301; the other eight read `default` — uploaded key table (it is what the column says; see finding 1 for what is drawn) — holds
117. :103-104 uploaded first time, same bytes; nine files; 403 — `0326`:237; check:33 — holds (the number of tries is not logged)
118. :104 the manifest's run, commit and rows are the logs' — uploaded manifest — holds
119. :105 the two tables made by script — equal to the logs, 30 rows; how they were made is not recorded — cannot tell
120. :110-111 link's issue rewritten and retitled; #302 and #301 updated — the three posted bodies and link's title — holds
121. :112 test suite counts — no log in the branch — cannot tell
122. :113-114 round 1: six findings, three and three — review-round1.md — holds
123. :115-116 round 2: two findings, one inside a round 1 fix — review-round2.md — holds

Count: 123 entries (54 for research/review_grades.md, 11 for NEWS.md, the README row, CLAUDE.md and the backlog, 32 for l332.md, 10 for i302.md, 5 for i301.md, 11 for progress.md), 36 table rows held in 3 of them. 116 hold, 4 are false (7, 37, 80 and 86, which are two facts), 3 cannot be told from the tree (115, 119, 121).

## Findings
- **[severity: bug]** research/review_grades.md:103 (with :104-105), and l332.md:36 and :39 — "The other eight species and stages have no tuned rule and draw `link`'s `default` limits" is false for two of the eight. link models westslope cutthroat in none of the four groups, so it draws no cutthroat lines there, by any limits.
  - The uploaded key table's `groups` is blank for `WCT_rear_v1` and `WCT_spawn_v1`. link's export of `default_tuned_parent` has no cutthroat part, and its `default` export models cutthroat in 16 groups, none of them these four.
  - The write-up says a species is graded only where link models it (:56), but nowhere that cutthroat is modelled in none. link#332's body, which the builder works from, has `drawn` as "what link draws" and `groups` as "the groups the build models the species in", with no word that both cutthroat rows read `default` with a blank `groups`.
  - Why it matters: whoever builds the GeoParquet or the map from this expects cutthroat rows and lines, or labels an empty layer as `default`, and a reviewer reads "no lines" as "no cutthroat habitat".
  - Say that six of the eight draw `default`'s limits, and that link models cutthroat in none of the four groups, so it has a status and no lines (its `groups` is blank).
  - Not a place earlier rounds changed.
  - **Rule:** code-check.md "A proxy is not the property"
- **[severity: fragile]** research/review_grades.md:14-15, and l332.md:25 — "A grade is how much use to expect of a segment in one standard electrofishing visit" is the rearing definition, and bull trout spawning's grades do not mean that. Its curve is fitted only on visits that caught bull trout and recorded the maturity of at least one (`R/spawner_evidence.R`:6-9; `R/tune_run.R`:326-330 drops every other visit), and predicts the share of those with a spawner. `research/tuning/bull_trout_spawning.md`:29 says so.
  - Why it matters: the write-up sets the two bull trout keys in one table, and on undrawn streams spawning reads 0.61 to 0.68 against rearing's 0.19 to 0.30. Read by the definition given, spawning is expected more than rearing there. The numbers have different bases: any visit, against a visit where bull trout were already found.
  - One sentence settles it: for bull trout spawning, the visit is one that caught bull trout and recorded their maturity, so its grades do not compare with rearing's.
  - The same short wording is in the set's manifest and in #302's body (:28, a line this branch did not change), so it is older than the branch.
  - Not a place earlier rounds changed.
  - **Rule:** none

Private text: searched the diff's added lines and the three issue texts for home paths, network addresses and ports, machine labels, credentials and key forms, and email addresses, and read both logs whole. Nothing found.
