# Findings — Backlog move 23: two new literature stores, kokanee and sockeye, beaver and floodplain (#307)

## Issue context

**If we do it:** kokanee and sockeye, beaver dams and floodplain function each have a searchable store, and `research/kokanee_sockeye.md` offers link a sourced counting rule for kokanee presence. **If we never do:** link's kokanee work stays held, and each memo on beaver or floodplains re-finds its literature.

Backlog move 23 in `planning/backlog.md` (batch 33). Run `/planning-init <this issue>`.

When the plan finds that a batch, or one of its members, is more than one PR's work, it carries the first piece and files each other piece as its own issue naming move 23, for the next `/backlog-sweep` to place in another move.

## 33. Two new literature stores

**Why here:** `0270`, `0150` build and push in one sitting, on the item writes, push log and store keys move 22 fixes; link's open kokanee issue is held on #304's counting rule.

**Touches:** `scripts/0150-store.R`, a new `data/kokanee_sockeye_members.csv`, a new `data/kokanee_sockeye_additions.csv`, a new `data/beaver_members.csv`, a new `data/beaver_additions.csv`, a new `data/floodplain_members.csv`, a new `data/floodplain_additions.csv`, a new `research/kokanee_sockeye.md`, `research/README.md`, `scripts/README.md`, `CLAUDE.md`

**Gate:** collection names and parents, one store per collection, each scope and build list, the counting rule offered to link, and whether #275's search across both stores is `/lit-search`'s or `0150 ACTION=query`'s.

| issue | title |
|---|---|
| #304 | Literature review and source store: telling kokanee from sockeye in BC presence records |
| #275 | Beaver and floodplain literature: two stores, beaver and floodplain |

The issue has one comment, the in-flight claim; it asks for nothing.

## The members, in brief (read 2026-12-04; neither has a comment)

- **#304.** link would mark kokanee present in about 135 watershed groups, up from 4. In 37 of them the kokanee
  records sit in sockeye nursery lakes that anadromous fish can reach, 10 with no record above a barrier, and juvenile
  sockeye and kokanee are hard to tell apart in the field. It asks for a Zotero collection and a store on five topics
  (how surveys tell the two apart; kokanee above barriers sockeye cannot pass; co-occurrence in nursery lakes; native
  against introduced or stocked populations; McPhail 2007 and the provincial range layers as baselines) and for
  `research/kokanee_sockeye.md`, written from the store, with a counting rule link can adopt.
- **#275.** Two stores, `beaver` and `floodplain`, one per Zotero collection, built the way `statistics` was; a search
  across both runs the query on each and merges by score. Scope and build list settled at the gate. Starting points:
  Lokteff, Roper and Wheaton 2013; Pollock et al. 2014; Bouwes et al. 2016; Kemp et al. 2012; a regional report
  search for beaver and salmon in the Bulkley and Morice. Each item checked by DOI before filing; free copies
  searched before a work counts as paywalled.

## Zotero group, measured 2026-12-04

From a guarded copy (cred 0.17.0, `crd_zot_snapshot()`), group 4733734, 2,538 live items.

| collection | key | parent | live members |
|---|---|---|---|
| `sockeye_kokanee` | `RFMHD7P5` | `species` (`9U54XAND`) | 10 |
| `salmon` | `W4425VK5` | `species` | 6 |
| `beaver` | `DJUVBQF2` | `wildlife` (`J7CIHWDH`) | 29 (24 with a PDF, 2 with no key, 2 standalone) |
| `floodplains` | `HKC863YG` | `GIS` (`PDDHJYKU`) | 1 |
| `riparian` | `GXAG7859` | `aquatic` | 29 |
| `process_based_restoration` | `XRZNRMYV` | `aquatic` | 10 |

`RFMHD7P5`'s members: `HSSCTPFA` (activity and behaviour in spawning sockeye), `6GXE6L6W` (COSEWIC 2017, Fraser
sockeye), `6SJIELKT` (age-0 kokanee and predators, a Colorado reservoir), `9L2YJ3MB` (Brett 1971), `JQT2A9EM` (Price
et al. 2019, no PDF), `9YDV6GSD` (Smith et al. 1987, the sockeye symposium), `6TCMRUBX` (Mysis and kokanee),
`3Q2BQTXV` (a Skeena sockeye bibliography, a web page), and two standalone PDFs with no parent (`K4MCXZR7`,
`ZIG4UXLQ`).

Title counts across the group: "kokanee" 26 items (21 with a PDF), "sockeye" 27 (22), "beaver" 35 (31), "floodplain"
24 (19). Nothing tracked in this repository names `sockeye_kokanee` or `DJUVBQF2` outside an archive;
`data/zotero_library_merges.csv` names `RFMHD7P5` by key.

## link's file

`data-raw/logs/presence_check_501/measures.csv` in link's repository (public), one row per group and species: 140
rows for `KO` and 120 for `SK` on link's default branch on 2026-12-04. Columns: `watershed_group_code`,
`species_code`, `n_counting`, `n_sites`, `n_waterbodies`, `n_years`, `n_code_other_group`, `barriers_known`,
`n_above_barrier`, `above_kinds`, `min_class_above`, `max_class_above`, `n_ko_no_lake`, `n_lake_records`,
`n_known_sockeye_lake`, `n_main_stem`, `n_hist_zone`, `elev_min`, `elev_max`, `drainages`, `region`, `subregion`,
`flag`, `present_raw`. The same directory holds `cells.csv`, `groups.csv`, `disagreements.csv`, `recall.csv` and a
`README.md`. link's issue states its counts at link 0.95.1; link's newest tag on 2026-12-04 was v0.105.0, and the
file is byte-identical at both tags (md5 `234bf7d848428d2fde292946b9cac88d`).

