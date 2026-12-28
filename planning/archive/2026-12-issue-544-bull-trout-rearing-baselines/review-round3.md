# Review round 3 (#544): the evidence rows and the three bull trout baselines

Population: data rows 95, 99, 105, 106, 122, 124, 482, 486, 487 and 1311 to 1332 of `data/literature_evidence.csv` (every changed field and note sentence), and every sentence of the three BT rows of `inst/method/baselines.csv`.

## Checklist read
- `code-check-python.md`: in full.
- `code-check.md`: the prose of the 14 H3s under "Mechanisms" (table rows and evidence blocks skipped), "Documentation Staleness", "An assertion that matches an interpolated value cannot see the claim around it", and all six H3s under "Spreadsheets and PDFs"; the other 17 H3 not read.
- `code-check-r.md`: "CSV whitespace: `trim_ws` and `strip.white` do not do what the name suggests", "readr crashes R on a byte its declared encoding does not define"; the other 137 not read.
- `code-check-shell.md` (78) and `code-check-spatial.md` (103): headings only; this population is two CSV files.
- index, diff and changed files read from file.

## Findings

- **[severity: bug]** data/literature_evidence.csv:1319 (row 1318) — the note gives the wrong population for the test and for the figure. It opens "Reaches within occupied patches (29 of 48 held bull trout, p. 291)" and then says Fig. 3 plots "none in the six steeper reaches", so the six read as reaches in patches that hold bull trout. Fig. 3 holds more reaches than that, and the six empty ones may lie in patches with no bull trout at all. Rounds 1 and 2 each touched or re-read this note and kept the population.
  - Evidence: Rieman and McIntyre 1995 p. 291, Table 1. Gradient was tested twice, on all reaches (N = 85, P = 0.536) and on reaches within occupied patches (N = 46, P = 0.830). The row's quote, "not significant in any of the analyses at the reach scale", covers both.
  - Evidence: Fig. 3 (p. 290), rendered at 350 dpi. I count 28 solid and 57 open circles, 85 in all, which is Table 1's N for all reaches. A script counting only the clean, unbroken open circles finds over 40. The text allows 19 empty reaches in occupied patches (48 less 29). So the figure plots every reach, and its own caption ("limited to reaches within occupied patches") does not fit it.
  - Why it matters: this figure is the one piece of Idaho data on the "against 15 %" side (baselines.csv:14, "one of those studies plots none above it (row 1318)"; research/habitat_literature.md:178). An empty steep reach in a patch with no bull trout says little about gradient. The counts above 10 % (none present, six empty) are right.
  - Fix: "Tested on all 85 reaches and on the 46 within occupied patches (Table 1, p. 291); not significant on either. ... Fig. 3 plots bull trout to 10 % and none in the six steeper reaches; its caption says occupied patches only, but it plots about 85 reaches, so some of the six may be in patches with no bull trout."
  - **Rule:** code-check.md "One fact derived twice"

- **[severity: fragile]** data/literature_evidence.csv:483 (row 482), :487 (row 486), :1317 (row 1316), :1319 (row 1318), :1322 (row 1321); inst/method/baselines.csv:14 — the two Idaho papers are counted and contrasted as two studies, and nothing says the later one contains the earlier one's reaches.
  - Evidence: Dunham and Rieman 1999 p. 643: "we combined data from the original 46 habitat patches considered by Rieman and McIntyre (1995) with data from an additional 35 patches". The earlier paper's points reappear in the later Fig. 8 (13.4 m at 0.9 %, 9.4 m at 1.2 %, 10 m at 3.5 and 5 %, 5.1 m at 9.8 %, 2.7 m at 10 %).
  - What this changes: row 486 counts "five studies", of which "two found no effect"; those two share reaches. Row 1321's "Their figures differ" reads as two samples in conflict. It is one sample and the same sample enlarged: the six occupied reaches above 10 % are not in the earlier figure, so they come from the added sampling. The register's note puts the smaller sample on the "against" side and the larger on the "for" side.
  - Same class: Isaak et al. 2015 Appendix S1 (p. 1) names both papers among the surveys its juvenile bull trout locations were compiled from. So the 15 % cut (row 95), the 95 % at 12 % (row 487) and "about 16 % in Idaho" (row 1316) are not separate lines either. The table already says this where it knows it: row 485's note ends "so the two are not independent".
  - Why it matters: it bears on how the 10 % reading was weighed. It weakens that reading rather than the 15 %, so it does not reopen the decision.
  - Fix: in row 1316 (or 1318), "Includes the 46 patches of Rieman and McIntyre 1995 (data row 1318) and 35 more (p. 643), so the two are not independent". In rows 482, 486 and 1321 and in the register, say the later sample includes the earlier. In row 487, say the database includes both papers. Sibling copies in research/habitat_literature.md:177-179 and 184-185, and research/habitat_weights.md item 5.
  - **Rule:** none

