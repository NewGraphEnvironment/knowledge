# Review round 3 (enumeration): branch diff for #547

## Checklist read

- `code-check-python.md`: in full (11 of 11 sections).
- `code-check.md`: the prose of all 14 H3s under "Mechanisms", table rows skipped; also "Percent-encode a URL at construction, not at consumption", "Bare `y`, `n`, `on`, `off`, `yes`, `no` are booleans in YAML 1.1", "Documentation Staleness", "An assertion that matches an interpolated value cannot see the claim around it" (its opening), "Extracted PDF text carries corrupted glyphs, and a tolerant parser turns them into wrong numbers". 20 of its 39 H3s not read.
- `code-check-r.md`: "Read-back shape must match write-back shape", "CSV whitespace: `trim_ws` and `strip.white` do not do what the name suggests". 140 of 142 not read (no R code in the diff).
- `code-check-shell.md`: no section read, 79 not read (no shell in the diff).
- `code-check-spatial.md`: no section read, 103 not read (no spatial code in the diff).

Index, diff and changed files read from file.

## The set

Built by construction. Part (a) is every sentence and coded-field group in the changed text: each changed note split at its sentences and compared with its old text, each new row's fields, quote and note, and each changed line of prose. Part (b) is every copy of a changed fact found by searching `research/`, `inst/`, `vignettes/`, `data/*.csv`, `NEWS.md`, `README.md` and `CLAUDE.md` for the row counts, the new row numbers, the seven sources' names and keys, and statements of what is not known, held or read. A field compare of the evidence table, the register and the additions file with `origin/main` closed the list of changed rows: 98, 99, 116, 124, 482, 486, 547 and 1333 to 1346; register rows 13 to 15; additions rows 19 to 23. `planning/` and `scripts/logs/` text is not in the set.

163 members. Pages are printed pages.

