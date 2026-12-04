# Task: Backlog move 23: two new literature stores, kokanee and sockeye, beaver and floodplain (#307)

**If we do it:** kokanee and sockeye, beaver dams and floodplain function each have a searchable store, and
`research/kokanee_sockeye.md` offers link a sourced counting rule for kokanee presence. **If we never do:** link's
kokanee work stays held, and each memo on beaver or floodplains re-finds its literature.

Batch 33 of `planning/backlog.md`. Members: #304 (telling kokanee from sockeye in BC presence records: a collection, a
store and `research/kokanee_sockeye.md` with a counting rule link can adopt) and #275 (`beaver` and `floodplain`
stores).

**This plan was drafted with no plan gate in its pane** (2026-12-04): nobody approved it here. The owner's decisions
are under `## Open decisions`; the phases are written for the recommended answer to each, and each decision says what
changes otherwise. Before Phase 1, read the owner's answers in #307's body (its last `### Answered at the plan gate`
subsection), record them under "Decided at the gate", and take them out of `## Open decisions`. **If the owner answers
A(c) or C(b), stop and re-plan**: no phase below covers them.

A Plan review ran before the park (`planning/active/review-plan.md`). Each phase ends with what it changed.

## What exploration found (2026-12-04, `origin/main` 15a08d58)