Reproduced from the file's `KO` rows on 2026-12-04 (the definitions the plan's Phase 5 script asserts):

| count | definition |
|---|---|
| 140 | `KO` rows: 137 with `flag` `absent_recorded`, 3 with no flag |
| 137 | `flag == "absent_recorded"` |
| 37 | of the 137, `n_known_sockeye_lake > 0` |
| 10 | of the 37, `n_above_barrier == 0` |
| 132 | of the 137, `n_lake_records > 0` or `n_sites >= 2`; left: DRIR, MCGR, OSPK, PARA, STUR |
| 15 | of the 137, `n_above_barrier > 0` and `n_ko_no_lake > 0` |

link's review table is at `inst/extdata/configs/default/wsg_species_presence_review.csv` (the path link's issue
writes, without `inst/extdata/`, does not exist) and differs between the two tags. link's notice has no row for the
measures file; it lists the Province's fish observations as read at run time and not redistributed.

## What the scripts do, as the plan review found and the planner confirmed

- `0270`'s `find_collection()` returns a collection on an exact name match under `--parent`, creates one only when
  the name is nowhere in the group, and exits when the name sits under another parent.
- `0270` files every DOI row as `journalArticle`, applies `override` only to a row with a DOI, tags each item it
  creates with the collection's name, reads a local `pdf` relative to the repo root and a `zotero:` row from Zotero's
  local storage, and on a dry run returns at `would create` before reading any PDF.
- `0150` prints a dropped list only when it replaces an existing store.
- `0280` calls `link::lnk_config("default")` and `pkgload::load_all()`; a research quote passes only as
  `verified_text` or `verified_ocr`; a stray quotation mark fails; a fragment needs four word tokens
  (`RESEARCH_FRAG`); `LOG=` moves its log.
- `data/fdis_species_codes.csv`, rows `KO` and `SK`: "Juvenile kokanee and sockeye cannot be told apart in the
  field", each blocking the other's absence claim.

## Phase 1 (resume on 2026-12-04)

`members_check.sh --batch 33 --skip 275`: `FREE #304`, exit 0.

