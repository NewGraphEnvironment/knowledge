## Checklist read
- code-check.md: headings read (mechanisms "A guard that fails toward pass", "Verification that reads its own output", "One fact derived twice", "A guard's scope, escape hatches, and remedies"); the remaining headings (about 30) not read.
- code-check-r.md, code-check-shell.md, code-check-spatial.md: headings only, none applies to a prose research file; not read beyond the index.
- code-check-python.md: in full (index form).
- index, diff and changed files read from file.

Probes this round (all from `$TMPDIR`, nothing in the repo edited): `data/literature_evidence.csv` through a CSV parser; `git show dbaceb05:data/literature_evidence.csv` compared column by column; `0280`'s `FLOW` and `meets_flow` read and re-run in Python for all 60 cells; the gate log `20261214_literature_verify.csv`; `data/life_history_timing.csv`; a copy of `zotero.sqlite` with its `-wal` for collection membership and the 43 PDFs' attachment test; pdftotext of the policy PDF (pp. 7-8), Macphee & Watts 1976 (p. 24) and the Bjornn & Reiser OCR copy (Table 4.5); `research/modelled_discharge.md`.

## Findings

- **[severity: fragile]** research/flow_requirements.md:11-18 — "The sources are the group's `Fisheries/flow` collection ... and the `flow` store, and for most grayling rows the `species/grayling` collection." The sentence was edited to add the grayling exception, but it still names those two collections as the sources of the whole 429-row set, and four of the earlier-issue rows named in line 7 rest on items that are in neither: rows 250, 257 and 264 (CO, PK, CM depth, Sloat et al. 2017) and row 407 (ST velocity, Cooney & Holzer 2006). Those two items are in `habitat_modelling` (the second also in `temperature` and `passage_limits`) and are not among the 43 items of `Fisheries/flow` (not in `data/flow_members.csv`, not among the collection's titles in a snapshot read today). The rewrite accounts for the 29 outside items among the 38 later rows and leaves these four, so the claimed set is wider than the evidence, the same mechanism as rounds 1 and 2. Smallest fix: add "and, for rows 250, 257, 264 and 407, items of the `habitat_modelling` collection", or word the sentence as "most rows".
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" (a stated source set checked against the members it is claimed for)

- **[severity: fragile]** research/flow_requirements.md:43-44 and 143-145 — "The Province's 2022 policy classes a month's mean flow" and "the 2022 policy's rows (1146–1149) class a month's mean flow as a percent of MAD". The policy (p. 8) bases flow sensitivity on "long-term mean monthly discharge (lt MMD) as a percentage of long-term mean annual discharge (lt MAD)" (row 1146's note says the same, and line 87 of this file says "long-term"). Both sentences drop "long-term", so they state of any month's mean flow what the policy states of the climatological monthly mean. The conclusion in 143-145 ("a modelled monthly flow divided by the segment's MAD sets against the 20 and 10 % edges directly") is true only because wet's monthly flows are 30-year climatologies (`modelled_discharge.md` line 61); the bullet does not say so, and it sits beside a sentence on dry years, where a single year's month would fall below an edge the policy does not apply it to. Low severity: the rows' `monthly_mean` metric is right.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" (a quantity stated by the source's definition, not a looser one)

## Considered and not findings
- Row 698 text (Scans bullet and the CH depth cell): the replacement's text layer and OCR print the summer chinook cell as "230" (row's quote and the OCR copy's Table 4.5 agree); the same OCR prints fall and spring chinook "≥24" as "224", so "230" is arguably "≥30", but the file claims only that the value is not provable, which holds. "its chinook ≥30 cm cell" leaves out "summer", harmless: it is the only chinook ≥30 cell.
- The closing paragraph's "(quote re-reads, and a respelled key ...)" omits that 7 of the 33 non-key edits also reworded a note (701, 705, 712, 714, 715, 718, 954); none changes a value or a cited claim (954's note gains detail and keeps the sentence the file cites it for). The enumerated categories are right.
- Untouched "Out of scope, not written: values with no bound, by the salmon draft": scoped to those drafts and already lists the trout draft's no-bound `dist` rows as written, so the four new single-value grayling rows (1250, 1252, 1297, 1298) do not contradict it.
- Home paths, hosts, env files, private repo names: none in `research/flow_requirements.md`, `research/README.md` or `planning/active/*.md` (the only grep hits are review files quoting the earlier finding). `research_check.sh`: words=2990, OK.