- **[severity: fragile]** data/literature_evidence.csv:1333 (row 1332), and its copy in inst/method/baselines.csv:14 — "near zero at 10 %" leaves out the author's own statement that the model does badly there. Round 2 added the row.
  - Evidence: Mochnacz 2021 pp. 51-52, on "the upper boundary of the stream gradient sampling dimension (8-10%)": large intervals from "low occupancy and small sample size", and "Consequently, none of the models did particularly well predicting occupancy in these areas". Also, chapter 2's sites run to 13.8 % (Table 2.1, p. 64) while Fig. 2.3 stops near 10.4 %, so the curve shows nothing for the steepest sites.
  - Why it matters: the note gives the wide interval as our reading of the figure. The source says it outright, and more strongly, for the exact range the register quotes as evidence against 15 %.
  - Fix: add "the author says none of the models predicted occupancy well at 8 to 10 % (pp. 51-52)" to row 1332. The register's "with few sites that steep" can stand if the row carries it.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

## Checked and right, worth knowing
- **Row 1325, not a finding.** D'Angelo's Tables 14 and 15 give every reach. The ten with bull trout run from 0.87 to 4.25 %, and only three of the 79 reaches are steeper than 7.5 % (9.78, 25 and 38.5 %). So its negative effect says little about 10 to 15 %. The note's "a graded effect, not a limit" is true.
- **Row 1316 and "six reaches from about 11 to 16 %".** Solid circles above 10 % were located in the page's own bitmap at 11.5, 11.8, 12.7, 14.4, 14.4 and 16.3 %. Six is right. Fig. 8 also plots more than the 72 reaches the text gives.
- **Fields.** All 1,332 rows have 20 fields, no carriage returns, a final newline. Each text quote is on its stated page. `test-baselines-register.R` passes (50).
- **Private text.** No home path, login, host, credential or client in the population (those kinds searched).

## Not verified
- Row 124: the store searches, the "173 PDFs", the "three passages" and the web searches (round 1 found the collection now lists 174).
- Rows 108 and 474 were read as rows, not against Porter et al. 2008.

## Enumeration

Each line: the sentence or field, the verdict, the evidence. "Row" is the data row.

**Row 95**
1. "A cut in the stream network, not a test of where juvenile BT stop." True. p. 2542.
2. "The paper names no species for the 1 %." True. p. 2542, "species occurrences".
3. "Appendix S1 reads the cut from Fig. 1, which plots small cutthroat, juvenile bull trout and brook trout apart (row 487)." True. S1 p. 1, figure read.

**Row 99**
4. "Relayed by Trotter, who gives no life stage or size." True. p. 30.
5. "Not in link#284." Unchanged.

**Row 105**
6. "Occurrence of any bull trout in reaches within occupied cold-water patches, not of juveniles alone." True. p. 26; original p. 646, "any individuals".
7. "The original is data row 1317." True.

**Row 106**
8. `cited_source` gains Zurstadt 2000. True. p. 3 lists it last.

**Row 122**
9. "Average summer flow from a hydrologic model (p. 2542), not mean annual discharge, so no model parameter is set." True. Variable infiltration capacity model.
10. "Applies to bull trout and cutthroat natal habitat." Unchanged.

**Row 124**
11. "Same search as spawn_mad_min, and #544's ..." Not verified (above).
12. "The only bull trout flow cut-off found is Isaak et al. 2015's ... (data row 122), which is not mean annual discharge." The row pointer and value are right; "only" rests on 11.

