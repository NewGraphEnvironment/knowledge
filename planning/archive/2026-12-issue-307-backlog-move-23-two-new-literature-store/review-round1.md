# Code check, round 1 (#307 carrying #304)

## Checklist read

- code-check-python.md: in full (the diff has no Python; nothing applies).
- code-check.md: the prose of all fourteen H3s under `## Mechanisms`, without the `|` table rows and evidence blocks. Stand-alone rules not opened: none of their tools or shapes are in the diff (about 25 headings not read).
- code-check-r.md, by heading: "`download.file(quiet = TRUE)` never tells you the HTTP status — read it from `curl`", "A URL handed to a reader goes through R's 60 s connection timeout", "`ifelse()` with an all-NA test returns a logical vector, whatever `yes` and `no` are", "`sort()` and `order()` collate by `LC_COLLATE`, so a canonical form is locale-dependent", "A `data-raw/` script must load the source tree, not the installed package", "`tempfile()` lives in the session tempdir, so a path printed in an error names a file R is about to delete", and the index line of "`[[` on a named ATOMIC vector with an absent key is an error, not `NULL`". About 150 other headings were not read, because they cover tools the diff does not use.
- code-check-shell.md: no headings read. The diff has no shell code (about 110 not read).
- code-check-spatial.md: no headings read. The diff has no spatial code (about 120 not read).

How the findings were checked: I recomputed every group list and count in `research/kokanee_sockeye.md` from link's `measures.csv` at v0.95.1. Its md5 matches the script's pin, and the file is byte-identical at v0.105.0. I read link's `R/lnk_presence_measures.R`, `R/lnk_barriers_unify.R`, `parameters_fresh.csv`, `user_barriers_definite.csv` and `research/species_presence.md` at v0.95.1, and the body of link issue 516. I read every quoted passage in context on its PDF page with pdftotext. I checked every additions row against its PDF's title page. I checked that every member key sits once in the group library and in RFMHD7P5, using a copy of `zotero.sqlite`.

## Findings

- **[severity: bug]** research/kokanee_sockeye.md:20-21, 156, 164-165; data-raw/kokanee_presence_rules.R:99-100. The research file describes the `SK` variant as "lake-resident sockeye records above a barrier", which is link's option 1(b). The code counts any `SK` row with `n_above_barrier > 0` and never tests for a lake.
  - The file cannot carry that test for `SK`: link computes `rearing_lake_ha`, and so `n_ko_no_lake`, only for KO barriers (`pm_lake ... WHERE barrier_species = 'KO'`; `n_ko_no_lake = sum(above & species_code == "KO" & ...)`).
  - DRIR is one of the two groups the variant adds. Its `SK` row has `n_lake_records` 0 and 2 records above a barrier, with no sign of a lake above them.
  - The research file's own rule (lines 116-117) says such a record "is not by itself a population".
  - So "adds 2 groups", the 128 in the table and "eleven more groups have such `SK` records" all count a wider set than the text names. The comment at script line 100 makes the same claim.
  - **Rule:** code-check.md "A proxy is not the property"
- **[severity: bug]** research/kokanee_sockeye.md:159; data-raw/kokanee_presence_rules.R:102, 134. The table row "link's alternative: a lake above a barrier | 91" is not link's alternative.
  - link 516's alternative reads "present only where a lake record sits above a barrier a sockeye cannot pass".
  - The script counts groups where any KO record sits above a barrier with some lake upstream of that barrier (`n_above_barrier - n_ko_no_lake > 0`).
  - 8 of the 91 groups have no lake record at all: CANO, FINL, INGR, KHOR, LOMI, OSPK, PARA, TOOD. They cannot meet link's alternative, so the count is at most 83, and it is an upper bound.
  - The script's comment says "as the file has it". The research file relabels the row and does not say it is a stand-in.
  - **Rule:** code-check.md "A proxy is not the property"
- **[severity: bug]** research/kokanee_sockeye.md:106-107. "The five existing stores and this collection were searched for one" overstates the search behind it. "One" means a count of records or sites.
  - `scripts/logs/rag/20261204_query_kokanee_existing_stores*.log` shows four queries on each of five stores (fraser, peace, habitat_modelling, bull_trout, sturgeon). None of the queries asks for a count, a threshold or a minimum.
  - Only Q3, run on the new store (`20261204_query_sockeye_kokanee.log`), asks for a minimum lake size or number of records.
  - "The five existing stores" also reads as every store. The repository has more: coho, westslope_cutthroat, statistics, temperature, flow, fish_passage, bull_trout_grayling.
  - **Rule:** none
- **[severity: bug]** research/kokanee_sockeye.md:74-75. The clause "except where a user-defined barrier names one species only" is false against link v0.95.1.
  - `R/lnk_barriers_unify.R` gives USER_DEFINITE barriers `all_species_arr`, with the comment "a user-definite barrier blocks every species".
  - `user_barriers_definite.csv` has no species column.
  - A falls and a user-defined barrier both block every species, and KO and SK share an access gradient of 0.15. So a barrier that blocks one form always blocks the other, with no exception.
  - **Rule:** none