## Enumeration (every sentence or clause the diff added or changed in `research/flow_requirements.md` and `research/README.md`)

Verdict `holds` unless stated. Sources: T = `data/literature_evidence.csv` row columns, G = gate log, P = policy PDF, M = Macphee & Watts PDF, Z = Zotero snapshot, W = `git show dbaceb05`.

| # | Clause | Source and check | Verdict |
|---|---|---|---|
| 1 | Verified 2026-12-15 | date of the work | holds |
| 2 | Issues: #44, re-verified in #412 | issue refs | holds |
| 3 | 1,304 data rows, last changed 2026-12-05 | T row count; `git log` 4b527798 | holds |
| 4 | 429 rows with the three variables | T: 429 | holds |
| 5 | 687–1070 are #44's; 121, 250, 257, 264, 407, 497, 498 earlier | T: 384 in 687–1070, those 7 below 687 | holds |
| 6 | 1146–1304 hold 38 later rows | T: 38, first 1146, last 1304 | holds |
| 7 | 33 GR depth and velocity rows from 12 sources | T: 33 GR, 12 citation keys | holds |
| 8 | 5 `instream_flow` rows coded FISH from two | T: 1146–1150, 2 keys | holds |
| 9 | gated by `0280`, log 20261214, all 429 verify or are `none` rows | G: 192+139+77 verified, 21 none_row, 0 other | holds |
| 10 | sources: `Fisheries/flow`, `flow` store, species/grayling for most GR rows | Z, members file | **finding 1** (rows 250, 257, 264, 407) |
| 11 | collection held 43 items, all with a PDF; 26 + 17; header said 40 | Z: 43 items, 43 with a PDF attachment; members 26, additions 17 | holds |
| 12 | `flow` store entry held 43 documents, completed 2026-12-04 | manifest read by rounds 1 and 2 (not re-read; no AWS keys needed to check files, count agrees with 11) | holds (not re-read) |
| 13 | 9 of the 38 from four Fisheries/flow items (policy, Iacarella, Stewart 2007, Stuart & Chislett) | T: 4+1+3+1 rows; Z: all four in `flow` | holds |
| 14 | 29 from outside: 28 from nine in species/grayling | T: 3+3+4+1+2+7+4+2+2 = 28; Z: each in `grayling`, none in `flow` | holds |
| 15 | one culvert-test velocity from `Fish Passage/passage_limits` | Z: Macphee & Watts in `passage_limits` only | holds |
| 16 | those 29 read through `0280` from the group library's PDFs, not the `flow` store | store holds only the 43 `flow` items | holds |
| 17 | Status: 60 cells, 39 valued, 21 `none`-only, rows 870–875 and 992–1006, `meets_flow` | re-run of `meets_flow`: 60/39/21; none rows are exactly those ranges | holds |
| 18 | the 38 rows move three cells, all GR: spawning depth 3→5, spawning velocity 6→8, rearing velocity 5→8 | recount with and without rows >1070 | holds |
| 19 | the five FISH rows fill no cell | `species_code` FISH is not in the grid | holds |
| 20 | (untouched, re-checked) values for every species in spawning depth/velocity, rearing velocity but SK; passage depth `none` for BT, WCT | recount | holds |
| 21 | metric bullet: the 2022 policy classes a month's mean flow, so 1146–1149 are `monthly_mean` | T metric column; P p. 8 says long-term mean monthly | **finding 2** (wording) |
| 22 | bound bullet: 2022 classes have no bound; the value is an edge (20 or 10 %), not a minimum | T: bound empty on 1146–1149 | holds |
| 23 | "instream-flow standards of those 2002 and 2003 documents; the 2022 policy makes a different kind of statement" | the list names Hatfield 2002, Ptolemy & Lewis 2002, Hatfield 2003 | holds |
| 24 | the policy (rows 1146–1149) and Iacarella (1150) | T keys | holds |
| 25 | classes a month by long-term mean monthly discharge as a percent of long-term MAD; above 20 low, 10–20 moderate, below 10 high; regions may adjust (p. 8) | P p. 8 | holds |
| 26 | the classes weigh the risk of a withdrawal and state no need | P ("sensitivity ... to water withdrawals"); rows' notes | holds |
| 27 | each edge a FISH, `expert`, `monthly_mean` row with no bound, one for rearing and one for overwintering | T: 1146–1149 | holds |
| 28 | the policy gives Ptolemy & Lewis's 20 % for summer and winter rearing flows just before the classes | P pp. 7–8: "required to conserve adequate summer and winter rearing flows for juvenile fish" | holds |
| 29 | without saying its 20 % edge comes from it; rows neither a second floor nor an independent source for the 20 % (805, 806) | P silent on the edge's source; T 805, 806 are P&L FISH rearing, overwintering 20 % `min` | holds |
| 30 | Iacarella score low/high flow as minimum August, maximum May percent of MAD-monthly, no threshold (1150, `qual`) | T 1150 quote and note | holds |
| 31 | CH depth cell: 14 rows | recount 14 | holds |
| 32 | ≥24 cm criterion (Levy & Slaney, 720, 721) | T: fall, spring chinook, `min` 24 cm, Levy & Slaney | holds |
| 33 | HSI zero edges at 9–15 cm (Raleigh, 731, 738, 740, 742, 744) | T values 15.2, 9.1, 12.2, 15.2, 15.2 cm; notes "SI 0 at and below" | holds |
| 34 | 0.35–1.55 ft (Beecher, 762, 763, 766) | T 0.55, 1.55, 0.35 ft | holds |
| 35 | Clear Creek's 0.8–7.0 ft HSC (849) | T 849 | holds |
| 36 | observed redd depths (703, 704, 777) | T kinds `dist`; 703 is a minimum seen | holds |
| 37 | 0.24 m passage (687–689) | T: CH migration depth `min` 0.24 m, 3 rows | holds |
| 38 | Bjornn & Reiser's ≥30 cm criterion (698) holds no value | T 698 `qual`, no value; OCR copy prints "230" | holds |
| 39 | ST depth cell: 4 rows; ≥24 cm (724); HSI edges at 0.65 and 0.4 ft (773, 853); observed 0.2–1.5 m (782) | T: 724 `min` 24, 773 `min` 0.65 ft, 853 range 0.4–28.5 ft (lower edge), 782 range 0.2–1.5 m `dist` | holds |
| 40 | ST "/ 0.18 m" passage | T 726 | holds |
| 41 | CO depth cell: 3 rows; ≥18 cm (722), Beecher's 0.15 ft zero edge (769), McMahon's ≥15 cm at preferred redds (1034) | T | holds |
| 42 | SK depth cell: 2 rows; ≥15 cm (723), 0.15 ft zero edge (771) | T | holds |
| 43 | GR depth cell: 5 rows; Stewart 2007 (905), Hubert 1985 (914, 915), Stewart 1982 (1241), House 2021's incubating-egg sites (1242) | T keys, stages, bounds; 1242 note "56 incubating-egg sites" | holds |
| 44 | GR passage: 0.3 ft zero edge (924), 0.4 ft minimum suitable (923) | T notes | holds |
| 45 | GR velocity 8 / 8 rows; new 1249, 1251 / 1253, 1254, 1302 | recount 8 and 8; the new rows are exactly those | holds |
| 46 | WCT depth cell: 3 rows (926, 929, 933) | recount | holds |
| 47 | unchanged counts in the same cells (CH velocity 18/17, ST 4/4, CO 2/4, SK 2, BT 4, 5/6, WCT 3/4) | recount | holds |
| 48 | "Each figure counts the cell's valued rows by the gate's rule (species, stage, variable, a bound on the cell's side, no `m bankfull`)" | `meets_flow` and `FLOW$bounds` | holds |
| 49 | "recounted on 2026-12-15" | done | holds |
| 50 | of the 33 GR rows after 1070, seven fill a cell (1241, 1242, 1249, 1251, 1253, 1254, 1302) | recount | holds |
| 51 | fifteen are rearing or overwintering depths (1243–1248, 1287–1295) | T: 14 rearing + 1295 overwintering, no other rearing/overwintering depth row in the table | holds |
| 52 | three rearing-velocity optima (1299–1301) | T bound `optimum`, rearing, velocity | holds |
| 53 | seven have no bound (1250, 1252, 1296–1298, 1303, 1304): three `qual`, four single values | T: `qual` 1296, 1303, 1304; singles 1250, 1252, 1297, 1298 | holds |
| 54 | 7+15+3+7+1 = 33, disjoint | row-by-row | holds |
| 55 | 1185: culvert-test velocity that stopped every spawning-run grayling under 300 mm | M p. 24: in the 30.5 m culvert 1.5 m/s "stopped all grayling under 3"00 mm in length (Table 10)"; 301–340 mm: 3 of 40 and 2 of 21 passed; T 1185 note "spawning-run" | holds |
| 56 | sites: Adsett Creek (1241, 1249), Fond du Lac River (1242, 1251), Little Nahanni (1253, 1254), Williston Reservoir watershed streams (1302) | T region column | holds |
| 57 | comparison bullet: 2022 rows class a month's mean flow as a percent of MAD; modelled monthly flow ÷ MAD sets against 20 and 10 % edges directly | P p. 8; `modelled_discharge.md` l. 61 (30-year climatologies) | **finding 2** |
| 58 | "They are risk classes, so a month below an edge is not a failed need" | P, row notes | holds |
| 59 | timing table: covers BULK and MORR for several species, UFRA and COTR for CH alone, read 2026-12-15 | CSV: BULK 5 species, MORR 7, UFRA CH, COTR CH | holds |
| 60 | (untouched, re-checked) no `rearing` rows, no GR, cutthroat as `CT` | CSV stages and species | holds |
| 61 | Left out: rearing and overwintering depths except grayling's (1243–1248, 1287–1295), which the table holds and the grid has no cell for | T: no other species has a rearing/overwintering depth row; the grid has depth cells for spawning and migration only | holds |
| 62 | (untouched) "values with no bound, by the salmon draft" | scoped to the drafts | holds |
| 63 | Scans bullet: replacement's text layer and OCR print its chinook ≥30 cm cell as "230", so 698 is `qual` with no value | T 698 quote and note; OCR copy Table 4.5 | holds |
| 64 | How checked: log of 2026-12-14 verifies all 429 rows but the 21 `none` rows, which quote nothing | G; `none` rows have an empty quote | holds |
| 65 | closing paragraph: rows 1–1070 against the 2026-10-09 table | `dbaceb05` dated 2026-10-09, 1070 rows | holds |
| 66 | 40 of the 391 flow rows edited in place | W diff: 40 of 391 | holds |
| 67 | edits are quote re-reads and a respelled key on 497, 498, 876–880 | 33 quote/quote_source/note edits (7 with a reworded note) + 7 key respellings | holds (see note above) |
| 68 | only row 698 lost a value | W diff: only 698 changed `bound`, `value_min`, `unit`, `kind` | holds |
| 69 | 38 later rows, 13 read against PDF pages for meaning (five FISH, seven fill-a-cell GR, 1250), 25 gate-verified only | `findings.md` meaning audit names exactly those 13 rows | holds |
| 70 | README: "(#44, re-verified 2026-12-15 in #412)" | as 1–2 | holds |
| 71 | README: 2022 sensitivity classes read as risk classes, not a floor | as 26–29 | holds |
| 72 | README: grayling's depth and velocity cells gaining four sources | fill-a-cell rows come from Stewart 1982, House 2021, McPherson 2020, Hawkshaw & Shrimpton 2014; none of them in rows 1–1070 | holds |

Size of the set enumerated: 72 sentence-or-clause entries (about 150 individual row citations and counts checked inside them).

## Mechanism of rounds 1 and 2, and text outside the hunks

Each earlier finding was a clause written for a set the author had in mind, then paraphrased with a word that names a wider or different set: "WCT gained sources" (a GR-only fact), "rearing depths" (the range included an overwintering row), "migrating adults" (the source says fish under 300 mm), "rearing and overwintering" (the policy says summer and winter rearing). The recounts were right; the label on the set was not. This round's two findings are the same shape, in the two places the earlier rounds checked a count and not the label: a source list ("the sources are X") whose members were checked only for the new rows, and a quantity ("a month's mean flow") stated without the qualifier ("long-term") the source carries. Untouched text made false by the changes: none found beyond finding 1, whose first half (the unchanged "The sources are the group's `Fisheries/flow` collection ... and the `flow` store") predates the diff and was already too narrow for rows 250, 257, 264 and 407; the diff's addition keeps the same gap.