**Row 482**
13. "Fitted effects of reach gradient on BT occurrence are rows 1313 and 1325, which are negative." True. Rich Table 2 (-0.32); D'Angelo Table 10 (-4.602).
14. "Rows 1316 and 1318 (Boise basin, Idaho) found no effect." True as written; shared reaches, finding 2.
15. "Rows 1332 and 1327 (Northwest Territories) read both ways." True. pp. 55 and 158.

**Row 486**
16. "Since #544, five studies this search did not read tested presence and absence against reach gradient." Five papers, yes; two share reaches, finding 2.
17. "Two found fewer bull trout on steeper reaches (1313, 1325)." True.
18. "Two found no effect (1316, 1318)." Finding 2.
19. "One gives a fitted curve that peaks near 5 % and falls to near zero at 10 % in one chapter (1332)." The reading is right; finding 3.
20. "... and drops gradient from its best model in another (1327)." True. p. 158.

**Row 487**
21. "0.63 at 6 %, 0.84 at 9 %, 0.95 at 12 % and 0.98 at 15 %, where the figure ends." True, read again.
22. "About 2 % of juvenile BT sites are steeper than the 15 % cut, against the <1 % the paper gives for the species' records." True.
23. "Use only: no absences or available stream ..." and the page note. Unchanged, true. What the database was built from is not said, finding 2.

**Row 1311**
24. Fields: 1.5 to 53 m, `range`, `dist`, p. 106. True.
25. "The sentence after data row 190's quote: the same 33 locations." True.
26. "The narrowest channel among them, not a stated limit." True.
27. "Narrower channels were probably fished: Dolly Varden sampled from 0.3 m wide in two inventories of what look like the same drainages (p. 111)." True. Bustard 1997a is Thautil, 1999a is Gosnell.
28. "It does not say which survey the 33 come from." True.
29. "Width type not stated beyond 'channel'." True.

**Row 1312**
30. Fields: 1.0 to 15.6 %, p. 1058. True.
31. "The 67 of 112 first- to fourth-order streams ... one lowermost study reach per stream; median 5.6 %." True. pp. 1055, 1057, 1058. Presence was from up to three reaches, 66 of 67 first in the lowermost.
32. "Any bull trout, not juveniles alone." True.
33. "Fig. 3 plots streams sampled to about 20 %, with bull trout in one of the four steeper than 15 %." True. Present 15.6; absent 16.0, 16.5 and 20.2.

**Row 1313**
34. Fields: `qual`, no value. True.
35. "Presence and absence in 112 streams, logistic regression." True.
36. "Scaled odds ratio 0.20 (0.08 to 0.52), averaged over four models that all carry width and woody debris (Tables 1 and 2)." True. The four with weight over an eighth of 0.49.
37. "'At least a 92% (1/0.52)' is the CI's upper end inverted, and 0.52 is a 48 % fall in the odds." True.
38. "A graded effect, not a limit." True.

**Row 1314**
39. Fields: 1.0 to 6.8 m wetted. True.
40. "The same 67 streams as row 1312; median 3.1 m." True.
41. "Any bull trout, not juveniles alone." True.
42. "Not a limit: see the next row for the narrow streams." True.

**Row 1315**
43. Fields: 2 m wetted, bound blank, `ocr`. True.
44. "Less likely, not absent (from 1.0 m, row 1314)." True.
45. "Scaled odds ratio 3.29, 95 % CI 1.50 to 7.23, averaged over four models, Table 2." True.
46. "The text layer reads '<' as ','." True.

**Row 1316**
47. Fields and quote, p. 648. True.
48. "72 reaches within occupied patches." True. p. 648.
49. "Fig. 8 (p. 651) shows bull trout present to about 16 %." True, 16.3 %.
50. "Hagen 2008 cites this paper for a 10 % limit (row 1321), which it does not state." True, whole paper searched.
51. "Any bull trout, not juveniles alone." True. The shared 46 patches are not said, finding 2.

**Row 1317**
52. Fields: 2 m wetted, `min`, p. 651. True.
53. "The original behind data row 105." True.
54. "Wetted width at late-summer base flow, averaged over a reach (p. 646)." True.
55. "Any bull trout, not juveniles alone." True.
56. "The text layer reads '>' as '.'." True.

