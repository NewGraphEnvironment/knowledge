# Review round 5 (closing, narrow): the last fix and the register's bull trout notes, #547

## Checklist read

- `code-check.md`: the prose of all 14 H3s under "Mechanisms", table rows skipped. No other section or file read: the diff holds no code.

## The set

Built by construction: (a) the two edits of the last commit, each against its row and the PDF; (b) the three bull trout rearing notes of `inst/method/baselines.csv` (file lines 14 to 16), split at every sentence and clause, each against the full text of the row it cites; (c) the "Rearing gradient" bullet; (d) the register against the three other passages; (e) the generated page. 38 clauses in (b), 3 in (a) and 11 in the rest, 52 in all. Rows are data rows; pages are printed pages.

(a) The last commit's edits:

| # | edit | row and source | verdict | evidence |
|---|---|---|---|---|
| 1 | register, gradient: "and neither found presence related to gradient" added | 1316; Dunham and Rieman 1999 p. 648 | holds | PDF: "Occurrence of bull trout in stream reaches was not related to stream gradient"; its discussion repeats that gradient did not explain occurrence |
| 2 | the same, for the earlier study | 1318; Rieman and McIntyre 1995 p. 292 | holds | PDF: "Gradient was not significant in any of the analyses at the reach scale". Its stream and patch models did not include gradient (methods), so no other result is left out |
| 3 | literature file: the BC sentence cut from the "Rearing gradient" bullet | 1333, 1334 | holds | both results stay in the section above it, with their cautions |

(b) The register's notes as they now stand:

| # | line | clause | row | verdict | evidence |
|---|---|---|---|---|---|
| 4 | 14 | replaces 0.1049, no source recorded by link | own statement | holds | same in the literature file; unchanged |
| 5 | 14 | 2015 network cut at 15 %, under 1 % of species occurrences steeper | 95 | holds | quote |
| 6 | 14 | slopes of another stream network | 95 | holds | region and scale |
| 7 | 14 | reared to 14.5 % in the Morice | 190 | holds | quote |
| 8 | 14 | found to 15.6 % in Montana | 1312 | holds | quote; "found", not "reared", since any bull trout |
| 9 | 14 | found to about 16 % in Idaho | 1316 | holds | note, Fig. 8 |
| 10 | 14 | cut kept in 2022, on patches from the same network | 1336 | holds | quote and note |
| 11 | 14 | 2022 occupancy falls with mean slope, not near zero at 10 % | 1338 | holds | note: -0.164 per point; about 0.2 to over 0.9 at 10 % |
| 12 | 14 | 56 BC sites, picked as good habitat, presence not related to gradient | 1333 | holds | quote; the caution is in the clause |
| 13 | 14 | two papers read the Idaho studies as rare or absent above 10 % | 1321, 1330 | holds | "generally limited", "rarely occupied" |
| 14 | 14 | the earlier plots none above 10 % | 1318 | holds | note, Fig. 3; "plots" keeps it to the figure |
| 15 | 14 | the later, which includes its patches, does | 1316 | holds | note: 46 patches plus 35, six reaches from about 11 to 16 % (row 1321) |
| 16 | 14 | neither found presence related to gradient | 1316, 1318 | holds | items 1 and 2; "neither" follows "the earlier" and "the later", so it reads as the two studies |
| 17 | 14 | Northwest Territories curve nears zero at 10 %, models poor there | 1332 | holds | note, pp. 51-52 and 70 |
| 18 | 14 | steeper reaches held them less often in the Bitterroot | 1313 | holds | odds ratio 0.20 for 5 points |
| 19 | 14 | the same in Glacier National Park | 1325 | holds | quote |
| 20 | 14 | the same in the Kakwa, from an abstract | 1345 | holds | quote; abstract named |
| 21 | 14 | link's test: steps to 13.49 % taken, the one to 14.49 % not; both species together | link's habitat_scoring.md, step 5 | holds | its verdict table: "keep" or "refuse" at the last step, and "both steps to 0.1349 are taken and the step past it is not" |
| 22 | 14 | about 95 % of Isaak's juvenile sites at 12 % or less | 487 | holds | note, 0.95 at 12 % |
| 23 | 14 | the Morice mean is 3.2 % | 190 | holds | quote |
| 24 | 14 | Arrow Lakes adfluvial production at 7 % or less | 1323 | holds | quote; form named |
| 25 | 14 | BC catch falls above 10.49 % | `data/bt_rear_use_curve.csv` | holds | raw rate 0.143 at 8 to 10.49 %, then 0.106, 0.090, 0.045, 0.103 |
| 26 | 14 | 20 % in Washington's manual | 1324 | holds | quote |
| 27 | 14 | sightings to 22.5, 23 and 30 % | 98, 99, 1156 | holds | coded values |
| 28 | 14 | the first read from map profiles; row 1335 has the study's own figures | 98, 1335 | holds | both notes |
| 29 | 14 | written 0.15, not 0.1549 | 95 | holds | quote, ">15%" |
| 30 | 15 | no source gives a limit as link measures width | 105, 107, 1317, 1319 | holds | each is a wetted width |
| 31 | 15 | trout called rare at about 1 m wetted and under | 107 | holds | quote |
| 32 | 15 | not found under 2 m wetted in the Boise basin | 105, 1317, 1319 | holds | quotes |
| 33 | 15 | Montana: less likely under 2 m, found from 1.0 m wetted | 1315, 1314 | holds | quotes; the exception for abundant wood does not turn the clause |
| 34 | 15 | a wetted width is narrower than its channel | own statement | holds | same in the literature file |
| 35 | 15 | narrowest of 33 Morice rearing sites 1.5 m | 1311 | holds | quote |
| 36 | 15 | on record at 1.5 m near the Boise basin | 1320 | holds | quote; Rieman and McIntyre p. 292 |
| 37 | 15 | Kakwa: more often in wider streams, less abundant in them, from an abstract | 1346 | holds | both halves |
| 38 | 15 | BC model rates under 3.05 m bankfull low, not absent | 108, 474 | holds | quotes and notes |
| 39 | 16 | no source gives a MAD limit | 124 | holds | the search row |
| 40 | 16 | the 1.5 m floor restated as flow, stands or falls with it | link's habitat_discharge.md | holds | its rule: median at 1.5 m is 0.0214, floored to two figures |
| 41 | 16 | nearest is the 0.0057 m3/s summer flow, again in 2022, not a MAD | 122, 1339 | holds | both quotes and notes |

