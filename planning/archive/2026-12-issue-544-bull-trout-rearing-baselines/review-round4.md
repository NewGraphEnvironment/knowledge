# Review round 4 (#544): every sentence the fix commits changed, at `e50452c9`

## Checklist read
- `code-check-python.md`: in full.
- `code-check.md`: the prose of the 14 H3s under "Mechanisms" (table rows skipped, lines cut at 900 characters), "Documentation Staleness" and "Extracted PDF text carries corrupted glyphs, and a tolerant parser turns them into wrong numbers"; the other 22 H3 not read.
- `code-check-r.md`, `code-check-shell.md`, `code-check-spatial.md`: no section read; this population holds no R, shell or spatial code.
- index, diff and changed files read from file.

## Findings

- **[severity: bug]** research/habitat_literature.md:189-192 and planning/active/link_proposal_draft.md:21 — "Bull trout used the streams added from 10.49 to 13.49 % at 0.60 to 0.71 of their rate" is not what `link`'s test counted. It counted bull trout and Dolly Varden records together, at any life stage, and the two steps pass its rule only because of the two Babine groups, whose records are nearly all Dolly Varden. So "That supports going past 10.49 %" says more than the test does for bull trout. Round 3 wrote these sentences.
  - What was counted, `link` v0.117.1: `research/habitat_scoring.md`, "Observations are the validator's: the #290 pooling ... All stages count"; `data-raw/logs/habitat_score_284/stamp_score.txt`, "12 WSG x species pairs pooled (BT<-DV)".
  - The Babine records: this repo's `bcfishobs_fdis_match.csv` (the published evidence) holds 1 bull trout record in BABL and 31 in BABR. The test counts 105 and 263 core locations there, and 11 and 9 in the three steps. `link`'s `research/species_pooling.md` gives Dolly Varden as 86 to 100 % of the Skeena's char records in every decade.
  - What it does to the result, from the same log's `bands.csv` (held out, stage `any`; all eight groups reproduce 0.60, 0.71 and 0.32):

    | step | found, 8 groups | ratio | found without BABL and BABR | ratio |
    |---|---|---|---|---|
    | 10.49 to 12.49 % | 46 | 0.60 | 37 | 0.49 |
    | 12.49 to 13.49 % | 21 | 0.71 | 12 | 0.40 |
    | 13.49 to 14.49 % | 8 | 0.32 | 6 | 0.22 |

    The test's rule takes a step at 0.5 or more, so on the six other groups neither step is taken. These ratios are this review's arithmetic, not `link`'s; `link` also gives elevation-adjusted ones (0.75, 0.89, 0.40), which could not be recomputed here.
  - Limits: `link` pools the two on purpose, because inland juveniles cannot be told apart in the field, and its own text says "bull trout turn up". That is a reason to say the records are pooled, not to drop the test.
  - Why it matters: it is offered to the owner and to `link` as BC evidence for going past 10.49 %, the point the 10 % reading contests. The draft's bullet above it does separate bull trout (12.5 %) from the two pooled (13.1 %), so a reader takes this one as bull trout alone.
  - Copies of the same fact: inst/method/baselines.csv:14 ("link's held-out test in BC took the steps ..."), research/habitat_literature.md:172 (the table cell), planning/active/findings.md:132-133 ("it supports going past 10.49 %"), planning/active/task_plan.md:18-19 ("which supports 13.49 % and not 14.49 %"). They name no species, so they need the qualifier, not a rewrite.
  - Fix: "Bull trout and Dolly Varden records, counted together at any life stage, turned up in the streams added from 10.49 to 13.49 % at 0.60 to 0.71 of their rate ...; without the two Babine groups, where nearly all are Dolly Varden, both fall just under the test's bar of 0.5 (0.49 and 0.40)". Then "for the two together it supports going past 10.49 %, and it stops short of 15 %". Rerun the page after the register edit (it pins the register's md5), and re-point the draft's two links.
  - **Rule:** code-check.md "A proxy is not the property"

- **[severity: fragile]** research/habitat_literature.md:222-224 — "Where our own records caught bull trout is left out of the case, because the tuning scores the same visits" is no longer true of the section. Round 3 put `link`'s test into the table's "for and against" cell (line 172) and gave it a paragraph (189-192). That test is where BC fish records sit, and many of them are the tuning's own visits.
  - Evidence: of the 3,069 bull trout records in the test's eight groups, 1,251 (41 %) match an FDIS visit (`bcfishobs_fdis_match.csv`, classes `one` and `many`). Seven of the eight groups are among the 76 the published rule was scored on (`data/thresholds_groups.csv`; not CLRH).
  - Why it matters: the paragraph tells a reader the case is independent of the tuning's records, and one of its lines is not. The register does not make this claim; it names both and cites neither as a source.
  - Fix: "Our use curve is left out of the case ...; `link`'s test, above, shares about four in ten of its bull trout records with those visits, so it is named and not cited as a source."
  - **Rule:** code-check.md "Documentation Staleness"

## Enumeration

"ok" means the evidence named was read for this round and agrees. Fig. = read from a render.

### data/literature_evidence.csv
1. Row 95, "a cut in the network, not a test"; no species named for the 1 %: ok, Isaak p. 2542 and Appendix S1 p. 1.
2. Row 95, S1 reads the cut from Fig. 1, three trout apart: ok, S1 p. 1.
3. Row 482, −0.166 per percentage point, 0.85x the odds: ok, exp(−0.166) = 0.847.
4. Row 482, 1313 and 1325 negative: ok, Rich p. 1058 (0.20), D'Angelo p. 17 and Table 10.
5. Row 482, 1316 and 1318 no effect, "the first includes the second's patches": ok, Dunham and Rieman p. 643.
6. Row 482, 1332 and 1327 read both ways: ok, Mochnacz pp. 55 and 158.
7. Row 486, what #28 searched: unchanged.
8. Row 486, "five papers this search did not read": ok, Rich, D'Angelo, Dunham and Rieman, Rieman and McIntyre 1995, Mochnacz (#28 read the 1993 paper).
9. Row 486, two found fewer on steeper reaches: ok.
10. Row 486, two on one Idaho basin, the later including the earlier's patches, no effect: ok, p. 643; p. 648; p. 292.
11. Row 486, curve peaks near 5 %, near zero at 10 %: ok, Fig. 2.3A.
12. Row 486, "where its author says the models did poorly": ok, pp. 51-52, "none of the models did particularly well predicting occupancy in these areas" (8-10 %).
13. Row 486, gradient dropped from the best model in chapter 4: ok, p. 158.
14. Row 487, "the surveys compiled include those of 1316 and 1318": ok, S1 p. 1 names both papers among the 4,608 surveys.
15. Row 1311, the 33 locations, narrowest channel 1.5 m: ok, Bustard and Schell p. 106.
16. Row 1311, Dolly Varden from 0.3 m wide (p. 111), survey of the 33 not said: ok.
17. Row 1313, scaled odds ratio 0.20 (0.08 to 0.52), four models all with width and woody debris: ok, Tables 1 and 2.
18. Row 1313, "at least a 92 %" is 1/0.52; 0.52 is a 48 % fall: ok, p. 1058.
19. Row 1315, bound blank; 3.29 (1.50 to 7.23): ok, Table 2.
20. Row 1316, 72 reaches within occupied patches: ok, p. 648.
21. Row 1316, 46 patches with 35 more (p. 643), not independent: ok.
22. Row 1316, present to about 16 %: ok, Fig. 8 (about 16.4).
23. Row 1316, Hagen cites it for 10 %, which it does not state: ok, all gradient passages read.
24. Row 1318, tested on 85 reaches and on 46 within occupied patches (Table 1, p. 291): ok, table rendered.
25. Row 1318, sampled to nearly 14 %: ok, p. 292.
26. Row 1318, Fig. 3 plots bull trout to 10 % and none in six steeper reaches: ok, six open circles above 10, highest solid at 10.
27. Row 1318, caption says occupied patches only, about 85 plotted, so some of the six may lie elsewhere: ok, far more than 48 circles.
28. Row 1318, two later papers read 10 % from it: ok, Hagen pp. 8 and 17, Rich p. 1060.
29. Row 1318, any size: ok.
30. Row 1320, under 150 mm, within 100 km, so juveniles: ok, p. 288 text.
31. Row 1320, two sites at about 1.5 m on Fig. 2: ok, Fig. 2 rendered (p. 289), two solid circles at about 1.6 m.
32. Row 1321, neither original states 10 % or found a relation: ok.
33. Row 1321, "the later study includes the earlier one's patches": ok.
34. Row 1321, earlier plots none above 10 %, later plots six from about 11 to 16 %: ok, Fig. 3 and Fig. 8 (11.5, 11.8, 12.8, 14.5, 14.5, 16.4).
35. Row 1321, also on p. 8: ok.
36. Row 1323, "it appears that"; the report uses 7 % at pp. 23 and 25; residents by order only: ok, pp. 17, 23, 25.
37. Row 1325, 79 reaches, 10 with bull trout (p. 14), 45 to 224 mm: ok.
38. Row 1325, −4.602 (SE 1.922), log10 (p. 11), Table 10 p. 48: ok.
39. Row 1326, 3.006 (SE 2.000); model without width as plausible; density fell with width (10 reaches, 19 fish): ok, p. 17.
40. Row 1327, 98 of 411 sites, 0.7 to 13.8 %, not in the best model: ok, pp. 157, 158, 176.
41. Row 1327, chapter 2 gives 3 to 7 % and gradient the strongest influence: ok, pp. 47 and 55.
42. Row 1330, the sentence, "rarely", both readings of it; Montana to 15.6 %: ok, pp. 1060 and 1058.
43. Row 1331, same sentence for width, type not given, Montana from 1.0 m: ok.
44. Row 1332, gradient and its square in all five top models: ok, p. 47.
45. Row 1332, 0.9 near 5 %, half near 8.4 %, near zero at 10 %: ok, Fig. 2.3A.
46. Row 1332, few sites above 8 %, interval from zero to over 0.8: ok, Fig. 2.3A.
47. Row 1332, none did particularly well at 8 to 10 % (pp. 51-52): ok.
48. Row 1332, chapter 4 does not keep gradient: ok.
49. Fields since `origin/main`: notes of 95, 99, 105, 122, 124, 482, 486, 487, `cited_source` of 106, nothing else; 1,332 rows: ok, compared field by field.

### inst/method/baselines.csv
50. Gradient, `link` records no source: ok, `link` `habitat_thresholds.md`, "The current 0.1049 has no source".
51. Isaak's cut, under 1 % of species occurrences: ok, row 95.
52. 14.5, 15.6 and about 16 %: ok, rows 190, 1312, 1316.
53. Two papers read rare or absent above 10 %: ok, rows 1321 and 1330.
54. "The earlier plots none above it, though the later, which includes its patches, does": ok.
55. Northwest Territories nears zero at 10 %, models did poorly: ok, row 1332.
56. "link's held-out test in BC took the steps from 10.49 to 13.49 % and not the one to 14.49 %": true as worded (verdict.csv, take, take, keep); says no species, **first finding** (copy).
57. 95 % at 12 %, Morice mean 3.2 %, Arrow Lakes 7 %: ok, rows 487, 190, 1323.
58. BC catch falls above 10.49 %: ok, habitat_weights.md's table (0.76 to 0.66 to 0.52).
59. Higher: 20, 22.5, 23, 30 %: ok, rows 1324, 98, 99, 1156.
60. Width note, 2 m wetted not found or less likely, 1.0 and 1.5 m found, 3.05 m bankfull low: ok, rows 105, 107, 108, 474, 1311, 1314, 1315, 1317, 1319, 1320.
61. MAD note: ok, rows 122 and 124.

### research/habitat_literature.md
62. Table, gradient, for: ok, as 51 and 52.
63. Table, gradient, against (10 %, the fitted curve, 12 %, 7 %): ok.
64. Table, "did not take the step from 13.49 to 14.49 %": true as worded; **first finding** (copy), **second** (it is now in the case).
65. Table, against, higher: ok.
66. Table, width cell: ok, as 60.
67. 10 % would be written 10.49 %; two papers: ok.
68. "Neither study states a limit": ok.
69. "The earlier plots no bull trout in its six reaches steeper than 10 %": ok.
70. "The later, which adds 35 patches to the earlier one's 46, plots them in six reaches from about 11 to 16 %": ok, p. 643 and Fig. 8.
71. Isaak left out reaches over 15 %, a line to keep nearly every record; 2 % above: ok, rows 95 and 487.
72. Fewer in the Bitterroot and Glacier: ok.
73. "No difference in the two Boise basin papers": ok.
74. Northwest Territories: peak, near zero, poor at 8 to 10 %, later model without gradient: ok.
75. "link's own test on eight groups held out from its calibration reads both ways": ok, eight groups outside the 55.
76. "Bull trout used the streams added ... at 0.60 to 0.71 of their rate": **first finding**.
77. "8 sightings where about 25 were expected": number ok (8; 24.8); species, **first finding**.
78. "That supports going past 10.49 % and stops short of 15 %": **first finding**.
79. Proposed because found between 10 and 16 % in three places: ok.
80. "The case for 10 % is that few are found above it": ok.
81. Owner kept 15 %; the curve "and link's test were read after that": ok, findings.md rounds 2 and 3.
82. Size paragraph (wetted against modelled channel; Morice 1.5 m; Porter; Isaak's flow): ok.
83. 241 rules, all on MAD, 10.49 to 30 %; the two-row table: ok, repick log (65.3, 30.6, 0.6, 39.8 and SEs).
84. "On both networks the pick keeps the 15 % it began with": ok, both `g<=0.15`.
85. "On the published network it had kept the 10.49 % before": ok, and `g<=0.3` on the other.
86. "There neither start is among the rules the records accept" (224.9, SE 77.4; 236.9, SE 81.9): ok.
87. "Not a finding", "published rule does not change": ok.
88. "Where our own records caught bull trout is left out of the case": **second finding**.
89. Rows checked: the list of corrected rows and "1311 to 1332 are new", three papers and six sources: ok, field compare and key count.

### research/habitat_weights.md
90. "None of their values has changed since 2026-10-02; the notes of 482, 486 and 487 were revised": ok, rows 482 to 489 compared with that date's table.
91. Item 5's bold answer: ok.
92. Mochnacz sentence: ok, row 1332.
93. "A later model in the same thesis does not keep gradient": ok.
94. "Four more papers tested reach gradient and split", the Boise pair last: ok.

### research/baseline_anchoring.md, research/tuning, NEWS.md, counts
95. "What 15 % buys is a reason for the gradient"; the size is still a placeholder: ok.
96. Page block, prior, "Not every source points that way ...": ok, rows 1321, 1330, 1332.
97. Page block, `left_open`, the cut, Trotter's and Bustard's steepest above link's: ok, 15, 22.5, 14.5.
98. Page block, header dates: ok.
99. The page against a fresh run, register pin included: ok, `test-tuning-report.R` 29 blocks and `test-baselines-register.R` 12, none failed or skipped.
100. NEWS bullet: 10 to 16 % in three places, two papers, the curve, widths wetted, no MAD, the picks, 22 rows: ok. It does not name `link`'s test, so the findings do not reach it.
101. 1,332 rows in `flow_requirements.md` and `thermal_requirements.md`: ok.

### planning/active/link_proposal_draft.md
102. For 15 %: ok.
103. Two papers; neither states it; "the second, which includes the first's patches": ok.
104. Northwest Territories, models did poorly: ok.
105. "Isaak et al.'s cut ... 95 % of the juvenile sites in their data": ok, row 487.
106. "Hagen 2008 also puts adfluvial production ... at 7 % or less": ok, p. 17.
107. 12.5 % for bull trout, 13.1 % pooled, all life stages: ok, `link` `habitat_thresholds.md` table (0.125, 0.131).
108. "link's own held-out test ... bull trout used the streams added": **first finding**.
109. "So both steps were taken. The step from 13.49 to 14.49 % was not": ok, verdict.csv.
110. "That supports going past 10.49 % and stops short of 15 %": **first finding**.
111. Higher; width and MAD; the retune's numbers: ok.
112. The two links name `bb801446`, whose two files are HEAD's: ok; they go stale with any fix.

### planning/active/task_plan.md
113. "15 % stands beside a 10 % reading (owner, 2026-12-28)": ok, matches the recorded answer.
114. The curve the owner had not seen; `link`'s test "supports 13.49 % and not 14.49 %": true of the pooled records; **first finding** (copy).

Total: 114 statements; 6 carry the first finding outright or as its number (76, 77, 78, 108, 110, and 114 as a copy), 56 and 64 are copies that need its qualifier, 88 is the second.
