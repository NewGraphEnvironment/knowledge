# Code check, round 3 (#307 carrying #304)

## Checklist read

- code-check-python.md: in full. The diff has no Python, so nothing applies.
- code-check.md: the prose of all fourteen H3s under `## Mechanisms`, without the `|` table rows and evidence blocks. I applied "A proxy is not the property" (its verbatim-quote-gate paragraph and its closing paragraph on result-describing sentences) and "A guard's scope, escape hatches, and remedies" (its paragraphs on compression and on termination by enumeration). About 25 stand-alone headings were not read: none of their tools or shapes is in the diff.
- code-check-r.md, by heading. Five sections were read in full:
  - "`[[` on a named ATOMIC vector with an absent key is an error, not `NULL`"
  - "`ifelse()` with an all-NA test returns a logical vector, whatever `yes` and `no` are"
  - "`sort()` and `order()` collate by `LC_COLLATE`, so a canonical form is locale-dependent"
  - "`download.file(quiet = TRUE)` never tells you the HTTP status — read it from `curl`"
  - "A `data-raw/` script must load the source tree, not the installed package"

  About 155 headings were not read: their tools are not in the diff.
- code-check-shell.md: none read (about 110 headings). The diff has no shell code.
- code-check-spatial.md: none read (about 120 headings). The diff has no spatial code.

How this round was checked:

- Every group count and list was recomputed from link's `measures.csv` at v0.95.1. Its md5 is 234bf7d8, equal at v0.105.0.
- Read at link's tag v0.95.1:
  - `R/lnk_presence_measures.R`;
  - `R/lnk_barriers_unify.R`;
  - `parameters_fresh.csv`;
  - `data-raw/wsg_species_presence_check.R`, the caller;
  - `config.yaml`, for where `dfo_known_sockeye_lakes.csv` comes from;
  - `research/species_presence.md`;
  - `NOTICE.md`.
- Read on GitHub: the body of link 516, and the bodies of #304, #307 and #337.
- Every cited passage was read on its PDF page with pdftotext. The pages came from `data/rag/pdf/sockeye_kokanee/` and from Zotero storage (McPhail and Carveth, Gottesfeld and Rabnett, Paigen et al., RIC 1997).
- The group library was read from a copy of `zotero.sqlite` taken with its `-wal`. I checked the abstract-only and not-held items, and the collection's members without PDFs.
- Logs read:
  - `scripts/logs/rag/20261204_query_sockeye_kokanee.log` (Q3);
  - `scripts/logs/rag/20261204_build_sockeye_kokanee.log`;
  - `scripts/logs/kokanee/20261204_kokanee_presence_rules.txt`;
  - `scripts/logs/habitat/20261205_literature_verify_research.csv` (26 rows, all `verified_text`).

## Mechanism

**The shared assumption is that a sentence is true because the thing it quotes or counts is true.**

- The 0280 gate certifies the quote's words, and the script certifies its counts.
- So each sentence *around* a quote or count was written from a compressed reading: of an abstract, of link's code or roxygen, or of the rule's intent. It was never executed against that artifact again.
- Compression drops the qualifier that made the source true:
  - a hedge ("hypothesis", "suggest", "likely");
  - a scope ("the reservoir's", "bcfishobs's FISS records", "with a lake above");
  - a status ("nearest to", "stand-in", "modelled").

**The second half is that each fix landed where the reviewer pointed, not on every copy of the fact.** The same fact is restated:

- in another sentence of the research file;
- in a script comment;
- in a printed label;
- in a CSV `why` field;
- in a README row.

R2 found one such copy: the line-100 comment that R1's finding 1 had named. This round finds three more copies of R1's facts:

- the "lake-resident" premise in research lines 61-63;
- the line-102 comment that R1's finding 2 had named;
- Wilson's widening in the additions CSV.

**Where the mechanism reaches** (all enumerated below):