Measured from a guarded copy of the local Zotero database (cred 0.17.0's `crd_zot_snapshot()`), group 4733734. The
review could not re-read the library, so re-measure before relying on any count here (Phase 1's second box).

- **`species/sockeye_kokanee` already exists** (`RFMHD7P5`, under `species`, `9U54XAND`): 10 live members. Seven are
  keyed items with a PDF, one keyed item has no PDF (`JQT2A9EM`, Price et al. 2019), and two are standalone PDFs with
  no parent item (`K4MCXZR7`, a kokanee thermal-tolerance analysis; `ZIG4UXLQ`, Baldwin and Polacek 2002). Most are
  not about telling the two forms apart (Brett 1971, a Colorado reservoir predation paper, a Skeena sockeye
  bibliography). The issue and the backlog call the collection `kokanee_sockeye`; no collection has that name.
- **The group holds more than the collection does.** 26 items have "kokanee" in the title (21 with a PDF) and 27 have
  "sockeye" (22 with a PDF); nearly all sit outside `RFMHD7P5`. They include the Williston kokanee reports (genetics
  of the introduced fish, spawner distribution, spawning-site fidelity), the Endako, Francois and Burns lakes kokanee
  studies, two maps of Fraser sockeye rearing lakes, and COSEWIC's 2017 Fraser sockeye assessment. Some are held twice
  or three times (three copies of the Kootenai River kokanee status report, none with a PDF; two COSEWIC 2017 items).
- **`wildlife/beaver` already exists** (`DJUVBQF2`, 29 members, 24 with a PDF, 2 with no key, 2 standalone), and
  `GIS/floodplains` (`HKC863YG`) holds one item. No collection is named `Beaver` or `Floodplain`, the names #275
  gives. 35 group items have "beaver" in the title and 24 have "floodplain".
- **`scripts/0150-store.R` needs no change for one store built from one collection** (confirmed by the review). The
  backlog lists it under Touches only for #275's search across two stores.
- **`0270 --collection sockeye_kokanee --parent 9U54XAND` finds the existing collection** (`find_collection()` returns
  it on an exact, case-sensitive name match under the parent, and creates one only when the name is nowhere in the
  group). It tags each item it creates with the collection's name.
- **This repository already states the premise, uncited:** `data/fdis_species_codes.csv`, rows `KO` and `SK`:
  "Juvenile kokanee and sockeye cannot be told apart in the field".
- **link's open kokanee issue asks four things of this review**, and its counts come from a file link tracks,
  `data-raw/logs/presence_check_501/measures.csv`: one row per group and species. The file is byte-identical at
  link's tags v0.95.1 (the version link's issue names) and v0.105.0 (md5 `234bf7d848428d2fde292946b9cac88d`). Its
  140 `KO` rows reproduce every count link's issue states, with these definitions (run 2026-12-04):
  - 137 rows have `flag == "absent_recorded"` (kokanee records and no presence cell);
  - 37 of the 137 have `n_known_sockeye_lake > 0`, and 10 of the 37 have `n_above_barrier == 0`;
  - 132 of the 137 have `n_lake_records > 0` or `n_sites >= 2`; the five left are DRIR, MCGR, OSPK, PARA, STUR;
  - 15 of the 137 have `n_above_barrier > 0` and `n_ko_no_lake > 0`.

  The 138th pending row (CARP) is in link's review table,
  `inst/extdata/configs/default/wsg_species_presence_review.csv`, which does differ between the two tags. link's
  notice has no row for the measures file; it lists the Province's observations as read at run time and not
  redistributed. The four questions:
  1. which records count as kokanee: `KO` records only, or also lake-resident `SK` above a barrier no sockeye passes;
  2. whether `KO` records in known sockeye lakes with anadromous access are kokanee or juvenile sockeye;
  3. how the pending rows are decided (a lake record or two sites; or a lake record above a barrier; or leaving out
     groups whose only lake records are in sockeye lakes; or a minimum lake area, which the file has no column for);
  4. whether introduced kokanee (Williston, stocked interior lakes) count beside native ones.

  link's issue also says the Province's "Provincial Fish Ranges - Watersheds" layer is not independent of the
  records, citing link's own `research/species_presence.md`.
- **Both members were free** at 2026-12-04 (`members_check.sh --batch 33`: `FREE #304`, `FREE #275`); no open PR or
  pushed branch names either.
- **Installed packages.** cred 0.17.0 is current. `scripts/0280-literature-verify.R` loads this package's source tree
  (which imports crate) and calls `link::lnk_config("default")`; on the planning machine link was 0.78.1 against a
  newest tag of v0.105.0, and crate 0.23.0 against 0.24.0. Phase 5 handles it.
- **Open work that touches the same script:** #337 edits `scripts/0280-literature-verify.R` (its Zotero read) and is
  named nowhere in the backlog. This branch's edit there is one line of `QUOTED_DEFAULT`.

## Decided at the gate

No owner gate ran in this pane. These are mechanism choices made in the plan (planner, 2026-12-04):

1. **Phase order: the candidate list and the CSVs before any Zotero write; the store before the research file's quote
   check.** The research file can be drafted from the PDFs gathered in Phase 2, but `0280` resolves a quote's key in
   the group, so its check runs after Phase 3.
2. **What counts as support is written down before the sources are read** (Phase 5), so the rule is not fitted to
   whichever sources were found. A decision made before the reading is stated as one in the file.
3. **The rule is stated in the fields link already tracks per group**, and its effect is counted by a committed
   script that reads link's files from GitHub at a release tag, with no database. The script must reproduce the
   counts link's issue states before it counts anything new. Its tracked log holds counts only; group codes are given
   in the research file's prose, because link's notice does not settle the terms of the file they come from.
4. **Where the build and push run:** on a machine with a synced Zotero whose storage holds every member's PDF, cred
   0.13.0 or later, the stores' embedding service running, bucket credentials reachable from R, and a worktree of
   this branch with a real `data/rag/` (not a symlink). A new store needs no pull.
5. **`scripts/0150-store.R` is not edited on this branch** unless the build finds a defect in it.
6. **Zotero duplicates found on the way are listed, not merged here**: each merge is a Web API write on items other
   work may hold, so they go to a follow-up issue filed in Phase 6.
7. **A live Zotero write or a bucket push that auto mode refuses** is reported once with the bare command, and the
   build goes on with every box that does not need it (Phase 5's drafting), as the operating rules say.
8. **When the rule reaches link** (the review found this is mechanism, since editing our own repositories' issue
   bodies needs no asking): after the merge, so link's issue points at a file on the default branch. The PR body
   states the rule and its counts.
9. **If Phases 1 to 4 alone fill a review** (the coho store's PR took three review rounds and an enumeration), the
   fallback is two PRs, the collection and store first and the research file and rule second. That is a scope change:
   write it under `## Open decisions` when it arises, do not decide it mid-build.

## Open decisions

Each is the owner's. Recommended answer first; the phases assume it.

**A. How much this branch carries.** Three stores and a quoted research file are more than one PR: the coho,
sturgeon, westslope cutthroat and detection stores were each a PR of their own. Options:
(a) *Recommended, and what the backlog's header rule says ("Split rather than take it all in one PR").* This branch
carries #304 only: the kokanee and sockeye collection, its store, and `research/kokanee_sockeye.md` with the counting
rule, which is what link is held on. #275 is left unplaced: its row leaves #307's member table, its body gains what
exploration found (the existing `wildlife/beaver` and `GIS/floodplains` collections, the title counts, its gate
questions, including whether a search across both stores is `/lit-search`'s or `0150 ACTION=query`'s), and the next
`/backlog-sweep` places it in another move. Move 23 ticks when this PR merges.
(b) Both members stay in move 23 as two PRs: #304 first on this branch, then #275 planned from its own body on a second
branch. This departs from the header's "one PR" for a move; move 23 stays open until the second merges, and every
move that waits on 23 waits with it.
(c) One PR for all three stores. This is what the header's rule excludes. Stop and re-plan if chosen.

**B. The collection's and the store's name.** The group collection is `species/sockeye_kokanee` (`RFMHD7P5`); the
issue and the backlog say `kokanee_sockeye`. `0270` names its CSVs after the collection and tags each item it creates
with that name, and the store's name is its file's name in the bucket and its key in the manifest. Options:
(a) *Recommended.* Keep the library's name: store `sockeye_kokanee`, files `data/sockeye_kokanee_members.csv` and
`data/sockeye_kokanee_additions.csv`, built from `RFMHD7P5` alone. The research file keeps the name the issues give it,
`research/kokanee_sockeye.md`. No library change.
(b) Rename the collection to `kokanee_sockeye` (one Web API PATCH; its key does not change) so the store, the CSVs,
the item tags and the research file all carry one name. Then every `sockeye_kokanee` below reads `kokanee_sockeye`,
and Phase 3 opens with the rename, before any `0270` run: a run before it would create a second collection.

**C. Scope and build list.** Options:
(a) *Recommended.* The collection holds what bears on link's four questions, BC first: how the two forms are told
apart (field characters, size and timing, otoliths, genetics), co-occurrence in sockeye nursery lakes, kokanee above
barriers, native against introduced and stocked populations, and the baselines (McPhail 2007, the provincial field
key and inventory standards, the provincial range layer's documentation, Burgner 1991, COSEWIC). Kokanee management
literature with no bearing on those (fertilisation programs, predator removal, reservoir productivity) stays out
unless a document states where a population came from. The 10 members already there stay, since `0270` never removes
a member. EcoCat searches stay out; a single report behind a judged statement may be gathered. The store is built from
`RFMHD7P5` alone and does not join `habitat_modelling`'s build list (as sturgeon and westslope cutthroat do not). The
planner's guess at its size is 40 to 70 items.
(b) A species store like `coho`'s: all of (a) plus kokanee and sockeye life history and habitat, joined to
`habitat_modelling`'s list (then `ACTION=update` and a push of that 1.2 GB store too). Stop and re-plan if chosen.

**D. What the rule decides, and what it leaves to you.** Two of link's four questions are policy that sources cannot
settle: whether introduced and stocked kokanee count as present (question 4), and whether lake-resident `SK` records
above a barrier are pooled into kokanee (question 1's second option, which needs a new mechanism in link). Options:
(a) *Recommended.* The research file gives one rule for what the literature can settle (which `KO` records are
evidence of kokanee, and what to do with records in sockeye lakes that anadromous fish reach). For the two policy
questions it gives each variant with its count of groups and says which the sources lean to, and the choice is made
in link's issue.
(b) The file takes one position on all four, and link adopts or rejects the whole rule.

## Phase 1: inventory and the candidate list (no Zotero writes)

- [ ] Before building: `bash "$T/skills/_shared/members_check.sh" "$(git remote get-url origin)" 307 307-backlog-move-23-two-new-literature-store --batch 33 --skip 275`
  (`T` from `soul_published_tree`; `--skip 275` under decision A(a), since #275 is left to other work and its row
  stays in #307's body until Phase 6; without A(a), drop `--skip`). On a non-zero exit or any line but `FREE`, build
  nothing of this batch: write the line under `## Open decisions` and stop.
- [ ] Re-measure `RFMHD7P5` from a guarded copy (`0270`'s `db()` or cred's `crd_zot_snapshot()`): live items, keyed,
  PDF on disk, MB. This is the "before" column. Check the counts under "What exploration found" against it.
- [ ] In `planning/backlog.md`, correct batch 33's Touches line to what this branch touches (it omits
  `scripts/0280-literature-verify.R`, `inst/NOTICE.md` and `data-raw/kokanee_presence_rules.R`, and names the CSVs
  `kokanee_sockeye`), in this phase's first commit, so a sweep run meanwhile reads the overlap with #337.
- [ ] Read the title page of each of the 10 members and say what it is. Each of the 8 keyed members is a members row,
  `source` "#304: in species/sockeye_kokanee before this issue". For the two standalone PDFs (`K4MCXZR7`, `ZIG4UXLQ`)
  plan a parent item (an additions row with `pdf` = `zotero:<attachment key>`; `0270` gives it a parent and leaves the
  standalone a member); for `JQT2A9EM` look for a PDF.
- [ ] Read each of the group's kokanee and sockeye items outside the collection (title search, then the item's PDF
  title page, never the title match alone) and mark the ones that bear on a question in scope (decision C). Each
  becomes a members row. Where the group holds a work twice, the member is the keyed copy that has a PDF; a trashed
  copy is restored, not recreated. List every duplicate pair or triple, with keys, in `findings.md`; merge none.
- [ ] Read link's `research/species_presence.md` at the tag Phase 5 pins, for what it says of the provincial range
  layer's dependence on the records, and find the layer's own documentation as a candidate.
- [ ] Search the existing stores for passages on telling kokanee from juvenile sockeye, with the queries written in
  `findings.md` before any runs (`ACTION=query` on `fraser`, `peace`, `habitat_modelling`, `bull_trout` and
  `sturgeon`). A hybrid search row whose `method` is `bm25` is a failed search: restore the embedding service and
  search again. A report found only in a harvest store joins only if the group holds it as an item (check by title,
  then its title page).
- [ ] Build the candidate table in `findings.md`: citation, DOI or URL, held (group item key) or to add, PDF route,
  which of link's four questions it bears on. Start from the list under "Starting points" below. **Every starting
  point is unverified**: it is the planner's recollection, with no DOI checked.
- [ ] Confirm each candidate exists, and copy the confirmation into `findings.md`: for a journal article, its DOI's
  CrossRef record (title, creators, year), the DOI taken from a search result or the paper, never typed from memory;
  for grey literature, a library catalogue record or the publisher's page for the document. A candidate with no
  confirmation line is dropped and named. Nothing unconfirmed goes on any later list (the CSVs, the gap list, the
  hand-download list, an issue body).
- [ ] Check coverage: each of the four questions, and the baselines, has at least one confirmed source that addresses
  it directly, or `findings.md` says which has none and what was searched (that absence is a finding for the research
  file).

Review changed: `--skip 275`; the Touches correction moved here; rows for the 8 keyed members; which duplicate is the
member; the range-layer box (#304's fifth topic had no box); existence confirmed here from records, with the
title-page check moved to Phase 2, where the PDFs are; the three ways an unconfirmed reference could reach a list.

### Starting points (unverified; confirm each in the boxes above)

- Telling the forms apart, and co-occurrence: Ricker 1938 on residual and kokanee salmon in Cultus Lake; Ricker 1940
  on the origin of kokanee; Nelson 1968 on the distribution and nomenclature of North American kokanee; Foote, Wood
  and Withler 1989 (biochemical genetic comparison of sockeye and kokanee); Taylor, Foote and Wood 1996 (parallel
  life-history evolution); Wood and Foote 1996 (sympatric genetic divergence); Wood 1995 (life-history variation and
  population structure); Wood et al. 2008 (recurrent evolution of ecotypes); Rieman, Myers and Nielsen 1994 (otolith
  microchemistry separating resident from anadromous origin); Godbout et al. 2011 (Alouette kokanee returning as
  sockeye); Veale and Russello 2016 (Okanagan sockeye and kokanee introgression); Lemay and Russello 2015 (kokanee
  ecotype genetics); McCart 1970 (Babine Lake's anadromous and non-anadromous forms, a UBC thesis); Foerster 1968
  (The Sockeye Salmon, a Fisheries Research Board bulletin).
- How lake surveys apportion juvenile O. nerka between sockeye and kokanee: Hume, Shortreed and Morton 1996 (rearing
  capacity of three Fraser lakes); Shortreed et al. 2001 (factors limiting juvenile sockeye production in BC nursery
  lakes, a CSAS research document); the two rearing-lake maps the group holds.
- Baselines and how crews are told to code a fish: McPhail 2007 (The Freshwater Fishes of British Columbia); McPhail
  and Carveth's field key; the Province's fish collection standards and reconnaissance inventory standards; the
  provincial species code list; the provincial fish range layer's documentation; Burgner 1991 (sockeye life history
  in Groot and Margolis); COSEWIC's sockeye assessments; Holtby and Ciruna 2007 (conservation units, which list the
  lake-type sockeye lakes).
- Native against introduced: the Williston kokanee reports the group holds; the Province's and the Freshwater
  Fisheries Society's stocking records (a data source: say what it is and its terms, do not file it as literature).

## Phase 2: PDFs and the two CSVs (no Zotero writes)

- [ ] For each confirmed candidate not held with a PDF, search the open-copy routes before calling it unavailable:
  the title with "pdf", author and institution pages, OpenAlex and Semantic Scholar open-access locations, DFO's
  WAVES library, UBC's open collections. Check that a copy is the version of record, or note that it is not. Keep
  downloads in the ignored `data/rag/pdf/sockeye_kokanee/`.
- [ ] Check every PDF URL returns a body starting `%PDF` (through `0153`'s `fetch`), and that each local-path and
  `zotero:` source exists and starts `%PDF`: `0270`'s dry run returns at `would create` before it reads any PDF, so a
  bad source otherwise shows only in the live run, as a parent with no PDF.
- [ ] Read each PDF's title page against its confirmation line (title, creators, year). For a DOI row set `override`
  where CrossRef is wrong (capitals, a split surname, an institution deposited as an author, markup in the title). A
  row with no DOI takes no `override` and cannot be corrected by a re-run (a changed title files a second item), so
  its fields are right before the live run.
- [ ] A work that is not a journal article (a book, a chapter, a thesis, a bulletin, a report) is a row with its own
  metadata and an empty `DOI`: `0270` files every DOI row as a journal article. A chapter's editors go in the book
  title only.
- [ ] A work with no PDF anywhere: an additions row with `pdf` = `none` only where it has a DOI whose CrossRef record
  carries an abstract, read and found to be that paper's; otherwise it stays out of the CSV and goes on the gap list
  in `findings.md` with what was tried. A copy only a person can download (a site that asks for a human check) goes on
  the hand-download list.
- [ ] Dedupe every addition by title and DOI against every library, trash included, from a guarded copy. A live group
  copy becomes a members row, never an addition.
- [ ] Write `data/sockeye_kokanee_members.csv` (`citation_key,source,pdf`) and `data/sockeye_kokanee_additions.csv`
  (the header of `data/coho_additions.csv`), following the rules those files follow: a member with no PDF has an empty
  `pdf`; an addition is in the CSV only with a PDF or `none`; `source` and `why` name #304 and the question the work
  bears on; URLs percent-encoded; no other library's name or key in either file. Resolve every members key inside the
  group, never across libraries. No row is written without its confirmation line in `findings.md`.
- [ ] Record in `findings.md`: counts by source, MB to upload, the gap list, the hand-download list.
- [ ] `inst/NOTICE.md`: confirm the two CSVs need no row (our bibliography, not a source's data), as the coho files
  did not.

Review changed: the title-page check and the no-DOI rule (an override works only on a DOI row); the item type of a
DOI row; the source pre-check before the live run; the CSV rules copied from the coho plan.

## Phase 3: file the collection through `0270`

- [ ] Run in the worktree that holds Phase 2's `data/rag/pdf/sockeye_kokanee/` (it is ignored, so it does not travel
  by git), on a machine whose Zotero storage holds each `zotero:` key's file. The Web API key comes through
  `/zotero-api`. Check all three before the dry run.
- [ ] `scripts/0270-habitat-collection-build.py --collection sockeye_kokanee --parent 9U54XAND --dry-run`, logged to
  `scripts/logs/rag/`. It must report the collection as existing, not offer to create one. Read every `exists` and
  `copy exists` line against the item it names, above all for the two `zotero:` rows: a standalone attachment whose
  title equals a row's title must not be taken for the row's item.
- [ ] The live run, logged. Then wait for Zotero to sync, and run the dry run again: no `would` line and exit 0 show
  nothing is left to write.
- [ ] Re-measure `RFMHD7P5` from a guarded copy: the before and after table (live items, keyed, PDF on disk, MB).
  Every new item has a Better BibTeX key; no key is set by hand.
- [ ] Read each new item's key and title for the faults a CrossRef record leaves (a key in capitals, an empty
  creator). A DOI row is fixed through its `override` and a re-run. A row with no DOI is fixed with a `patch` verdict
  through `0275`, never by a re-run and never by editing the item's key.

Review changed: where this phase runs and what it needs; the `zotero:` rows' check; how a no-DOI item is corrected.

## Phase 4: build, query and push the store

- [ ] On the machine decision 4 describes: Zotero has synced Phase 3's writes there, and every member's PDF is on disk
  under Zotero's storage (count them against the members and additions).
- [ ] `ACTION=build STORE=sockeye_kokanee COLLECTIONS=RFMHD7P5`, logged to `scripts/logs/rag/`. The members it lists
  as left out must be exactly the recorded gap (no PDF, abstract only).
- [ ] Count the store's distinct `origin` against the PDFs of the keys handed to the build: `0150` prints a dropped
  list only when it replaces a store, so on a first build a PDF skipped for having no text shows nowhere else. Each
  one absent is named in `findings.md` as OCR owed.
- [ ] `ACTION=check STORE=sockeye_kokanee`: every row `ok`.
- [ ] Four `ACTION=query` checks, one per question of link's, with the documents expected in the top 5 written in the
  log before each runs. A row whose `method` is `bm25` is a failed search, not a result. Report hits and misses as
  they fall.
- [ ] Commit the CSVs and the logs before the push (the manifest records the head sha). Then `ACTION=push` as a dry
  run, read it, then `CONFIRM=TRUE`. Read the push's result before any verified connect, and compare the bucket
  object's ETag with the local file (try each part size that gives its part count).
- [ ] Record in `findings.md`: documents, chunks, bytes, md5, build minutes.

Review changed: the count of documents against PDFs (a first build prints no dropped list); the `bm25` check on the
four queries; the build conditions stated here instead of by reference to a note outside the repository.

## Phase 5: `research/kokanee_sockeye.md` and the counting rule

- [ ] Before reading for the answer, write in `findings.md` what will count as support, per question. At least: a
  source supports a way of telling the forms apart only where it reports how the method was checked or how often it
  errs; a source documents kokanee in a lake only where it reports spawners, age structure, genetics or a stocking
  record, not a catch of juvenile O. nerka; a source documents a barrier to sockeye only where it says so of that
  barrier.
- [ ] Read `data/fdis_species_codes.csv`'s `KO` and `SK` rows. The research file says whether the sources support
  their note; a change to the table is a follow-up issue, not this branch (an edit there is a new evidence recipe).
- [ ] `data-raw/kokanee_presence_rules.R`. Inputs, read from GitHub at link's tag v0.95.1 (named in the script and in
  the research file's header): `data-raw/logs/presence_check_501/measures.csv`, held to md5
  `234bf7d848428d2fde292946b9cac88d`, and `inst/extdata/configs/default/wsg_species_presence_review.csv` for the
  count of pending kokanee rows only. It first asserts the header holds every field it reads and reproduces link's
  counts by the definitions under "What exploration found" (137; 37; 10; 132 with DRIR, MCGR, OSPK, PARA, STUR left;
  15), stopping on any miss. Then it counts, over the 137: the rule once written, each variant decision D leaves
  open, and each of link's alternatives the file can express (a lake record above a barrier; leaving out groups
  whose only lake records are in known sockeye lakes). It asserts that present, absent and undecided partition the
  137 under each. A minimum lake area cannot be counted: the file has no area column, and the research file says so.
- [ ] The log in `scripts/logs/kokanee/` holds counts only. Group codes go in the research file's prose, as link's
  own issue gives them. `inst/NOTICE.md` gains no row unless something derived per group is tracked.
- [ ] Write `research/kokanee_sockeye.md`. Order: the header line (**Verified**, **Issues**, **Produced by**, and
  whether pages are the printed ones or the PDF's); "In brief" with the rule and how many groups it marks present;
  the life-history expectation (one species, an anadromous form and a lake-resident form, where each occurs in BC);
  the baselines (McPhail, the field key and standards, and the provincial range layer, which is not independent of
  the records); then one section per question of link's, each stating what the sources support and what none does;
  the rule, in link's fields; what the rule and each variant do to the groups, from the script; what the rule is not
  (it does not identify a fish, and it does not decide link's rows); what could not be had. Lower-case common names.
  Every number says what it is of. No sentence rests on a source through a review where the original is held.
- [ ] Every sentence that says what a source says carries a quoted passage in `0280`'s one form
  (`"<passage>" (<citekey>, p. N)`, with `, OCR` before the bracket closes for a scan): a straight double quote, no
  emphasis, link or code inside, at least four words. No quotation mark anywhere else in the file (`0280` fails a
  stray one). A work filed with `pdf` = `none` cannot be quoted: cite it only under what could not be had.
- [ ] Audit meaning sentence by sentence, not quote by quote: list every sentence that states what a source says, the
  passage it rests on, read on its PDF page, and a verdict. The gate proves the words are there and passes a file
  with one quote; it cannot see a claim with none, or a true quote around a wrong sentence.
- [ ] Check the packages `0280` loads where it will run (`check_pkg_stale.sh`): install current link and crate if
  stale, and report the versions before and after. Say in the report that the evidence build reads species ranges
  from the installed link, so the next evidence build on that machine reads the newer one's.
- [ ] Add the file to `QUOTED_DEFAULT` in `scripts/0280-literature-verify.R`. Run it alone first with
  `QUOTED=research/kokanee_sockeye.md` and `LOG=` set to a path outside the tracked logs (both runs otherwise write
  the same file), then the whole gate, whose log under `scripts/logs/habitat/` is the one committed. The gate exits 0.
- [ ] Run the skills repository's `research_check.sh` on the file (it flags a file grown long or headed by issue
  numbers).
- [ ] `inst/NOTICE.md`: add the file to the sentence under "Quotes from published sources".
- [ ] `research/README.md`: one row for the file.

Review changed: the script's inputs, tag, md5 and definitions written out, with the extra assertions and link's
alternatives counted; counts only in the tracked log; the baselines section; the species-codes box; the file-wide
quote rules and the abstract-only limit; the audit by sentence; `LOG=` for the single-file run; the package check
(the draft wrongly said the work loads no first-party package).

## Phase 6: docs and issues

- [ ] `scripts/README.md`: the `0270 --collection sockeye_kokanee --parent 9U54XAND` line, the
  `0150 ACTION=build STORE=sockeye_kokanee COLLECTIONS=RFMHD7P5` line, and a sentence in the `0270 / 0280` section
  saying what the store holds and that it feeds no other store.
- [ ] `CLAUDE.md`, the `data/` root paragraph: `sockeye_kokanee_{members,additions}.csv` beside the coho files, the
  store's one input, and that the collection is hand-curated.
- [ ] #304's body: its premise corrected (the collection existed, as `species/sockeye_kokanee`), the outcome, the
  rule in one paragraph, the gap list (confirmed works only).
- [ ] Under decision A(a): #307's body loses #275's row and gains a dated note that #275 was left unplaced at the
  gate; #275's body gains "split from move 23" and what exploration found. In `planning/backlog.md`: move 23's row in
  the Moves table, the `## Order` table's row 33 (worded as row 16 is: "#304 (first piece; one member left unplaced
  at the gate)", count 1) and batch 33's prose say one issue was carried and one left unplaced, with #275's number in
  the move's state cell only.
- [ ] File a follow-up issue for the Zotero duplicates listed in Phase 1, if any, one for OCR owed, if any, and one
  for the species-codes note, if the sources call for a change.

Review changed: the `## Order` row and batch 33's prose named in the split edit; #304's premise.

## Owed at the end (reported, done after merge)

- [ ] Write the rule, its counts and a pointer to `research/kokanee_sockeye.md` into the body of link's open kokanee
  issue (found from #304's "Relates to" line), and revise that issue's "Waits on" line, once this branch has merged.
- [ ] The hand-download list from Phase 2, if any: each confirmed work named with its URL, for the owner; a later
  `0270` run and `ACTION=update` take them in.

## Validation

- [ ] Tests pass (`devtools::test()`; no `R/` change is expected)
- [ ] `/code-check branch`, ending on an enumeration: every CSV row against its title page, and every sentence of the
  research file that states what a source says against the passage it cites
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

How each change is proved:

- The collection: `0270`'s second dry run prints no `would` line; the before and after table.
- The store: the build log's left-out list equals the recorded gap; the store's documents equal the PDFs handed over,
  less those named as OCR owed; `ACTION=check` reads every row `ok`; the four queries against expectations written
  first; the bucket ETag equals the local file.
- The research file: `0280` exits 0 with the file in `QUOTED_DEFAULT`; the audit lists every sentence that states
  what a source says, with a verdict; the script reproduces link's stated counts before it counts the rule's, and its
  classes partition the 137.
- The split: `members_check.sh --list` on #307's body prints #304 alone; `echo 275 | backlog_moves.sh unplaced
  planning/backlog.md` prints `#275`; `backlog_moves.sh list` still reads the Moves table.
- Public text: `planning/archive/2026-10-issue-56-public-flip/public_sweep.py` over the branch, and a search of the
  new logs for home paths: no client or project name, no machine name, no home path, and no other repository's issue
  number in any tracked file this branch adds. link's path `data-raw/logs/presence_check_501/` is a path, not an
  issue reference, and stays as link wrote it.
