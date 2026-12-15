# Findings — research/flow_requirements.md: re-verify against its sources (#412)

## Issue context

**If we do it:** `research/flow_requirements.md` says what the evidence table and the group's flow sources hold as of a
current date, so a reader can rely on it. **If we never do:** the file keeps a `**Verified:**` date of 2026-10-09, its
grayling depth and velocity cells name the sources and row counts of that date while the evidence table now holds 33
more such rows, and the research-file check flags it at every pass.

(The issue body's remaining text is in `task_plan.md`'s frame. No comments on the issue bar the claim.)

## Measured at planning (2026-12-14)

- `data/literature_evidence.csv` has 1,304 data rows; 429 carry `instream_flow`, `depth` or `velocity`, of which 38 are
  after data row 1070 (all in 1146–1304: 17 depth, 16 velocity, all GR, and 5 `instream_flow` coded `FISH`).
- The 38 new rows' sources: Blackman 2002, 2004; Blackman & Hunter 2001; Den Beste & McCart 1984; Hawkshaw &
  Shrimpton 2014; House 2021; Macphee & Watts 1976; McPherson 2020; Stamford et al. 2017; Stewart et al. 1982, 2007;
  Stuart & Chislett 1979 (GR); Ministry of Forests 2022 (4 `FISH` rows) and Iacarella et al. 2025 (1 `FISH` row).
- `data/flow_members.csv` has 26 rows and `data/flow_additions.csv` 17 data rows (18 lines with the header); the file's header says 40 items in the
  collection.
- `research/flow_requirements.md` is not in `0280`'s `QUOTED` list (no rows of it in
  `20261206_literature_verify_research.csv`), so the research-file quote gate does not cover it.
- Readers of the file: `research/README.md` (row), `research/modelled_discharge.md` (line 166), `research/habitat_literature.md`
  (line 16), `CLAUDE.md` (line 160 names it for the `flow` collection).

## Errors Encountered

| Error | Resolution |
|-------|------------|

## Plan-review measurements (2026-12-15, read-only probes, reproduced where marked)

- Row 698 (CH spawning depth) was `min 30 cm`, `expert` at commit `dbaceb05` and is a `qual` row with no value now
  (reproduced). 118 rows of 1–1070 differ in some column since then; six are substantive in the flow variables.
- `data/flow_additions.csv` has 17 data rows (reproduced); 26 + 17 = 43, the collection's count from an immutable read,
  which ignores the WAL, so Phase 1 repeats it through a snapshot.
- Of the 14 sources of the 38 new rows, 4 are in `Fisheries/flow` and 10 (29 GR rows) come from the grayling collection.
- The gate's grid at planning: 60 of 60 cells filled, 39 with a value and 21 `none`-only; against the table as of row 1070
  only three GR cells move (spawning depth 3 to 5 valued rows, spawning velocity 6 to 8, rearing velocity 5 to 8).
- The file is not in `0280`'s `QUOTED_DEFAULT` (reproduced) and `test-literature.R` does not read it.
- `research_check.sh` on the file today: `words=2226 sections=1 verified=2026-10-09 FLAG age`; the limit is 3,000 words.
- The timing table now covers BULK, MORR, UFRA (CH, 2 rows) and COTR (CH, 2 rows).

## Phase 1 measurements (2026-12-15; counting rule of `task_plan.md`, scripts kept in the session scratchpad)

Table read: `data/literature_evidence.csv`, 1,304 data rows, last changed 2026-12-05 (4b527798, #331). Gate log read:
`scripts/logs/habitat/20261214_literature_verify.csv` (committed 2026-12-14; the plan named the 20261206 log, and this one
is newer): 1,304 rows, 0 failures, 60 `none_row`, 7 `verified_abstract`, 117 `verified_ocr`, 337 `verified_table`, 783
`verified_text`. Of the 429 flow-variable rows: 21 `none_row`, 77 `verified_ocr`, 139 `verified_table`, 192
`verified_text`; of the 38 new rows: 2 `verified_ocr` (1241, 1246), 13 `verified_table`, 23 `verified_text`.

- **Table-level count: 429 rows** with `variable` `instream_flow`, `depth` or `velocity`: 7 before #44 (121, 250, 257,
  264, 407, 497, 498), 384 in 687–1070, none in 1071–1145, 38 in 1146–1304.
