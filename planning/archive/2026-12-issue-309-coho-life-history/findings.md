# Findings — Backlog move 25: coho life history, upper Fraser coho records (#309)

## Issue context

**If we do it:** coho life history reads as one quoted research file checked against its pages; the upper Fraser coho
records hold our eDNA beside the Province's, FDIS and NuSEDS, each record behind NAZR, FRAN and STUL is checked, and
the NuSEDS records the Pacific Salmon Foundation corrects are flagged. **If we never do:** coho questions are answered
from the PDFs each time, link's coho range waits for want of a check, and NuSEDS is taken at face value.

Backlog move 25 in `planning/backlog.md` (batches 35 and 36).

It waits on the moves its row in `planning/backlog.md` lists. The 2026-12-06 pass (#392) added move 39 (#395), which
OCRs three scans into `habitat_modelling` and `coho`, DFO's 1996 Fraser River coho report among them, so this move
quotes the `coho` store after it.

When the plan finds that a batch, or one of its members, is more than one PR's work, it carries the first piece and
files each other piece as its own issue naming move 25, for the next `/backlog-sweep` to place in another move.

### 35. Coho life history

**Touches:** a new `research/coho_life_history.md`, `scripts/0280-literature-verify.R`, `inst/NOTICE.md`,
`research/README.md`, `data/coho_additions.csv`. **Gate:** the topics, BC first; whether the missing PDFs are filed
first. Member: #287.

### 36. Upper Fraser coho records

**Touches:** `data-raw/coho_upper_fraser_records.R`, `research/coho_upper_fraser.md`, `inst/NOTICE.md`, and on a v2
set `R/nuseds_records.R`, `scripts/0340-nuseds-build.R`, `data/nuseds_README.md`, `data/nuseds_release.csv`,
`tests/testthat/test-nuseds.R`, `scripts/README.md`, `CLAUDE.md`; a new `data/cu_du_decoder.csv` if the decoder is
tracked. **Gate:** the Foundation's flags as a `v2` column, a separate table or `research/` only; whether to track the
CU-DU decoder with its NOTICE row; the eDNA verdict definitions. Members: #289, #285.

## Exploration (2026-12-15, at `main` ab51a1da)

- Every move move 25 waits on is done (backlog Moves table). Move 39 (PR #424) took `coho` from 53 to 55 documents
  and pushed it on 2026-12-15 (`scripts/logs/rag/20261215_0150_395_*_coho.log`).
- Members read free at the plan (`members_check.sh`: FREE #287, #289, #285). None of the three has comments.
- `0280`'s `QUOTED_DEFAULT` (`scripts/0280-literature-verify.R` line 76) lists the bull trout, grayling,
  `coho_upper_fraser.md` and `kokanee_sockeye.md` files; `inst/NOTICE.md`'s "Quotes from published sources" names the
  same set.
- Bull trout life history (#198, `planning/archive/2026-11-issue-198-bull-trout-life-history/`) was one PR for one
  issue: 170 quotes, 14 store queries with expectations written first, meaning audit 36, 7, 1 findings over three
  rounds, then folded into four files (2,095 to 2,919 words each). Grayling's is six files. So #287's "one research
  file" is written as topic files from the start (decided in the plan, mechanism).
- #285 names the log `20261127_upper_fraser_records.csv`; the file is `scripts/logs/coho/20261127_coho_upper_fraser_records.csv` (Plan review, A2). `knowledge/nuseds/v1` carries no conservation-unit column, so the decoder join needs a probe first (A1).
- `research/coho_upper_fraser.md` (2,081 words, #284) holds the 31 records and the four verdicts; #289 adds a fifth
  kind (the eDNA verdicts) and #285 the Foundation's flags beside its five NuSEDS populations.
- Our eDNA may be read into knowledge (the owner, 2026-11-27), open sources only; the store it comes from is private,
  so knowledge's tracked text names it in words only, and a script reads its path from the environment.
- This Mac has Zotero (`~/Zotero/zotero.sqlite`) and cred 0.17.0; the worktree has no `data/rag/`, so the build pulls
  `coho` from the bucket with a verified connect.

## The `coho` store's documents (2026-12-15, md5 03b9f042, 55 documents)

Each document's item from the store's own record (`cred_items`), its citation key resolved inside group 4733734
through a `crd_zot_snapshot()` copy of `zotero.sqlite`; pages from `cred_pages`.

| citation key | pages | title |
|---|---|---|
| `agrawal_etalPREDICTINGPOTENTIAL` | 33 | PREDICTING THE POTENTIAL FOR HISTORICAL COHO, CHINOOK AND STEELHEAD HABITAT IN NORTHERN CA |
| `anderson_etal2013Dispersaltributary` | 13 | Dispersal and tributary immigration by juvenile coho salmon contribute to spatial expansio |
| `arbeider_etal2020InteriorFraser` | 222 | Interior Fraser Coho Salmon Recovery Potential Assessment |
| `bradford_etal1997EmpiricalReview` | 16 | Empirical Review of Coho Salmon Smolt Abundance and the Prediction of Smolt Production at |
| `bradford_wood2004reviewbiological` | 52 | A review of biological principles and methods involved in setting minimum population sizes |
| `burnett_etal2007DISTRIBUTIONSALMONHABITAT` | 15 | DISTRIBUTION OF SALMON-HABITAT POTENTIAL RELATIVE TO LANDSCAPE CHARACTERISTICS AND IMPLICA |
| `bustard_narver1975AspectsWinter` | 14 | Aspects of the Winter Ecology of Juvenile Coho Salmon (Oncorhynchus kisutch) and Steelhead |
| `committeeonthestatusofendangeredwildlifeincanada2002COSEWICassessment` | 44 | COSEWIC assessment and status report on the coho salmon Oncorhynchus kisutch (Interior Fra |
| `decker_etal2014AssessmentInterior` | 76 | Assessment of the Interior Fraser Coho Salmon (Oncorhynchus kisutch) Management Unit Relat |
| `decker_irvine2013PreCOSEWICAssessment` | 67 | Pre-COSEWIC Assessment of Interior Fraser Coho Salmon (Oncorhynchus kisutch) |
| `departmentoffisheriesandoceans1996Fraserriver` | 22 | Fraser river coho salmon |
| `donas_newman2006BulkleyRiver` | 177 | Bulkley River Watershed Overwintering Study 2005 - 2006 |
| `donas_newman2007BulkleyRiver` | 149 | Bulkley River Watershed Overwintering Study 2006 - 2007 |
| `donas_newman2008BulkleyRiver` | 138 | Bulkley River Watershed Overwintering Study 2007 - 2008 |
| `donas_newman2010BulkleyRiver` | 137 | Bulkley River Watershed Overwintering Study 2009 - 2010 |
| `donas_saimoto1999UpperBulkley` | 459 | Upper Bulkley River and Toboggan Creek Overwintering Studies |
| `ebersole_etal2006JuvenileCoho` | 17 | Juvenile Coho Salmon Growth and Survival across Stream Network Seasonal Habitats |
| `ebersole_etal2009ModelingStream` | 17 | Modeling Stream Network‐Scale Variation in Coho Salmon Overwinter Survival and Smolt Size |
| `fisheriesandoceanscanada2013ProceedingsPacific` | 31 | Proceedings of Pacific regional peer review of the Pre-COSEWIC assessment of Interior Fras |
| `fisheriesandoceanscanada2014AssessmentInterior` | 11 | Assessment of the Interior Fraser River Coho Salmon Management Unit |
| `fisheriesandoceanscanada2019RecoveryPotential` | 23 | Recovery Potential Assessment - Interior Fraser Coho (Oncorhynchus kisutch) |
| `fisheriesandoceanscanada2021ProceedingsPacific` | 25 | Proceedings of the Pacific Regional Peer Review on Recovery Potential Assessment - Interio |
| `fisheriesandoceanscanada2026SpeciesRisk` | 4 | Species at Risk Act management scenarios summary for Coho Salmon: Interior Fraser populati |
| `folkes_etal2005Scientificadvice` | 51 | Scientific advice for input to the Allowable Harm Assessment for Interior Fraser Coho Salm |
| `holtby_scrivener1989Observedsimulated` | 208 | Observed and simulated effects of climatic variability, clear-cut logging, and fishing on |
| `interiorfrasercohorecoveryteamcanada_departmentoffisheriesandoceans2007Conservationstrategy` | 146 | Conservation strategy for coho salmon (Oncorhynchus kisutch), interior Fraser River popula |
| `irvineInteriorFraser` | 7 | Interior Fraser River Coho Salmon |
| `irvine_etal2000StockStatus` | 49 | Stock Status and Genetics of Coho Salmon from the Interior Fraser River |
| `irvine_etal20012001Stock` | 68 | 2001 Stock Status Assessment of Coho Salmon from the Interior Fraser River |
| `lusardi_etal2020Oversummergrowth` | 12 | Oversummer growth and survival of juvenile coho salmon ( Oncorhynchus kisutch ) acr |
| `manhard_etal2018Estimatingfreshwater` | 84 | Estimating freshwater productivity, overwinter survival, and migration patterns of Klamath |
| `mcmahon1983Habitatsuitability` | 40 | Habitat suitability index models: coho salmon |
| `mull_wilzbach2007SelectionSpawning` | 12 | Selection of Spawning Sites by Coho Salmon in a Northern California Stream |
| `nickelson_etal1992SeasonalChanges` | 12 | Seasonal Changes in Habitat Use by Juvenile Coho Salmon ( Oncorhynchus kisutch ) in |
| `parkinson_etal2017EvidenceFreshwater` | 8 | Evidence for Freshwater Residualism in Coho Salmon, Oncorhynchus kisutch, From a Wa |
| `pess_etal2011InfluencesBody` | 16 | The Influences of Body Size, Habitat Quality, and Competition on the Movement and Survival |
| `peterson1982PopulationCharacteristics` | 8 | Population Characteristics of Juvenile Coho Salmon (Oncorhynchus kisutch) Overwintering in |
| `pollock_etal2004ImportanceBeaver` | 12 | The Importance of Beaver Ponds to Coho Salmon Production in the Stillaguamish River Basin, |
| `porter_etal2000PredictiveModels` | 11 | Predictive Models of Fish Species Distribution in the Blackwater Drainage, British Columbi |
| `quinn_peterson1996influencehabitat` | 10 | The influence of habitat complexity and fish size on over-winter survival and growth of in |
| `reeves_etal1989Identificationphysical` | 24 | Identification of physical habitats limiting the production of coho salmon in western Oreg |
| `regionalcohoresponseteam1998CohoSalmon` | 508 | Coho Salmon: Final Report of the Coho Response Team |
| `richter_kolmes2005MaximumTemperature` | 28 | Maximum Temperature Limits for Chinook, Coho, and Chum Salmon, and Steelhead Trout in the |
| `roni_etal2002ReviewStreama` | 20 | A Review of Stream Restoration Techniques and a Hierarchical Strategy for Prioritizing Res |
| `rosenfeld_etal2000Habitatfactors` | 10 | Habitat factors affecting the abundance and distribution of juvenile cutthroat trout (Onco |
| `rosenfeld_etal2008EffectsSide` | 12 | Effects of Side Channel Structure on Productivity of Floodplain Habitats for Juvenile Coho |
| `sandercock1991LifeHistory` | 49 | Life History of Coho Salmon (Oncorhynchus kisutch) |
| `schweigert_etal2017COSEWICassessmenta` | 61 | COSEWIC assessment and status report on the Coho salmon, Oncorhynchus kisutch, interior Fr |
| `sharma_hilborn2001Empiricalrelationships` | 11 | Empirical relationships between watershed characteristics and coho salmon (Oncorhynchus ki |
| `sheffieldREARINGCOHO` | 112 | REARING COHO SALMON (Oncorhynchus kisutch) SURVEYS OF 16 |
| `solazzi_etal2000Effectsincreasing` | 9 | Effects of increasing winter rearing habitat on abundance of salmonids in two coastal Oreg |
| `swales_levings1989RoleOffChannela` | 12 | Role of Off-Channel Ponds in the Life Cycle of Coho Salmon ( Oncorhynchus kisutch ) and Ot |
| `westworthassociatesenvironmentalltd_20011996Reconnaissance` | 71 | A (1996) Reconnaissance Level Fish and Fish Habitat Inventory of Portions of the Chilako a |
| `wigington_etal2006CohoSalmon` | 6 | Coho Salmon Dependence on Intermittent Streams |
| `zoellick_etalAdultCoho` | 9 | Adult Coho Salmon use of restored side channel habita﻿t |

Not held (decision 3 a; each file's gaps section lists those that bear on its topic, and Pess et al. 2002, never searched, is named in none): Bisson et al. 1988, Beechie et al. 1994, Holtby 1988,
Bramblett et al. 2002, Swales et al. 1986, Brakensiek & Hankin 2007 (no file); Peterson 1982 and Bradford & Irvine 2000
as abstracts only (Peterson 1982 here is the riverine-ponds paper, doi 10.1139/f82-173; the held `peterson1982PopulationCharacteristics` is another);
not searched: Brett 1952, Konecki et al. 1995, Pess et al. 2002.
## Errors Encountered

| Error | Resolution |
|-------|------------|
| Every per-page text file for the drafters came out empty: the Rscript that wrote the path list failed under `2>/dev/null`, so `pdftotext` got no paths | A drafter rebuilt the texts from the store's origins; copied to the shared path; never silence a step's stderr when its output feeds the next |
