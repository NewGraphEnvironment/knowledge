# Findings — Backlog move 55: evidence rows, row 1027's note and the coho follow-ups (#465)

## Issue context

**If we do it:** data row 1027's note states what its page prints, and the coho files gain the works and the
degree-day row they list as missing, with `0280` able to check a research file alone. **If we never do:** a public
table keeps a wrong coefficient of variation, the coho files keep listing those works as not read, and each drafting
round checks its quotes through stub tables.

Move 55 of `planning/backlog.md`. Start it with `/planning-init <this issue>`: one phase per batch, one pull request.
When the plan finds that a batch, or one of its members, is more than one pull request's work, it carries the first
piece and files each other piece as its own issue naming move 55, and places it nowhere in the backlog file.

## Batch 74: Evidence table: row 1027's note, the coho follow-ups

**Why here:** one `0280` run once every row of `data/literature_evidence.csv` has changed, each new or edited row read
against its PDF first. Move 60 appends a row to the evidence table too; neither needs the other's, so this move waits
on none, and whichever merges second brings `main` in and renumbers its new rows and their citations.

**Touches:** `data/literature_evidence.csv`, `data/coho_additions.csv`, `data/coho_members.csv`,
`scripts/0280-literature-verify.R`, `research/coho_rearing.md`, `research/coho_incubation.md`, `research/coho_spawning.md`,
`research/thermal_requirements.md`; the instructions file's and `scripts/README.md`'s lines on `0280` and on drafting
rows. Move 51 re-verifies `research/thermal_requirements.md`: whichever merges second brings `main` in.

**To decide at the plan gate:** whether the coho works found are filed and the `coho` store updated and pushed in this
move, with a person present, or left to a later store sitting.

| issue | title |
|---|---|
| #442 | literature_evidence.csv row 1027: the note's coefficient of variation reads 36 %, the page prints 3-6 % |
| #444 | Coho life history follow-ups: missing works, a degree-day row, and drafting notes |




## Exploration (2026-12-20)