- every paraphrase around a quote (research lines 27-122);
- every description of link's behaviour or data (lines 55-57, 72-73, 109-110, 124-127, 159, 171);
- every name for a variant or alternative (In brief, the table, lines 158-167, and the script's comments and labels);
- every copy of a fact outside the file (the CSV `why` fields, CLAUDE.md, the READMEs, NOTICE, backlog).

## Findings

- **[severity: bug]** research/kokanee_sockeye.md:61-63. "A record coded kokanee (`KO`) above a barrier that sockeye cannot pass is a lake-resident O. nerka, whatever its descent", and an `SK` record above such a barrier "is the same fish under the other code".
  - This is R1 finding 1's premise ("lake-resident ... above a barrier"), stated here as a universal. R1's fix reached the In brief, the table and line 159, and R2's reached the line-100 comment. This sentence was not reached.
  - Against the data:
    - 15 of the 137 groups hold `KO` records above a barrier with no lake anywhere above that barrier (`n_ko_no_lake > 0`: DUNC, KITR, LARL, LFRA, LILL, NASC, OKAN, QUES, REVL, SALM, SETN, SHUL, TAKL, UARL, UPCE). Those fish cannot be lake-resident.
    - DRIR's 2 `SK` records above a barrier have no `SK` lake record, and link computes no lake above a barrier for `SK`.
  - The file contradicts itself at lines 113-114: "a record above a barrier with no lake above it is not by itself a population".
  - **Inside round 2's fix:** no (it is a copy of R1 finding 1 that R1's fix did not reach)
  - **Rule:** code-check.md "A proxy is not the property"
- **[severity: bug]** research/kokanee_sockeye.md:66, against lines 72-73 and 133-135. The section opens "A barrier needs a source that names it" and cites Cascadero Falls as the example. The rule as counted does not require it.
  - `n_above_barrier` counts link's GRADIENT barriers: segments modelled at or over the 15 % access class, which no source names.
  - All 9 groups the rule marks present only by "a record above a barrier with a lake above it" (CANO, FINL, INGR, KHOR, LOMI, MIDR, OSPK, PARA, TOOD) have `above_kinds` = `GRADIENT` alone.
  - So do 50 of the 91 groups in that arm.
  - MIDR, OSPK and PARA are named at lines 165-166 as having "records above a barrier with a lake above it" with no word that the barrier is modelled.
  - The premise either has to go, or the 9 groups (and the 50) have to be stated as resting on modelled gradient barriers.
  - **Inside round 2's fix:** no
  - **Rule:** code-check.md "A proxy is not the property"
- **[severity: bug]** research/kokanee_sockeye.md:37-40. "O. nerka landlocked behind the Coquitlam and Alouette dams 'originated from relatively few anadromous individuals that residualized ...'" states as fact what the source only infers.
  - godbout_etal2011Sockeyesalmon p. 1: "Low genetic diversity and evidence of genetic bottlenecks *suggest* that the kokanee populations in both reservoirs originated from ...".
  - This is the hedge R1 found dropped from Wood et al. (finding 6), dropped from another source.
  - It carries line 41's conclusion ("So a lake-resident O. nerka above a barrier can descend from sockeye").
  - **Inside round 2's fix:** no
  - **Rule:** code-check.md "A proxy is not the property"
- **[severity: bug]** research/kokanee_sockeye.md:126-127 and 161-162. The historical-zone column "comes from the same pre-2001 provincial database as the records". The variant "tests the database against itself".
  - link v0.95.1 `R/lnk_presence_measures.R` (roxygen for `in_hist_zone`) says the zones are "pre-2001 FISS, the same source as bcfishobs's FISS records". That is a subset of the records, not all of them.
  - The counting records are every bcfishobs observation dated 1950 to now that is not excluded or a release.
  - The file cannot say what share of a group's `KO` records are FISS records. So "tests the database against itself" holds only for that unmeasured share.
  - The sentence widens an attribution (FISS records to all records).
  - **Inside round 2's fix:** no
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"
- **[severity: bug]** research/kokanee_sockeye.md:20-21. "Two choices are link's ... whether introduced kokanee count beside native ones (the file cannot tell them apart). Both are counted below."
  - The introduced-or-native choice is not counted below. What is counted is "the rule, only where a record carries a historical zone of kokanee".
  - Lines 126-127 and 161-162 say that variant is not independent of the records and "tests the database against itself", not native against introduced.
  - The same sentence says the file cannot tell them apart, so it cannot also count the choice.
  - This is R1 finding 2's shape: a stand-in reported as the property.
  - **Inside round 2's fix:** no
  - **Rule:** code-check.md "A proxy is not the property"