| # | where | claim | verdict | evidence |
|---|---|---|---|---|
| 1 | evidence row 98 note | four headwater streams, bull-trout-only last-fish reaches, mostly under 190 mm; Trotter read the values from Ziller's graphs (unchanged) | holds | Trotter p. 10, footnote 6 and the passage at "I obtained reach gradient values" |
| 2 | evidence row 98 note | Ziller's profiles, from a render, give about these slopes at the uppermost catches | holds | Figs. 2 and 3 rendered: about 7 to 10 % Boulder, 11 to 17 % Brownsworth, 21 % Deming, 20 to 29 % Leonard, by which side of the catch is read |
| 3 | evidence row 98 note | his by-eye class for bull-trout-only sections is 4-5 % | holds | Table 4, p. 26, "steep (4-5%)" under 100% |
| 4 | evidence row 98 note | his text and elevations are steeper than that class | holds | p. 18 "5-20%"; Table 1 gives 6.3, 7.4, 9.3, 9.0 % |
| 5 | evidence row 99 note | Trotter gives no life stage or size (unchanged) | holds | Trotter p. 30, the sentence quoted |
| 6 | evidence row 99 note | Watson and Hillman's paper was not had | holds | planning findings, source table; no copy in the PDF cache or Zotero storage |
| 7 | evidence row 99 note | a review codes it as fewer bull trout on steeper reaches (row 1343) | holds | Al-Chokhachy Table 1, p. 469: "grad (−)" |
| 8 | evidence row 116 note | Ziller found no fish in about 100 m sampled above each limit (p. 20) | holds | p. 20: spot-sampled to where no fish were found, about 100 m sampled past it |
| 9 | evidence row 124 note | seven sought: four read whole, two from abstracts, one not had | holds | planning findings, table; the four PDFs opened, CrossRef abstracts for the two |
| 10 | evidence row 124 note | neither the four nor the two abstracts give a MAD limit | holds | text search of the four: only Parkinson and Haas p. 2 prints mean annual flows, of three rivers; both abstracts read |
| 11 | evidence row 124 note | Isaak et al. 2022 repeats the 2015 summer flow (row 1339) | holds | p. 5, >0.0057 m3/s |
| 12 | evidence row 482 note | row 1345 (Kakwa, abstract) is negative too | holds | CrossRef abstract: occurrence negatively related to reach slope |
| 13 | evidence row 482 note | rows 1316, 1318 and 1333 found no effect | holds | rows opened; Parkinson and Haas p. 7 |
| 14 | evidence row 482 note | rows 1332 and 1327 read both ways (unchanged) | holds | rows opened |
| 15 | evidence row 482 note | row 1341 is one split of a tree on reaches averaging about 2 % | holds | Fig. 3; Fig. 2 render, 1.9 and 2.0 % |
| 16 | evidence row 482 note | the 2022 model gives nearly the same slope effect (row 1338) | holds | -0.164 against -0.166, Table 3 render |
| 17 | evidence row 486 note | the five papers since #544 (unchanged) | holds | rows 1313, 1325, 1316, 1318, 1332 and 1327 opened |
| 18 | evidence row 486 note | "Since #547, three more" papers tested presence and absence against reach gradient | holds | Ripley, Parkinson and Haas, Al-Chokhachy; the last has "presence or absence of bull trout as a class variable", p. 467. The list is of papers read, so the review's two others (row 1343) are outside it |
| 19 | evidence row 486 note | fewer on steeper reaches in the Kakwa (row 1345, abstract only) | holds | abstract |
| 20 | evidence row 486 note | no effect at 56 BC sites (row 1333, no curve) | holds | p. 7; no figure plots gradient |
| 21 | evidence row 486 note | a tree on 660 reaches averaging about 2 %, one branch splitting at 1.5 %, says nothing of a steep limit | holds | p. 473, Figs. 2 and 3 |
| 22 | evidence row 547 note | Parkinson and Haas give no such limit of their own | holds | all 16 pages read: they relay others' limits (p. 1) and state only an overlap of under 2 C |
| 23 | evidence row 547 note | about a week of August or September temperatures, compared as deviations from the average | holds | p. 2 (August 11-18; August 25-September 2); Figs. 3 and 4 captions |
| 24 | evidence row 1333 | coded fields (qual, no value, site, page 7, region of three rivers) | holds | p. 7; vocabulary in R/literature.R; region from p. 2 |
| 25 | evidence row 1333 | quote | holds | p. 7, verbatim; gate status verified_text |
| 26 | evidence row 1333 | 56 sites, 26 with bull trout (Table 1, p. 4), most under 20 cm | holds | 26 + 30 sites, 13 + 13; 38 of 39 and 55 of 65 |
| 27 | evidence row 1333 | site gradient was one of the physical variables (pp. 2-3) | holds | p. 2, "site gradient" |
| 28 | evidence row 1333 | catch rate where present was not related to gradient (abstract) | holds | abstract: "not other physical variables such as gradient and stream width" |
| 29 | evidence row 1333 | the caution: streams chosen to differ, sites picked as good habitat, so weak within a stream | holds | p. 10 |
| 30 | evidence row 1333 | neither the gradients nor their range is printed | holds | all 7 uses of "gradient" read; no value |
| 31 | evidence row 1334 | coded fields and quote | holds | as row 1333; channel_width, no value |
| 32 | evidence row 1334 | both widths measured (p. 2); the page does not say which was tested | holds | p. 2 "wetted stream width", bankfull channel width; p. 7 silent |
| 33 | evidence row 1334 | catch rate not related to stream width (abstract) | holds | abstract |
| 34 | evidence row 1334 | the widths sampled are not printed, so it says nothing of how narrow a stream can be | holds | no width value in the 16 pages |
| 35 | evidence row 1335 | coded fields (range 2-5, dist, reach, resident, p. 26) | holds | Table 4; "primarily resident", p. 18; the range's meaning is stated in the note (accepted) |
| 36 | evidence row 1335 | quote | holds | Table 4, adjacent cells; verified_table |
| 37 | evidence row 1335 | three classes over four streams; 33 sections of about 30 m in the five studied (p. 18) | holds | Table 4 caption; p. 18 |
| 38 | evidence row 1335 | only 4-5 %, with other trout 2-3 %, none 2-3 % | holds | Table 4 columns 100%, 11-86%, 0% |
| 39 | evidence row 1335 | so bull trout held the steeper sections | holds | p. 26: prevalent at "steeper gradients (Table 4)" |
| 40 | evidence row 1335 | one entry per class, not the range over the sections | holds | Table 4 |
| 41 | evidence row 1335 | the largest was 218 mm (p. 23) | holds | p. 23 |
| 42 | evidence row 1335 | the original behind rows 98 and 116; Trotter read Figs. 2 and 3; a render gives about the same | holds | Trotter p. 10; both figures rendered |
| 43 | evidence row 1335 | profile slopes over about 0.4 km from a map, field estimates at the section, not reconciled | holds | p. 18 (0.4 km sections), p. 20 (quadrangles; qualitative estimates) |
| 44 | evidence row 1335 | headwaters put at 5-20 % (p. 18) | holds | p. 18 |
| 45 | evidence row 1335 | Table 1 (p. 20) works out to a mean of 6 to 9 % in the four streams | holds | 125/2.0, 296/4.0, 372/4.0, 360/4.0 km: 6.3, 7.4, 9.3, 9.0 % |
| 46 | evidence row 1335 | no stream width or flow is given | holds | searched: only "small, at low flow", p. 20 |
| 47 | evidence row 1336 | coded fields and quote | holds | p. 5, criterion 3 |
| 48 | evidence row 1336 | same cut as row 95, on the 2015 patches, so not a second source | holds | p. 5: patches "developed previously by Isaak et al. (2015)", downloaded and edited |
| 49 | evidence row 1336 | the reason is wider: spawning habitat, and not too steep to ascend and occupy | holds | p. 5 against row 95's under-1 % reason |
| 50 | evidence row 1336 | rests on field observations and fish records at thousands of sites (p. 5) | holds | p. 5, "our observations during field research", "thousands of stream survey sites" |
| 51 | evidence row 1336 | Appendix S3 (p. S3-1) repeats it | holds | PDF page 27, first page of S3: "reach slopes < 15%" |
| 52 | evidence row 1337 | coded fields and quote | holds | Table 1, p. 9; coded as its sibling, row 96 |
| 53 | evidence row 1337 | mean slope of each of 991 patches, occupied or not; 7.28, 7.31, SD 2.51 | holds | Table 1 and p. 6 |
| 54 | evidence row 1337 | patch averages of reaches cut at 15 %, so the top is the cut | holds | p. 5; maximum 15.0 |
| 55 | evidence row 1338 | coded fields and quote | holds | Table 3, p. 10 |
| 56 | evidence row 1338 | -0.164 per point, SE 0.0420, about 0.85x the odds per 1 % | holds | render of Table 3; exp(-0.164) = 0.849 |
| 57 | evidence row 1338 | minus signs printed, dropped by pdftotext | holds | render against text |
| 58 | evidence row 1338 | among the smallest effects in the model (p. 10) | holds | p. 10: slope and winter high flow "were the smallest" |
| 59 | evidence row 1338 | Fig. 2e at 10 % (90th percentile): about 0.2 to over 0.9 | holds | p. 11 render: red curve 0.18 to 0.95 |
| 60 | evidence row 1338 | nearly the same as row 482, some of the same patches, so not independent | holds | pp. 5-6 |
| 61 | evidence row 1339 | coded fields and quote | holds | p. 5, criterion 2; no parameter, as row 122 |
| 62 | evidence row 1339 | same cut as row 122, a modelled summer flow, not MAD | holds | p. 5; row 122 opened |
| 63 | evidence row 1340 | coded fields and quote | holds | p. 5; as row 107 |
| 64 | evidence row 1340 | a flow threshold equated to about 1 m, not a width measured or tested | holds | p. 5 "roughly equivalent" |
| 65 | evidence row 1340 | resident bull trout appear to use larger channels than cutthroat do (p. 17), no width | holds | p. 17 |
| 66 | evidence row 1341 | coded fields and quote | holds | p. 473 |
| 67 | evidence row 1341 | 660 reaches: 310 in the mapped range, 350 outside within 25 km | holds | p. 472; definition p. 466 |
| 68 | evidence row 1341 | the split is only among 124 with shallow pools, undercut banks, finer substrate; 59 % in the figure, 54 % in the text | holds | Fig. 3 render, n=124 |
| 69 | evidence row 1341 | the whole tree classed 60 % correctly | holds | p. 472 |
| 70 | evidence row 1341 | the lowest reach under 3 % where there was one (p. 465) | holds | p. 465 |
| 71 | evidence row 1341 | both groups averaged about 2 %, so nothing about a steep limit | holds | Fig. 2 render |
| 72 | evidence row 1341 | bull trout of any size and season | holds | occupancy is from state distribution maps, p. 466 |
| 73 | evidence row 1342 | coded fields and quote | holds | Fig. 2 caption, p. 468 |
| 74 | evidence row 1342 | about 6.3 m in range, 4.8 m outside, wide overlap | holds | Fig. 2 render, SD bars to 9.3 and 7.1 |
| 75 | evidence row 1342 | width not in the tree; p. 466 lists neither it nor gradient, so not known if offered | holds | Fig. 3; p. 466 list |
| 76 | evidence row 1342 | only streams over 2 m wetted, citing Dunham and Rieman 1999, so no test of 2 m | holds | p. 466 |
| 77 | evidence row 1342 | any size and season | holds | as row 1341 |
| 78 | evidence row 1343 | coded fields, quote and cited_source | holds | p. 469; five studies named in Table 1's order of result |
| 79 | evidence row 1343 | fewer on steeper reaches in the first three, none in the last two | holds | Table 1 render: −, −, −, ns, ns |
| 80 | evidence row 1343 | it is how Watson and Hillman 1997 is known here; not had | holds | the note goes on to row 99; row 106 only lists it for the 2 m belief |
| 81 | evidence row 1343 | row 99 is a sighting from the same survey | holds | row 99, cited_source |
| 82 | evidence row 1343 | the authors call reach-scale results much less consistent | holds | abstract, "substantially less consistency" |
| 83 | evidence row 1344 | coded fields, quote and cited_source | holds | Table 1 caption, p. 469 |
| 84 | evidence row 1344 | six studies on size: + in the first three, ns in the last three | holds | Table 1 render, Size column: + + + / ns ns ns |
| 85 | evidence row 1344 | how size was measured is not said, no limit given | holds | p. 469 |
| 86 | evidence row 1344 | Rich et al. coded ns though its odds ratio is above 1 (row 1315) | holds | row 1315: 3.29, 1.50 to 7.23 |
| 87 | evidence row 1345 | coded fields and quote | holds | CrossRef abstract; quote_source abstract, no page |
| 88 | evidence row 1345 | abstract only; logistic regression; no effect size or gradients | holds | abstract |
| 89 | evidence row 1345 | abundance also fell with slope | holds | abstract: "negatively related to ... slope" |
| 90 | evidence row 1345 | no size or life stage; a review codes juveniles and adults | holds | Table 1 footnote b |
| 91 | evidence row 1346 | coded fields and quote | holds | as row 1345 |
| 92 | evidence row 1346 | occurrence rose with wetted width, abundance fell with stream width | holds | abstract |
| 93 | evidence row 1346 | both ways, as in Glacier National Park (row 1326) | holds | row 1326 opened |
| 94 | evidence row 1346 | no limit is given | holds | abstract |
| 95 | inst/method/baselines.csv:14 (BT rear_gradient_max note) | Isaak et al. kept the cut in 2022, on patches from the same network (row 1336) | holds | p. 5 |
| 96 | inst/method/baselines.csv:14 (BT rear_gradient_max note) | predicted occupancy falls with mean slope but does not near zero at 10 % (row 1338) | holds | Fig. 2e; lowest about 0.2 |
| 97 | inst/method/baselines.csv:14 (BT rear_gradient_max note) | at 56 BC sites, picked as good habitat, presence was not related to gradient (row 1333) | holds | pp. 7, 10 |
| 98 | inst/method/baselines.csv:14 (BT rear_gradient_max note) | steeper reaches held bull trout less often in the Bitterroot, Glacier and Kakwa (rows 1313, 1325, 1345) | holds | rows and abstract |
| 99 | inst/method/baselines.csv:14 (BT rear_gradient_max note) | ... and a three-state survey known through a review (row 1343) | **finding 1** | row 1343 also codes a study with no relation; the note leaves it out |
| 100 | inst/method/baselines.csv:14 (BT rear_gradient_max note) | rows 98, 99, 1156; "the first read from map profiles" | holds | Trotter p. 10 |
| 101 | inst/method/baselines.csv:14 (BT rear_gradient_max note) | the study's own classes are 2 to 5 % and its elevations give 6 to 9 % (row 1335) | **finding 2** | p. 18's 5-20 % is left out |
| 102 | inst/method/baselines.csv:14 (BT rear_gradient_max note) | the unchanged sentences beside these | holds | rows 95, 190, 1312, 1316, 1318, 1321, 1323, 1324, 1330, 1332, 487 opened; agree |
| 103 | inst/method/baselines.csv:14 (BT rear_gradient_max note) | value, sources, standing unmoved | holds | field compare with origin/main: only note differs in rows 13, 14, 15 |
| 104 | inst/method/baselines.csv:15 (BT rear_channel_width_min note) | no source gives a limit as link measures width | holds | row 1340 is wetted, equated from a flow |
| 105 | inst/method/baselines.csv:15 (BT rear_channel_width_min note) | Kakwa: more often in wider streams, less abundant in them (row 1346, abstract) | holds | abstract |
| 106 | inst/method/baselines.csv:15 (BT rear_channel_width_min note) | width made no difference at 56 BC sites (row 1334) | **finding 3** | row 1334: no width printed, so silent on narrow streams |
| 107 | inst/method/baselines.csv:16 (BT rear_mad_min note) | nearest is the 0.0057 m3/s summer flow (rows 122, 1339), not a MAD | holds | p. 5; row 122 |
| 108 | data/habitat_modelling_additions.csv row 19 | title, authors, 1996, report 51, institution | holds | PDF pp. 1-3 |
| 109 | data/habitat_modelling_additions.csv row 19 | why: gradient and width tested at 56 BC sites; OCR copy | holds | pp. 2, 4, 7 |
| 110 | data/habitat_modelling_additions.csv row 20 | title, author, 1992, pages 18-29, volume and publisher | holds | PDF header and page numbers; Trotter's reference list |
| 111 | data/habitat_modelling_additions.csv row 20 | why: the study behind rows 98 and 116 | holds | both rows' cited_source |
| 112 | data/habitat_modelling_additions.csv row 21 | DOI, 2022 | holds | CrossRef |
| 113 | data/habitat_modelling_additions.csv row 21 | why: patch cuts and slope effect; S3 after the paper | holds | PDF pp. 5, 10, 27 |
| 114 | data/habitat_modelling_additions.csv row 22 | DOI, 2010 | holds | CrossRef |
| 115 | data/habitat_modelling_additions.csv row 22 | why: 660 reaches; what eight reach studies found on gradient and size | holds | p. 469: eight reach studies, five of them on gradient and six on size |
| 116 | data/habitat_modelling_additions.csv row 23 | DOI, 2005, pdf none | holds | CrossRef |
| 117 | data/habitat_modelling_additions.csv row 23 | why: wetted width and slope, Kakwa; abstract only | holds | abstract |
| 118 | data/habitat_modelling_additions.csv (rows 1-18) | older rows unchanged; three columns added | holds | field compare with origin/main: no old column differs |
| 119 | NEWS.md:3 | five more sources read, no starting value moves | holds | register compare |
| 120 | NEWS.md:3 | width and MAD stay placeholders | holds | register standing |
| 121 | NEWS.md:3 | at 56 BC sites bull trout followed temperature and not gradient or width | **finding 4** | the authors' site-selection caution is left out |
| 122 | NEWS.md:3 | Kakwa: less often on steeper reaches | holds | abstract |
| 123 | NEWS.md:3 | the 15 % limit still in use by its authors in 2022, same network, no second source | holds | p. 5 |
| 124 | NEWS.md:3 | 14 more rows | holds | 1,332 to 1,346 |
| 125 | research/README.md:17 | seven more sources sought for #547 moved none; 17 species codes | holds | register; counted |
| 126 | research/habitat_literature.md:4-5 | section checked 2026-12-29, 1,346 rows; #547 listed | holds | counted |
| 127 | research/habitat_literature.md:15 | 17 codes: CH 297, BT 219, CO 174, ST 163, GR 145, RB 88, WCT 66 | holds | counted, all seven agree |
| 128 | research/habitat_literature.md:158-159 | seven more sources sought, no value moved | holds | register |
| 129 | research/habitat_literature.md:173 (table, unchanged) | the gradient row's evidence, and "sightings to 30 %" | holds | rows opened; a summary, no count made stale |
| 130 | research/habitat_literature.md:182-184 | kept the cut in 2022 on the same network, so not a second source | holds | p. 5 |
| 131 | research/habitat_literature.md:182-184 | 2022 model: occupancy falls as a patch steepens, not to near zero at 10 % | holds | Table 3, Fig. 2e |
| 132 | research/habitat_literature.md:186-194 | less often on steeper reaches in the Bitterroot, Glacier, Kakwa | holds | rows 1313, 1325, 1345 |
| 133 | research/habitat_literature.md:186-194 | no difference in the two Boise papers, nor at 56 BC sites, where temperature did | holds | rows 1316, 1318; p. 7 |
| 134 | research/habitat_literature.md:186-194 | the North Thompson and two rivers above Williston Reservoir | holds | p. 2 |
| 135 | research/habitat_literature.md:186-194 | those sites were picked as good habitat, so the test is a weak one | holds | p. 10 |
| 136 | research/habitat_literature.md:186-194 | a 2010 review lists five such studies, three of them above | holds | Table 1: Rich, Ripley, Dunham and Rieman |
| 137 | research/habitat_literature.md:186-194 | the two it adds split: fewer in Watson and Hillman, none in the other | holds | Table 1: −; Dunham et al. 2003, ns |
| 138 | research/habitat_literature.md:186-194 | the review's own reaches average about 2 %, nothing on a steep limit | holds | Fig. 2 render |
| 139 | research/habitat_literature.md:186-194 | the Northwest Territories sentence (reflowed only) | holds | rows 1332, 1327 |
| 140 | research/habitat_literature.md:204-206 | the 22.5 % is uncertain: read from map profiles of four Oregon streams; the study gives several figures | holds | Trotter p. 10; Ziller |
| 141 | research/habitat_literature.md:204-206 | by eye 2 to 5 %, headwaters 5 to 20 %, elevations 6 to 9 % | holds | pp. 26, 18, 20 |
| 142 | research/habitat_literature.md:215-217 | Kakwa: more often in wider streams, less abundant in them (row 1346) | holds | abstract |
| 143 | research/habitat_literature.md:215-217 | width made no difference at the BC sites (row 1334) | **finding 3** | same omission as the register |
| 144 | research/habitat_literature.md:215-217 | nearest flow limit is 0.0057 m3/s (rows 122, 1339), not a MAD | holds | p. 5 |
| 145 | research/habitat_literature.md:245-248 | rows 1333 to 1346 are #547's; four read whole, Ripley from its abstract | holds | table; keys per row |
| 146 | research/habitat_literature.md:245-248 | Rodtka's abstract says nothing of the three values; paper not had | holds | CrossRef abstract: conductivity, detection, occupancy only |
| 147 | research/habitat_literature.md:245-248 | Watson and Hillman not had; known through rows 99, 1343, 1344 and 106 | holds | a search of note, quote and cited_source finds exactly these four rows |
| 148 | research/habitat_literature.md:265-266 | 56 BC sites: presence followed temperature, not gradient or width | holds | p. 7; the caution stands at line 189 of the same file |
| 149 | research/habitat_weights.md:17-18 | rows 482, 486, 487 revised for #544, the first two again for #547 | holds | field compare: 482 and 486 changed, 487 not |
| 150 | research/habitat_weights.md:80 | no curve at reach scale when read, one since, from outside BC (unchanged) | holds | none of the new rows gives a curve |
| 151 | research/habitat_weights.md:90-96 | less often on steeper reaches: rows 1313, 1325, 1345 (abstract alone) | holds | rows and abstract |
| 152 | research/habitat_weights.md:90-96 | no difference in the Boise basin or at 56 BC sites (row 1333) | **finding 4** | same caution left out |
| 153 | research/habitat_weights.md:90-96 | a tree on 660 reaches averaging about 2 % splits at 1.5 % in one branch, nothing about steep reaches | holds | Fig. 3, Fig. 2 |
| 154 | research/flow_requirements.md:7 | 1,346 rows; these rows last changed 2026-12-23; 429 rows | holds | counted: instream_flow 149, depth 99, velocity 181; none changed on the branch |
| 155 | research/thermal_requirements.md:8 | 300 of its 1,346 rows; none changed in value | holds | counted: 220 + 14 + 40 + 26; row 547 changed only its note |
| 156 | research/tuning/blocks/bull_trout_rearing.yml | notes of rows 98 and 124 revised (header) | holds | field compare: of the six rows it cites, only these changed |
| 157 | research/tuning/blocks/bull_trout_rearing.yml | issue list and two row pins | holds | test-tuning-report.R passes, 228 expectations |
| 158 | research/tuning/blocks/bull_trout_rearing.yml | prose on Trotter's 22.5 %, "no floor in mean annual discharge", and "not every source points that way" (unchanged) | holds | rows 98, 124, 1321, 1330, 1332; not made stale |
| 159 | research/tuning/bull_trout_rearing.md | equals a fresh run of the generator | holds | test-tuning-report.R |
| 160 | Other copies searched | rows 110 and 151 cite Ziller 1992 through reviews; no claim that he was not read | holds | both rows opened |
| 161 | Other copies searched | research/bull_trout_*.md, baseline_anchoring.md, the other pages of research/tuning, vignettes, README.md, CLAUDE.md | holds | no statement about the seven sources, no count of papers or rows, nothing made stale |
| 162 | Other copies searched | row 1332's "nearest thing held to a rearing curve by reach gradient" | holds | still true: no new row holds a curve |
| 163 | Other copies searched | "row 1333" to "row 1346" citations outside the changed text | holds | none |

