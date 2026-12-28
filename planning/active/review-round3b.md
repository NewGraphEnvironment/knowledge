# Review round 3b (#544): the prose, the page, the draft and the test, at `a09199ce`

## Checklist read
- `code-check-python.md`: in full (long lines read to 900 characters).
- `code-check.md`: the prose of the 14 H3s under "Mechanisms" (table rows skipped, long lines read to their first 420 to 500 characters, the end of the longest sections not reached), "Documentation Staleness", "An assertion that matches an interpolated value cannot see the claim around it", "Extracted PDF text carries corrupted glyphs, and a tolerant parser turns them into wrong numbers"; the other 22 H3 not read.
- `code-check-r.md`: "`[[` on a named ATOMIC vector with an absent key is an error, not `NULL`"; the other 138 not read. `code-check-shell.md` (78) and `code-check-spatial.md` (103): none read, no such code in this population.
- index, diff and changed files read from file.

## Findings

- **[severity: bug]** planning/active/link_proposal_draft.md:20 — "About 95 % of the juvenile sites in the same paper are at 12 % or less" now points at Mochnacz 2021. Round 2 put the Northwest Territories sentence, ending "(Mochnacz 2021)", in front of "The cut keeps nearly every record ... in the same paper", which were written about Isaak et al. 2015. At `6d168eb6` the paper was already named only in the bullet above.
  - Evidence: row 487 is Isaak et al.'s Appendix S1 Fig. 1 (0.95 at 12 %). Mochnacz has no such figure; his sites with juveniles were highest at 2 to 6 % (row 1327). "The cut" has lost its owner in the same way.
  - Same bullet: "A BC review puts adfluvial production ... at 7 % or less" is Hagen 2008 (row 1323), the report the bullet opens with for 10 %. Unnamed, it reads as another source. That report uses 7 %, not 10 %, for its own judgements (row 1323's note).
  - Why it matters: this text is to be filed in `link` as the evidence for a value, and it credits one study's numbers to another.
  - Fix: name Isaak et al. in both sentences ("Isaak et al.'s cut keeps nearly every record ...; about 95 % of the juvenile sites in their appendix ..."), and "the same report by Hagen puts adfluvial production ...".
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: bug]** planning/active/link_proposal_draft.md:20 — the case "against, lower" gives `link`'s own observations as two 95th percentiles only. It omits `link`'s held-out test of nearly this change, which refused the step past 13.49 %. The branch read `research/habitat_thresholds.md` and not its sibling `research/habitat_scoring.md` (planning/active/findings.md:35 cites only the first; research/habitat_weights.md:26 names the test, `link`#284 step 5, without its result for this step).
  - Evidence, `link` v0.117.1, `research/habitat_scoring.md`:54-64, on groups held out of the calibration: 10.49 to 12.49 % found 46 where 76 were expected (ratio 0.60, elevation-adjusted 0.75), take; 12.49 to 13.49 % 21 of 29 (0.71, 0.89), take; 13.49 to 14.49 % 8 of 25 (0.32, 0.40), "keep (n < 10)" on one floor and "refuse" on the other. In its words, "past 13 % they mostly do not (8 sightings where about 25 were expected)". `link`'s NEWS for 0.54.0 says the same.
  - It reads both ways: it supports going past 10.49 % (the 10 % reading's weak point) and stops short of 15 %. It counts sightings, not visits, is underpowered on the rule as first fixed, and the calibration was retired with `link`#480. So it does not decide 15 %.
  - Why it matters: `link` is asked to take 15 % from a list that leaves out its own published test of 14.49 %. The same gap is in the register's gradient note (inst/method/baselines.csv:14), which gives only knowledge's frozen use curve for BC. research/habitat_literature.md:216-218 leaves BC catch out on purpose ("our own records") and names the use curve; `link`'s test is not named there either.
  - Fix: add one sentence with the three steps to the draft, and one clause to the register note (then rerun the page, whose provenance pins the register). Name it to the owner beside the Northwest Territories curve, since he was not shown it. This does not ask to reopen the decision.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: bug]** research/habitat_weights.md:15-17 — "literature rows 482–489 ..., gated by `20261201_literature_verify.csv`; none of them has changed since 2026-10-02" is false on this branch. The branch changed the notes of rows 482, 486 and 487 (compared field by field with `origin/main`), and edited item 5 of this same file without its header.
  - Why it matters: it is the file's provenance statement, and it sends a reader to a gate log that predates the rows.
  - Fix: "their quotes have not changed; the notes of rows 482, 486 and 487 did on 2026-12-28 (#544)", with the 2026-12-28 gate log, and #544 and rows 1313, 1316, 1318, 1325, 1327 and 1332 in the header, since item 5 now rests on them.
  - **Rule:** code-check.md "Documentation Staleness"

- **[severity: fragile]** research/habitat_weights.md:79 — the bold answer "A use curve in the literature? Not at reach or segment scale." is now contradicted by its own list: round 2's text at lines 87-89 says #544 "later read one", a fitted curve of juvenile occupancy by reach gradient.
  - Evidence: Mochnacz 2021 Fig. 2.3 (p. 70), rendered for this review: all three models' occupancy curves against gradient, peaking between 5 and 6 %. Row 1332 calls it "the nearest thing held to a rearing curve by reach gradient".
  - Fix: "Not in the rows read for #28; one since, from one northern watershed (#544)."
  - **Rule:** code-check.md "Documentation Staleness"

- **[severity: fragile]** research/habitat_literature.md:209-210 — "The start still chooses: the pick keeps the 15 % it began with, as it kept the 10.49 % before" is true of the published network only, and it directly follows the sentence about the older full network. There the pick from 10.49 % was `g<=0.3`, so it did not keep 10.49 % (table two lines above; repick log, `published_92 link default mad>=0.1|g<=0.3|none`), and the start chose nothing (`rec_moved_allowed` 0).
  - The sibling, research/baseline_anchoring.md:161-162, says it right: "where the start chose nothing before, it now chooses two parts".
  - Fix: "From 15 % the start chooses the gradient on both networks; from 10.49 % it did so only on the published one."
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

## Enumeration

Every sentence or table cell added or changed in the population, in file order. "ok" means the evidence named was read and agrees.

### CLAUDE.md
1. The register's issue list gains #544: ok.
2. "grayling's and chinook's six each, bull trout rearing's three": ok, register rows counted (GR 6, CH 6, BT 3).

### NEWS.md
3. Starting values read against the literature and recorded: ok, three rows.
4. 15 % proposed in place of 10.49 %, "for which `link` records no source": ok, `link` v0.117.1 `research/habitat_thresholds.md`:140, "The current 0.1049 has no source".
5. Found between 10 and 16 % in three places: ok, rows 190 (14.5), 1312 (15.6), 1316 (about 16).
6. Two papers read Idaho's as rare or absent above 10 %: ok, rows 1321 and 1330; Hagen pp. 8 and 17 and Rich p. 1060 read.
7. A Northwest Territories curve nears zero there: ok, Fig. 2.3 rendered.
8. Width and MAD stay as placeholders; width limits are wetted, in summer; no MAD: ok, rows 105, 107, 1317, 1319 and 124.
9. New pick 0.15 m³/s and 15 %, now 0.35 m³/s and 10.49 %: ok, repick log, published network.
10. The published definition does not change; next full retune: ok, `BT_rear_tune.csv` untouched.
11. 22 rows, three new papers, six sources held: ok, rows 1311 to 1332 counted by key.

### planning/active/link_proposal_draft.md
12. "If we do this / if we never do": ok.
13. `default` holds 10.49 %, 1.5 m, 0.021 (v0.117.1): ok, the file at the tag (v0.118.0 the same).
14. Result in the register: ok.
15. One change; the other two stay; spawning not looked at: ok.
16. Table, gradient row: ok. 17. Width row: ok. 18. MAD row: ok (register).
19. Hold 0.15, not 0.1549; a step of the ladder already: ok, `R/tune_grid.R`:52.
20. Isaak's cut and its reason: ok, row 95.
21. 14.5, 15.6 and about 16 %: ok.
22. Two papers, both citing the two Idaho studies: ok, both PDFs.
23. Neither states it; one plots none above 10 %, the other six reaches: ok, rows 1316 and 1318 (figures not rendered again).
24. Northwest Territories, peak near 5 %, near zero at 10 %, few sites above 8 %, wide interval: ok, Fig. 2.3.
25. "The cut keeps nearly every record": **finding 1**.
26. "About 95 % ... in the same paper": **finding 1**.
27. "A BC review ... 7 % or less": **finding 1** (same report as item 22).
28. 95th percentiles 12.5 % and 13.1 %, all life stages: numbers ok (`habitat_thresholds.md`:134-135); **finding 2** for what it omits.
29. Washington's 20 %, expert judgement; sightings to 30 %: ok, rows 1324, 98, 99, 1156.
30. No source for width or MAD as `link` measures them: ok.
31. The two pinned links: ok, `21a98ab8` is on origin and is the last commit to touch either file. They need moving again after this round's fixes.
32. Picks before and after: ok. 33. 30.6/42.3 against 65.3/73.7: ok. 34. 39.8/43.2 against 0.6/9.9: ok.
35. A start changes no score: ok, compare logs, largest difference 0.
36. 236.9 against 224.9, both outside: ok, `BT_rear_tune.csv`.
37. The rule waits for #491; starts from 15 % only if the build holds it: ok, #491's body says the same.

### planning/active/task_plan.md, "Decided at the gate"
38. Keep 15 %, asked because two papers read two Idaho studies so: ok, matches the recorded answer.
39. Round 2 then found the curve (row 1332); the owner had not seen it; it is in the register and write-up: ok. "The final report" is still to be written.

### research/README.md
40. `habitat_literature.md` cell, bull trout's three: ok. 41. 17 species codes: ok, counted.
42. `baseline_anchoring.md` cell, nearer on the minimal network and further on #92's: ok.

### research/baseline_anchoring.md
43. Verified date: ok. 44. Issues list: ok.
45. The baseline moves gradient only: ok. 46. Retuned with every score the control's; both starts pick the same rule: ok, logs.
47. Minimal row, four cells: ok. 48. #92's row, four cells: ok.
49. "Does not make the start matter less": ok. 50. Nearer, still two parts; on #92's nothing before, two now: ok (`rec_moved_allowed` 2, 2, 0, 2).
51. What 15 % buys is a reason: ok. 52. The size start is a placeholder: ok.
53. The new pick is the same on both readings, the old was not: ok.
54. Both starts outside (224.9/77.4, 236.9/81.9), every region rule on MAD: ok, 241 of 241. The flow versions are outside too (177.1, 179.8), which the sentence does not claim.
55. 1.96 SE picks: ok. 56. Log names: ok, all exist. 57. Rule unchanged, #491: ok.

### research/flow_requirements.md, research/thermal_requirements.md
58. 1,332 rows on 2026-12-28: ok; 429 flow rows recounted, none of them changed by the branch.
59. 300 of 1,332: ok, recounted.

### research/habitat_literature.md
60. Header, 1,332 rows and dates: ok. 61. Issues: ok. 62. Retune logs: ok.
63. Species counts (CH 297, BT 205, CO 174, ST 163, GR 145, RB 88, WCT 66): ok, recounted.
64. Checked on v0.117.1 and run `20261103_0838`: ok.
65. What `link` holds: ok. 66. The start chose two parts of the published rule: ok, size and gradient.
67. What we asked: ok. 68. Standing as for chinook: ok, defined above.
69. Gradient cell, for: ok, rows 95, 190, 1312, 1316. 70. Against, lower: ok, rows 1321, 1330, 1332, 487, 1323. 71. Against, higher: ok, rows 1324, 98, 99, 1156.
72. Width cell: ok, rows 105, 1317, 1319, 1315, 1314, 1320, 1311. 73. MAD cell: ok, row 124; `link`'s `habitat_discharge.md` conversion read.
74. No source recorded; 10 % the nearest: ok. 75. Neither study states a limit, the figures differ: ok.
76. Six reaches steeper than 10 %, empty; six from about 11 to 16 %: ok by the rows.
77. Isaak's reason: ok. 78. About 2 % of juvenile sites above it: ok, row 487.
79. Studies do not agree: ok. 80. Montana and Glacier, less often: ok, rows 1313 and 1325. 81. Boise, no difference: ok, rows 1316 and 1318.
82. Peak near 5 %, near zero at 10 %, few sites above 8 %: ok, Fig. 2.3 (the third panel, the generalized linear model, is about 0.1 at 10 %). 83. A later model dropped gradient: ok, p. 158 read.
84. Why 15 %: ok. 85. The case for 10 %: ok. 86. The owner weighed it, the curve came after: ok.
87. Wetted against modelled channel: ok. 88. 2 m does not translate: ok. 89. The Morice 1.5 m: ok. 90. Porter low, not empty: ok, rows 108 and 474. 91. Summer flow 0.0057: ok, row 122.
92. Changing the start changes no score: ok. 93. 241 rules, all MAD, 10.49 to 30 %: ok, recomputed. 94. "Behind" defined: ok.
95. Minimal row: ok. 96. #92's row: ok.
97. Width and flow starts pick alike: ok. 98. The new pick admits every stream the published one does: ok (lower floor, steeper limit). 99. Further on the older network: ok.
100. "The start still chooses ... as it kept the 10.49 %": **finding 5**.
101. Neither start accepted on the published network: ok. 102. The case is the literature's: ok.
103. The published rule stays: ok. 104. Not a finding that they stop at 15 %: ok. 105. Nothing on spawning or rivers: ok.
106. Catch reads lower above 10.49 %: ok, `bt_rear_use_curve.csv` (0.66, 0.52, 0.28, 0.56 against 0.77 to 1.24 on core).
107. 19 rows read, bar row 124: ok, 19 in the plan's list. 108. Every quote stands: ok, gate log 1,332 rows, 1,272 verified and 60 `none`.
109. Rows corrected: ok, exactly the nine rows that differ from `origin/main`. 110. Rows 1311 to 1332 and their sources: ok.
111. Bitterroot 1 to 15.6 %: ok, row 1312. 112. Dunham and Chandler relay Dunham and Rieman, any bull trout: ok, row 105.

### research/habitat_weights.md
113. "None of these ... #544 later read one": ok in itself; **finding 4** for the heading above it, **finding 3** for the header.
114. The curve and the later model: ok, rows 1332 and 1327. 115. Four more studies, two and two: ok, rows 1313, 1325, 1316, 1318.

### research/tuning/blocks/bull_trout_rearing.yml and the generated page
116. Read date and issue list: ok. 117. "Not every source points that way ...": ok. 118. Isaak's cut and Trotter's and Bustard and Schell's steepest above `link`'s: ok (15, 22.5, 14.5).
119. The register proposes the cut: ok. 120. From it, a steeper limit and lower floor; rule stays: ok. 121. Three row md5s: ok, the generator's test passes.
122. Page, issue list: ok. 123. Prior paragraph: ok, equals the block. 124. "holds 3 rows": ok. 125-127. The three register rows: ok. 128. "Where the gradient limit belongs": ok. 129-131. Provenance md5s of register, rows and block: ok, `test-tuning-report.R` 228 expectations, 0 failed.

### tests/testthat/test-baselines-register.R
132. Comment, spawning waits on redd evidence: ok. 133. One row per rearing part, none for spawning: ok. 134. Refusal of each value `link` does not hold: ok, ran on 2 rows. 135. Refusal of a spawning and an access row: ok, both arms ran. 136. Comment on Washington's 20 %: ok, rows 1163 and 1324. Whole file: 50 expectations, 0 failed, 0 skipped, with `../link`.

**Total: 136 items; 5 findings touching items 25 to 28, 100 and 113.**

### Copies of changed facts elsewhere
- 10.49 % as the published and `default` limit: `habitat_thresholds_tuned.md`, `field_gradient.md`, `minimal_network_tuning.md`, `tuning/README.md`, `vignettes/tuning-outcomes.Rmd`. Agree, since nothing published moved.
- "The register holds no row": `tuning/bull_trout_spawning.md`:23. Still true.
- Row total: `ip_models.md`:7 and `stream_temperature.md`:156 say 1,304. Each is pinned to a run or commit, so still true.
- Rows 482 to 489 "unchanged": `habitat_weights.md`:17. Stale, finding 3.
- "No use curve in the literature": `habitat_weights.md`:79. Stale, finding 4.
- Morice 1 to 14.5 %: `vignettes/tuning-outcomes.Rmd`:148. Agrees.
- 2 m from Dunham and Chandler: `habitat_literature.md`, the page and the register. Agree.
- `bull_trout_juveniles.md` and `bull_trout_forms.md`: state no gradient or width limit.
- Issues #491, #139 and #544: their lines on 15 % and the picks agree with the logs.

## Checked for private text
Home paths, host names, logins, ports and credentials in the branch's added prose, and the repo's public sweep over the tree and commits: none found.

## Not verified
- Rieman and McIntyre Fig. 3, Dunham and Rieman Fig. 8 and Isaak Appendix S1 Fig. 1 were taken from the rows and round 2's renders, not rendered again.
- The full test suite and the page generator itself were not run; the two test files above were.