**Row 1318**
57. Fields and quote, p. 292. True.
58. "Reaches within occupied patches (29 of 48 held bull trout, p. 291), sampled to nearly 14 % mean gradient." **Wrong population**, finding 1.
59. "The text and its own figure disagree: Fig. 3 plots bull trout to 10 % and none in the six steeper reaches." Counts right (10.4, 10.8, 11.0, 13.5, 13.8, 13.8 empty); whose reaches they are is finding 1.
60. "Two later papers read a 10 % limit from it (1321, 1330), which it does not state." True.
61. "Bull trout of any size (p. 289)." True.

**Row 1319**
62. Fields: 2 m wetted, `min`. True. Wetted width, p. 290.
63. "Reaches sampled from 1.0 m to about 14 m mean width." True.
64. "'very small streams may be unsuitable' (p. 292)." Verbatim.
65. "Bull trout of any size (p. 289). The next row is their own exception." True.

**Row 1320**
66. Fields: 1.5 m, bound blank, region within 100 km of the basin. True. pp. 288, 292.
67. "From unpublished records of bull trout under 150 mm (Fig. 2, p. 289), so juveniles, unlike row 1319." True.
68. "Fig. 2 plots two sites at about 1.5 m." True, two solid circles.
69. "Narrower than any reach that held bull trout in the 1993 sample." True, narrowest about 2.0 m.
70. "An observation, not a limit ...; the width type is not stated." True.
71. "The text layer splits the number." True ("1 .5-m-wide").

**Row 1321**
72. Fields: 10 %, `max`, `expert`, p. 17, both papers cited. True.
73. "Neither original states a 10 % limit, and neither found a relation with gradient." True.
74. "Their figures differ: ... no bull trout above 10 % ... six reaches from about 11 to 16 %." Counts right; the overlap is not said, finding 2.
75. "Rich et al. read the two papers as this report does (row 1330)." True.
76. "Also on p. 8." True.

**Row 1322**
77. Fields: 2 m, no type. True.
78. "The originals' 2 m (1317, 1319)." True.
79. "Page 8 says wetted width; this sentence gives no type." True.

**Row 1323**
80. Fields: 7 %, `max`, adfluvial, p. 17. True.
81. "Where adfluvial bull trout are produced ... in one dam unit, introduced by 'it appears that'." True.
82. "The report uses this limit, not the 10 %, to judge which inundated reaches could have been habitat (pp. 23, 25)." True; also p. 38.
83. "Stream-resident populations are named apart, by stream order only." True, orders 4 and 5.

**Row 1324**
84. Fields: 20 %, `max`, p. 10-7. True.
85. "The rearing half of data row 1163's passage." True.
86. "The manual's own limit, with no study cited for it; it covers resident trout and Dolly Varden too." True. The two studies on p. 7-4 are for passage.
87. "Also on p. 2-7." True.

**Row 1325**
88. Fields and quote, p. 17. True.
89. "79 reaches, bull trout detected in 10 (p. 14), all juveniles (45 to 224 mm)." True; Table 15 agrees.
90. "Coefficient -4.602 (SE 1.922) in the best model (Table 10, p. 48); log10-transformed (p. 11), so per tenfold change." True.
91. "A graded effect, not a limit." True.

**Row 1326**
92. "Width's coefficient is 3.006 (SE 2.000) per tenfold change, and a model without it was as plausible." True. Table 9, 0.23 apart.
93. "Where present their density fell with width (10 reaches, 19 fish), so size reads both ways here." True. p. 17, Table 12.
94. "No limit given." True.

**Row 1327**
95. Fields: 2 to 6 %, `optimum`, p. 157. True.
96. "98 of 411 sites held juveniles." True.
97. "Sampled from 0.7 to 13.8 % (Table 4.1, p. 176), in streams already cut at 15 % (p. 146), and gradient was not in the best model (p. 158)." True.
98. "Chapter 2 gives 3 to 7 % (p. 47) and found gradient the strongest influence (row 1332)." True. p. 55.
99. "The contributing areas are 1 to 30 km2; no width or flow is given." True; no stream width in the thesis.

**Row 1328**
100. Fields: 0.5 to 2 %, p. 34. True.
101. "13 index sites in the Wigwam, White and Skookumchuck Rivers, none steeper than about 2 % (Fig. 11, p. 33), where density rose with gradient (r2 0.75, p 0.0001)." True, steepest about 1.8 %.
102. "2 % is the top of what was sampled, not a limit. Also on p. ii." True.

