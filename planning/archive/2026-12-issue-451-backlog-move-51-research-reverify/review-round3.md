## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all 14 H3 under `## Mechanisms` (table rows skipped), "Documentation Staleness" and "Extracted PDF text carries corrupted glyphs"; 23 of 39 H3 not read.
- `code-check-spatial.md`: "A name is not a key: `GNIS_NAME` matches features all over BC" and "A Freshwater Atlas main stem's downstream end lies on the receiving river's centreline"; 99 of 101 not read.
- `code-check-r.md`: no section read, 136 headings (the diff has no R code).
- `code-check-shell.md`: no section read, 77 headings (the diff has no shell).

index, diff and changed files read from file

## Mechanism of the earlier findings

A sentence was rewritten and re-stamped `Verified` from the old prose or the evidence table, not from the thing the sentence is about. So a count, a scope word or a paraphrase kept a population, qualifier or object the source does not give it, and a second copy kept the old one. The set that implies is every written sentence and cell, each held to its own source, including the ones with no evidence row. The Weigert bullet is one of those: it has no row in the claim table in `progress.md`.

## Findings

- **[severity: bug]** `research/thermal_requirements.md:212-213` - "Weigert Creek (693.5 °C-days, from New Graph's 2022 Elk fish-passage report) covers the logger's deployment, neither the growing season nor the time from spawning, so it compares with neither 800 nor 575-600 as it stands." The first half is false and the second is contradicted by the report.
  - The total is not the deployment's. The report's public repository sums daily means from 2022-06-27 to 2022-10-16 (`scripts/tidy_temp.R`, filter `date > '2022-06-26' & date < '2022-10-17'`). Its logger workbook runs 2022-06-24 to 2022-11-12. Recomputed from the workbook: that window is 112 days and 689.7 °C-days, the whole deployment 142 days and 768.2.
  - The report calls the window its growing season: "only four of the 16 week growing season when the temperature logger was present in the stream with a grand total of 693.5 Celsius degree-days" (`0500-recomendations.Rmd`; `0400-results.Rmd` says the same). It also says the season may have started before the logger went in, and estimates 808.5 with five earlier weeks added.
  - So 693.5 is a growing-season total that is probably short at its start. It does compare with 800, as a lower bound. A reader of the new sentence would think the opposite: that it holds days outside the season and cannot be set beside 800 at all. The 575-600 half holds.
  - The diff took the old quotation marks off "across the logger deployment" and kept the claim in the file's own voice. The archived #383 review (`review-round5.md`, F5) had already reported that the report does not say this.
  - **Rule:** code-check.md "Verification that reads its own output" (the sentence was checked against its own earlier paraphrase, not the report)

- **[severity: fragile]** `research/thermal_requirements.md:14-15` - "`data/temperature_members.csv` names the 48 the store build ensured". The file is the input of `0270`, which builds the Zotero collection, not the store. Four of its 48 have no PDF (`piotrowski_napiorkowski2019Simplemodifications`, `munozsabater2019ERA5Landhourly`, `pacificclimateimpactsconsortiumGriddedHydrologic`, `irvine2025NewGraphEnvironmentwatertempbc`), so they are not in the 55-document store. A reader would take all 48 to be in the store. Say "the collection build (`0270`) ensures".
  - **Rule:** code-check.md "One fact derived twice"

- **[severity: fragile]** `research/chinook_stream_size.md:14-15` - "Every count and rate here is of that build, bar 'What it means for link's CH bounds', which reads link 0.112.2". That section's counts and rates are v2's (57 and 26 CH, 0.47, 0.61, 14.6 %, 27.5 % of 149; it says "Against the v2 measurement"). Only its link bounds are 0.112.2's. Also, "Of the CH measured in the whole FDIS export, 2 were 150 mm or longer" (line 181) is an export-wide count, which `progress.md` reads from the published build's `fish.rds` (2 of 5,525), not from v2. Narrow the exception to link's bounds and tuned rule, and do not claim "every".
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" (a universal not enumerated)

Nothing else found. No host, home path, login, client or private-repository reference in the added lines; `data-raw/public_sweep.py tree` reports no hits (run before this file was written).

## Enumeration: 108 items

Method: PDF text for quoted passages; v2 parquet recomputed; `data/literature_evidence.csv` rows and a column compare with `fda8d704d`; link at `v0.112.2`; a scratch copy of the Zotero database; local `fwapg`; the store manifest; `gh` for issue states. `0280` was not rerun.