- **[severity: fragile]** data-raw/kokanee_presence_rules.R:102. The comment `alt_lake_above <- above_lake  # link's "a lake record above a barrier", as the file has it` still says the file has link's alternative.
  - R1 finding 2 named this comment ("The script's comment says 'as the file has it'").
  - The fix corrected the research file's table row (line 155) and the log label (script line 134: "nearest to a lake record above a barrier ... the file cannot join the two"). It did not correct this comment.
  - Research line 171 says the file "cannot express its own alternative". The comment now contradicts its own label and the research file.
  - This is the same miss R2 found at line 100.
  - **Inside round 2's fix:** no (it is round 1's fix, which missed one of its places)
  - **Rule:** code-check.md "A proxy is not the property"
- **[severity: fragile]** data-raw/kokanee_presence_rules.R:98. `# ---- the variants D leaves open, ...` cites a decision D that the public record does not hold.
  - #307's body, "Answered at the plan gate, 2026-12-04", records decisions A, B and C only.
  - `planning/active/task_plan.md:11` says D was decided "in chat", and the PWF is the only place it is written.
  - So a reader of the committed script cannot resolve "D".
  - The repo's rule is that a decision the owner agrees about an open issue goes into that issue's body. D's text belongs in #307's body, or the comment should say what D decided.
  - **Inside round 2's fix:** no
  - **Rule:** none
- **[severity: fragile]** data/sockeye_kokanee_additions.csv:24 (wilson2021, `why`). "introduced kokanee replacing the native population in the Williston watershed" is the widening R1 finding 5 removed from the research file.
  - wilson2021 p. 2-3 names native populations in Thutade, Arctic and Tacheeda lakes.
  - It says "Native populations in Arctic and Tacheeda Lakes remained entirely separate".
  - Only the reservoir's native population "is likely" extirpated.
  - The fix reached the prose (line 118: "the native kokanee of the reservoir") but not this copy, which 0270 reads as the row's reason.
  - **Inside round 2's fix:** no (a copy of R1 finding 5's fact)
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"
- **[severity: fragile]** data/sockeye_kokanee_additions.csv:4 (nelson1968a, `why`). "most populations derived independently from sockeye" states the hypothesis as a finding.
  - nelson1968DistributionNomenclature p. 1 says the distribution "supports Ricker's (1940) hypothesis that most kokanee populations have been independently derived from sockeye".
  - The research file (lines 29-31) keeps the hedge. This copy drops it.
  - It is the same hedge loss as R1 finding 6.
  - **Inside round 2's fix:** no
  - **Rule:** code-check.md "A proxy is not the property"

Noted, not a finding of this round: #307's body already carries the open "Before the merge" task to rewrite backlog batch 33's `**Touches** (#304, corrected …):` label as `**Touches:**`. The diff still carries the old form at `planning/backlog.md` (batch 33's Touches line).

## Enumeration (164 rows)

How the set was built:

- **Research file:** every sentence of research/kokanee_sockeye.md from the header to the end (99 rows). Purely normative or reasoning sentences are included and marked so.
- **Script:** every comment and printed label in data-raw/kokanee_presence_rules.R (37 rows).
- **Copies:** every copy elsewhere in the diff of a fact either of them states, including the `why` fields of the additions and members CSVs for each source the file cites (28 rows).
- **Verdicts:** holds, short of its source, or wrong. Every row that does not hold is a finding above.

### research/kokanee_sockeye.md (99)

