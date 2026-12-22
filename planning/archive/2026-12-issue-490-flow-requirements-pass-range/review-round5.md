## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of every H3 under `## Mechanisms` (table rows skipped), "Documentation Staleness" and "An assertion that matches an interpolated value cannot see the claim around it"; the other 23 headings under "Rules that stand alone", "Security" and "Spreadsheets and PDFs" not read.
- `code-check-r.md`: none of the 136 headings' sections read (the only R change is two numbers in a comment, outside this round).
- `code-check-shell.md`: none of the 77 (the diff runs no shell).
- `code-check-spatial.md`: none of the 101 (the diff runs no spatial tool).

index, diff and changed files read from file

## Findings

The three round-4 failures are fixed. One number that the fix moved was not carried to the planning record.

- **[severity: fragile]** planning/active/findings.md:73-74 - "3,026 before, 2,865 after (code-check round 1's fix added four) ... The aim of 2,750 is missed by 115" is stale. 3cb92130 added words to the header of `research/flow_requirements.md` (the gate log, "row 937's quote and note"), and the research-file check now reads 2,873 at HEAD, against 2,865 at 3cb92130's parent, so the miss is 123. The file still reads OK. This record goes into the archive as the measurement.
  - **Rule:** code-check.md "Documentation Staleness"

## Verdicts, clause by clause

### 1. research/fdis_export.md

Recomputed from `2020-11-16/habitat.csv` (md5 `06b585068ac03424283c6edf19b7c40b`, as in `MANIFEST.md5`).

| clause | measured | verdict |
|---|---|---|
| 25,692 `GRADIENT11` values; median 4; 95th percentile 22; maximum 990 | 25,692; 4.0; 22.0; 990.0 | holds |
| 25,835 `CHANNELWIDTH1` values; median 2.6; 95th percentile 24 | 25,835; 2.6; 23.9 | holds |
| header "2026-12-22 (passes, medians)" | both re-measured that day | holds |
| another copy of the old medians in a live file | searched outside `planning/` and `data/` | none |

### 2. research/flow_requirements.md

| clause | checked against | verdict |
|---|---|---|
| Verified: dry-year sentence, gate log, `segment_low_flow.md` pointer, 12-22 | branch commits | holds |
| 1,304 data rows | CSV parse | holds |
| last changed 2026-12-21: row 937's quote and note | `git diff 4b527798 HEAD`: one line, data row 937, quote and note only | holds |
| 429 rows of the three variables | CSV | holds |
| log `20261221_literature_verify.csv` | 1,304 log rows; species, variable and key agree with the table on all 429 flow rows | holds |
| read 2026-12-22: all 429 verify or are `none` rows | 192 text, 139 table, 77 OCR, 21 `none`; no abstract row | holds |
| "Every quote verifies in its PDF"; the 12-21 log verifies all but the 21 `none` rows | same | holds |
| counted and recounted 2026-12-15 (Status, species table) | row 937's values unchanged; an `optimum` fills no limit cell | holds |
| collection read 2026-12-15: 43 items, 26 and 17 | `flow_members.csv` 26 rows, `flow_additions.csv` 17 | holds |
| re-verified 2026-12-15 against the 2026-10-09 table: 40 of 391 edited "since" | dated to the re-verification; row 937 changed after it, and the header says when | holds as dated |

The gate's code changed again on main after the 12-21 log was written (#475). The file's sentences cite that log by date, so they hold as written.

### 3. research/README.md, the flow file's row

| clause | checked against | verdict |
|---|---|---|
| "what was left out and why" | section "Left out, and why" | holds |

### 4. planning/active/findings.md, sections 3cb92130 added or changed

| clause | checked against | verdict |
|---|---|---|
| the two bullets carried wrong medians, found in round 4; "same values" checked against the old text only | review-round4.md | holds |
| #499 measures how far the pattern goes, and was filed for it | #499, open: 67 candidate visits of 5,748 | holds |
| no data or code changed here (the pattern) | branch diff | holds |
| 30 changed units, 8 removed statements, 6 copy checks; three failed | review-round4.md (three findings) | holds |
| medians wrong since the first version: 4 not 3, 2.6 not 2.2; md5 as the manifest; 25,692 and 25,835 | 14afc0d9e has 3 and 2.2; recomputed | holds |
| only the two medians re-measured | header says passes, medians | holds |
| evidence table moved on main after the park (62dda9aa, row 937; no value, no other row since 2026-12-05) | 62dda9aa is not in 87d7d538 and is dated after the park commits; one-line diff | holds |
| flow header now says so and cites the 12-21 log, read 12-22: 429, 408 verified, 21 `none` | file and log | holds |
| the park's file list did not include the data table | resume block in progress.md | holds |
| README row had promised what could not be obtained; the file holds what was left out | README and flow file | holds |