**Row 1329**
103. Fields: 2 to 4 %, p. 43. True.
104. "The bull trout half of row 1306. ... the B3 type's gradient class, not measured ...; 'ideal' is the author's judgement." True. p. 39.

**Row 1330**
105. Fields: 10 %, `max`, `expert`, p. 1060. True.
106. "The authors' reading of the two Idaho papers, the same as row 1321's. Neither states 10 %." True.
107. "'Rarely', not never; can also be read as streams both narrow and steep." True.
108. "In their own Montana streams bull trout were found to 15.6 %. Any bull trout." True.

**Row 1331**
109. Fields: 2 m, no type. True.
110. "The two Idaho papers' 2 m, which measured wetted width. This sentence gives no type." True.
111. "In their own Montana streams ... from 1.0 m wetted (row 1314)." True.

**Row 1332**
112. Fields and quote, p. 55. True.
113. "Chapter 2 (2014-2015 sites; gradient and its square are in all five top models, p. 47)." True.
114. "About 0.9 near 5 %, half that near 8.4 % and near zero at 10 %." True, panel A read again (half near 8.3 to 8.4).
115. "Few sites are above 8 %, so the 95 % interval there runs from zero to over 0.8." True; the author's own caveat is missing, finding 3.
116. "The nearest thing held to a rearing curve by reach gradient, from one northern watershed." True among the rows read.
117. "Chapter 4's larger model does not keep gradient (row 1327)." True.

**Baseline, BT rear_gradient_max**
118. "Replaces 0.1049." True at link v0.117.1. "For which link records no source": not checked here.
119. "Isaak et al. cut their network at 15 % because under 1 % of species occurrences were steeper (row 95; the slopes are of another stream network)." True.
120. "Reared to 14.5 % in the Morice (190), found to 15.6 % in Montana (1312) and about 16 % in Idaho (1316)." True.
121. "Two papers read the Idaho studies as bull trout rare or absent above 10 % (1321, 1330)." True.
122. "One of those studies plots none above it (1318)." True; findings 1 and 2.
123. "Fitted juvenile occupancy in one Northwest Territories watershed nears zero at 10 %, with few sites that steep (1332)." True; finding 3.
124. "About 95 % of Isaak's juvenile sites are at 12 % or less (487), the Morice mean is 3.2 %." True.
125. "Adfluvial production in the Arrow Lakes tributaries is put at 7 % or less (1323)." True.
126. "Catch in BC falls above 10.49 % (data/bt_rear_use_curve.csv, #28)." True. Raw rate 0.143 at 8 to 10.49 %, then 0.106, 0.090, 0.045 and 0.103.
127. "20 % in Washington's manual (1324) and sightings to 22.5, 23 and 30 % (98, 99, 1156)." True.
128. "Written 0.15, not 0.1549: the source's cut is at 15 %." True.

**Baseline, BT rear_channel_width_min**
129. "No source gives a limit as link measures width." True of the rows cited.
130. "Trout are called rare at about 1 m wetted and under (107)." True.
131. "Not found under 2 m wetted in the Boise basin (105, 1317, 1319)." True of 1317 and 1319; row 105 relays it as "very unlikely".
132. "In Montana less likely under 2 m but found from 1.0 m wetted (1314, 1315)." True.
133. "A wetted width is narrower than its channel." True.
134. "Narrowest channel among 33 rearing sites in the Morice was 1.5 m (1311), and bull trout are on record at 1.5 m near the Boise basin (1320)." True.
135. "A BC model rates streams under 3.05 m bankfull low, not absent (108, 474)." Matches the rows.

**Baseline, BT rear_mad_min**
136. "No source gives a MAD limit (row 124)." Matches row 124.
137. "link's 1.5 m width floor restated as flow, the median MAD of modelled segments about that wide." True. link's research/habitat_discharge.md: within 0.1 m of 1.5 m, median 0.0214.
138. "The nearest source is Isaak et al.'s summer flow of 0.0057 m3/s (122), which is not a MAD." True.

Total: 138 lines. Four carry findings on their own words or population (14, 18, 58, 59); six more need the added facts (16, 19, 23, 51, 74, 115), with their copies in 122 and 123. Two could not be checked (11, 12).