| # | location | claim | checked against | verdict |
|---|---|---|---|---|
| R1 | :3-8 | reads link's measures.csv at v0.95.1; every quote checked by 0280, which lists the file in `QUOTED` | md5 pin; `QUOTED_DEFAULT`; verify csv 26/26 `verified_text` | holds |
| R2 | :10 | pages are the PDF's, not printed | Holtby PDF p. 25 is printed p. 17; verify csv `pdf_pages` | holds |
| R3 | :14-15 | rule: lake not a known sockeye lake, or above a barrier with a lake above | script :83-84, :95 | holds |
| R4 | :15-16 | 137 pending groups; 126 present, 11 undecided | log "classes: present 126; undecided 11"; issue 516 | holds |
| R5 | :17 | the 11 are those the literature cannot settle from records alone | reasoning | holds |
| R6 | :17-18 | ADMS, KISP, MORR, SUST, UTRE: every lake record in a known sockeye lake | recount (`n_lake_records == n_known_sockeye_lake > 0`, `n_above_barrier` 0) | holds |
| R7 | :18-19 | there, juvenile kokanee and sockeye look alike | `data/fdis_species_codes.csv` KO, SK; :77-87 sources | holds |
| R8 | :19 | DRIR, LHAF, LPCE, MCGR, STUR, TABR: no record in a lake or above a barrier | recount | holds |
| R9 | :20 | SK choice adds 2; the file cannot test those records for a lake | log "adds 2"; `pm_lake` is KO only | holds |
| R10 | :20 | introduced or native: the file cannot tell them apart | measures.csv columns | holds |
| R11 | :21 | "Both are counted below" | table rows; :126-127, :161-162 | **short of its source** (finding 5) |
| R12 | :22 | no source sets a number of records, sites or a lake area for kokanee | passages read; query log Q3 | holds |
| R13 | :22-23 | the one lake-area figure is for lake-type sockeye and rests on a personal communication | holtby2007 p. 25, fn 20 (K. Hyatt, pers. comm.) | holds |
| R14 | :27 | kokanee are the lake-resident form, sockeye the anadromous form | nelson1968a p. 1 | holds |
| R15 | :27-29 | Nelson quote | nelson1968a p. 1 | holds |
| R16 | :29 | the forms are not two lineages | wood2008 p. 1 "polyphyletic lineages"; foote1989 p. 1 | holds |
| R17 | :29-31 | Nelson found the distribution supports the hypothesis | nelson1968a p. 1 | holds |
| R18 | :31-32 | Wood et al. set out the hypothesis | wood2008 p. 1 | holds |
| R19 | :32-34 | Skeena: kokanee "generally believed" to have evolved independently | gottesfeld p. 66 | holds |
| R20 | :36 | the forms often share a lake | nelson1968a p. 1 ("kokanee occur in most lakes where sockeye are present", southern range); mccart p. 3 | holds |
| R21 | :36-37 | McCart studied both forms in Babine Lake | mccart1970 p. 3 | holds |
| R22 | :37-38 | a population can move between the forms | godbout2011 p. 1 ("appear capable of reverting") | holds |
| R23 | :38-40 | the Coquitlam and Alouette O. nerka "originated from ... anadromous individuals" | godbout2011 p. 1 ("evidence ... suggest that") | **short of its source** (finding 3) |
| R24 | :40-41 | "appear capable of reverting" | godbout2011 p. 1 | holds |
| R25 | :41-43 | so a lake-resident O. nerka above a barrier can descend from sockeye; read as kokanee | reasoning from R22-R24 | holds |
| R26 | :47-48 | the provincial field key takes O. nerka to one couplet naming both forms | mcphail_carveth p. 23, couplet 8 | holds |
| R27 | :48-49 | it ends at sockeye salmon (kokanee) with no separating character | mcphail_carveth p. 23 | holds |
| R28 | :49-50 | a second printing of the couplet adds the Fraser sentence | mcphail_carveth p. 54 (the Fraser regional key's couplet 8) | holds |
| R29 | :50-52 | RIC standard: trawling for juvenile sockeye and kokanee in lakes | RIC 1997 p. 18 | holds |
| R30 | :52-53 | the reconnaissance standard does not mention kokanee | recce2001.pdf: 41,066 words, 0 hits for kokanee or sockeye | holds |
| R31 | :55-57 | range layer codes 1, 2 and 8 overwritten from the records (link's review) | link v0.95.1 `research/species_presence.md`:98 | holds |
| R32 | :57 | McPhail 2007 could not be had | group library, title search | holds |
| R33 | :61-62 | any KO record above a barrier sockeye cannot pass is a lake-resident O. nerka | measures.csv: 15 groups with `n_ko_no_lake` > 0; :113-114 | **wrong** (finding 1) |
| R34 | :62-63 | an SK record above such a barrier is the same fish under the other code | DRIR SK row (no lake record); `pm_lake` is KO only | **wrong** (finding 1) |
| R35 | :63-64 | whether they count is link's choice; variant counted | link 516 Decisions 1(b); table | holds |
| R36 | :66 | a barrier needs a source that names it | `above_kinds`: all 9 above-lake-only groups GRADIENT alone; 50 of 91 | **short of its source** (finding 2; the rule does not meet it) |
| R37 | :66-67 | kokanee in Thutade Lake; Cascadero Falls impassable | PINE__59358 p. 36 | holds |
| R38 | :67-70 | DFO's CU method assumed a lake reachable unless a map showed a barrier, where the catalogue was silent | holtby2007 p. 25 | holds (compresses the "other species could reach" step, which does not change the meaning) |
| R39 | :72 | a barrier is one whose `blocks_species` holds KO: falls, gradient or user-defined | `pm_bar` (`barrier_source IN ('FALLS','GRADIENT','USER_DEFINITE')`) | holds |
| R40 | :73 | KO and SK share access gradient 0.15 | `parameters_fresh.csv` at v0.95.1 | holds |
| R41 | :73 | a falls blocks every species, so a barrier that blocks one blocks the other | `lnk_barriers_unify.R` `all_species_arr` from `parameters_fresh` species | holds |
| R42 | :77 | juveniles cannot be told apart without a laboratory method; the methods are imperfect | fdis_species_codes; foote, rieman | holds |
| R43 | :77-79 | in some BC nursery lakes, electrophoresis or Sr/Ca | shortreed2001 p. 9 | holds |
| R44 | :80 | neither separates every fish | foote1989 p. 1; rieman1994 p. 1 | holds |
| R45 | :80-81 | of 23 BC populations, no consistent genetic character | foote1989 p. 1 | holds |
| R46 | :81-82 | otolith chemistry "may not clearly identify all individuals" | rieman1994 p. 1 | holds |
| R47 | :82-85 | Skaha 2005-2011: separation on thermal marks on hatchery fish | hyatt2021 p. 5 | holds |
| R48 | :85-87 | body form differs on average; a laboratory comparison at the same size | taylor1991 p. 1 ("raised under identical conditions") | holds |
| R49 | :89 | a sockeye lake can hold mostly kokanee | shortreed2001 p. 11 | holds |
| R50 | :89-91 | Gates Creek fry pass through Anderson Lake to Seton; fall 2000 survey; >95 % kokanee | shortreed2001 p. 11 | holds |
| R51 | :91-93 | Stuart system sockeye lakes about half kokanee; Trembleur 48 % | shortreed2001 p. 19 (Stuart 53 %, Takla 53 %), p. 21 (48 %) | holds |
| R52 | :94-95 | the forms interbreed; Skaha after sockeye were returned | veale2016 p. 1 | holds |
| R53 | :97-98 | a KO record in a reachable sockeye lake may be either form | R42-R52 | holds |
| R54 | :98-100 | the repo's species table already says so | `data/fdis_species_codes.csv` KO and SK notes | holds |
| R55 | :104 | none of the sources read states a count of records or sites | passages read this round | holds |
| R56 | :104 | of ten passages from the store query, only the document below states a population threshold | query_sockeye_kokanee.log Q3: 10 rows (recce 3, shortreed 4, holtby 1, mccart 1, nelson 1) | holds |
| R57 | :104-106 | DFO: lake-type where seen at, in or above a lake over about 50 ha | holtby2007 p. 25 | holds |
| R58 | :106-108 | footnote: minimum area, a personal communication | holtby2007 p. 25 fn 20 | holds |
| R59 | :108-109 | "We did not consider kokanee" | holtby2007 p. 25 fn 19 | holds |
| R60 | :109-110 | not a kokanee threshold; measures.csv has no lake-area column | measures.csv header (24 columns) | holds |
| R61 | :112-113 | the sources support reading kokanee in non-sockeye lakes and above barriers | reasoning from R26-R54 | holds |
| R62 | :113-114 | kokanee are lake fish; a record above a barrier with no lake above is not by itself a population | nelson1968a p. 1 | holds |
| R63 | :118 | an introduced stock can replace a native one | wilson2021 p. 3 ("it is likely") | holds |
| R64 | :118-119 | the reservoir's native kokanee diverged from Thutade; likely extirpated | wilson2021 p. 3 | holds |
| R65 | :119-122 | Lake Sutherland landlocked a century; egg size | quinn2015 p. 1 | holds |
| R66 | :124-125 | a decision about the map, not a literature question | reasoning | holds |
| R67 | :125 | link's counting records leave out releases | `pm_rec.counting` (Releases Database, BC RELEASE RECORDS, STOCKING, `incl_keys`) | holds |
| R68 | :125-126 | nothing in the file marks a record as introduced | measures.csv columns | holds |
| R69 | :126-127 | the historical zone comes from the same pre-2001 database as the records | `lnk_presence_measures.R` roxygen: "the same source as bcfishobs's FISS records" | **short of its source** (finding 4) |
| R70 | :131 | over the groups whose KO row is `absent_recorded` | script :63 | holds |
| R71 | :133-135 | present definition in link's fields | script :83-84, :95 | holds |
| R72 | :136-137 | not supported: `n_ko_no_lake == n_counting` | script :90 (also `> 0`) | holds |
| R73 | :138 | undecided otherwise: every lake record in a known sockeye lake, or no lake record and none above a barrier | logic (first disjunct covers not-present); recount | holds |
| R74 | :140 | each part uses only columns link writes per group | script | holds |
| R75 | :140-141 | no count of records or sites, since no source supports one | R12 | holds |
| R76 | :145-147 | first reproduces link's counts (137, 37, 10, 132, 15) and stops on any miss | issue 516 Decisions 2-3; script :67-79 | holds |
| R77 | :151 | rule 126/11/0 | log; recount | holds |
| R78 | :152 | SK variant 128/9/0, with or without a lake | log; recount | holds |
| R79 | :153 | historical-zone variant 54/83/0 | log; recount | holds |
| R80 | :154 | a lake record or two sites 132/5/0 | log; recount | holds |
| R81 | :155 | nearest to a lake record above a barrier, 91/46/0 | log; recount | holds |
| R82 | :156 | less sockeye-lake-only groups, 126/11/0 | log; recount | holds |
| R83 | :158-159 | 117 lake, 91 above, 82 both | log | holds |
| R84 | :159 | five of the ten (BOWR, CLAY, FRAN, FRCN, HORS) present on other lakes | recount | holds |
| R85 | :159 | SK adds ADMS, DRIR; DRIR has no SK lake record; lake above computed for KO only | recount; `pm_lake` | holds |
| R86 | :160 | eleven SK-above groups with no KO row | recount (ATNA ... UNTH) | holds |
| R87 | :161 | historical zone drops 72 | log | holds |
| R88 | :161-162 | the zones come from the same database as the records, so the variant tests the database against itself | as R69 | **short of its source** (finding 4) |
| R89 | :164 | link's third alternative also 126, not the same 126 | recount | holds |
| R90 | :164-165 | LHAF, LPCE, TABR alone: no lake, nothing above a barrier, two or more sites | recount (2, 31, 2 sites) | holds |
| R91 | :165-167 | MIDR, OSPK, PARA alone; MIDR's lake records all in sockeye lakes; OSPK and PARA one site | recount | holds |
| R92 | :171 | misidentification; DFO list gaps; unresolved lake reads as not on the list | `coalesce(lw.sockeye, ls.sockeye, false)` | holds |
| R93 | :171 | no joint lake-and-above count; 8 of 91 with no lake record | measures.csv columns; recount (CANO ... TOOD) | holds |
| R94 | :171-172 | does not decide link's rows | scope statement | holds |
| R95 | :172-173 | the undecided need a separating survey or a spawner source | reasoning | holds |
| R96 | :177-179 | Ricker 1938, Ricker 1959, Lemay and Russello 2015, McGurk 2000 held as abstract only | additions rows `pdf` none, "Abstract only"; build log "no live PDF"; Zotero copy: 0 PDFs, abstract present | holds |
| R97 | :179 | nothing above rests on them | no citation of them in the file | holds |
| R98 | :180-182 | five works not held | group library title search | holds |
| R99 | :183-184 | Price et al. 2019 in the collection without its PDF | Zotero JQT2A9EM in RFMHD7P5, 0 PDFs; build log | holds |

### data-raw/kokanee_presence_rules.R (37)

| # | location | claim | checked against | verdict |
|---|---|---|---|---|
| S1 | :3-4 | counts the rule, variants and link's alternatives over the pending KO groups | script body | holds |
| S2 | :7-8 | v0.95.1 is the version link's issue states its counts at | link 516 ("link 0.95.1") | holds |
| S3 | :8 | held to its md5; byte-identical at v0.105.0 | `git show v0.105.0:…` md5 234bf7d8 | holds |
| S4 | :9-10 | the issue states five counts; each recounted, stops on a miss | link 516; `check()` | holds |
| S5 | :11-12 | columns per link's code; counting = not excluded, not a release, in window | `pm_rec.counting` | holds |
| S6 | :13 | `n_lake_records`: records bcfishobs matched to a lake | `waterbody_type = 'Lake'` | holds |
| S7 | :14 | `n_known_sockeye_lake`: on DFO's list | `dfo_known_sockeye_lakes.csv` via the caller | holds |
| S8 | :15-17 | `n_above_barrier`: natural barrier (falls, gradient, user-definite); same 0.15; a falls blocks both | `pm_bar`; `parameters_fresh`; `all_species_arr` | holds |
| S9 | :18 | `n_ko_no_lake`: KO records above a barrier with no lake above it | `.lnk_presence_cell_measures` | holds |
| S10 | :19 | `n_sites`: blue line and measure to the metre | `site` = blkey:round(measure) | holds |
| S11 | :20-22 | rule: present where … | script :83-95 | holds |
| S12 | :22-24 | undecided in sockeye lakes or in streams below any barrier | `classify()` | holds |
| S13 | :24-25 | not supported when every record is above a no-lake barrier; the classes partition, which is asserted | `classify()`; `stopifnot` at :92, :140 | holds |
| S14 | :26-27 | link's notice does not settle the file's terms | link `NOTICE.md` at v0.95.1 (no data-raw logs) | holds |
| S15 | :29-30 | inputs over HTTPS; no database | script :37-59 | holds |
| S16 | :31 | output path, counts only | script :142 | holds |
| S17 | :70-79 | check labels "link states" | link 516 | holds |
| S18 | :83 | a record in a lake not on the sockeye list | code | holds |
| S19 | :84 | a record above a barrier with a lake above it | code | holds |
| S20 | :89 | not supported comment | code | holds |
| S21 | :98 | "the variants D leaves open" | #307 body decisions A-C; task_plan.md:11 "D in chat" | **wrong** (unresolvable in the public record; finding 7) |
| S22 | :100 | SK variant, no lake test | code; `pm_lake` | holds |
| S23 | :101 | only where a record carries a historical zone of KO | code | holds |
| S24 | :102 | `link's "a lake record above a barrier", as the file has it` | research :155, :171; log label :134 | **wrong** (finding 6) |
| S25 | :108-109 | log header, md5, run time | script | holds |
| S26 | :112 | KO rows / absent_recorded / pending KO rows in the review table (140/137/138) | measures.csv; review CSV | holds |
| S27 | :113-114 | records in sockeye lakes, none above a barrier | code | holds |
| S28 | :115 | "(5 left)" literal | guarded by the :76 set check and the :75 132 check | holds |
| S29 | :116 | above a barrier with no lake above it | code | holds |
| S30 | :118-121 | rule arms and both | code | holds |
| S31 | :122-124 | classes; undecided split | code; recount 5/6 | holds |
| S32 | :127 | SK variant label (no lake test) | code | holds |
| S33 | :129 | historical-zone label | code | holds |
| S34 | :133 | a lake record or two sites | code | holds |
| S35 | :134 | nearest label; the file cannot join the two | measures.csv columns | holds |
| S36 | :135-136 | leaving out sockeye-lake-only groups | code :103 | holds |
| S37 | :137 | no lake-area column | measures.csv header | holds |

### Copies elsewhere in the diff (28)

| # | location | claim | checked against | verdict |
|---|---|---|---|---|
| C1 | CLAUDE.md:147-148 | the collection is the store's sole input and one of habitat_modelling's | scripts/README build lines; build log "56 keys across 1 collections" | holds |
| C2 | CLAUDE.md:148-150 | scope; hand-curated; 0270 never removes a member | the collection; the repo's sibling convention | holds |
| C3 | scripts/README.md:175 | 0270 `--collection sockeye_kokanee --parent 9U54XAND` | members/additions CSVs | holds |
| C4 | scripts/README.md:188-190 | habitat_modelling list gains RFMHD7P5 | diff | holds |
| C5 | scripts/README.md:196 | `STORE=sockeye_kokanee COLLECTIONS=RFMHD7P5` | build log | holds |
| C6 | scripts/README.md:643-648 | store scope; seven scans with no text layer | build log "Skipped 7 PDF(s)" | holds |
| C7 | research/README.md:32 | field and one lab test cannot separate; the rule; 126 of 137, 11 undecided; no count or area | research file; log | holds |
| C8 | inst/NOTICE.md:73-75 | the research file quotes passages | file | holds |
| C9 | scripts/0280-literature-verify.R:76 | `QUOTED_DEFAULT` lists the file | verify csv | holds |
| C10 | planning/backlog.md:123 | move 23 carries 1 issue; #275 left unplaced, in #307's body | #307 body | holds |
| C11 | planning/backlog.md:206 | batch 33: #304, one member unplaced | #307 body | holds |
| C12 | planning/backlog.md:604-607 | Touches; open #337 edits 0280 | `gh issue view 337`: OPEN, 0280 | holds |
| C13 | additions.csv:4 nelson `why` | "most populations derived independently from sockeye" | nelson1968a p. 1 ("supports Ricker's hypothesis") | **short of its source** (finding 9) |
| C14 | additions.csv wood2008 `why` | recurrent evolution of ecotypes, kokanee among them | wood2008 p. 1 | holds |
| C15 | additions.csv foote1989 `why` | 23 BC populations; no marker separates the forms | foote1989 p. 1 | holds |
| C16 | additions.csv rieman1994 `why` | Sr/Ca separates resident from anadromous, not cleanly | rieman1994 p. 1 | holds |
| C17 | additions.csv godbout2011 `why` | landlocked O. nerka returning as sockeye after 90 years | godbout2011 p. 1 | holds |
| C18 | additions.csv quinn2015 `why` | egg size infers ancestry above a dam | quinn2015 p. 1 | holds |
| C19 | additions.csv taylor1991 `why` | swimming and body form of juveniles | taylor1991 p. 1 | holds |
| C20 | additions.csv veale2016 `why` | repatriation and introgression with native kokanee | veale2016 p. 1 | holds |
| C21 | additions.csv hyatt2021 `why` | Skaha reintroduced sockeye and resident kokanee | hyatt2021 p. 5 | holds |
| C22 | additions.csv shortreed2001 `why` | how surveys told the forms apart; kokanee shares | shortreed2001 p. 9, 11, 19, 21 | holds |
| C23 | additions.csv holtby2007 `why` | lake-type over about 50 ha with no falls; kokanee left out | holtby2007 p. 25 | holds |
| C24 | additions.csv mccart1970 `why` | both forms spawning together at Babine | mccart1970 p. 3 ("spawn sympatrically") | holds |
| C25 | additions.csv:24 wilson2021 `why` | introduced kokanee replacing "the native population in the Williston watershed" | wilson2021 p. 2-3 (Arctic and Tacheeda separate; the reservoir's population "likely") | **short of its source** (finding 8) |
| C26 | additions.csv recce2001 `why` | the provincial reconnaissance standard | recce2001 title page | holds |
| C27 | additions.csv four `pdf` none rows | "Abstract only", no copy | build log; Zotero copy | holds |
| C28 | members.csv mcphail_carveth `source` | the field key takes O. nerka only to sockeye (kokanee) | mcphail_carveth p. 23 | holds |

Size: 164 rows (99 + 37 + 28). Of them, 11 do not hold, in 9 findings:

- R11, R23, R33, R34, R36, R69, R88;
- S21, S24;
- C13, C25.

index, diff and changed files read from file