- Prose words (the research files' word check): coho_rearing 2987, coho_incubation 2883, coho_spawning 2992, thermal_requirements 2587; the limit is 3,000, quotes counted.
- No research file names Pess et al. 2002; coho_spawning.md says no not-held work bears on spawning, which Pess 2002 would change.
- Rows 1027 and 1036 are cited only in research/flow_requirements.md (by row); neither tests nor the baselines register pin them.
- 0280 OCRs with ocrmypdf --force-ocr, so a garbled text layer is no bar to an ocr row.
- Stale installs relevant here: link 0.78.1 (0.112.4 released), kept; cred current.

## `0280 ONLY=research` proofs (2026-12-21)

Scratch dir: the session scratchpad's `p1/`. Each run from the repo root.

| run | exit | wrote |
|---|---|---|
| `ONLY=research QUOTED=research/coho_incubation.md LOG=p1/inc.csv` | 0 (15:19:24 to 15:19:32 UTC, 8 s; 43 quotes `verified_text`) | `p1/inc_research.csv` only |
| same, on a copy with line 35's "dependent on temperature" changed to "dependent on oxygen" | 1, naming line 35 `sandercock1991LifeHistory` `quote_not_found` | `p1/broken_research.csv` only |
| `ONLY=bogus LOG=p1/bogus.csv` | 1, "ONLY=bogus is not a mode" | nothing |
| `ONLY=research` (no `LOG`) | 1, "needs LOG=<csv>" | nothing |
| `ONLY=research QUOTED= LOG=p1/empty.csv` | 1, "QUOTED set but empty" | nothing |

`git status scripts/logs` was clean after all five. The full mode's proof (its logs against the 20261215 ones) waits
for the full run at the end of the phase.

## Row 1027 (#442), 2026-12-21

Read on the page image of Bradford & Heinonen 2008, PDF page 7 (printed p. 171): "Caissie et al. (2007) show that
coefficients of variation (CV) of 3-6% are associated with estimates of Q50 with 10 years of gauging data." The note
now reads "carries a CV of 3 to 6 % (Caissie et al. 2007)"; no other field moved. `research/flow_requirements.md`'s
only "36 %" is Warkentin et al. 2022's Nicola MAD share, unrelated.

## The degree-day row's model row

The plan cited data row 515 as the single-value `range` model; 515 is a WCT temperature `min` row. The model is data
row 534 (BT incubation, `range` 350 to 350 degC-day, `to_hatch`). The table holds two such `range` rows.

## The coho works filed (2026-12-21)

Searched again for open copies (web search; author, USGS and hearing-exhibit pages; ResearchGate answers a scripted
fetch with 403 and this session had no browser tools):

- **Pess et al. 2002**: the published PDF (11 pages, 613-623, readable text layer) is file 504427.pdf of the govdocs1
  corpus, a crawl of US government sites. Its first host (corpora.tika.apache.org) no longer resolves; the corpus's
  zip 504 on digitalcorpora's S3 holds it. Filed from the ignored `data/rag/pdf/coho/pess_etal2002_snohomish.pdf`.
- **Konecki et al. 1995**: no open copy (the two other Marble Mountain exhibits the search returned are other
  papers). Filed abstract-only (`pdf` `none`).
- CrossRef's title and creators match each DOI work's title page (Konecki's against USGS's record): no `override`.

`0270 --collection coho --parent 9U54XAND`: the dry run would create exactly the four; live created them, synced by
15:29 UTC, Better BibTeX keys:

| work | item | citation key | file |
|---|---|---|---|
| Fraser, Perry and Lightly 1983 (Can. Tech. Rep. 1189) | 7CB2VS7D | `fraser_etal1983BigQualicum` | PDF (md5 8f146d5c…) |
| Brett 1952 | M2BM6EZK | `brett1952TemperatureTolerance` | PDF |
| Konecki et al. 1995 | X2D7MRTB | `konecki_etal1995Criticalthermal` | abstract only |
| Pess et al. 2002 | INT9EUB7 | `pess_etal2002Landscapecharacteristics` | PDF |

## Fraser et al. 1983 read for the degree-day row

On the page images: printed p. 65 (PDF 85), "The incubation period of coho was calculated as for chum, from median
spawning date (32 days after peak adult migration past hub 290) until the median date of fry migration past hub 290
... A.T.U.'s averaged 1,036°C-days (range 834 - 1,402°C-days) (Fig. 24, Table 33)", and before and after flow
control 1,118 and 1,004. Table 33 (p. 66), "Coho egg incubation ... in Big Qualicum River, 1958 - 1972 broods":
1036±138 as mean ± 1 S.D.; 834 is the 1966 brood, 1,402 the 1960 brood. The base, from the chum method (printed
p. 36, PDF 56, on the OCR): "accumulated thermal units (A.T.U., calculated as one unit for every degree over 0°C each
day)". For chum the fry-migration date "was also the median date of fry emergence because the majority of chum fry
migrated immediately upon emerging"; the coho passage says no such thing, so the window stays fry migration.
`kind` `dist`: the river's broods, not a channel or hatchery (`lab` is a laboratory or hatchery measurement).
OCR of the 218 pages: 71 s into `data/rag/ocr/` (seeded with the main checkout's 23 cached files).

## Fraser et al. 1983's other relays, read against Fraser (OCR, 2026-12-21)

- `coho_spawning.md` flow relay (Sandercock p. 403): Fraser, printed p. 99, "Major daily influxes of coho adults at the
  fence also usually coincided with flow increases ... in several years, relatively large secondary peaks in coho
  numbers occurred during steady or decreasing discharge periods ... Therefore, factors other than river flow are also
  important in coho migration timing." Stands.
- `coho_smolts.md` line 113 relay (Sandercock p. 423, "119 ± 28 days", midpoint 26 May): Table 33 (p. 66), smolt
  migration duration 119±28 days, date of 50 % migration May 26±5. Stands.
- `coho_spawning.md` return relay (Sandercock p. 402, "in British Columbia the normal timing is September/October
  (Fraser et al. 1983)"): Fraser, printed p. 61, mean dates of commencement, 50 % and completion of the Big Qualicum
  coho run were September 16 ± 10 days, October 28 ± 9 days and December 30 ± 17 days, a run of 106 ± 21 days. The
  relay holds the start and the median, not the run's second half (November and December). A new issue carries it.
- Brett 1952 and Konecki et al. 1995 are relayed in evidence rows 595, 599, 603-606, 610, 630, 634, 646 and 648
  (Richter & Kolmes 2005, Bjornn & Reiser 1991, Lusardi et al. 2020 citing them). The originals are now held: a new
  issue reads those rows against them.

## Research file edits (2026-12-21)

Prose words after the edits (the research files' word check): `coho_incubation` 2,916, `coho_rearing` 2,988,
`coho_spawning` 2,996, `thermal_requirements` 2,597. `coho_rearing` paid for row 1036's clause by cutting two whole
pointer sentences that made no claim (Sharma and Hilborn's pointer to `coho_smolts.md`; the list of rearing-velocity
data rows, which the header's pointer to the values rows covers) and by shortening the new clauses. Brett 1952 moved
from "no file, or not held" to "Read and not quoted", since it now has a file. `ONLY=research` on the four files:
134 quotes, 133 `verified_text`, 1 `verified_ocr`, exit 0.

## The full `0280` run (2026-12-21, 15:34:22 to 15:35:42 UTC, exit 0)

1305 rows: none_row 60, verified_abstract 7, verified_ocr 118, verified_table 337, verified_text 783; registry 117
quotes verified_text; research 19 files, 695 quotes; every grid full. Against the 20261215 logs: the registry log is
byte-identical (`cmp`); the evidence log's lines for rows 1-1304 are identical (row 1027 still `verified_text`, page
7), and row 1305 is new, `verified_ocr` on PDF page 85 of `64474.pdf`; the research log gains only
`research/segment_low_flow.md`'s 4 quotes (main added that file to `QUOTED_DEFAULT`), and no quote of this branch's
edits changed (the edits added none). So the full mode is unchanged.

## Store updates (2026-12-21)

- `coho`: pulled with `ACTION=query VERIFY=TRUE` (md5 5291ad57… = the manifest's). `ACTION=update COLLECTIONS=ZPUIT73I`
  (15:35:30 to 15:36:22 UTC): 3 added (Fraser, Brett, Pess), 0 replaced or removed, 55 kept, 58 documents, 11,664
  chunks; Konecki left out as "no live PDF", as the other six abstract-only members are.
  Log `scripts/logs/rag/20261221_update_coho_465.log`.
- `habitat_modelling`: pulled (md5 708d1343… = the manifest's). `ACTION=update` with its whole build list (15:38:51 to
  15:40:20 UTC): 4 added, 0 replaced or removed, 514 kept, 518 documents, 90,250 chunks. The fourth is
  `fishpassagetechnicalworkinggroup2014FishPassage` (item RHKW5Y3X, in `habitat_modelling` since 2023), whose PDF
  attachment was added to the group at 05:49 UTC the same day by other work; the update takes the library as it
  stands. Log `scripts/logs/rag/20261221_update_habitat_modelling_465.log`.
- `ACTION=check`: `coho` 58 ok; `habitat_modelling` 516 ok, 2 `changed` (`beamer_etal2013JUVENILECHINOOK`,
  `shrimpton_heath2003Censusvs`): kept documents whose items were edited after they were read, which an update does
  not re-read (CLAUDE.md, #357, #382); not this update's doing. Logs `scripts/logs/rag/20261221_check_*_465.log`.
- Pushes, owner's word at the time (2026-12-22). The answer came about a day after the question, so first the bucket
  manifest was re-read (still the 2026-12-16 copies, 5291ad57… and 708d1343…) and both updates re-run against the
  library as it then stood: 0 added, 0 dropped, md5s unchanged (`scripts/logs/rag/20261222_update_*_465.log`).
  `ACTION=push CONFIRM=TRUE`: `coho` 17:07:40 to 17:07:53 UTC, manifest md5 b6ade0e6…, 58 documents; then
  `habitat_modelling` 17:08:00 to 17:09:01 UTC, manifest md5 65e60c04…, 518 documents. Each manifest md5 equals the
  local file's, and each bucket object's size equals the local file's (161,755,136 and 1,424,764,928 bytes). Logs
  `scripts/logs/rag/20261222_push_*_465.log`.

## After merging main (2026-12-22)

Main's #475/#459 work had run the gate the same day and committed its own `20261221_literature_verify*.csv`; the merge
keeps main's, so this branch's first run (above) is superseded in the tree. The gate was rerun on the merged tree
(17:09:42 to 17:11:59 UTC, exit 0): against main's 20261221 logs, the registry log is byte-identical, evidence rows
1-1304 are identical and row 1305 is new (`verified_ocr`, PDF page 85), and the research log's 702 quotes match main's
one for one (main put `thermal_requirements.md` in `QUOTED_DEFAULT`). The 297 thermal rows all pass.
`thermal_requirements.md`'s header names the 20261222 logs.

## Validation (2026-12-22)

- `devtools::test()` on the merged tree (17:12:32 to 17:17:25 UTC): 67 files, 657 tests, 3,691 expectations passed,
  0 failed, 0 errors, 4 skipped (data not on this machine).
- `data-raw/public_sweep.py`: `tree` flagged the parked resume block's two home paths in `progress.md`, now generic
  (as #447 did); then no hits. `commits` no hits. `github` (exit 1) hits only other PRs' comments, none of this
  move's issues (#465, #442, #444, #492, #493).

## Code-check rounds (2026-12-22)

Round 2 moved `coho_rearing.md`'s McMahon sentence below the Tripp and McCart quote (it had split a lead-in from its
second quote), so that quote's line in the committed 20261222 research log is two lines above where it now sits; the
log records the run at its commit, and the quote's status is unchanged (`ONLY=research` on both edited files: 90
quotes `verified_text`).
## Enumeration after round 3 (2026-12-22)

Mechanism (round 3): one fact stated in several places, each copy written from a description of the thing (a relay,
a list of filed works, a model of the code) rather than the thing, and each fix changing only the copy a reviewer
named. Candidate set, by construction: every line of a tracked text file outside `scripts/logs/`, `planning/archive/`
and the round files that names Fraser et al. 1983 or its total (`grep -E "fraser_etal1983|Fraser et al.? (1983|\(1983\))|Fraser, Perry|Big Qualicum|1,036|1036|row 1305|fry_migration"`,
56 lines), any of the four filed works (`Konecki|konecki|Brett 1952|brett1952|Pess et al.? 2002|pess_etal2002`, 25
lines), or `0280`'s research mode (`ONLY=research|ONLY=|research_only|stub-table`, 76 lines), plus the CSV rows that
cite the four keys (data/coho_additions.csv's four, the evidence table's rows 595-648 relaying Brett and Konecki, and
row 1305). Lines about another script's `ONLY` (`0240`, `0325`, `0336`, `data-raw/`), another Big Qualicum fact (smolt
yield, smolt size, the Cowichan comparison) or another row 1036 (Warkentin's MAD table and McMahon's list in
`flow_requirements.md`, and an unrelated KML's coordinates) state none of the three facts and were set aside after
reading each.

| place | fact | verdict |
|---|---|---|
| data/literature_evidence.csv row 1305 | stage, window | was `fry_migration` (R/timing.R: upstream movement of fry); now `incubation`, metric `unstated`, note's window as p. 65 |
| data/coho_additions.csv Fraser's `why` | what the total is | "incubation degree-day total ... that Sandercock 1991 relays": holds |
| research/coho_incubation.md:21 (In brief) | time in the gravel | was Sandercock's "in the gravel" as fact; now "incubation, counted to fry migration" |
| research/coho_incubation.md:37-38 | what Fraser reported | round 1's fix: holds |
| research/coho_incubation.md:40, 42 | Sandercock's relays (quotes) | verbatim; framed as relays at 38: holds |
| research/coho_incubation.md:44-46 | window, cell | round 1's fix: holds |
| research/coho_incubation.md:229-231 (gap) | degree-days to emergence | round 2's fix: holds |
| research/thermal_requirements.md:5, 10 | row 1305 named | "coho degree-days": holds |
| research/thermal_requirements.md:80 (table) | window | "median spawning to median fry migration past a counting site": holds |
| research/thermal_requirements.md:82 | none to emergence for CO | was "gives ... CO"; now CO left out and its total's window said |
| research/coho_spawning.md:35-38 | return timing relay | knowledge#493 |
| research/coho_spawning.md:85-89 | flow relay | read against Fraser p. 99: holds |
| research/coho_smolts.md:113 | smolt relay | Table 33: holds |
| NEWS.md:3 | window; stores; the mode | window as p. 65; "three ... with PDFs" join the stores (round 1's fix); mode's checks, skips, refusals: hold; no exit claim |
| research/coho_rearing.md:246 | Konecki held as abstract | holds (0270: X2D7MRTB, abstract only) |
| research/coho_rearing.md:248 | Brett read, not quoted | holds |
| research/coho_spawning.md:246 | Pess read, not quoted | holds |
| evidence rows 595-648 (Brett, Konecki relays) | relays | knowledge#492 |
| CLAUDE.md:653-655 | the mode's exits | round 2's "only" was wrong (a table or Zotero read stops it too); now says both, never an evidence row, coverage or a grid |
| scripts/0280-literature-verify.R:10-19 (header) | the mode's exits | round 2's list read as the whole set; now "any status but verified_text or verified_ocr", and a table or Zotero read |
| scripts/0280-literature-verify.R:78-91, 810 | refusals, the closing line | match the code: hold |
| scripts/README.md:232, 815-817 | the mode | checks, skips, refusals; no exit claim: hold |
| planning/active/task_plan.md:110 | row 1305's stage | annotated with the change |
| planning/active/findings.md | runs and counts | round 2 checked them against the logs; the stage is not named there |

After round 3's fixes the gate ran again in full (17:48:24 to 17:50:42 UTC, exit 0): the evidence and registry logs are
unchanged (the evidence log carries no `life_stage`), and the research log's one change is the Tripp and McCart
quote's line in `coho_rearing.md`, so the 20261222 logs now match the tree.
