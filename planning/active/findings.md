# Findings — Planning-method article for reports to port as an appendix (#1)

## Issue context

## Problem

The prose on how watershed-group planning is done (report harvest, priority farming, reconciliation to PSCIS, provenance tiers) lives only in `scripts/README.md` and the two `planning/archive/2026-07-*` narratives. Reports that consume the priority layer have nowhere to pull a methods section from, so each report would re-describe it by hand and drift.

If we never do it: every report carries its own paraphrase of the method, and the reports diverge on what "priority" means.

## Proposed Solution

Write it once as an article, `vignettes/planning-method.Rmd`, in the register `writing.md` sets for public prose (the reader's questions in their order, no plumbing, no function names as actors), so that reports can port it with `/vignette-to-appendix`.

What is already in place: the package is the repository root, and `DESCRIPTION` already carries `knitr` and `rmarkdown` in Suggests and `VignetteBuilder: knitr`, so nothing needs adding to build it. The repository is public, so the article is public too: it describes the method, never a project or client.

What it needs beside the prose:

- an entry in `_pkgdown.yml`: a section of its own under `articles:` (the existing sections are the habitat-tuning series), and, because `_pkgdown.yml` writes the Articles menu by hand, a matching menu entry, which `tests/testthat/test-pkgdown-navbar.R` checks against the sections;
- its references from the group Zotero library, through `data-raw/vignette_bib.R` as the tuning articles' are.

## History

Member of #248 (backlog move 17), split from move 7 (#176) on 2026-11-20. Left out of move 17's PR on 2026-11-28 (Al): it shares no file with the no-fish layer and is a writing piece of its own, so the next `/backlog-sweep` places it in another move.


Split from backlog move 27 (#312) at its plan gate (2026-12-17, Al): it shares only `_pkgdown.yml`, `tests/testthat/test-pkgdown-navbar.R` and `data-raw/vignette_bib.R` with the hubs and spokes (#291), and brings its own script, bundle, article and sources, so the next `/backlog-sweep` places it in a move of its own.

## Plan carried from move 27

Drafted at move 27's plan (2026-12-16) and reviewed there; the counts below were measured that day.

- [ ] `data-raw/vignette_planning.R` writes `inst/vignette-data/planning_method.rds` from `data/priority_farmed_all.csv` and `data/rag_priorities.gpkg`: counts only (points by how each was placed; rows matched, rows tried and not matched, and rows never tried because they are habitat inventory; one report's priority crossings by group), with each source's md5. Not `data/corpus_tags.csv`, which `0154` rewrites after every store update. A test holds the md5s.
- [ ] `inst/NOTICE.md` lists the file under "Terms not yet settled" (EcoCat report text, #361) and under PSCIS, as counts.
- [ ] `vignettes/planning-method.Rmd`, in the reader's order: what a priority here is and is not; where the past reports come from (four ways in; hits by stream name or keyword are screened to the group, and strays are dropped later by the group outlines); how a table becomes rows; how a row is matched to a surveyed crossing; how far to trust a point (surveyed crossing, the report's coordinates, the named stream, the parent stream); what it misses; what is planned (move 11, #180, named only as what would change).
- [ ] One worked case before the counts: the report that covers three watershed groups, its 15 priority crossings five to each, and why a match per crossing rather than per report keeps them.
- [ ] Limits, each read from the code: rows are transcribed by a language model and not checked row by row; one document of a report is read, though a report can hold many; a reference several groups hold is left unmatched (as `choose()` does in `0161`, not as its header says); a UTM zone printed in any form but the two it reads is taken as zone 10; a stream-level point says which stream, not where; the counts cover nine watershed groups.
- [ ] Portable by `/vignette-to-appendix`: "we" voice, no function or file names as actors, no run-specific number typed in prose, no project or client named. Run the skill report-only against the template report repo and fix its warnings.
- [ ] References through `data-raw/vignette_bib.R`: `moe2011Fieldassessment` (which reports already cite) for the assessment protocol, the 2014 prioritizing protocol, and the PSCIS and reconnaissance standards as used; each claim read against its PDF.
- [ ] Its `_pkgdown.yml` section and menu entry, which the navbar test covers; reinstall the branch before building it (an article reads the installed bundle).

What move 27's exploration found (2026-12-16):

- `data/priority_farmed_all.csv` holds 6,257 rows from 163 reports, 5,656 of them matched to no crossing (4,522 are habitat inventory, which `0161` never tries to match); `data/rag_priorities.gpkg` holds 256 standouts (191 on a surveyed crossing, 35 from the report's coordinates, 30 on a named or parent stream) and 1,601 placed sites; `data/corpus_tags.csv` 255 documents. The July archive says about 9,100 rows from 218 extracts, so it is not a source for the article: describe the pipeline from the code.
- `0161`'s header and code disagree: the header says an ambiguous reference takes the first match; `choose()` returns NULL, so the row stays unmatched. #180 already lists it.
- No record of an accuracy check on the transcribed rows was found in the July archives or the script headers.
- The field assessment protocol is in the group library three times (`moe2011Fieldassessment`, `moe2011Fieldassessmenta`, `ministryofenvironment2011Fieldassessment`); the report repositories cite the first.


## Measured 2026-12-20, on the tracked tables at fcacff72

- `data/priority_farmed_all.csv`: 6,257 rows, 163 reports, nine groups. Matched 601 (438 by the report's own reference,
  23 by its normalised form, 140 by a printed PSCIS id); tried and not matched 1,134; never tried 4,522 (habitat
  inventory). 65 of the 601 sit in another group than the report's own.
- `data/rag_priorities.gpkg`: 1,601 placed sites (601 surveyed crossing, 500 report coordinates, 466 named stream, 34
  parent stream); 256 standouts from 9 reports (191, 35, 12 and 18), in eight groups: MCGR 201, COTR 21, BOWR 14, NECR
  6, TABR 5, WILL 5, LCHL 2, UFRA 2. FRAN has 2,498 rows and no standout.
- The 191 standouts on a surveyed crossing are 151 crossings; 40 appear in two reports each. The 30 stream-level ones
  sit on 10 points. All 256 sit on 196 points (exact
  coordinates; 194 rounded to six decimals).
- EcoCat report 50797: 15 rows, all "high", five each in BOWR, TABR and WILL, all matched by the report's own reference.
- 82 group-and-reference pairs are held by more than one crossing; 39 of the 438 rows matched by
  reference carry one, so the first listed crossing was taken.
- `hooft2015Fishpassage` is report 50797's citation key (`data/zotero_key_map.csv`).

- The match check (plan review, reproduced by running `0162`'s own `parse_utm()`): 487 matched rows print a position it
  reads; 445 lie within 0.1 km of the matched crossing and 42 more than 20 km away, none between. 15 of the 42 (report
  35014) print the northing first, and one (24181) looks misprinted, which leaves 26: 12 in 24184, 12 in 14725, 2 in
  59227, all matched by the report's own reference. None of the 140 matched by PSCIS id is far.
- Standouts in that check: 165 of 191 comparable, 6 far (24184: 175, 199, 252, 288; 14725: 16, 24), 75 to 248 km. The 26
  not comparable include all 15 of report 50797.
- Positions: 1,119 rows read, every one as zone 10; 1,251 print a number of four or more digits and are not read (the
  review counted 1,348, latitude and longitude included). The bundle script fixes the definition.
- 4,656 rows have no point in the layer; 632 unmatched rows have a readable position and 500 are kept, the clip dropping
  the rest. 267 crossing rows are high or moderate and 256 are standouts.
- Eight reports were read once per group (259 rows), so 163 reports are 175 readings.

## Sources in the group library, read from a snapshot 2026-12-20

| key | PDF |
|---|---|
| `moe2011Fieldassessment` (the template report cites it) | yes |
| `fishpassagetechnicalworkinggroup2014FishPassage` | no |
| `provinceofbritishcolumbia2017PSCISUser` | yes |
| `resourceinventorystandardscommittee2001Reconnaissance1`, `resourcesinventorycommittee2001Reconnaissance1`, `bcfisheriesinformationservicesbranch2001Reconnaissance1` | yes |

## Installed packages

The installed `knowledge` is 0.16.0 and `main` is 0.17.1, so the branch is installed before the article is built.

## Phase 1, measured by the bundle at 242e265e (2026-12-20)

- Every count the plan names reproduces. The match check counts 27 matched rows more than 1 km from their printed
  position (all over 20 km, none between 0.1 and 20), all matched by the report's own number, in four reports. The plan's
  26 left out one row thought misprinted; the bundle claims no misprint and counts it.
- A zone the code does not read is not only assumed: 29 read rows of one report print "Zone 9" in a form `parse_utm()`
  does not take, so they are read as zone 10. 18 of them are in the all-sites layer, placed far east of their site;
  none is a standout. Counted in the bundle (`positions$read_other_zone*`) for the limits section.
- 47 rows print a position in degrees and minutes, which is never read.
- A count recomputed outside the script (scratch scripts taking `0162`'s functions by brace count, and their own
  distance code) agreed on every number; four mutated bundles (an md5, a stream name, a fractional number, a count
  that does not add) each fail one test.

## Phase 2: sources and the article's claims (2026-12-20)

- The 2014 protocol's free copy is the Province's PDF at the URL its Zotero record already held; attached to
  `RHKW5Y3X` as `E95AWSP9` through the Web API (S3 answered `exists`, and the attachment resolves to its file).
- The RISC edition cited is `bcfisheriesinformationservicesbranch2001Reconnaissance1`, the one with month, version and
  institution.
- `data-raw/vignette_bib.R` also rewrote four other bibliographies: the Bayesian-practice one's `link` version (#454,
  expected) and, in three tuning articles, a URL the FDIS extract's Zotero item has gained since 2026-12-17. Neither is
  this branch's; all four restored, so they move at those articles' next bibliography run.

Claim by evidence, every sentence about the method:

| claim | evidence |
|---|---|
| score from length, slope, outlet drop, embedment, width; passable/potential/barrier | moe2011 PDF p. 18 (printed 16): 0–14, 15–19, 20+ |
| assessment reports name recommended priority sites; confirmation concludes high, moderate, low or nil | strategic 2014 pp. 13–14 |
| PSCIS gives a system crossing id at submission; keeps the assessors' "My Crossing Reference" | PSCIS guide pp. 19, 32 |
| reconnaissance site number is within a project | RISC 2001 p. 4-4 (pdf 86) |
| worked case: 787 culverts, 15 sites, five a watershed; Table 4 by "My Crossing Reference" | hooft 2015 pp. 1, 7 |
| worked case read under BOWR, 15 high, all by own number, 5/5/5, prints no position | bundle `worked`, `check$worked_not_compared`; CSV coords empty for all 15 |
| four ways in; title screen | `scripts/README.md` "Report discovery"; `wf_report_harvest.js` l. 45–53 (title/context, regex on title) |
| one document per report; told to copy, not infer; priority normalised | `wf_farm_priority.js` (one agent per PDF; RULES; priority line) |
| habitat-inventory rows never tried | `0161` `recon_row()` |
| match ladder, tie rules, first listed | `0161` `choose()`, `recon_row()`, `norm_key()` |
| short numbers repeat across groups | crossings.csv: every reference held by 3+ groups is 1–3 digits (19) |
| placement order; halfway along first piece; parent stream; clip | `0162` sections 1–3 and the clip |
| every count | the bundle, with a `stopifnot()` for each pattern |

## Phase 3: transfer pre-flight and blind readability pass (2026-12-20)

- `/vignette-to-appendix`, report only, against the template report repository: render-time packages are knitr and
  kableExtra, both already loaded there; `knowledge` is build-script-only; no reserved names, no file collision. One
  warning acted on: a typed area range (km²) the bundle does not hold, removed. Three of the five keys are not in the
  template's `references.bib` yet (it builds them with `update_bib`); the article's `## References` block is for
  pkgdown and is dropped in a port. The report stays in the scratchpad, since it names the template and a home path.
- A blind reader (Plan agent, no project context, page text only) listed 13 undefined terms, 10 hard sentences, 12
  unclear numbers and 13 unanswered questions. Fixed: watershed group and PSCIS defined at first use, "surveyed
  crossing" defined, MoE expanded, the culvert score in plain words, which fish records, "by assessment project",
  "one PDF, the first listed", which model, the reconnaissance inventory and why it is not tried, the Freshwater
  Atlas line, the datum, the RISC locator (`sec. 4.2.1`, since `p. 4-4` printed as a range), the first paragraph's
  order of placement, the worked case's hypothetical, the group rule stated before its count, the garden-path
  sentence, an invented example for the letters-and-number match, the first-listed crossing as a possible wrong
  match, the base of every count the reader questioned (high and moderate of the placed rows; 191 = 165 + 26; reads
  of 1,119 split into 487 matched and 632, of which 500 placed; the 29 zone 9 rows as 18 kept and 11 dropped; degrees
  apart from the 2,370; points column against 196), the map's file, layers, datum and fields, two reports on one
  crossing, the six not corrected, fixed crossings not shown, and why Francois Lake has none (2,366 of 2,498 rows from
  reconnaissance inventories). The bundle gains each group's reconnaissance rows and the most readings of one report.
- Not taken: the reports' years and the search date, the number of reports found before choosing (no tracked source
  holds them), and whether older reports' "high" means what the 2014 protocol's does (a question of the reports, not
  of the method).

## Errors Encountered

| Error | Resolution |
|-------|------------|
| `ls` printed colour codes into paths in a loop | globs into an array instead of `ls` |
| A Zotero query returned no rows | double-quoted strings read as column names in SQLite; single quotes |