`RFMHD7P5` re-measured from a guarded copy (cred 0.17.0 `crd_zot_snapshot()`, m4's synced Zotero, 2026-12-04): the
counts under "What exploration found" hold.

| `RFMHD7P5` | before (2026-12-04) |
|---|---|
| live items | 10 (8 regular items, 2 standalone PDFs) |
| with a Better BibTeX key | 8 |
| with a PDF on disk | 9 (all but `JQT2A9EM`) |
| MB on disk | 27.2 |

### Existing-store search (queries written before any run, 2026-12-04)

Stores: `fraser`, `peace`, `habitat_modelling`, `bull_trout`, `sturgeon`; `ACTION=query TOPK=5`, each query on each.

1. `telling juvenile kokanee from juvenile sockeye in lake surveys`
2. `kokanee and sockeye in the same lake distinguished by size, gill rakers or genetics`
3. `kokanee above a falls or barrier that sockeye cannot pass`
4. `kokanee introduced or stocked into a lake or reservoir`

Expected: kokanee reports on Williston, Endako, Francois and Burns lakes in `peace` and `fraser`; little elsewhere.

### Group items outside the collection, judged (2026-12-04; title page read for each, scans as rendered images)

In scope (members rows to write in Phase 2): `AFM6VEG9` Levy & Nicklin 2018; `UGGV6DIG` comparative kokanee study,
Fraser and Burns lakes 2001; `2CJGDYHM` Weir & Irvine 2023 Duncan kokanee (with a 2023 genetic addendum);
`JSDILMU2` Coxson et al. 2020 Williston kokanee nutrients (member; `A56NJA3Z` is its duplicate); `S3U7AMJ9` Francois
Lake sockeye production 1970 (scan); `JWTMA6QG` and `RRFVNTDV` Endako flow augmentation for chinook and kokanee (two
reports; scans; `JWTMA6QG`'s title page reads June 2003 against Zotero's 1998); `GZ8ET2SW` Francois Lake kokanee
1962 (spring spawners; scan); `FAG8JCM9` Williston kokanee genetics 2021; `GDYLZZ4T` Kinbasket and Revelstoke kokanee
monitoring 2008-2019 (the final synthesis; `B9IR2EDD`, years 1-9, superseded, out); `66P9S2H6` Endako kokanee fry
migration 2002 (scan); `BMQQE8EM` Cluculz kokanee spawning 1998 (scan); `U8EU23NN` lake origin of Endako kokanee
spawners 2001; `DN8J55CI` and `E26IZIB8` Fraser sockeye rearing-lake maps (scans); `FEUDAE4P` Morice-Nanika sockeye
recovery 2005; `KUZRJC4U` Nadina sockeye spawning channel 1970 (scan); `NTWAU974` Skeena habitat report cards
(river sockeye); `JW875NXZ` Williston spawning-site fidelity 2021; `SF4JDQ4Q` Williston spawner distribution 2018;
`SQSF9FQY` Stiff et al. 2015 Babine temperature and migration (Zotero's date 1973 is wrong); `UYPBN25D` Skeena sockeye
lakes hydroacoustic surveys 2016 (standalone PDF: an additions row with `pdf` = `zotero:UYPBN25D`).

Out (marine, fishery, predator removal, fertilisation, no PDF or not a document): `UJ6IZL8I`, `K3J7UN8A`, `EIZEE75S`,
`WQRHWMKH`, `EMME9N3Y`, `RNE3MUKR` (Kootenay Lake fertilisation thesis), `CYR6H5CI`, `4RSS7Y8I`, `4Z5EFYEH`,
`YDYV3PNZ` (docx), `IRZVIU7R`, `YIC6B8HS`, `NX44CXEI`, `JFMTWE3B`, `3HCYYJRT`, `IIMFYKYN` (Arrow Lakes
fertilisation), the two Williams Lake Tribune pages, `Z8BAE4P6`, `B9IR2EDD`.

Duplicates (list for the follow-up issue, merge none): COSEWIC 2017 `6GXE6L6W` (member) and `BSV85PJ2`; Coxson et
al. 2020 `JSDILMU2` and `A56NJA3Z`; First Nations information gathering 2019 `42PRL6XM` and `B4XUZZ6P` (no PDF);
Ericksen et al. 2009 Kootenai kokanee `WZJXVVJL`, `XBVCXFAG`, `BCBNSQ7B` (no PDF).

### Candidates to add, confirmed (CrossRef record or publisher/catalogue page read 2026-12-04)

Fetched to `data/rag/pdf/sockeye_kokanee/` (ignored; on m4's knowledge-307 worktree), each starting `%PDF`, title
page read:
- `beacham2017.pdf`: Beacham & Withler 2017, PLOS ONE, 10.1371/journal.pone.0183713 (open).
- `elliott2020.pdf`: Elliott, Ward & Russello 2020, CJFAS, 10.1139/cjfas-2019-0034: the accepted manuscript from
  the University of Toronto repository, not the version of record.
- `foerster1968.pdf`: Foerster 1968, Bulletin 162 (DFO WAVES Library/9969.pdf; 447 pages; poor OCR on the cover).
- `fieldkey.pdf`: McPhail & Carveth, Field key to the freshwater fishes of BC (RIC), zoology.ubc.ca copy. Its keys
  take adults and juveniles only to "Sockeye salmon (Kokanee)": the key does not separate the two forms (question 2).
- `recce2001.pdf`: Reconnaissance (1:20 000) Fish and Fish Habitat Inventory: Standards and Procedures v2.0, RIC
  2001 (www2.gov.bc.ca .../nr-laws-policy/risc/recce2c.pdf). No mention of kokanee.
- `fishcol1997.pdf`: Fish Collection Methods and Standards v4.0, RIC 1997 (.../risc/fishml04.pdf): trawling "is most
  commonly used for sampling juvenile sockeye and kokanee populations rearing in lakes"; species code KO.

Open but refused to a script (hand-download list): Wood et al. 2008 Evol. Appl. 10.1111/j.1752-4571.2008.00028.x
(PMC3352436); Veale & Russello 2016 Evol. Appl. 10.1111/eva.12430 (PMC5108220); Hyatt et al. 2021 NAJFM
10.1002/nafm.10635 (Wiley hybrid OA); Hyatt et al. 2018 Open Fish Sci. J. 10.2174/1874401x01811010001 (the PDF link
returned HTML); McCart 1970 UBC thesis (open.library.ubc.ca collections/831 item 1.0101938); Wilson 2021 UNBC thesis,
10.24124/2021/59210 (unbc.arcabc.ca unbc:59210, on kokanee introduced to Williston), not yet tried.

Closed (CrossRef confirmed; no open copy found; publisher fetch refused by auto mode as unauthorized): with a CrossRef
abstract, so `pdf` = `none` is possible but cannot be quoted: Ricker 1938 10.1139/f38-018; Ricker 1959
10.1139/f59-063; Foote, Wood & Withler 1989 10.1139/f89-020; Rieman, Myers & Nielsen 1994 10.1139/f94-009; Lemay &
Russello 2015 10.1111/mec.13066; Taylor & Foote 1991 10.1111/j.1095-8649.1991.tb03130.x; Godbout et al. 2011
10.1139/f2011-089; McGurk 2000 10.1139/z00-106; Quinn et al. 2015 10.1007/s11284-015-1255-5. With no abstract:
Nelson 1968a 10.1139/f68-032 and 1968b (gill rakers) 10.1139/f68-033; Taylor, Foote & Wood 1996
10.1111/j.1558-5646.1996.tb04502.x; Wood & Foote 1996 10.1111/j.1558-5646.1996.tb02367.x; Hume, Shortreed & Morton
1996 10.1139/f95-237. The group's own CJFAS PDFs were downloaded by hand from cdnsciencepub, so the owner may be able
to download these: ask before filing any as abstract-only.

Not found open: Burgner 1991 (Groot & Margolis chapter; the hearing exhibit `nmfs_26` is Healey's chinook chapter);
Holtby & Ciruna 2007 (WAVES 338255.pdf is SAR 2009/055, not it); McPhail 2007 (book). Not yet searched: Shortreed et
al. 2001 CSAS; Wood 1995; the provincial range layer's catalogue record (a data source: link's
`research/species_presence.md` at v0.95.1 calls "Provincial Fish Ranges - Watersheds" a Warehouse custom download
whose codes 1, 2 and 8 were overwritten from the records, so not independent of them).

### Existing-store search: results (2026-12-04)

`scripts/logs/rag/20261204_query_kokanee_existing_stores.log`: the 20 runs through `0150 ACTION=query` (verified pull
of each store on its first query), each `exit=0`, ending `DONE` (duckdb's temp-directory notice stripped). Its
printed tibbles hide `origin`, `text` and `method`, so the same 20 queries were rerun against the same local stores,
unverified, with each hit printed in one line: `scripts/logs/rag/20261204_query_kokanee_existing_stores_hits.log`.
All 20 searches report `method` `hybrid`; none is `bm25`.

What the hits hold (group keys resolved from a guarded copy):
- **`habitat_modelling`** is the useful one: `gottesfeld_rabnett2008SkeenaFish` p66 (Skeena kokanee beside
  anadromous sockeye in many lakes; `ZVQW88AW`, `gottesfeld_rabnett2007SkeenaFish`, is a second item with the same
  title: a duplicate or a second edition, check the title pages), `ford_etal1995LiteratureReviews` (`BYBWUKUG`,
  kokanee life history and habitat, pp. 25-54), `mcphail_carveth1993FieldKey` p214 (`44PTFGQ3`: the field key is
  already in the group, so `fieldkey.pdf` is not an addition but a members row), `roberge_etal2002LifeHistory` p83
  (`B3TYJ9I9`, life-history table citing Burgner 1991), `schell2003BriefOverview` p26 (Nadina early sockeye;
  `8B9ZE8HK` has no PDF and duplicates `G47BESSB`).
- **`peace`** (named by attachment key): `GFZA2DW6` is Williston kokanee genetics (`FAG8JCM9`, already in scope; it
  says Cascadero Falls bars kokanee from Thutade Lake and recommends morphometrics to tell Columbia-origin from native
  kokanee), `FZNRF5JX` is `SF4JDQ4Q` and `B68FIPUI` is `JW875NXZ` (both in scope), `V43BKVFC` (`62KQQM5P`, Carbon
  Creek project evaluation: stocked kokanee returns) a candidate for question 4, `6MD4Q2EQ` and `ZZF24ITB` out.
- **`fraser`** (harvest, named by report): `FRAN__23667` and `FRAN__37269` (the comparative kokanee study; likely
  `UGGV6DIG`), `FRAN__9311` (Francois Lake spring-spawning kokanee), `FRAN__53961` (Burns Lake kokanee spawning
  habitat), `FRAN__10218` (Nadina Falls impede fish passage), `COTR__52541` (Cottonwood kokanee, no data). Each joins
  only if the group holds it as an item: check by title in Phase 2's dedupe.
- **`bull_trout`** and **`sturgeon`**: Kootenay and Arrow lakes kokanee as prey and their fertilisation (out by the
  scope rule); `hagenj_spendlowi_2019BullTrout` p35 (kokanee naturalised in a reservoir after stocking) a candidate
  for question 4; no passage on telling the forms apart.

Expected (written before the run) against found: the Williston, Endako, Francois and Burns lakes reports came back in
`peace` and `fraser` as expected; the miss in the expectation was `habitat_modelling`, which held the field key, Ford
et al. 1995 and Gottesfeld and Rabnett.

### Second confirmation pass (2026-12-04, after the store search)

- Shortreed, Morton, Malange & Hume 2001, CSAS Res. Doc. 2001/098, "Factors limiting juvenile sockeye production and
  enhancement potential for selected B.C. nursery lakes": catalogue record publications.gc.ca 9.807014; open copy
  psf.ca `Download-PDF190-1.pdf` fetched as `shortreed2001.pdf` (70 pp., `%PDF`, title page read). It names how lake
  surveys told juvenile sockeye from kokanee (electrophoresis, otolith Sr/Ca) and reports lakes where >95 % of
  limnetic fry were kokanee (question 2).
- Holtby & Ciruna 2007, CSAS Res. Doc. 2007/070, "Conservation units for Pacific salmon under the Wild Salmon Policy":
  DFO landing page `csas-sccs/publications/resdocs-docrech/2007/2007_070-eng.htm`; open copy psf.ca
  `Download-PDF575-1.pdf` fetched as `holtby2007.pdf` (358 pp., title page read). It leaves kokanee out of the units
  (footnote 19). p. 17: sockeye were classed lake-type where seen at, in or above a lake "larger than approximately
  50 ha", footnote 20 calling that the minimum area for a self-perpetuating lake-type population, from a personal
  communication; where the catalogue was silent, sockeye were assumed to reach a lake with no evidence of waterfalls,
  cataracts or abrupt elevation changes. So a lake-area figure exists for sockeye, not for kokanee, and rests on a
  personal communication (question 3's lake-area alternative; question 1's barrier).
- Nelson 1968a: open scan in Montana State's Behnke archive (`robert-behnke/objects/2491-22-02.pdf`), fetched as
  `nelson1968a.pdf` (8 pp., the journal pages, title read).
- Rieman, Myers & Nielsen 1994: the Behnke archive's `2491-22-01.pdf`, fetched as `rieman1994.pdf`, is the 40-page
  typescript manuscript (headed 1993), **not the version of record**: its row says so, and the version of record stays
  on the hand-download list.
- Hume, Shortreed & Morton 1996: open copy on NCEAS's monitoring knowledge base, fetched as `hume1996.pdf` (15 pp., the
  journal pages from p. 719, title and authors read).
- Wood 1995 (an AFS symposium chapter): no catalogue record, no DOI found in CrossRef or by web search; **dropped**
  (named here, on no list).
- The field key is already a group item (`44PTFGQ3`, `mcphail_carveth1993FieldKey`, 2 PDFs): a members row, not an
  addition; `fieldkey.pdf` is not filed.
- Owner's sourcing route (2026-12-04): Canadian Science Publishing papers are pay per view; search ResearchGate first,
  then "<title> pdf". Web searches for the 14 closed titles with "pdf" found the three copies above and nothing for
  the other 11; ResearchGate needs a person's browser (this session has no browser control), so those 11 are the
  owner's to try there.

### Candidate table (2026-12-04)

Questions: 1 which records count as kokanee; 2 `KO` in sockeye lakes, kokanee or juvenile sockeye; 3 deciding the
pending rows (records, sites, lake area); 4 introduced and stocked kokanee; B baselines; L core life history (C(b)).

| work | DOI or URL | held / to add | PDF route | bears on |
|---|---|---|---|---|
| the 8 keyed members of `RFMHD7P5` | | held | Zotero | L, B |
| `K4MCXZR7`, `ZIG4UXLQ` (standalone PDFs) | | parent to add | `zotero:` | L |
| the 22 group items judged in scope above | | held | Zotero (`UYPBN25D` `zotero:`) | 1, 2, 4, L |
| McPhail & Carveth 1993, field key | | held `44PTFGQ3` | Zotero | B, 2 |
| Ford et al. 1995, kokanee literature review | | held `BYBWUKUG` | Zotero | L, 4 |
| Roberge et al. 2002, life history of BC freshwater fishes | | held `B3TYJ9I9` | Zotero | L, B |
| Gottesfeld & Rabnett 2008, Skeena fish populations | | held `MK6VKBZX` (`ZVQW88AW` same title) | Zotero | 2, L |
| Carbon Creek project evaluation | | held `62KQQM5P` | Zotero | 4 |
| Beacham & Withler 2017 | 10.1371/journal.pone.0183713 | add | fetched | 1, 2 |
| Elliott, Ward & Russello 2020 | 10.1139/cjfas-2019-0034 | add | fetched (accepted manuscript) | 2, 4 |
| Foerster 1968, Bulletin 162 | WAVES 9969.pdf | add (no DOI) | fetched | L, B |
| RIC 2001, reconnaissance inventory standards | gov.bc.ca risc recce2c.pdf | add (no DOI) | fetched | B |
| RIC 1997, fish collection methods and standards | gov.bc.ca risc fishml04.pdf | add (no DOI) | fetched | B, 2 |
| Shortreed et al. 2001, CSAS 2001/098 | psf.ca | add (no DOI) | fetched | 2, L |
| Holtby & Ciruna 2007, CSAS 2007/070 | DFO landing page | add (no DOI) | fetched | 3, B |
| Nelson 1968a | 10.1139/f68-032 | add | fetched (scan) | 1, B |
| Rieman, Myers & Nielsen 1994 | 10.1139/f94-009 | add | fetched (manuscript) | 2 |
| Hume, Shortreed & Morton 1996 | 10.1139/f95-237 | add | fetched | 2, L |
| Wood et al. 2008 | 10.1111/j.1752-4571.2008.00028.x | add | owner (PMC) | 1 |
| Veale & Russello 2016 | 10.1111/eva.12430 | add | owner (PMC) | 2, 4 |
| Hyatt et al. 2021, Skaha reintroduced sockeye and resident kokanee | 10.1002/nafm.10635 | add | owner (Wiley OA) | 2, 4 |
| Hyatt et al. 2018, Osoyoos sockeye capacity | 10.2174/1874401x01811010001 | add | owner | 2 |
| McCart 1970, UBC thesis | UBC open collections 1.0101938 | add (no DOI) | owner | 2, L |
| Wilson 2021, UNBC thesis | 10.24124/2021/59210 | add | owner | 4 |
| Ricker 1938; Ricker 1959; Foote et al. 1989; Lemay & Russello 2015; Taylor & Foote 1991; Godbout et al. 2011; McGurk 2000; Quinn et al. 2015; Nelson 1968b; Taylor et al. 1996; Wood & Foote 1996 | DOIs above | add | owner (ResearchGate), else `none` with abstract, else gap | 1, 2, 4 |

Not had: Burgner 1991 and McPhail 2007 (books, no open copy), Wood 1995 (dropped, unconfirmed). The provincial range
layer is a data source, read through link's note, not filed.

### Coverage (2026-12-04)

- **1** (what counts as kokanee): Nelson 1968a, Wood et al. 2008, Taylor et al. 1996 (independent origins); Godbout et
  al. 2011 and Quinn et al. 2015 (landlocked fish above a dam reverting or keeping sockeye traits) if had.
- **2** (`KO` in sockeye lakes): Shortreed et al. 2001 (electrophoresis, otolith Sr/Ca, shares by lake), Rieman et al.
  1994 (Sr/Ca, how well it separates), RIC 1997 (trawls sample both together), the field key (does not separate the
  forms), Hume et al. 1996, Hyatt et al. 2021.
- **3** (pending rows): Holtby & Ciruna 2007 gives about 50 ha as the minimum lake for lake-type sockeye (not
  kokanee; a personal communication); **no source found
  that sets a count of records or sites for calling a population present**: searched in the five stores and by the
  candidates above. That absence is a finding for the research file.
- **4** (introduced): the Williston reports, Wilson 2021, Ricker 1959, McGurk 2000 (natural and introduced
  populations), Ford et al. 1995, Carbon Creek.
- **B** (baselines): the field key, RIC 1997 and 2001, Foerster 1968, Roberge et al. 2002; McPhail 2007 not had; the
  range layer through link's note.

### Hand downloads (2026-12-04, owner, 10:31-10:35 Vancouver time)

The owner downloaded ten into `~/Downloads`; each copied into `data/rag/pdf/sockeye_kokanee/` under a stable name,
`%PDF`, title page read against its confirmation line:

| file | work | note |
|---|---|---|
| `wood2008.pdf` | Wood, Bickham, Nelson, Foote & Patton 2008, Evol. Appl. | version of record |
| `veale2016.pdf` | Veale & Russello 2016, Evol. Appl., 10.1111/eva.12430 | version of record |
| `hyatt2021.pdf` | Hyatt, McQueen, Ogden & Benson 2021, NAJFM 41:1246-1273 | version of record |
| `mccart1970.pdf` | McCart 1970, UBC PhD thesis, Babine Lake polymorphic O. nerka | dated October 1970 on its title page |
| `wilson2021.pdf` | Wilson 2021, UNBC MSc thesis, kokanee in a large impounded watershed | |
| `foote1989.pdf` | Foote, Wood & Withler 1989, CJFAS 46:149-158 | scan with a text layer; quotes may need `, OCR` |
| `godbout2011.pdf` | Godbout et al. 2011, CJFAS 68:1590 | publisher stamp "For personal use only": private library and store only |
| `quinn2015.pdf` | Quinn, Bond & Berge 2015, Ecol. Res. 30:547-554 | |
| `taylor1991.pdf` | Taylor & Foote 1991, J. Fish Biol. 38:407-419 | |
| `rieman1994.pdf` | Rieman, Myers & Nielsen 1994, CJFAS 51:68-77 | version of record, an image scan: OCR'd here with ocrmypdf 2026-12-04, so its quotes take `, OCR`; replaces the manuscript |

Fetched by script after the owner's round: `hyatt2018.pdf`, Hyatt, McQueen & Ogden 2018, Open Fish Sci. J. 11:1-26
(CC BY 4.0; CrossRef's link redirects, the copy is at benthamopen.com `contents/pdf/TOFISHSJ/TOFISHSJ-11-1.pdf`).

Not had (paywalls): with a CrossRef abstract, so `pdf` = `none` is possible (unquotable): Ricker 1938 (586 chars),
Ricker 1959 (613), Lemay & Russello 2015 (2,241), McGurk 2000 (1,426). With none (32 chars or empty): Nelson 1968b,
Taylor, Foote & Wood 1996, Wood & Foote 1996: the gap list.

## Phase 2 (2026-12-04)

`data/sockeye_kokanee_members.csv`: 35 rows, 8 in the collection before this issue and 27 added (21 group items judged
in scope, 5 found by the store search, `CR84INBR` found by the dedupe). Every key resolved inside group 4733734 from a
guarded copy, none trashed; all but `price_etal2019Geneticscenturyold` hold a PDF.

`data/sockeye_kokanee_additions.csv`: 26 rows: 13 DOI rows with a local PDF, 4 DOI rows `pdf` = `none` (Ricker 1938,
Ricker 1959, Lemay & Russello 2015, McGurk 2000: each CrossRef abstract read and found to be its paper's), 6 grey rows
with a local PDF (Foerster 1968 as a book, RIC 2001, Shortreed et al. 2001, Holtby & Ciruna 2007, McCart 1970,
Wilson 2021), 3 grey rows giving a standalone group PDF a parent (`K4MCXZR7` Nevada Division of Environmental
Protection 2017, whose text prints no author and speaks as the Division; `ZIG4UXLQ` Baldwin & Polacek 2002, WDFW
FPA 04-03; `UYPBN25D` Doire & Carr Harris 2017). 88.8 MB of local PDFs to upload.

Pre-checks: each local path and each `zotero:` file starts `%PDF`; each title page read against its confirmation
line. CrossRef faults set through `override` = `creators`: Wood et al. 2008 (R. John Nelson split as "John Nelson,
R.") and Hume et al. 1996 (initials run together); Hyatt et al. 2021's five CrossRef authors match the title page.
`<i>` markup and a line break in CrossRef titles are stripped by `0270`'s `plain()`.

Dedupe (title and DOI over every library, trash included): no addition is held anywhere, except that the fish
collection standards are group item `CR84INBR` (so a members row, and `fishcol1997.pdf` is not filed), the field key
is `44PTFGQ3` (members row; `fieldkey.pdf` deleted), and the personal library holds copies of the RIC 2001 standards
(`JQDQQJDL`, `VAWR5JI7`), which do not count (`3H7AW369` in the group is a different document, a 1999 planning-area
inventory).

Gap list (confirmed, not in the CSVs): Nelson 1968b 10.1139/f68-033; Taylor, Foote & Wood 1996
10.1111/j.1558-5646.1996.tb04502.x; Wood & Foote 1996 10.1111/j.1558-5646.1996.tb02367.x (no PDF had, no CrossRef
abstract). Not had and not confirmable as one record: Burgner 1991 and McPhail 2007 (books).

Hand-download list (owed): Price et al. 2019, Conservation Letters, 10.1111/conl.12669 (CC BY 4.0; Wiley answers a
script 403), for `JQT2A9EM`; the four abstract-only papers above if a copy turns up.

Duplicates for the follow-up issue (add to the Phase 1 list): Gottesfeld & Rabnett, `ZVQW88AW` (member) and
`MK6VKBZX`, byte-identical PDFs (md5 `64fd66a6`); Schell 2003 `8B9ZE8HK` (no PDF) and `G47BESSB`.

`inst/NOTICE.md` has no row for the coho CSVs, and the two new files are our bibliography, not a source's data: no row.

## Phase 3 (2026-12-04)

`0270 --collection sockeye_kokanee --parent 9U54XAND`: dry run (collection `exists`, 27 `would add`, 26 `would
create`, no `exists` or `copy exists` line), live run (exit 0; 27 added, 26 created; 21 created items with a PDF,
whether uploaded or matched by md5), Zotero synced by 17:53 UTC, second dry run exit 0 with no `would` line. Logs:
`scripts/logs/rag/20261204_0270_sockeye_kokanee_{dryrun,live,dryrun2}.log`.

| `RFMHD7P5` | before | after |
|---|---|---|
| live items | 10 (8 regular, 2 standalone) | 63 (61 regular, 2 standalone) |
| with a Better BibTeX key | 8 | 61 |
| with a PDF on disk | 9 | 58 |
| MB on disk | 27.2 | 345.9 |

The five with no PDF: `JQT2A9EM` (Price et al. 2019, owed by hand) and the four abstract-only items. Each new item's
key and title read: no key in capitals, no empty creator; Wood et al. 2008 and Hume et al. 1996's override creators
landed; `UYPBN25D`, `K4MCXZR7` and `ZIG4UXLQ` now have parents `KCVRZ32E`, `X9V34PEW` and `JMBJF7HP`. No `0275`
patch is needed.

## Phase 4 (2026-12-04, on m4)

`ACTION=build STORE=sockeye_kokanee COLLECTIONS=RFMHD7P5` (`scripts/logs/rag/20261204_build_sockeye_kokanee.log`,
duckdb's temp-directory notice and uv's download lines stripped): 17:56 to 18:08 UTC, 12 min. Left out: exactly the
five recorded (four abstract-only items and Price et al. 2019). 56 keys handed over; 49 documents, 17,840 chunks,
nomic-embed-text; 244,854,784 bytes, md5 `3be4479dcb56b376401d164212741c88`. Smith et al. 1987 read with pdftools
(markitdown failed on an invalid UTF-8 byte).

**OCR owed** (seven scans with no text layer, skipped by the build; the store's items equal the 56 keys less these):
`S3U7AMJ9` Francois Lake sockeye production 1970, `RRFVNTDV` Endako flow augmentation 2001, `66P9S2H6` Endako
kokanee fry migration 2002, `BMQQE8EM` Cluculz kokanee spawning 1998, `DN8J55CI` and `E26IZIB8` the two Fraser
sockeye rearing-lake maps, `KUZRJC4U` Nadina spawning channel 1970.

`ACTION=check`: 49 rows, all `ok`.

Four queries (`scripts/logs/rag/20261204_query_sockeye_kokanee.log`, expectations written first; all `hybrid`):
- Q1 (which records count): hits Godbout et al. 2011, Gottesfeld & Rabnett, Quinn et al. 2015, Nelson 1968; miss
  Wood et al. 2008 (and the Williston genetics report).
- Q2 (KO in sockeye lakes): miss on all four expected (Shortreed et al. 2001, Rieman et al. 1994, Foote et al. 1989,
  the field key); came back McCart 1970, Elliott et al. 2020, Taylor & Foote 1991, Gottesfeld & Rabnett.
- Q3 (pending rows): hit Holtby & Ciruna 2007 at p. 25, the page with the 50 ha rule; also Shortreed et al. 2001 on
  kokanee shares in Takla (53 %) and Trembleur (48 %) lakes, which bear on question 2.
- Q4 (introduced): hit Wilson 2021 (four chunks), Carbon Creek; miss the Williston genetics report and Veale &
  Russello 2016.

Push (`scripts/logs/rag/20261204_push_sockeye_kokanee{_dryrun,}.log`): dry run read (this store's entry, head sha
`e0d366f2`), then `CONFIRM=TRUE`, exit 0, manifest updated. Bucket ETag `95189273...-30` equals the local file's at an
8 MiB part size; sizes equal (244,854,784).

`habitat_modelling` (decision C(b)): verified pull (local md5 matched the manifest), 465 documents, 0 of 4,746 blocks
free; `ACTION=update` over its build list plus `RFMHD7P5` (`scripts/logs/rag/20261204_update_habitat_modelling.log`,
18:13 to 18:26 UTC): 505 documents, 40 added, 0 dropped, 0 of 5,529 blocks free. All 40 added are `RFMHD7P5`
members, and all 49 of the `sockeye_kokanee` store's documents are now in it (9 were already). Pushed (dry run, then
`CONFIRM=TRUE`, head `ef005a0e`); bucket ETag `e9afdffc...-173` equals the local file's at an 8 MiB part size,
1,449,406,464 bytes, md5 `eb826420ba1fb9da60ed739b3c56196f`.

## Phase 5: what counts as support (written 2026-12-04, before reading for the answers)

Decided before the reading, so the rule is not fitted to whatever was found:

- **Telling the forms apart (questions 1, 2).** A source supports a method only where it reports how the method was
  checked (fish of known origin) or how often it errs. A source that names a method without either supports only
  that the method has been used.
- **Kokanee in a lake (questions 2, 3).** A source documents a kokanee population only where it reports spawners,
  age structure at maturity, genetics or a stocking record for that lake. A catch of juvenile O. nerka, coded `KO` or
  not, documents O. nerka, not kokanee.
- **A barrier to sockeye (question 1).** Only where the source says so of that barrier: a falls, dam or cascade that
  it states anadromous fish do not pass. A gradient or a map feature alone does not count.
- **Introduced or native (question 4).** A population is introduced only where a source names its stocking or its
  donor stock, or its genetics show it; native only where a source says so of that lake. Neither is inferred from
  the absence of a stocking record.
- **A threshold for presence (question 3).** A source supports a count of records, sites or a lake area only where it
  states that number for kokanee, or for lake-resident O. nerka, as a criterion. A number stated for lake-type sockeye
  (Holtby & Ciruna 2007's ~50 ha) is reported as that, not transferred to kokanee.
- **What the rule may use.** Only fields of link's measures file; where the literature supports a criterion the file
  cannot express, the research file says so and counts nothing for it.

### Meaning audit of `research/kokanee_sockeye.md` (2026-12-04; every sentence that says what a source says)

Each read against its passage on the PDF page `0280`'s log gives (PDF pages throughout).

| sentence (short) | source, page | verdict |
|---|---|---|
| kokanee, freshwater O. nerka, indigenous to lakes | Nelson 1968, p. 1 | holds |
| distribution supports independent derivation from sockeye | Nelson 1968, p. 1 | holds (Nelson supports Ricker's hypothesis) |
| lake-type sockeye and kokanee evolved repeatedly | Wood et al. 2008, p. 1 | holds (stated as the hypothesis's claim, consistent with evidence) |
| Skeena kokanee evolved independently within many lakes | Gottesfeld & Rabnett 2007, p. 66 | holds ("generally believed") |
| McCart studied both forms at Babine Lake | McCart 1970, p. 3 | holds |
| Coquitlam and Alouette O. nerka residualized behind dams | Godbout et al. 2011, p. 1 | holds |
| they reverted to anadromy after 25 generations | Godbout et al. 2011, p. 1 | holds ("appear capable") |
| such a fish read as what link maps as kokanee | ours | marked as our reading (fixed in the audit) |
| field key couplet names both forms; ends at sockeye (kokanee) | field key, p. 23 | holds; the couplet's terminal is one species |
| second printing adds kokanee in most large Fraser lakes | field key, p. 54 | holds (was "Fraser version", an inference; fixed) |
| trawling samples juvenile sockeye and kokanee together | RIC 1997, p. 18 | holds |
| reconnaissance standard does not mention kokanee | RIC 2001 | holds: full-text search finds no "kokanee"; an absence, no quote possible |
| range layer codes 1, 2, 8 overwritten from the records | link `research/species_presence.md` v0.95.1, line 98 | holds |
| Cascadero Falls impassable, Thutade Lake kokanee | Williston genetics report, p. 36 | holds (dropped "native", which the sentence did not need) |
| DFO assumed lake-type sockeye where no falls shown | Holtby & Ciruna 2007, p. 25 | holds (the map step when the catalogue was silent) |
| juveniles differentiated by electrophoresis or otolith Sr/Ca | Shortreed et al. 2001, p. 9 | holds ("in some lakes"; was "in BC nursery lakes", fixed) |
| no genetic character separates the forms consistently, 23 populations | Foote et al. 1989, p. 1 | holds |
| otolith chemistry may not identify all individuals | Rieman et al. 1994, p. 1 | holds |
| Skaha separation by thermal otolith marks | Hyatt et al. 2021, p. 5 | holds for 2005-2011 (2012-2017 added DNA; scoped in the audit) |
| sockeye slimmer, longer caudal region, same size | Taylor & Foote 1991, p. 1 | holds |
| Anderson Lake O. nerka >95 % kokanee, fall 2000 | Shortreed et al. 2001, p. 11 | holds (Gates Creek fry pass through to Seton Lake, p. 10; "spawn above the lake" was wrong, fixed) |
| Trembleur 48 %, as with Stuart and Takla | Shortreed et al. 2001, p. 21 | holds |
| Skaha hybridization concern | Veale & Russello 2016, p. 1 | holds |
| about 50 ha lake-type rule; footnote, personal communication; kokanee not considered | Holtby & Ciruna 2007, p. 25 | holds |
| native Williston kokanee diverged from Thutade; likely extirpated by Columbia lineage | Wilson 2021, p. 3 | holds |
| Lake Sutherland landlocked a century above a dam; egg size | Quinn et al. 2015, p. 1 | holds ("can be told only with a study of its own" was an inference; reworded) |
| "Kokanee have been stocked widely" | none | cut: no passage |

Quantities checked against the script's log: 137, 37, 10, 132, 15, 126, 11, 117, 91, 82, 128, 54, 72, 91/46,
126/11; the set differences (LHAF, LPCE, TABR against MIDR, OSPK, PARA) recomputed from the file.

### Phase 5 and 6 notes (2026-12-04)

- **Packages for `0280`.** Installed on m4: link 0.78.1 (newest tag v0.105.0), crate 0.23.0 (v0.24.0). m4's
  `data-raw/pscis_gradient_check.R` needs link 0.78.1 or 0.78.2, and an evidence build reads species ranges from the
  installed link, so the shared library was left alone: link v0.105.0 (which brought crate 0.24.0 and fresh 0.58.0)
  went into a scratch library put first on the path for `0280` alone (`R_LIBS=`). The next evidence build on m4 still
  reads link 0.78.1's ranges.
- **`data/fdis_species_codes.csv`.** The sources support the `KO` and `SK` note (field key, collection standard,
  Foote et al. 1989, Rieman et al. 1994, Shortreed et al. 2001): no change, so no species-codes issue.
- **Follow-up issues filed:** #352 (OCR the seven scans), #353 (merge the duplicates).
- **Issue bodies:** #304 (premise corrected, outcome, rule, gap list), #307 (#275's row out, dated note), #275 (split
  from move 23, what exploration found). `members_check.sh --list` on #307's body prints `#304` alone;
  `backlog_moves.sh unplaced` prints `#275`; `list` still reads move 23.

## Errors Encountered

| Error | Resolution |
|-------|------------|
| `0153` exits at import with no API key, even for `fetch` | set `ZOTERO_API_KEY_FILE=~/.config/newgraph/zotero-api-key` |
| A slice splice on "## Open decisions" matched the intro's inline mention | splice on `\n## Open decisions\n` |
| Fetch from cdnsciencepub refused by auto mode (unauthorized access) | closed papers go to the owner's hand-download list |
| The 20-query store log prints tibbles that hide `origin`, `text` and `method` | rerun the queries with one line per hit (`_hits.log`) |
| A reflow put `>95%` at a line's start, which Markdown read as a block quote (`0280`: stray quote mark, text outside a quote) | move the break; grep `^\s*>` after any reflow |
| Wiley and Bentham's old journal URL refuse or redirect a script | the owner downloads Wiley; Bentham's PDF is at benthamopen.com |

### Cut after two rewordings (code-check rounds 3 to 5, 2026-12-05), for the owner

Two sentences of `research/kokanee_sockeye.md` were found short of their source twice and cut rather than reworded a
third time:
- "A barrier needs a source that names it" (then "In the literature a barrier is one a source names"): Holtby and
  Ciruna 2007's own method (p. 25) also infers barriers from "abrupt elevation changes" on a map, as link's gradient
  barriers are inferred.
- A count of groups whose records rest on modelled gradient barriers: link's `above_kinds` (from `barrier_below`) is the
  kind of the nearest barrier below each record, pooled per group over records with and without a lake above, so it
  gives only bounds (50 to 59 of the 91 groups; all nine groups present on that arm alone, CANO, FINL, INGR, KHOR, LOMI,
  MIDR, OSPK, PARA, TOOD, have gradient barriers alone). Whether link's review should weigh a modelled gradient barrier
  below kokanee records differently from a named falls is a question for link's kokanee issue, not settled here.
