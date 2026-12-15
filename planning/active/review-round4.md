## Checklist read
- code-check.md: headings read (mechanisms "A guard's scope, escape hatches, and remedies", "One fact derived twice", "Verification that reads its own output", "A guard that fails toward pass"); the remaining headings (about 30) not read.
- code-check-r.md, code-check-shell.md, code-check-spatial.md: headings only, none applies to a prose research file; not read beyond the index.
- code-check-python.md: in full (index form).
- index, diff and changed files read from file.

Probes this round (all from `$TMPDIR/r4`, nothing in the repo edited): `data/literature_evidence.csv` through a CSV parser (all 429 rows, rows 121/250/257/264/407/497/498, the 38 later rows, every row number the untouched text cites); `git show dbaceb05:data/literature_evidence.csv` against today's for the closing #412 paragraph; a `crd_zot_snapshot('~/Zotero', tries = 6)` copy of `zotero.sqlite` (group library 9) for collection membership of the items behind the seven earlier rows, matched by title because Better BibTeX's search database holds no key for library 9; `data/flow_members.csv` / `flow_additions.csv`; `data/life_history_timing.csv`; `research/modelled_discharge.md` (lines 20-67, 140-172); the bucket manifest read with `cred:::.crd_manifest_read` (flow store: 43 documents, 11,757 chunks, completed 2026-12-04T04:50:01Z); a grep of the changed files and `planning/active` for host, path and private-repo names.

## Findings

- **[severity: fragile]** research/flow_requirements.md:149-151 (beside the hunk at 142-144) — "#42 found that the model overstates drought low flows, so a modelled month that clears a need in a dry year is weak evidence that the need was met." The edit at 143 now tells the reader that the modelled monthly flow is "a 30-year climatology", and the very next bullets hand them that flow to compare with a need. A 30-year climatology month is not a dry-year month: `modelled_discharge.md` line 61 says "These are normal-year flows. Both sources are 30-year climatologies, so no single dry year is in them, and the Houston check below (the model 2-3x high in drought Septembers) is a property of PCIC's year-by-year series, not of the published means." So the sentence's premise (the model overstates drought low flows) is a property of the daily/year-by-year PNWNAmet run (lines 140-162 of that file), not of the monthly flows the bullet is about, and "a modelled month ... in a dry year" does not exist in the published monthly means. The two sentences, 143 and 149, now sit 6 lines apart and point opposite ways about what a "modelled monthly flow" can say of a dry year. Smallest fix: say the monthly means are normal-year flows with no dry year in them, so a month that clears a need says nothing about a dry year (gauges do), and cite the year-by-year series for the 2-3x overstatement.
  - **Rule:** code-check.md "One fact derived twice" (the same fact stated in two places with different scope; the new 30-year wording is right and the untouched sentence next to it was written for the year-by-year series)

- **[severity: fragile]** research/flow_requirements.md:18 — "The earlier rows 250, 257, 264 and 407 rest on `Fisheries/habitat_modelling` items, which sit in neither." Measured: all four rows' items are in `Fisheries/habitat_modelling` and in neither `Fisheries/flow` nor `species/grayling` (Sloat et al. 2017, K7B7B8RF: habitat_modelling only; Cooney & Holzer 2006, S3IPNXIN: habitat_modelling, temperature and `Fish Passage/passage_limits`), so the sentence is true if "neither" means the flow collection and the grayling collection. But the sentence before it names two other collections as the places the outside items come from (`species/grayling` and `Fish Passage/passage_limits`), and "neither" reads equally as those two; read that way it is false for row 407, whose item sits in `passage_limits` (the same collection the 1185 culvert row is credited to). Name the collections: "which sit in neither `Fisheries/flow` nor `species/grayling`". Low severity; the claim is right, the label is not unambiguous (the round 1-3 mechanism).
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" (a stated membership set must name its set)

- **[severity: fragile]** research/flow_requirements.md:146-147 — "`percentile` rows (Hatfield 2003), which need the daily distribution." Row 1027 (Bradford & Heinonen 2008, FISH rearing, `min` 50, unit `percentile`, metric `unstated`) is also a `percentile` row, and its own note says the page does not say whether the Q50 is a median of monthly means or of daily flows, so "which need the daily distribution" is not true of it, and the parenthesis names one source as if it were the set. The #412 edit at 143 makes the section a rule for which rows compare with a monthly flow, so the omission now matters: 1027 is a percentile row that the section's rule neither compares nor excludes. Fix: "`percentile` rows (Hatfield 2003; Bradford & Heinonen's Q50, row 1027, whose basis the page does not state)" or state that 1027 is undecided.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" (a quantifier over a set whose members were not all read)

