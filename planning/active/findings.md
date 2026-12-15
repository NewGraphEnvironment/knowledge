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
