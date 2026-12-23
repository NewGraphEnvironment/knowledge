## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of every H3 under `## Mechanisms` (table rows skipped), "Documentation Staleness" and "An assertion that matches an interpolated value cannot see the claim around it"; the other headings under "Rules that stand alone", "Security" and "Spreadsheets and PDFs" not read.
- `code-check-r.md`: none of the 136 headings' sections read (the only R change is two numbers in a comment).
- `code-check-shell.md`: none of the 77 (the diff runs no shell).
- `code-check-spatial.md`: none of the 101 (the diff runs no spatial tool).

index, diff and changed files read from file

## Findings

- **[severity: bug]** research/fdis_export.md:102-103 - Both medians in the two rewritten bullets are wrong. From `2020-11-16/habitat.csv` (checksum matches the manifest): `GRADIENT11` has 25,692 values with **median 4**, not 3; `CHANNELWIDTH1` has 25,835 values with **median 2.6**, not 2.2. The counts, the 95th percentiles (22, 24) and the maximum (990) hold. Only 45.5 % of values are at or below 3 (gradient) or 2.2 (width). No reading of the population gives the stated pair: all values, sentinels removed, zeros removed, only rows that join a visit, and one value per visit all give 4 and 2.5 to 2.6. Read in both R and Python. The numbers date from the file's first version; this diff rewrote both sentences and the planning record passed them as "same values, population and qualifier", which was checked against the old text only. A reader takes the typical surveyed stream to be flatter and narrower than the export says.
  - **Rule:** code-check.md "Verification that reads its own output"

- **[severity: fragile]** research/flow_requirements.md:7 - "(1,304 data rows, last changed 2026-12-05)" is false at HEAD. `data/literature_evidence.csv` was last changed on 2026-12-21 (62dda9aa), which edited the quote and note of data row 937, a `WCT` rearing velocity row and so one of the 429 this file covers. It arrived with the merge of main; the park checks did not list the data table. Values are unchanged and the 2026-12-21 gate log verifies the row, but the 2026-12-14 log the header cites verified the earlier quote. The same date is carried in planning/active/task_plan.md:23 and planning/active/findings.md:42.
  - **Rule:** code-check.md "Documentation Staleness"

- **[severity: fragile]** research/README.md:26 - The flow file's row still ends "and what could not be obtained". The file holds nothing of the kind: its section "Not obtained, left out, and why" became "Left out, and why" when the late sources were obtained (5e45a8207). The clause predates this branch, but the diff edits this cell twice and task_plan.md ticks that the row says what the file covers. A reader opens the file looking for a list of gap sources that is not there.
  - **Rule:** code-check.md "Documentation Staleness"

## Enumeration

Size: **30 changed units** (old file at 6bffe6fd against HEAD, split by sentence, table cell and comment line, by script): `flow_requirements.md` 16 new (30 old), `fdis_export.md` 10 (10), `README.md` 2 (2), `0230-fdis-load.R` 2 (2). Then 8 removed statements, 6 copy checks and the planning figures.

Verdicts: **holds**, **FAILS** (finding above), **known** (excluded by the brief).

### 1a. research/flow_requirements.md (F1 to F16)

