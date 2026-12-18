## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of every H3 under `## Mechanisms` (table rows skipped), plus "Documentation Staleness" and "Extracted PDF text carries corrupted glyphs". The other H3s under "Rules that stand alone", "Security" and "Spreadsheets and PDFs" were not read.
- `code-check-r.md`: no section read (136 headings; the diff has no R code).
- `code-check-shell.md`: no section read (77 headings; same reason).
- `code-check-spatial.md`: no section read (101 headings; same reason).

index, diff and changed files read from file

## Findings

- **[severity: fragile]** `research/thermal_requirements.md:81-82` (the "No source read" paragraph under "Degree-days") says "(#38 read the members with a PDF; #47 searched beyond them)". This hits earlier-round item (1): the fix reached the Status paragraph and not this second copy.
  - Status (lines 41-46) now says "#38 read the collection's members that had a PDF then", and that McMahon et al. 2007 and Mayer et al. 2024 have PDFs and "have not been read for the table".
  - This copy drops "then". It is also the paragraph's support for "No source read gives ... a growing-season degree-day requirement", so a reader takes it that every member with a PDF was read.
  - Source: in the local library McMahon's PDF was added 2026-11-13 and Mayer's 2026-11-29, both after #38 (2026-10-06). Neither has a row in `data/literature_evidence.csv`.
  - Fix: "#38 read the members that had a PDF then".
  - **Rule:** code-check.md "A fix lands in one of two callers that share a harness"

Checked against source and matching:

- **Chinook counts** (v2 parquet): 19,085, 978 and 102; 15,630 in 67; 66 % and 81 % regulated; Bridge 36 of 71, with visits below Terzaghi's measure in the local FWA and CABD tables; 1,243 split 558/9 and 685/2; 32 split 11/8/13; 82 of 142; 428 and 136; 702.
- **Chinook build and link claims:** the 2026-10-15 ledger figures; `ch_dist_large.sql` used by 0294 on that date; link v0.112.2 `default` and `default_tuned` CH values and method tables; NEWS 0.106.0 and 0.107.0; evidence rows 118, 119 and 412; the published CH rearing rows of `data/thresholds.csv`; the CH timing windows.
- **Thermal rows:** 296 of 1,304 and the stated ranges; only row 1151 added against `fda8d704d`, with no value changed; the 20261215 log passes all 296; rows 1102-1145 against both tables.
- **Thermal sources:** 55 collection items with a PDF; 48 members; 8 + 7 additions; a 55-document store built 2026-12-04. `0280` with `QUOTED=` on the thermal file (scratch `LOG=`) verified all 7 quotes (6 text, 1 OCR).
- **Delivery claims:** `wet_temp_gsdd()` in wet; link `default` models no temperature; link#21 and wet#40 are closed.
- **Public-repo check:** `data-raw/public_sweep.py tree` reports no hits, and the added `planning/` lines show no home path.