- **The 38 new rows:** 1146–1150 (5, `FISH`, `instream_flow`), 1185 (GR migration `velocity`, `lab`, Macphee & Watts
  1976's swimming speed: fills no cell, the grid has no migration-velocity cell), 1241–1254 (14), 1287–1304 (18).
  By variable: 17 `depth`, 16 `velocity`, 5 `instream_flow`. No GR `swim_speed` or `leap_height` row exists (the plan
  expected some); the 15 GR `discharge` rows of the block are stream size, which "How to read the rows" already separates.
- **Gate grid (60 cells, 7 species × 9 cells less 3 SK skips): 60 filled, 39 with a valued row, 21 `none`-only.** The 21
  `none` rows are data rows 870–875 and 992–1006, exactly the file's two ranges. Against the table as of row 1070 three
  cells move, all GR: spawning depth 3 → 5 valued rows (new: 1241 Stewart et al. 1982, 1242 House 2021), spawning
  velocity 6 → 8 (1249 Stewart 1982, 1251 House 2021; 1250 has no bound), rearing velocity 5 → 8 (1253, 1254 McPherson
  2020; 1302 Hawkshaw & Shrimpton 2014). No other cell changes by a new row.
- **Rows edited in place since 2026-10-09 (`dbaceb05`): 118 of rows 1–1070 differ, 40 of them in the flow variables;
  one changes a value.** Row 698 (CH spawning depth, Bjornn & Reiser 1991 Table 4.5) was `min 30 cm`, `expert`, and is a
  `qual` row with no bound or value: the replacement PDF's text layer and OCR print the cell as "230", so `>=30` is not
  provable. So CH spawning depth's valued rows are **14, not 15**, and the file's "criteria ≥24–30 cm" becomes ≥24 cm
  (Levy & Slaney, rows 720, 721), with Bjornn & Reiser's ≥30 cm held only as 698's `qual`. Rows 497, 498 and 876–880
  had `citation_key` respelled (`hagen_weber2019Limitingfactors`, was `…a`); the rest are `quote_source` or quote
  re-reads (OCR to table or text, 34 rows) with no value change. All three scans-related sentences of the file hold in
  kind (77 flow rows are still gated by OCR: Ford 24, Raleigh 1984 18, Bjornn & Reiser 13, Hubert 7, Neuman & Newcombe
  6, McMahon 4, Hickman & Raleigh 2, Stuart & Chislett 2, Stewart 1982 1).
- **Every other figure of the species table holds by recount:** CH velocity 18 / 17, CH passage 3; ST 4, 4 / 4; CO 3, 2 /
  4; SK 2, 2; BT 4 (876, 886, 889, 894), passage `none`, 5 / 6; GR passage 2 (923, 924); WCT 3, `none`, 3 / 4. Row
  citations: every row the file cites still matches its species, stage, variable and sentence (159-line extract
  checked); 1011 and 280 in the extract are not citations.
- **Rearing depths:** the table now holds 15 GR depth rows for rearing (14: 1243–1248, 1287–1294) and overwintering (1295),
  none before, and no grid cell takes them. The file's "Out of scope, not written: rearing depths" is stale for GR.
- **Meaning audit** (read each row's page in its PDF, PDF page in parentheses): 1146–1149 and the MoF 2022 p. 8 text:
  the policy states "Greater than 20% lt MAD represent low flow sensitivity; between 10 and 20% moderate; less than 10%
  high", on long-term mean monthly discharge as a percent of long-term MAD, adjustable by region (PDF 8). They are risk
  classes for weighing a withdrawal, neither a need nor a second floor. 1150 (Iacarella 2025) states threat metrics on
  minimum August and maximum May %MAD-monthly, no threshold (PDF 45). 1241 and 1249 (Stewart 1982, PDF 42): "water depths
  of 0.1 - 0.4 m, and flows of 0.5 - 1.0 m/sec" where most spawning occurred. 1242, 1251 (House 2021 Table 3-3, PDF 97):
  56 incubating-egg sites, depth 0.15–0.86, velocity 0.0–1.26. 1250 (PDF 91): mean velocities of approximately 0.32 m/s.
  1253, 1254 (McPherson 2020 Table 3, PDF 44): young-of-year 0–1.12 (n = 22), juvenile 0.23–1.12 (n = 11). 1302
  (Hawkshaw & Shrimpton 2014 Appendix F, PDF 65): sites with grayling, 0.01–1.13. All match their rows. 1250 (House 2021, PDF 91) also matches. The other 25 of
  the 38 rows are gate-verified (quote found on its page), not meaning-read, and the revision cites them by number only for what their own columns say (variable, stage, bound, region), which the recount checks.
- **Sources of the 38 new rows (cred snapshot of the group library, 2026-12-15):** 14 sources. In `Fisheries/flow`: 4
  (Ministry of Forests 2022, Iacarella 2025, Stewart et al. 2007, Stuart & Chislett 1979), 9 rows. Not in it: 10 sources,
  29 rows; 9 of them (28 rows) are in `species/grayling` alone (Stewart 1982, House 2021, McPherson 2020, Stamford 2017,
  Den Beste & McCart 1984, Blackman 1997 report, Blackman & Hunter 1998 report, Hawkshaw & Shrimpton 2014, Blackman
  2002), and Macphee & Watts 1976 (1 row, 1185) is in `Fish Passage/passage_limits`. All seven cell-filling GR rows come
  from sources outside `Fisheries/flow`.
- **Collection (`FWTJDD8Z`, read 2026-12-15 through `cred::crd_zot_snapshot()`, first try):** 43 live top-level items,
  all 43 with a stored PDF. `data/flow_members.csv` has 26 rows (all 26 in the collection) and `data/flow_additions.csv`
  17, and 26 + 17 = 43. The header's 40 is stale.
- **`flow` store (bucket manifest read 2026-12-15 19:37 UTC, `cred:::.crd_manifest_read`):** 43 documents, 11,757
  chunks, completed 2026-12-04T04:50:01Z, built from knowledge branch `306-batch-32-0150-cred-item-record` at
  `a258f818`. The store holds as many documents as the collection now does; whether they are the same 43 was not checked
  (it needs a connect, which can replace a local store).
- **Timing table (`data/life_history_timing.csv`, 42 rows):** BULK (BT, CH, CO, SK, ST), MORR (BT, CH, CO, CT, PL, SK,
  ST), UFRA (CH, 2 rows), COTR (CH, 2 rows). No `rearing` rows, no GR, cutthroat written `CT`: the file's "covers only
  BULK and MORR" is stale, the rest holds.
- **Neighbours:** `research/modelled_discharge.md` (line 166), `research/habitat_literature.md` (line 16) point to the
  file and restate no figure; `CLAUDE.md` names it at line 167 (the plan said 160; main moved it). In the three
  rearing files the cited rows still say what they are cited for: 998 and 1003 are `none` rows for GR and WCT rearing
  flow, 1039 (50 % MAD, optimum) and 1040 (25 % MAD, min) are Raleigh et al. 1984's RB rows, 961 is Ford et al.'s `qual`
  row. One staleness for move 46, not edited here: `grayling_rearing_tuned.md` (line 36) says the literature in the repo
  "says nothing about stream size or slope", and the table now holds 28 GR gradient, 27 channel-width and 15 discharge
  rows.
