# Review round 4 (closing enumeration): branch diff for #547

## Checklist read

- `code-check-python.md`: in full (11 of 11 sections).
- `code-check.md`: the prose of all 14 H3s under "Mechanisms", table rows skipped. No other section read.
- `code-check-r.md`, `code-check-shell.md`, `code-check-spatial.md`: no section read (no code in the diff).

Index, diff and changed files read from file.

## The set

Built by construction. Part (a): the three bull trout notes of `inst/method/baselines.csv` split at every sentence and clause that cites something, old ones included; the `NEWS.md` bullet; every sentence of "Bull trout rearing's baselines" and of the "Rearing gradient" bullet in `research/habitat_literature.md`, with the file's other changed lines; the changed passage of `research/habitat_weights.md`; the changed lines of the tuning page. Each is paired with the row or source it cites, and the row's full note was read. Part (b), marked "(changed)": the sentences of the last commit, read against the source as well. Parkinson and Haas 1996 was read whole (its 13 numbered pages), Ziller 1992, Isaak et al. 2022 and Al-Chokhachy et al. 2010 at the pages cited, and Ripley et al. 2005 from CrossRef. The quoted sentences of the Boise, Bitterroot, Glacier and Morice sources were also found in their PDFs. Part (c): each subject that two or more files weigh.

91 pairs in (a) and (b), 18 in (c), 109 in all. Line numbers are the file's; pages are printed pages.