- **[severity: bug]** research/kokanee_sockeye.md:121-123. The text widens what wilson2021 says.
  - The source (wilson2021, p. 3) says "native Williston Reservoir Kokanee diverged from the Thutade Lake population". The extirpation sentence is about that reservoir population.
  - The same abstract says the native populations in Arctic and Tacheeda Lakes "remained entirely separate" and were not introgressed.
  - "In the Williston watershed, native kokanee diverged from the Thutade Lake population ... this population has been extirpated" reads as all native kokanee in the watershed. The quote is verbatim; the sentence around it is wrong.
  - **Rule:** code-check.md "A proxy is not the property"
- **[severity: bug]** research/kokanee_sockeye.md:30-33. "Nelson found ... and Wood and colleagues [found] that 'highly structured populations of lake-type sockeye and kokanee have evolved repeatedly ...'" turns a hypothesis into a finding.
  - wood2008 p. 1 gives this as what "The 'recurrent evolution' (RE) hypothesis claims". The paper says only that the hypothesis's basic premises "are consistent with" new evidence.
  - It is offered as support for "The forms are not two lineages", so the strength of the claim matters.
  - **Rule:** code-check.md "A proxy is not the property"
- **[severity: bug]** research/kokanee_sockeye.md:163-164. "The ten groups whose sockeye-lake records sit below every barrier" is not the set the script counted.
  - The 10 (script line 73) are groups that have sockeye-lake records and no KO record above any barrier (`n_above_barrier == 0`).
  - The other 27 groups with sockeye-lake records each have some record above a barrier. The file cannot say whether their sockeye-lake records are among those above a barrier, so the set described could be larger than ten.
  - Line 150 states the set correctly ("10 of them with none above a barrier"). The five group codes given are correct.
  - **Rule:** none
- **[severity: fragile]** data-raw/kokanee_presence_rules.R:83; research/kokanee_sockeye.md:14-15, 137, 176-177. The rule's "a record in a lake not on DFO's list" (`n_lake_records - n_known_sockeye_lake > 0`) also counts lake records whose lake link could not resolve.
  - link sets `known_sockeye_lake = coalesce(lw.sockeye, ls.sockeye, false)`, so a lake record whose `waterbody_identifier` and segment key both fail to find a polygon counts as not being in a sockeye lake.
  - Such a record is enough to mark a group present. "What the rule is not" names a lake missing from DFO's list, but not this case. The file cannot say how many groups it affects.
  - **Rule:** code-check.md "A proxy is not the property"

## Checked and clean

- **Script counts.** The script's five reproductions of link 516's counts match the log and link's issue: 137, 37, 10, 132 with DRIR/MCGR/OSPK/PARA/STUR left, and 15. The 138th pending row is CARP, flagged `present_unsupported` with no records, so "137 groups whose kokanee records ... left pending" holds.
- **Column definitions.** The header's definitions of `n_lake_records`, `n_known_sockeye_lake` (DFO's `dfo_known_sockeye_lakes.csv`), `n_above_barrier`, `n_ko_no_lake` and `n_sites` match `.lnk_presence_measures()` and `.lnk_presence_cell_measures()` at v0.95.1. The subset relations the rule relies on hold.
- **Group lists in the research file.** I recomputed each list:
  - the 11 undecided: ADMS, KISP, MORR, SUST, UTRE with every lake record in a sockeye lake; DRIR, LHAF, LPCE, MCGR, STUR, TABR with no lake record and nothing above a barrier;
  - 117/91/82;
  - BOWR, CLAY, FRAN, FRCN, HORS;
  - ADMS and DRIR added by the `SK` variant, and its 11 new groups;
  - LHAF/LPCE/TABR against MIDR/OSPK/PARA, and their site and lake facts.
- **Quotes in context.** All 26 quotes have a page citation, and none of the 52 quote marks sits outside one. These passages were read on their PDF pages and say what the prose says: shortreed p. 9, 11 and 21 (Anderson Lake's route to Seton Lake, Trembleur), foote p. 1, rieman p. 1, hyatt2021 p. 5, taylor1991 p. 1, veale p. 1, holtby p. 25 (including the footnote and its personal communication), quinn p. 1, godbout p. 1, mccart p. 3, nelson p. 1, mcphail_carveth p. 23 and 54, paigen p. 36, and gottesfeld p. 66.
- **Other claims checked:**
  - recce2001 contains neither "kokanee" nor "sockeye".
  - `data/fdis_species_codes.csv` KO and SK say what the file claims.
  - link's `research/species_presence.md` says codes 1, 2 and 8 were overwritten from the records.
  - KO and SK both have access gradient 0.15.
- **The two CSVs.** Each report, book and thesis row matches its title page: Foerster Bulletin 162, RIC 2001 Version 2.0, CSAS 2001/098 and 2007/070, McCart PhD 1970, Wilson MSc 2021, NDEP May 2017, Baldwin and Polacek FPA 04-03 March 2002, Doire and Carr Harris April 2017. The hume1996 and wood2008 creator overrides match their title pages, and hyatt2018 is CC BY 4.0. All 35 member keys exist once in group 4733734 and sit in RFMHD7P5.
- **Docs.** CLAUDE.md, scripts/README.md (including the 7 scans with no text, which matches the build log), research/README.md, inst/NOTICE.md, the `QUOTED_DEFAULT` line and planning/backlog.md are consistent with what was done. #307's body records #275 left unplaced.

index, diff and changed files read from file