| # | clause | checked against | verdict |
|---|---|---|---|
| F1 header | Verified 2026-12-15; window pointer 12-16 | unchanged text | holds |
| F1 | dry-year sentence and `segment_low_flow.md` pointer, 12-22 | branch commits; F11, F12 | holds |
| F1 | #44 this, re-verified #412, consolidated #467 | both archives; issue list in findings.md | holds |
| F1 | compare flows: `modelled_discharge.md` (#42), `window_low_flow.md` (#227), upper Bulkley September in `segment_low_flow.md` (#448); companion #38 | those files' headers | holds |
| F1 | 1,304 data rows | CSV parse | holds |
| F1 | last changed 2026-12-05 | `git log` of the CSV | **FAILS** |
| F1 | 429 rows of the three variables | CSV | holds |
| F1 | 687–1070 are #44's | 384 of 384 rows are flow variables | holds |
| F1 | 1015–1070 from six sources, read after the first draft | 56 rows, 6 citation keys; #44 README | holds |
| F1 | 121, 250, 257, 264, 407, 497, 498 from earlier issues | flow rows before 687 are exactly these | holds |
| F1 | 1146–1304 hold 38 later rows: 33 grayling depth and velocity from 12 sources, 5 `FISH` `instream_flow` from two | CSV: 33 GR, 12 keys; 5 FISH, 2 keys | holds |
| F2 status | none of the six late sources fills a cell that had only a `none` row | 21 `none` cells have no valued row; #44 README "No late row fills a cell" | holds |
| F3 discharge | Isaak 2015 and Boughton & Goslin give summer flows, used to size streams, those are `discharge` | rows 122, 310, 311, 318, 319 are `discharge` | holds |
| F4 units | `0280` does not rescale cm/s to m/s; m/km rescale for bridge distance only | `0280` scale comment and code at HEAD | holds |
| F5 stage | see "the comparison below" for the timing join | timing bullet is in that section | holds |
| F6 heading | modelled monthly flows | section content | holds |
| F7 new | `segment_low_flow.md` (#448) sets that September need against segments of the mainstem above the Morice | that file: blue line above the Morice, 295 segments, 1 m3/s | holds |
| F7 | at the gauge's segment both modelled sources read higher than the gauge | 1.60 and 5.11 times the gauge's normal September | holds |
| F8 | published monthly flows are 30-year means | `modelled_discharge.md`, both sources 1981–2010 | holds |
| F8 | no single dry year in them | same, "These are normal-year flows" | holds |
| F8 | a clear is only of the modelled normal-year mean, model error in it | follows; `segment_low_flow.md` shows the error | holds |
| F9 | how far a dry year falls comes from gauges (`window_low_flow.md`) | `modelled_discharge.md`, `window_low_flow.md` | holds |
| F10 Scans | no text for McMahon scan, garbled for Raleigh 1984 and Hickman & Raleigh; OCR path | moved unchanged from the old bullet; #412 findings (flow rows still gated by OCR) | holds |
| F11 Scans | Neuman & Newcombe appendix tables rotated, unreadable by OCR | unchanged sentence | holds |
| F12 audit | three rounds read every new row of #44's first draft, or every row the round before changed, against its page | #44 progress: 58/325, 24/77 "touched or added", 0/44 | holds |
| F13 | the 56 late rows had three rounds of their own, which also read review rows citing the same originals | #44 README, 5 in 56 plus 12, 6 in 17, 1 in 7 | holds |
| F14 | counts and causes are in the #44 archive | README and progress there | holds |
| F15 | re-verified 2026-12-15 (#412, archive path); rows 1–1070 against the 2026-10-09 table | archive; table at dbaceb05 has 1,070 rows | holds |
| F15 | 40 of the 391 flow rows had been edited in place (quote re-reads, respelled keys) | recomputed 40 at the table then (4b527798); 41 at HEAD, row 937, after the date stated | holds as dated |
| F15 | only row 698 had lost a value | recomputed | holds |
| F16 | of the 38 later rows, 13 (5 `FISH`, 7 grayling filling a cell, 1250) read against their pages | #412 archive; 5 + 7 + 1 | holds |

### 1b. research/fdis_export.md (E1 to E10)

| # | clause | checked against | verdict |
|---|---|---|---|
| E1 | Verified 2026-12-22 (pass range); other dated clauses unchanged | recount; old header | holds |
| E2 | Issues gain #470 | task | holds |
| E3 | 47,270 of 53,018 visits have one pass | `visits.csv` recount | holds |
| E3 | the rest 2–24 | maximum 24, 5,748 multi | holds |
| E3 | per-pass tables weight multi-pass visits up to 24× | same | holds (the one 24-row visit's entry is recorded in findings.md) |
| E4 new | a pass is a method × haul row | 0 of 62,892 KEYs disagree with `METHOD_NUMBER`, `HAUL_OR_PASS`; method × haul unique per visit; `data/fdis_README.md` | holds |
| E4 | so a multi-method visit's sweeps count as passes | 2,569 multi-method visits, rows counted | holds |
| E5 | by species 15.1 RB, 12.0 CO, 7.5 CH; under 2 % MW, sculpins, longnose dace, stickleback, redside shiner | `catch_age.rds` + `fdis_age_codes.csv`: 15.1, 12.0, 7.5; others 0.1 to 1.6; also 978,820, 25.1 %, 7.0 % | holds |
| E6 | 25,692 `GRADIENT11` values; 95th 22; maximum 990 | `habitat.csv` | holds |
| E6 | median 3 | `habitat.csv`: 4 | **FAILS** |
| E7 | 25,835 `CHANNELWIDTH1` values; 95th 24 | `habitat.csv` (23.9) | holds |
| E7 | median 2.2 | `habitat.csv`: 2.6 | **FAILS** |
| E8 | confirmed pick goes on the nearest such stream, even past a nearer one | same claim as old | holds |
| E9 | ledgers of 2026-10-22 and 2026-10-27, one link schema and flow load | wording only; not re-read | holds (unchanged) |
| E10 | of 45,529 kept, 10,210 confirmed, 748 moved | `derived/visits_link.csv`: 45,529, 10,210, 748 | holds |

### 1c. research/README.md (cell, two changed parts, all clauses)

| clause | checked against | verdict |
|---|---|---|
| cited flow needs, redd and passage depths, spawning and rearing velocities, seven species by stage | flow file | holds |
| #44, re-verified 2026-12-15 in #412, consolidated in #467 | archives, branch | holds |
| Ptolemy's BC standards as generic floor; 2022 classes are risk classes, not a floor | flow file | holds |
| species needs CH and ST, thin BT, none GR and WCT | flow file status | holds |
| grayling depth and velocity cells gain four sources | rows 1241, 1242, 1249, 1251, 1253, 1254, 1302: four keys | holds |
| how a need compares with modelled monthly flows | section | holds |
| what could not be obtained | flow file at HEAD | **FAILS** |

### 1d. scripts/0230-fdis-load.R

| clause | checked against | verdict |
|---|---|---|
| 5,748 of 53,018 visits have 2-24 passes | recount | holds |
| "depletion" passes "of the same population" | | known |
| per-pass rows weight those visits up to 24x; catch and effort sum over passes | recount; rest unchanged | holds |

### 2. Removed statements

| removed | history or current | verdict |
|---|---|---|
| "#44 recoded all but 407" | history, #44 README lists the recodes | holds |
| "Of the 45 `discharge` rows before #44, one … moved" | history; row 121 still named twice | holds |
| "`0280` no longer rescales" | kept as "does not" | holds |
| "#42 found the model overstates drought low flows …" | superseded for published means; the PCIC-series fact stays in `modelled_discharge.md` | holds |
| "Read after the PR opened, with the same rules and two audit rounds" | history ("two" was wrong) | holds |
| round counts, causes, 34 same-page groups | #44 README | holds |
| "rows 497, 498 and 876–880" and the old #412 wording | #412 findings | holds |
| "The 2026-12-18 consolidation (#431) re-measured nothing" | history; #431 stays on Issues | holds |

### 3. Copies elsewhere of changed facts

| fact | searched | verdict |
|---|---|---|
| pass range 2–8, 8× | research, CLAUDE.md, data/fdis_README.md, R, scripts | no live copy |
| the two medians | same | no other copy |
| dry-year caveat | `modelled_discharge.md`, `window_low_flow.md`, `segment_low_flow.md` | consistent |
| section title, `#42 join` | files that name the flow file | none cites a section by name |
| percent-of-MAD needs and kind-by-kind comparison cited elsewhere | `segment_low_flow.md`, `modelled_discharge.md` | still present |
| audit and re-verification counts | outside planning | no other copy |

### 4. Planning records against HEAD

| record | figure | verdict |
|---|---|---|
| findings | 3,026 and 2,980 prose words at the branch point | recounted, holds |
| findings | 62,892; 0 duplicate KEY; 53,018; 47,270; 5,748; 53 above 8; max 24; md5 match | holds |
| findings | 2,569 multi-method (issue 2,539), one UTM, 2,459 one `IN_DATE`, 39 of 53; 24 hauls of one method | holds |
| findings | evidence table last commit 2026-12-05 (also task_plan) | true at the park, **FAILS** at HEAD |
| findings, task_plan | 429 flow rows; timing table 2026-11-24, no `rearing`, no GR, `CT`, four groups; collection lists 26 and 17 | holds |
| findings | two index rows moved since the park | holds |
| findings | 2,994 then 14 words out to 2,980; task_plan "(6 words)", "about 20" | holds |
| findings | GRADIENT11 and CHANNELWIDTH1 "same values, population and qualifier" | same as the old text, but the values are wrong (finding 1) |
| findings, progress | #467: 3,026 to 2,865, miss 115; round 1 added four; commits e84d9f1e, c7f48763 | holds |
| findings | 24 rows, one species each, 11 distinct times, 21,491 s against 10,919 s | holds |
| task_plan | validation: export 2,980; no `2–8` left; three phrases present | holds |
| any | public sweep of the tree | no hits |