(c), (d) and (e):

| # | check | verdict | evidence |
|---|---|---|---|
| 42 | the "Rearing gradient" bullet equals `origin/main`'s | holds | byte compare of the bullet, identical |
| 43 | nothing cites the sentence that was cut | holds | search of tracked files for the bullet's name, the authors and the wording: the section above it, `research/habitat_weights.md`, `NEWS.md` and the register each cite the rows or the paper, never the bullet |
| 44 | register gradient note against "Bull trout rearing's baselines" | holds | same sources each way; the two Boise nulls are now in both |
| 45 | the section's table cell against its text | holds | the cell leaves out the comparisons and the text gives them; it claims no full list |
| 46 | register gradient note against `research/habitat_weights.md` | holds | the same three with an effect and the same three without |
| 47 | register gradient note against `NEWS.md` | holds | one study each way, "still split"; the BC caution is there; no second source for 15 % in either |
| 48 | register gradient note against the notes of rows 482 and 486 | holds | same split |
| 49 | register width note against the section's "Size" paragraph | holds | same limits and exceptions; the BC width null is in "Size" alone, with the reason it says nothing of narrow streams |
| 50 | register width and flow notes against `NEWS.md` | holds | placeholders in both; nothing moved |
| 51 | counts: seven sought, five read; 14 rows added | holds | four whole and one abstract cited, two not used; 1,332 rows to 1,346 |
| 52 | `research/tuning/bull_trout_rearing.md` equals a fresh generation | holds | `test-tuning-report.R`: 228 passed, none failed, no skip. `test-baselines-register.R`, with link's checkout: 50 passed, none failed, no skip |

Items 1 to 52: 3 + 38 + 11.

## Clean

No issues found.

## Checked beside the set

- `origin/main` has no commit this branch lacks.
- Private text: the repository's own sweep, run on the tree and on the branch's commit messages, had no hits. It searches for client and project identifiers, host names, ports and logins, credential paths, local paths and private repository links.
