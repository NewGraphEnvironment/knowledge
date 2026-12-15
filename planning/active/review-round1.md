## Checklist read
- code-check.md: headings read (mechanisms "A guard that fails toward pass", "Verification that reads its own output", "One fact derived twice", "A guard's scope, escape hatches, and remedies"); the remaining headings not read (about 30).
- code-check-r.md: headings read (`R CMD build` ships ..., "A pluralisation marker ..."); the other headings not read (about 190), none apply to a prose file.
- code-check-shell.md, code-check-spatial.md: no heading applies to a prose research file; not read beyond the index.
- code-check-python.md: in full (index form).
- index, diff and changed files read from file.

Recounted independently from `data/literature_evidence.csv` (CSV parser), the gate log, the `0280` flow-grid rule, `data/flow_{members,additions}.csv`, `data/life_history_timing.csv`, `git show dbaceb05:data/literature_evidence.csv`, the policy PDF, a fresh cred snapshot of the group library and the bucket manifest. All of these held:

- 429 flow-variable rows (7 before #44, 384 in 687-1070, 38 in 1146-1304: 33 GR from 12 sources, 5 FISH from 2).
- 60 cells, 39 valued, 21 none-only (870-875, 992-1006). Three GR cells moved: spawning depth 3 to 5, spawning velocity 6 to 8, rearing velocity 5 to 8.
- CH spawning depth has 14 valued rows (703, 704, 720, 721, 731, 738, 740, 742, 744, 762, 763, 766, 777, 849). Every other per-cell count in the species table matches (CH velocity 18/17, ST 4 and 4/4, CO 3 and 2/4, SK 2 and 2, BT 4, 5/6, GR 5 and 2, 8/8, WCT 3, 3/4).
- Every row the diff adds or changes in the species table matches its species, stage, variable, bound, value and source, including 698 (now `qual`, no value) and the GR rows 905, 914, 915, 923, 924, 1241, 1242, 1249, 1251, 1253, 1254, 1302.
- The 38 later rows break down as written: 7 fill a cell, 15 rearing or overwintering depths (1243-1248, 1287-1295), 3 rearing-velocity optima (1299-1301), 7 no-bound rows (1250, 1252, 1296-1298, 1303, 1304: 3 `qual`, 4 single values), and 1185 (GR migration velocity). Sites for 1241/1249, 1242/1251, 1253/1254 and 1302 match the rows' `region` column.
- 40 of the 391 pre-1071 flow rows differ from `dbaceb05` (2026-10-09). Only row 698 lost a value. Rows 497, 498 and 876-880 differ only in `citation_key`.
- Gate log: 429 flow rows, 21 `none_row`, 408 verified.
- Timing table: BULK (BT CH CO SK ST), MORR (BT CH CO CT PL SK ST), UFRA (CH), COTR (CH); no `rearing` rows and no GR.
- The 2022 policy (PDF pp. 7-8, 14) says what the new bullet says: classes of lt MMD as a percent of lt MAD, above 20 low, 10-20 moderate, below 10 high, regions may adjust. The Ptolemy & Lewis 20 % finding sits on pp. 7-8 just before the classes without being tied to the edge. p. 14 says "derived from methods currently used in B.C." Rows 1146-1149 are FISH, `expert`, `monthly_mean` with no bound.
- Collection `FWTJDD8Z`: re-read through `cred::crd_zot_snapshot()` today, 43 live items, all 43 with a PDF. 26 + 17 = 43. The four Fisheries/flow items among the 38 rows are the policy, Iacarella, Stewart 2007 and Stuart & Chislett. 9 + 28 + 1 = 38 and 28 + 1 = 29. The `flow` store's manifest entry reads 43 documents, 11,757 chunks, completed 2026-12-04T04:50:01Z. I did not re-read which collection each of the nine grayling-only items is in, so the 28/1 split rests on the author's snapshot. It is consistent with the member and addition files.
- `research_check.sh` reads the file as words=2982, sections=1, OK (limit 3,000, so 18 words of headroom).
- No host, home path (in `research/`), private repo name, credential path or env file in `research/`.

## Findings
- **[severity: fragile]** research/README.md:26 (the `flow_requirements.md` row) — "none for GR and WCT, whose depths and velocities now rest on 12 more sources" is unsupported as worded. The 12 sources are grayling's only: no new row of any kind was added for WCT, whose cells are unchanged at 3, `none`, 3/4. Of grayling's 12 new sources, only 4 fill a cell (Stewart 1982, House 2021, McPherson 2020, Hawkshaw & Shrimpton 2014). The others contribute rows that fill no cell (rearing depths, optima, no-bound rows, the culvert test 1185), and 2 of the 12 are Fisheries/flow items whose rows were already counted before. The file's own Status says three GR cells moved. A reader of the index would take "GR and WCT depths and velocities rest on 12 more sources" as 12 sources behind filled cells.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" (a quantifier checked against its set: the "12 more sources" is stated of GR and WCT together)
- **[severity: fragile]** research/flow_requirements.md:197 — the "Out of scope, not written" bullet reads "rearing depths, except grayling's (1243–1248, 1287–1295)". Row 1295 is an overwintering depth (GR, `overwintering`), not a rearing depth, and the sentence at line 123 correctly says "rearing or overwintering depths". It is an exception to a list item about rearing, so the cited range is wider than the claim. Overwintering depths for other species are not out-of-scope-listed anywhere, and there are none in the table, so it is a precision slip only.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" (quantifier scope)
- **[severity: fragile]** planning/active/progress.md:13, 17 — the pasted "Resume" block carries a home-relative checkout path (`~/Projects/repo/...`, kind: local path) in a tracked file of a public repo. CLAUDE.md says `planning/` from 2026-10-16 carries no home paths. The path is tilde-relative and names no user, but it is the local-path class the rule excludes. The block is the coordinator's resume text and may be dropped at archive.
  - **Rule:** none

No false claim, miscount, wrong row number or internal contradiction found in `research/flow_requirements.md`. The old counts ("15 rows", "≥24–30 cm", "covers only BULK and MORR", "40 items") are gone with no leftover contradiction. "Every quote verifies" is correctly qualified to the 408 non-`none` rows.