## Answers to the four questions

1. **The fixes of b0b9f6e3 against primary sources.** Snapshot read today (library 9, deleted items excluded): the items behind rows 250, 257, 264 (Sloat 2017, `K7B7B8RF`) and 407 (Cooney & Holzer 2006, `S3IPNXIN`) are in `Fisheries/habitat_modelling`; neither is in `Fisheries/flow` (43 items) or `Fisheries/species/grayling` (42 items), so "neither" holds for the two collections the paragraph's first sentence names (finding 2 on the wording). "A 30-year climatology" is what the published monthly flows are: `modelled_discharge.md` lines 28-31 give both sources 1981-2010, and line 61 says "Both sources are 30-year climatologies" (the pre-wet#103 build was 1951-2012, but the table comment names 2026-10-19, after wet#103). The policy wording "long-term mean monthly discharge ... long-term MAD" matches row 1146's note and the policy's p. 8 per round 3. The dropped '40 items' clause and the dropped sites sentence leave no dangling reference (no later text cites Adsett Creek, the Fond du Lac River, the Little Nahanni or Williston by name; grep).
2. **Untouched text.** Enumeration below; two further sentences beside the changed text are not true as written (findings 1 and 3). All other facts about the collection, the sources, counts, species/cells, provincial standards, timing table, scans, Bjornn & Reiser, Tennant/Ptolemy/Hatfield rows, `monthly_mean` and `percent MAD` hold against the table as it is today.
3. **Quantified claims.** "43 items, all with a PDF (26 + 17)": snapshot 43 items in `Fisheries/flow`, members file 26 rows, additions file 17 rows, 26 + 17 = 43; the store manifest read today agrees (43 documents, completed 2026-12-04T04:50:01Z). "The earlier rows 250, 257, 264 and 407" vs. the header's seven (121, 250, 257, 264, 407, 497, 498): rows 121 (`gottesfeld_rabnett2007SkeenaFish`, item `ZVQW88AW`: in `flow`, habitat_modelling and others) and 497, 498 (`hagen_weber2019Limitingfactors`, item `YC3EQ8T8`: in `flow`, habitat_modelling, temperature, references, bull_trout) sit in `Fisheries/flow`; the other four do not. So the four named are exactly the earlier rows outside `Fisheries/flow`, and the set is complete. Beyond the seven, no other row of the 429 has a key outside the 26 members and the 17 additions (every other key not in `flow_members.csv` matches an additions title or is a later row: Beecher & Caldwell 2022, Tennant, Ptolemy & Lewis, Hatfield 2002 and 2003, DFO 2013, USFWS 2007, Hubert 1985, Hatfield & Bruce, Bradford & Heinonen, McMahon, Hickman & Raleigh, Braithwaite for 687-1070; the 38 later rows as in round 3).
4. **Leaks.** None. `research/flow_requirements.md`, `research/README.md` and `planning/active/*.md` hold no home path, host, tunnel, env-file path, private repo link or private repo name at HEAD (the one earlier home path and the `~/.Renviron` mention were removed in the branch; the home path was in `planning/active/task_plan.md` before the branch began and the many in `planning/archive/` pre-date the branch and are left as they were by the repo's rule). The only private name is `soul` in words ("soul's `research_check.sh`"), as the tracked `CLAUDE.md` already does.

## Considered and not findings
- Closing #412 paragraph: 391 flow rows in rows 1-1070 both tables, 40 edited in place (list recomputed: 497, 498, 688, 692-702, 704, 705, 711-716, 718, 719, 876-880, 915-921, 924, 951, 954, 955), only 698 lost a value, key changes 497, 498, 876-880: all as written. 13 = 5 + 7 + 1 holds.
- "Of the 45 `discharge` rows before #44": 44 discharge rows below row 687 plus row 121 (now `instream_flow`) = 45.
- Ptolemy bullet (line 73-78) lists rows 803-809, which include the 10 % rows 803 and 804 beside "20 % MAD"; the bullet's 20 % list is the standards, and 803/804 are the wetted-width threshold and a canyon variant, cited as a row range of the source, not as 20 % rows. Not a defect.
- "`life_history_timing.csv` has no `rearing` rows, no GR, writes cutthroat as `CT`; BULK and MORR several species, UFRA and COTR CH alone": 42 rows, stages spawning/migration/incubation/emergence/outmigration/fry_migration/overwintering, species CH CO ST BT SK CT PL; BULK has CO BT ST CH SK, MORR has PL CO BT ST CT CH SK, UFRA and COTR CH only: true. (One `overwintering` row exists; the sentence says only that there are no `rearing` rows.)
- Store text claims on scans (McMahon, Raleigh 1984, Hickman & Raleigh): not re-read; they are unchanged by the diff and not touched by round 3.

## Enumeration (sentences of research/flow_requirements.md outside the diff hunks that state a fact about the collection and sources, row and item counts, cells with values or none, provincial standards, the timing table, scans, Bjornn & Reiser, Tennant/Ptolemy/Hatfield rows, `monthly_mean`, `percent MAD`)

The file has about 150 sentences or clauses; the set below is 46 that state such a fact outside the hunks (hunk text is in rounds 1-3). Verdict `holds` unless stated; T = table, Z = Zotero snapshot, W = table at dbaceb05.

| # | Lines | Claim | Check | Verdict |
|---|---|---|---|---|
| 1 | 3-5 | Verified 2026-12-15; 1,304 rows; 429 rows | T | holds |
| 2 | 5-8 | 687-1070 #44's; 1015-1070 six sources; 121, 250, 257, 264, 407, 497, 498 earlier; #44 recoded all but 407 | T row ranges; W; round 1 | holds |
| 3 | 8-9 | 38 later rows, 33 GR from 12 sources, 5 FISH from two | T | holds |
| 4 | 9-10 | gate log 2026-12-14, all 429 verify or `none` | round 3 | holds |
| 5 | 11-14 | collection 43 items with PDFs, 26 + 17; store 43 documents completed 2026-12-04 | Z; manifest | holds |
| 6 | 14-17 | 9 of the 38 from four `flow` items; 29 outside; 28 from nine in grayling; one in `passage_limits` | Z; round 3 | holds |
| 7 | 17-18 | 29 read from the group library's PDFs; earlier four rows in `habitat_modelling` | Z | holds (wording, finding 2) |
| 8 | 20-21 | 60 cells, 39 valued, 21 `none`-only, rows 870-875, 992-1006 | re-run in round 3; none rows listed | holds |
| 9 | 21-23 | flow needs for CH and ST, thin for BT; CO and SK only a September low flow (865, 866); GR, WCT none | instream_flow rows by species: BT 885(qual) 901 902; CO 865; SK 866; GR and WCT only `none` rows | holds |
| 10 | 23-25 | spawning depth, spawning and rearing velocity for every species (SK no rearing velocity); passage depth `none` for BT, WCT | round 3 | holds |
| 11 | 25-27 | six late sources; none fills a `none`-only cell; 38 rows move three GR cells (3 to 5, 6 to 8, 5 to 8); FISH rows fill none | T | holds |
| 12 | 31-37 | 45 `discharge` rows before #44, one a need (121); Isaak, Boughton & Goslin (310, 311, 318, 319) `discharge` | T: 44 + 121; keys, variable | holds |
| 13 | 37-41 | units; Q95; `m bankfull` fills no cell; cm/s not rescaled | round 1 | holds |
| 14 | 42-47 | `metric` `unstated` on most rows; policy `monthly_mean` (1146-1149); Tennant instantaneous; Warkentin and Gottesfeld average September (865, 866) `monthly_mean`; 121 `unstated`; DFO 30 % instantaneous | T metric column | holds |
| 15 | 48-57 | `bound` definitions; 760, 1039, 1041 optimum; 30-200 % no bound (807, 808, 822, 823; qual 809, 824); policy classes no bound | T | holds |
| 16 | 58-70 | `species_code` scopes; ST/RB twins; `CT` never `WCT`; row 928 Ford fry <1 cm/s; year-round standards coded `rearing` FISH (847, 848) | T | holds |
| 17 | 73-78 | Ptolemy standards: rows 819-824, 826, 803-809, 818; 20 %, 30-200 %, 50-100 % | T (825 ST 50-100) | holds (see considered) |
| 18 | 83-85 | Hatfield 2003 row 847, 90th to 20th percentile, needs daily flows | T 847 note | holds |
| 19 | 94-95 | DFO 2013 row 848, 30 % MAD instantaneous, a screening level | T | holds |
| 20 | 96-104 | Tennant rows 791-802 (10/10, 10/30, 20/40, 30/50, 40/60, 60-100) and Neuman & Newcombe 788, 789 | T | holds |
| 21 | 105-106 | Raleigh 1986 760, 761 (50 % excellent, 25 % poor); Bjornn & Reiser, Keeley & Slaney depths | T | holds |
| 22 | 112-118 | table rows and cell counts per species | round 3 enumeration (rows 31-47) | holds |
| 23 | 120-122 | counts by the gate's rule, recounted 2026-12-15 | round 3 | holds |
| 24 | 124-127 | 33 GR rows after 1070; seven fill a cell; fifteen rearing/overwintering depths; three optima; seven no bound; 1185 | T | holds |
| 25 | 129-133 | row 777 4.0-8.1 m; `none` rows 870-875, 992-1006; coho and sockeye charted without standard | T | holds |
| 26 | 137-138 | Warkentin 10.6 m3/s Nicola; Gottesfeld 1 m3/s upper Bulkley; `monthly_mean` m3/s rows compare directly | T 865, 866 | holds |
| 27 | 139-141 | `percent MAD` rows scaled by MAD; most `unstated` | T | holds |
| 28 | 145-148 | instantaneous rows (Tennant, DFO) not comparable; percentile rows (Hatfield 2003) not comparable | T | **finding 3** (1027) |
| 29 | 149-151 | #42 overstates drought low flows; a dry-year month is weak evidence | `modelled_discharge.md` 61, 140-162 | **finding 1** |
| 30 | 151-154 | timing table: no `rearing`, no GR, `CT`; BULK, MORR, UFRA, COTR | CSV | holds |
| 31 | 159-163 | Hatfield & Bruce 1015-1026: equations as `qual`; chinook, rainbow, steelhead, salmonids pooled (CH 1015-1017, RB 1018-1020, ST 1021-1023, SALMONIDS 1024-1026) | T | holds |
| 32 | 164-167 | Bradford & Heinonen 1027-1032: Q50 monthly flow (1027), 10 % MAD (1028), four `qual` rows (1029-1032) | T | holds |
| 33 | 168-169 | McMahon 1033-1036 | T | holds |
| 34 | 170-172 | Raleigh 1984 1039-1056 (18 rows), base flow 50 % / 25-50 % | T | holds |
| 35 | 173-175 | Hickman & Raleigh 1037, 1038 (11-92 cm/s, 15 cm); optimum only through Ford (943: 30-60 cm/s CT optimum) | T | holds |
| 36 | 176-177 | Braithwaite 1057-1070, 14 rows, coded `CT` | T | holds |
| 37 | 179-187 | Ford rows 954, 955, 960, 961, 963 `qual`; 936, 942, 943, 958, 959, 962, 964 notes | T kinds | holds |
| 38 | 191-192 | store holds no text for McMahon scan; garbled layer for Raleigh 1984 and Hickman & Raleigh | not re-read | unchanged by diff |
| 39 | 193-203 | out of scope; rearing and overwintering depths except grayling's (1243-1248, 1287-1295); redd means 881-883 and 900 no-bound `dist` | T | holds |
| 40 | 204-207 | Neuman & Newcombe scans; Bjornn & Reiser OCR "230", row 698 `qual`, no value | T 698; round 3 | holds |
| 41 | 211-217 | log verifies 429 rows but the 21 `none`; audit rounds 58/325, 24/77, 0/44 | round 1 | holds |
| 42 | 218-230 | late audit 5/56 plus 12, 6/17, 1/7; same-page groups 34 | round 1 | holds |
| 43 | 232-235 | 40 of 391 edited in place; only 698 lost a value; 13 of 38 read against PDFs | W vs T | holds |
| 44 | README row | four sources gained by GR cells (stewart_etal1982, house2021, mcpherson2020, hawkshaw_shrimpton2014) | T keys of the seven cell rows | holds |
| 45 | 156-158 | six late sources "reached the collection" and were read | members/additions; `1fad955b4` "Add six more flow sources" | holds |
| 46 | 3-4 | companion to `thermal_requirements.md` (#38), `modelled_discharge.md` (#42) | files exist | holds |