6 of the 163 members carry a finding, as four findings.

## Findings

- **[severity: fragile]** `inst/method/baselines.csv:14` (BT `rear_gradient_max` note) — the note takes one side of row 1343. Inside an earlier fix.
  - It lists "a three-state survey known through a review (row 1343)" among the evidence for a lower limit. The same row codes five studies. Three are already in the register by their own rows, and the review adds two: Watson and Hillman 1997, with fewer bull trout on steeper reaches, and Dunham et al. 2003, with no relation (Al-Chokhachy et al. 2010, Table 1, p. 469, "grad (ns)", read from a render). The note gives the first and is silent on the second.
  - `research/habitat_literature.md:190-191` gives both ("The two it adds split the same way"), so the register and the literature file now say different things about one row.
  - Why it matters: this note is where the evidence for and against 15 % is weighed, and the missing study is on the other side.
  - Smallest correction: after "(row 1343)", add "which also lists one study with no relation".
  - **Rule:** `code-check.md` "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** `inst/method/baselines.csv:14` (same note) — Ziller's figures are given without the one that fits a steep sighting. Inside an earlier fix.
  - The note sets the 22.5 % sighting against "the study's own by-eye classes ... 2 to 5 % and its elevations give a mean of 6 to 9 % (row 1335)". Ziller also puts the headwaters of these streams at "relatively steep gradients (5-20%)" (p. 18). Row 1335 records that, and `research/habitat_literature.md:204-206` gives all three figures.
  - Both figures the note keeps are far below 22.5 %. The one it drops reaches 20 %, so the reader is told the original study undercuts the sighting more than it does. Round 1 asked for the 5-20 % and the elevations together; the register got only the elevations.
  - Smallest correction: "are 2 to 5 %, its text puts the headwaters at 5 to 20 %, and its elevations give a mean of 6 to 9 % (row 1335)".
  - **Rule:** `code-check.md` "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** `inst/method/baselines.csv:15` (BT `rear_channel_width_min` note) and `research/habitat_literature.md:216` — "width made no difference at 56 BC sites (row 1334)" drops the limit row 1334 puts on itself.
  - Row 1334's note ends: "The widths sampled are not printed, so it says nothing of how narrow a stream can be." The paper prints no width (all 16 pages read), and p. 7 does not say whether the wetted or the bankfull width was tested. Both passages weigh a **minimum** width, the one question the row says it cannot answer.
  - The gradient sentences beside them do carry a caution ("picked as good habitat"; "so the test is a weak one"). The width ones carry none, so a reader takes the result as evidence against a width floor.
  - Smallest correction: add "though the widths sampled are not given", or cut the clause from both.
  - **Rule:** `code-check.md` "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** `NEWS.md:3` and `research/habitat_weights.md:93-94` — the BC null is stated without the authors' caution. The `NEWS.md` sentence is inside an earlier fix.
  - `NEWS.md`: "at 56 tributary sites in British Columbia bull trout followed temperature and not gradient or width (Parkinson and Haas 1996)". `habitat_weights.md`: "gradient made no difference ... at 56 BC sites". Parkinson and Haas say of this result (p. 10): "this may be due to the non-random nature of the site selection process", because sites within streams were chosen as "good" bull trout habitat.
  - The register and `research/habitat_literature.md:189` both carry the caution. The release note, which most readers see alone, sets the result against the Kakwa finding as its equal.
  - Smallest correction: "at 56 tributary sites in British Columbia, picked as good bull trout habitat, ..." in both.
  - **Rule:** `code-check.md` "A guard's scope, escape hatches, and remedies"

## Checked beside the set

- `test-tuning-report.R`, `test-baselines-register.R`, `test-literature.R` and `test-vignette-data.R`: no failure or error; 3 skips, all in the last.
- The gate logs: 1,346, 117 and 710 lines, every status a verified one or a `none` row. The filing log shows five records created; the store log shows four documents added and none dropped.
- Every coded field of rows 1333 to 1346 uses a value the table already used.
- No value, source list or standing moved in the register.
- Private text: the added lines were searched for home and temporary paths, credentials, password-manager references, host names, ports, email addresses and other repositories' issue references, and the repository's own sweep was run on the tree and the commits. Nothing found.