### research/chinook_stream_size.md (47)

| # | claim | verdict |
|---|---|---|
| C1 | Verified 2026-12-18 | holds |
| C2 | Issues #52, #432 | holds |
| C3 | beside #42 and #226 | holds |
| C4 | uses #18, #28 design, wet's flow | holds |
| C5 | followed by #54's tune | holds |
| C6 | 0294 as of 2026-10-15 with `ch_dist_large.sql`; 2026-10-15 ledger | holds |
| C7 | that build less #35 copies, 21,325 visits | holds |
| C8 | published as `fdis/v2/ch_mad_visits.parquet` | holds |
| C9 | #57 rewrote 0294; 0295 not run on its output | holds |
| C10 | measured on the frozen v2 build | holds |
| C11 | every count and rate is v2's, bar the bounds section | **fails** (finding 3) |
| C12 | that section reads link 0.112.2 (2026-12-17) | holds |
| C13 | tuned rule in `default_tuned`, not `default` | holds |
| C14 | 106 WSGs as v2 drew the range, 102 analysed | holds |
| C15 | timing table CH windows: BULK, MORR, UFRA, COTR; none rearing | holds |
| C16 | 82 of 142 within 500 m (qualifier removed) | holds for the analysed 19,085 (153 small-stream CH visits, 142 with a large river). All 21,325 give 130 of 201, so "every" means analysed visits |
| C17 | Bridge 2007 survey, 36 of 71 at 30-100, below Terzaghi | holds |
| C18 | 53,018 in; 51,587 | holds |
| C19 | 0290 drops plus code blocks | holds |
| C20 | ≥ 5 CH records since 1990, 106 WSGs | holds |
| C21 | evidence build takes link's presence table | holds |
| C22 | 20,832 dropped, 3 CH | holds |
| C23 | flows loaded before wet's 2026-10-19 rebuild, up to about ±5 % | holds |
| C24 | v2 walk; current walk stops at the bank (#73) | holds |
| C25 | barriers in the 56 WSGs then held | holds |
| C26 | refit keeps 275 of 978 | holds (276 off river polygons, 275 modelled) |
| C27 | bounds as of link 0.112.2 | holds |
| C28 | `default` MAD 0.5 to 100 | holds |
| C29 | width in all 188 groups, neither bound acts | holds |
| C30 | floor from Woll, row 412 | holds |
| C31 | taken in 0.107.0 in place of 0.28 (row 118) | holds |
| C32 | ceiling Rebellato's (row 119) | holds |
| C33 | `default_tuned` since 0.106.0, all groups MAD | holds |
| C34 | 0.75, 9 %, or ≥ 3 m³/s within 1,000 m | holds |
| C35 | 100 ceiling is `default`'s; none scored | holds |
| C36 | 0.47 (57 CH), 0.61 (26 CH) | holds |
| C37 | regulated out 0.46, 0.72 | holds |
| C38 | 14.6 %, 0.8 %, 0.9 % | holds |
| C39 | no rule fitted here or scored against a floor | holds |
| C40 | #54's form; published run 20261103_0838 on the tuning page | holds |
| C41 | 2 measured CH ≥ 150 mm | holds (2 of 5,525) |
| C42 | both 30-year means; gauges' dry years #227 | holds |
| C43 | CABD 38 of 2,592 when #52 ran | holds (#52 archive; 2,593 dams today) |
| C44 | regulated: reservoir or ≥ 10 % | holds |
| C45 | distance to centreline, v2 walk | holds |
| C46 | sourced breaks 0.28, 100, 0.5, 0.5, 10 | holds |
| C47 | 0.1, 1, 3, 30 have no source | holds |

### research/thermal_requirements.md (56)

| # | claim | verdict |
|---|---|---|
| T1 | Verified date and issue list | holds |
| T2 | background in `stream_temperature.md` | holds |
| T3 | link#21 closed not planned 2026-12-11; knowledge#51 open | holds |
| T4 | wet#40 closed | holds |
| T5 | 296 of 1,304 rows | holds |
| T6 | rows before 511 are earlier evidence | holds (56 rows, 14 air temperature) |
| T7 | ranges for #38, #40, #47, #48 | holds |
| T8 | row 1151, DFO 2025/013, added 2026-11-10 | holds |
| T9 | one added, none dropped or changed in value | holds |
| T10 | 0280 passed all 296 (log) | holds |
| T11 | quoted passages verified 2026-12-18 | holds (7 found in their PDFs; gate not rerun) |
| T12 | 55 items had a PDF | holds |
| T13 | 48 "the store build ensured" | **fails** (finding 2) |
| T14 | 8 and 7 additions | holds |
| T15 | store 55 documents, built 2026-12-04 | holds |
| T16 | #47 search log path | holds |
| T17 | #38 read members with a PDF then; #40 Bear | holds |
| T18 | McMahon and Mayer not read for the table | holds |
| T19 | what McMahon and Mayer are | holds |
| T20 | only growing-season threshold is Colorado cutthroat's | holds as to what was read |
| T21 | 800-900 "probably sustains recruitment in some years" | holds |
| T22 | second copy: members with a PDF then | holds |
| T23 | both Hill memos' quote, 2025 p. 3 | holds |
| T24 | CRCT TL row, conditional index | holds |
| T25 | Thorley p. 30 quote | holds |
| T26 | Ebersole 2006, rows 1131 and 1130 | holds |
| T27 | Holtby quote, row 1124 | holds |
| T28 | fork length, rows 1123, 1126 | holds |
| T29 | Ebersole 2009 quote, row 1133 | holds |
| T30 | Bradford paraphrase, row 1142 | holds |
| T31 | OCR `17`, `none` row | holds (row 672) |
| T32 | Bear p. 1119 quote; competition, not a limit | holds |
| T33 | both issues closed | holds |
| T34 | `wet_temp_gsdd()`, fill step, no threshold | holds (filling is a separate call) |
| T35 | link `default` models no temperature | holds |
| T36 | knowledge#51's subject | holds |
| T37 | `gsdd` computes the growing-season window | holds |
| T38 | only thresholds on that window are CRCT's | holds |
| T39 | both Elk reports apply them to WCT | holds |
| T40 | Hocking: fry slightly larger | holds |
| T41 | 800 is not a bull trout floor | holds |
| T42 | 693.5 covers the deployment, not the growing season | **fails** (finding 1) |
| T43 | compares with neither 800 nor 575-600 | **fails** for 800, holds for 575-600 |
| T44 | spawning at 5 °C and 7 °C is where the count would start | holds |
| T45 | hatchery start not stated | holds |
| T46 | size form, 30-35 TL / 28-33 FL | holds |
| T47 | same-statistic rule; Hill predicts weekly means | holds |
| T48 | BT 11 °C MWAT and August mean | holds ("upper limit" dropped; both rows are `max`) |
| T49 | Richter & Kolmes 15 and 10 weekly | holds |
| T50 | Cooney & Holzer 22, CH and ST | holds |
| T51 | Iacarella 7DEC quote | holds |
| T52 | Bear 2005: 16 °C daily mean | holds |
| T53 | both daily-maximum criteria need a daily maximum | holds |
| T54 | 19.6 held; p. 1118 recovery and limitation | holds |
| T55 | no threshold gates a segment; none found | holds (reads of use, the old of availability) |
| T56 | a layer can rank; cutoff from Colorado | holds |

### research/README.md (5)

| # | claim | verdict |
|---|---|---|
| R1 | size thresholds #47, #48 | holds |
| R2 | what each compares with; re-verified (#433) | holds |
| R3 | from the frozen v2 build | holds |
| R4 | regulated above 30; Bridge 30-100; Nechako ≥ 100 | holds |
| R5 | bounds of both configs; published rule's page | holds |

## Copies and removed statements

- Copies of changed facts in the three files ("members with a PDF", 46 members, link#21 and wet#40 advice, the 0.28 floor, "link's CH range", timing groups): none stale. The 0.28 left in the MAD tables is a class break.
- Removed from the chinook file: the link#331 pointer (link's move onto wet's flow). The plan said to restate it as it holds now; it was deleted. `default_tuned` does read wet, the measurement's own source, so no statement is wrong without it.
- Removed from the chinook file: "nothing applied in link", "#57 owed", "only BULK and MORR". Each was superseded and is replaced.
- Removed from the thermal file: the consumer advice. "Label as Colorado cutthroat" and "do not floor bull trout at 800" survive. "Cite Thorley for emergence", "report GSDD for every species" and "compute GSDD on the window before comparing" are gone with the closed issue. For Weigert, finding 1 is what a reader now lacks: the window the total covers and that the report calls it a partial growing season.