| # | where | sentence | row or source | verdict | evidence |
|---|---|---|---|---|---|
| 1 | baselines.csv:14 (gradient) | link records no source for 0.1049 | link; own statement | holds | same as habitat_literature.md:176; no source row claims one |
| 2 | baselines.csv:14 (gradient) | network cut at 15 % because under 1 % of species occurrences were steeper; slopes of another network | 95 | holds | quote, and note: a cut, no species named; "species occurrences" keeps that |
| 3 | baselines.csv:14 (gradient) | reared to 14.5 % in the Morice | 190 | holds | Bustard and Schell p. 106, 33 locations, 1 to 14.5 % |
| 4 | baselines.csv:14 (gradient) | found to 15.6 % in Montana | 1312 | holds | p. 1058, "1.0% to 15.6%" |
| 5 | baselines.csv:14 (gradient) | found to about 16 % in Idaho | 1316 | holds | note, Fig. 8 render |
| 6 | baselines.csv:14 (gradient) | cut kept in 2022, on patches from the same network | 1336 | holds | Isaak 2022 p. 5: patches "developed previously by Isaak et al. (2015)" |
| 7 | baselines.csv:14 (gradient) | occupancy falls with mean slope, not near zero at 10 % | 1338 | holds | Fig. 2e rendered: about 0.2 to over 0.9 at 10 % |
| 8 | baselines.csv:14 (gradient) | 56 BC sites, picked as good habitat, presence not related to gradient | 1333 | holds | p. 7 and p. 10. The gradients not being printed is left to the row; the caution that weakens the test is in the sentence |
| 9 | baselines.csv:14 (gradient) | two papers read the Idaho studies as rare or absent above 10 % | 1321, 1330 | holds | Hagen p. 17 "generally limited"; Rich p. 1060 "rarely occupied" |
| 10 | baselines.csv:14 (gradient) | the earlier plots none above it, though the later, which includes its patches, does | 1318, 1316 | **finding 1** | true of the figures, but both rows quote "not related to" or "not significant", and the note never says so |
| 11 | baselines.csv:14 (gradient) | Northwest Territories curve nears zero at 10 %, where the models did poorly | 1332 | holds | note; author's caution kept |
| 12 | baselines.csv:14 (gradient) | steeper reaches held them less often in the Bitterroot | 1313 | holds | p. 1058; odds ratio 0.20 |
| 13 | baselines.csv:14 (gradient) | ... in Glacier National Park | 1325 | holds | p. 17, "negatively associated with gradient" |
| 14 | baselines.csv:14 (gradient) | ... in the Kakwa, from an abstract (changed in the last commit) | 1345 | holds | CrossRef abstract: "negatively related to ... reach slope". The list of three is now the three held studies that found this; its opposite half is finding 1 |
| 15 | baselines.csv:14 (gradient) | link's test took the steps to 13.49 % and not the one to 14.49 %, both species together | link habitat_scoring.md step 5 | holds | verdict table: take, take, keep (n < 10) or refuse |
| 16 | baselines.csv:14 (gradient) | about 95 % of Isaak's juvenile sites at 12 % or less | 487 | holds | note, 0.95 at 12 % |
| 17 | baselines.csv:14 (gradient) | the Morice mean is 3.2 % | 190 (cited earlier in the note) | holds | p. 106 |
| 18 | baselines.csv:14 (gradient) | adfluvial production in Arrow Lakes tributaries at 7 % or less | 1323 | holds | p. 17; form named |
| 19 | baselines.csv:14 (gradient) | BC catch falls above 10.49 % | data/bt_rear_use_curve.csv | holds | raw rate 0.143 at 8 to 10.49 %, then 0.106, 0.090, 0.045, 0.103 |
| 20 | baselines.csv:14 (gradient) | 20 % in Washington's manual | 1324 | holds | p. 10-7 |
| 21 | baselines.csv:14 (gradient) | sightings to 22.5, 23 and 30 % | 98, 99, 1156 | holds | values as coded; the last is a personal communication, which the row says |
| 22 | baselines.csv:14 (gradient) | the first read from map profiles (row 1335 has that study's own figures) (changed) | 98, 1335 | holds | Trotter's reading of Ziller's Figs. 2 and 3; no figure is now picked, and row 1335 holds all three (Table 4 p. 26, p. 18, Table 1) |
| 23 | baselines.csv:14 (gradient) | written 0.15, not 0.1549 | 95 | holds | cut is ">15%" |
| 24 | baselines.csv:15 (width) | no source gives a limit as link measures width | 105, 107, 1317, 1319, 1340 | holds | each is wetted or untyped |
| 25 | baselines.csv:15 (width) | trout called rare at about 1 m wetted and under | 107 | holds | p. 2542 quote; "trout", as both species |
| 26 | baselines.csv:15 (width) | not found under 2 m wetted in the Boise basin | 105, 1317, 1319 | holds | p. 651 "only in streams >2 m"; p. 292 "none in reaches less than 2 m wide" |
| 27 | baselines.csv:15 (width) | Montana: less likely under 2 m, found from 1.0 m wetted | 1315, 1314 | holds | p. 1058; the woody debris exception is in the row and points the same way as "found from 1.0 m" |
| 28 | baselines.csv:15 (width) | a wetted width is narrower than its channel | own statement | holds | agrees with habitat_literature.md:211 |
| 29 | baselines.csv:15 (width) | narrowest of 33 Morice rearing sites 1.5 m | 1311 | holds | p. 106 |
| 30 | baselines.csv:15 (width) | on record at 1.5 m near the Boise basin | 1320 | holds | p. 292; "near" is the row's within 100 km |
| 31 | baselines.csv:15 (width) | Kakwa: more often in wider streams, less abundant in them, from an abstract | 1346 | holds | abstract: occurrence positive with wetted width, abundance negative with stream width |
| 32 | baselines.csv:15 (width) | (the BC width clause, cut in the last commit) | 1334 | holds | nothing left that cites it; the register no longer uses a test that is silent on narrow streams. habitat_literature.md:216 keeps it with its limit |
| 33 | baselines.csv:15 (width) | BC model rates under 3.05 m bankfull low, not absent | 108, 474 | holds | p. 67; LOW class |
| 34 | baselines.csv:16 (flow) | no source gives a MAD limit | 124 | holds | search row; no new row carries one |
| 35 | baselines.csv:16 (flow) | 1.5 m floor restated as flow, median MAD of segments about that wide | link habitat_discharge.md | holds | its rule: median within 0.1 m of the minimum, floored to two figures |
| 36 | baselines.csv:16 (flow) | stands or falls with the width row | own statement | holds | follows from the above |
| 37 | baselines.csv:16 (flow) | nearest is the 0.0057 m3/s summer flow, again in 2022, not a MAD | 122, 1339 | holds | Isaak 2022 p. 5, criterion 2 |
| 38 | NEWS.md:3 | read against five more sources, none of the values moves | register against origin/main | holds | field compare: only `note` differs, in three rows |
| 39 | NEWS.md:3 | width and flow stay placeholders | register standing | holds | both `placeholder` |
| 40 | NEWS.md:3 | 56 BC sites, picked as good habitat: temperature, not gradient or width (changed) | 1333, 1334 | holds | p. 7; p. 10 caution now in the sentence. It says nothing of narrow streams |
| 41 | NEWS.md:3 | Kakwa: less often on steeper reaches | 1345 | holds | abstract; one result set against one, so both sides are given |
| 42 | NEWS.md:3 | 15 % still in use by its authors in 2022, same network, no second source | 1336 | holds | p. 5 |
| 43 | NEWS.md:3 | 14 more rows | evidence table | holds | 1,332 to 1,346 |
| 44 | habitat_literature.md:4-5 | section checked 2026-12-29, 1,346 rows | evidence table | holds | counted |
| 45 | habitat_literature.md:15 | 17 species codes, CH 297, BT 219, CO 174, ST 163, GR 145, RB 88, WCT 66 | evidence table | holds | counted, all agree |
| 46 | habitat_literature.md:158-159 | seven more sources sought, no value moved | 124; register | holds | four whole, two abstracts, one not had |
| 47 | habitat_literature.md:161-164 | link holds 10.49 %, 1.5 m, 0.021 m3/s; the start chose two parts of the pick | baseline_anchoring.md | holds | repick log: size and gradient |
| 48 | habitat_literature.md:173 | table, gradient, for: 15 % cut; 14.5, 15.6, about 16 % | 95, 190, 1312, 1316 | holds | as the register |
| 49 | habitat_literature.md:173 | table, gradient, against lower | 1321, 1330, 1332, 487, 1323; link step 5 | holds | each true; the comparisons with and without fish, and the two Idaho nulls, are in the text at 186-194 |
| 50 | habitat_literature.md:173 | table, gradient, against higher | 1324, 98, 99, 1156 | holds | values as coded; the 22.5 % is qualified at 204-206 |
| 51 | habitat_literature.md:174 | table, width | 105, 1317, 1319, 1315, 1314, 1320, 1311 | holds | as the register |
| 52 | habitat_literature.md:175 | table, flow: no source; the width floor restated | 124 | holds | as the register |
| 53 | habitat_literature.md:177-178 | two papers read two Idaho studies so; neither states a limit | 1321, 1330, 1316, 1318 | holds | row 1321's note |
| 54 | habitat_literature.md:178-180 | earlier plots none in its six reaches above 10 %; later adds 35 patches to 46, six reaches at 11 to 16 % | 1318, 1316, 1321 | holds | notes; the null follows at 187-188 |
| 55 | habitat_literature.md:180-182 | the 15 % cut and its reason; about 2 % of juvenile sites above it | 95, 487 | holds | 0.98 at 15 % |
| 56 | habitat_literature.md:182-183 | cut kept in 2022, same evidence, not a second source | 1336 | holds | p. 5 |
| 57 | habitat_literature.md:183-184 | 2022 model falls with slope, not to near zero at 10 % | 1338 | holds | Table 3, Fig. 2e |
| 58 | habitat_literature.md:186-187 | less often on steeper reaches in the Bitterroot, Glacier, Kakwa | 1313, 1325, 1345 | holds | as above; abstract status is given at 246 |
| 59 | habitat_literature.md:187-188 | no difference in the two Boise papers | 1316, 1318 | holds | p. 648 "not related to stream gradient"; p. 292 "not significant in any of the analyses at the reach scale" |
| 60 | habitat_literature.md:188-189 | nor at 56 BC sites, where temperature did; picked as good habitat, so a weak test | 1333 | holds | pp. 2, 7, 10 |
| 61 | habitat_literature.md:189-191 | review lists five, three among those above; the two it adds split | 1343 | holds | Table 1, p. 469: Grad negative in Watson, Rich, Ripley; ns in Dunham and Rieman, Dunham et al. 2003 |
| 62 | habitat_literature.md:191-192 | its own reaches average about 2 %, nothing on a steep limit | 1341 | holds | p. 465, lowest reach under 3 % |
| 63 | habitat_literature.md:192-194 | Northwest Territories: peak near 5 %, near zero at 10 %, models poor at 8 to 10 %; later model drops gradient | 1332, 1327 | holds | both notes |
| 64 | habitat_literature.md:196-202 | link's test: 0.60, 0.71, then 8 against about 25; 0.49 and 0.40 without the Babine | link step 5, bands.csv | holds | recomputed: 0.604, 0.713, 8 found; 0.489, 0.397 |
| 65 | habitat_literature.md:204-206 | the 22.5 % is uncertain; 2 to 5 % by eye, headwaters 5 to 20 %, mean 6 to 9 % | 98, 1335 | holds | Ziller p. 26 Table 4, p. 18, Table 1 |
| 66 | habitat_literature.md:208-210 | 15 % because found between 10 and 16 % in three places; the case for 10 % is that few are above it | 190, 1312, 1316 | holds | rows |
| 67 | habitat_literature.md:212-213 | 2 m sources measure the wetted stream; link's width is the channel | 105, 1317, 1319, 1315 | holds | rows (row 106 gives no type; unchanged sentence) |
| 68 | habitat_literature.md:213-214 | the Morice record is a rearing channel, not a stop | 1311 | holds | note: "not a stated limit" |
| 69 | habitat_literature.md:214-215 | Porter: under about 3 m bankfull low, not empty | 108, 474 | holds | p. 67 |
| 70 | habitat_literature.md:215-216 | Kakwa: more often in wider streams, less abundant in them | 1346 | holds | abstract |
| 71 | habitat_literature.md:216-217 | no relation with width at 56 BC sites, widths not given, so silent on narrow streams (changed) | 1334 | holds | the whole report read: both widths measured (p. 2), no value printed |
| 72 | habitat_literature.md:217 | nearest flow limit 0.0057 m3/s, not a MAD | 122, 1339 | holds | p. 5 |
| 73 | habitat_literature.md:219-233 | what the start changes: 241 rules, all by MAD, 10.49 to 30 %; four picks; 224.9 and 236.9 behind | BT_rear_tune.csv; 20261228 repick log | holds | region recounted; every figure in the table is the log's |
| 74 | habitat_literature.md:235-239 | not a finding that bull trout stop at 15 %; own catch left out | data/bt_rear_use_curve.csv | holds | rates as above |
| 75 | habitat_literature.md:241-245 | rows checked and corrected; 1311 to 1332 new for #544 | evidence table | holds | the list is #544's own (unchanged) |
| 76 | habitat_literature.md:245-246 | rows 1333 to 1346: four read whole, Ripley from its abstract | 1333 to 1346 | holds | citation keys and quote_source per row |
| 77 | habitat_literature.md:246-248 | Rodtka's abstract silent; Watson and Hillman known through 99, 1343, 1344, 106 | 99, 106, 1343, 1344 | holds | row 106 lists it in cited_source |
| 78 | habitat_literature.md:263 | Rearing gradient: Morice 1 to 14.5 %, mean 3.2 %, n = 33 | 190 | holds | p. 106 |
| 79 | habitat_literature.md:263-264 | Isaak cut at 15 %, under 1 % above | 95 | holds | quote |
| 80 | habitat_literature.md:264-265 | Bitterroot streams with bull trout span 1 to 15.6 % | 1312 | holds | p. 1058; what the same page says of steeper reaches is in finding 2 |
| 81 | habitat_literature.md:265 | Porter: catch highest in steeper streams | 102 | holds | quote |
| 82 | habitat_literature.md:265-266 | 56 BC sites, picked as good habitat: temperature, not gradient or width (changed) | 1333, 1334 | **finding 2** | true by itself; as the only new study in the bullet it gives one side of what the branch read |
| 83 | habitat_weights.md:17-18 | notes of rows 482 and 486 revised again on 2026-12-29 | 482, 486 | holds | field compare; 487 unchanged |
| 84 | habitat_weights.md:80-88 | no reach-scale curve when read; what the store held instead | 482 to 489 | holds | row 486's note says the same |
| 85 | habitat_weights.md:88-90 | Mochnacz curve, models poor, later model drops gradient | 1332, 1327 | holds | notes |
| 86 | habitat_weights.md:90-93 | other papers split: less often in Montana, Glacier, Kakwa (abstract alone) | 1313, 1325, 1345 | holds | rows |
| 87 | habitat_weights.md:93-95 | no difference in the Boise basin, or at 56 BC sites picked as good habitat (changed) | 1318, 1316, 1333 | holds | both sides given; the caution is in the sentence |
| 88 | habitat_weights.md:95-97 | tree on 660 reaches averaging about 2 % splits at 1.5 % in one branch, nothing on steep reaches | 1341 | holds | p. 473 |
| 89 | tuning/bull_trout_rearing.md:3 | issue list | block | holds | generator test passes |
| 90 | tuning/bull_trout_rearing.md:161 (changed) | md5 of the register rows | baselines.csv | holds | test-tuning-report.R, 228 expectations, none failed |
| 91 | tuning/bull_trout_rearing.md:165-166 | md5 of six evidence rows and of the block | 95, 98, 105, 107, 124, 190 | holds | same test |

Part (c), passages in different files on the same evidence:

| # | subject | where | verdict | evidence |
|---|---|---|---|---|
| 92 | BC null on gradient | register, habitat_literature 188 and 265, habitat_weights 94, NEWS, rows 482 and 486 | holds | all say no relation; the site selection is in all four prose files |
| 93 | BC null on width | habitat_literature 216 and 266, NEWS; not in the register | holds | silence is not a contradiction; none uses it against a width floor |
| 94 | Kakwa, gradient | register, habitat_literature 186, habitat_weights 92, NEWS | holds | same direction; abstract named in three of the four files |
| 95 | Kakwa, width | register, habitat_literature 215 | holds | same two halves |
| 96 | The two Boise papers, gradient | register against habitat_literature 187, habitat_weights 93, rows 482 and 486 | **finding 1** | four places say no effect; the register says only what was plotted above 10 % |
| 97 | Bitterroot and Glacier, gradient | register, habitat_literature 186 and 264, habitat_weights 91 | **finding 2** | the bullet at 264 gives the Bitterroot span and not the effect |
| 98 | Northwest Territories curve | register, habitat_literature 173 and 192, habitat_weights 88, rows 486 and 1332 | holds | same caution in the text of each; the table cell omits it, its text follows |
| 99 | The 2022 cut and model | register, habitat_literature 182, NEWS, rows 482 and 1336 to 1339 | holds | "same network", no second source, everywhere |
| 100 | The 2010 review on gradient | habitat_literature 189, rows 99 and 1343; no longer in the register | holds | habitat_weights and the register do not claim a full list |
| 101 | The review's own tree | habitat_literature 191, habitat_weights 95, rows 482 and 486 | holds | all say nothing on a steep limit |
| 102 | Ziller's figures | register, habitat_literature 204, rows 98, 116, 1335, the tuning page | holds | the register points to row 1335, whose figures are the ones in 204 to 206 |
| 103 | Steep sightings | register, habitat_literature 173 | holds | same rows, same top value |
| 104 | link's held-out test | register, habitat_literature 173 and 196 | holds | same steps; both species named in each |
| 105 | Isaak's juvenile curve | register, habitat_literature 173 and 182, habitat_weights 83 | holds | 0.95 at 12 %, 0.98 at 15 % |
| 106 | 2 m wetted and the 1.5 m records | register, habitat_literature 174 and 212, the tuning page | holds | same limits, same exceptions |
| 107 | Flow | register, habitat_literature 175 and 217, NEWS, row 124, the tuning page | holds | no MAD limit; summer flow is not a MAD |
| 108 | What moved | NEWS, habitat_literature 158, register | holds | nothing |
| 109 | A use curve | habitat_weights 80, rows 486 and 1332 | holds | one, from outside BC |

4 of the 109 pairs carry a finding, as two findings.

## Findings

- **[severity: fragile]** `inst/method/baselines.csv:14` (BT `rear_gradient_max` note) — the note cites the two Idaho studies for how steep a reach bull trout were found in, and for a lower limit, and never says that both tested gradient and found no relation. Inside an earlier fix: round 1's fix added the list of studies that found fewer bull trout on steeper reaches, and left out the held studies that did not.
  - Under "Against it, toward a lower limit" the note says two papers read the Idaho studies as bull trout rare or absent above 10 %, and that the earlier plots none above it (row 1318), though the later does (row 1316). It then lists three places where steeper reaches held bull trout less often (rows 1313, 1325, 1345).
  - Row 1316's quote is "Occurrence of bull trout in stream reaches was not related to stream gradient" (Dunham and Rieman 1999, p. 648). Row 1318's is "We found bull trout throughout the range of gradients. Gradient was not significant in any of the analyses at the reach scale" (Rieman and McIntyre 1995, p. 292). Both were found in the PDFs.
  - On `origin/main` the note listed no such comparisons. Now it gives three with an effect, and one without (the BC sites, with a caution). A reader comes away believing that the only study finding no relation is that weak one, and that the Idaho work points to a lower limit.
  - `research/habitat_literature.md:187-188`, `research/habitat_weights.md:93-94` and the notes of rows 482 and 486 all say gradient made no difference in the Boise basin.
  - Smallest correction: after "though the later, which includes its patches, does (row 1316)", add ", and neither found presence related to gradient".
  - **Rule:** `code-check.md` "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** `research/habitat_literature.md:265-266` ("Rearing gradient" bullet) — the branch added the BC result to this summary and not the opposite one it read at the same time. The sentence is inside an earlier fix (round 3 added its caution); the one-sidedness came with the sentence.
  - The bullet now gives two results on how bull trout respond to gradient: catch highest in steeper streams (Porter 2008), and no relation at the BC sites. It cites Rich 2003 for the 1 to 15.6 % span alone, though the same page reports that bull trout were less likely on steeper reaches (row 1313, scaled odds ratio 0.20 for 5 percentage points). The Kakwa (row 1345) and Glacier National Park (row 1325) are not mentioned.
  - Read alone, the bullet leaves the impression that no study found fewer bull trout on steeper reaches. Three held here did, and lines 186-187 of the same file say so. This is the lesser of the two findings, because the full account is in the section above it.
  - Smallest correction: end the bullet with "Three studies found them less often on steeper reaches (rows 1313, 1325, 1345).", or cut the added sentence, which line 188 already carries.
  - **Rule:** `code-check.md` "A guard's scope, escape hatches, and remedies"

## Pre-existing, not this branch

- `inst/method/baselines.csv:14`: link's held-out test is given for bull trout and Dolly Varden together. `research/habitat_literature.md:198-202` adds that without the two Babine groups the first two steps fall under the test's bar, so for bull trout alone it settles nothing. The note names the pooling and not that result. The sentence is unchanged by this branch and nothing here made it wrong.

## Checked beside the set

- The four fixes of the last commit hold against their sources: the review's survey is out of the gradient note, the note points to row 1335 for Ziller's figures, the BC width clause is out of the register and carries its limit in the literature file, and the site-selection caution is in `NEWS.md`, `research/habitat_weights.md` and the bullet.
- `inst/method/baselines.csv` against the merge base: only `note` differs, in the three bull trout rows. No value, source list, purpose or standing moved. In the evidence table only the notes of rows 98, 99, 116, 124, 482, 486 and 547 differ, and 14 rows were added.
- `test-baselines-register.R`, `test-checks-register.R`, `test-data-dir.R`, `test-literature.R`, `test-literature_verify.R`, `test-settings-register.R`, `test-tuning-report.R` and `test-vignette-data.R`: no failure or error; 3 skips, all in the last.
- `origin/main` has no commit this branch lacks.
- Private text: the repository's own sweep was run on the tree and on the branch's commit messages. No hits. It searches for client and project identifiers, host names, ports and logins, credential paths, local paths and private repository links.
