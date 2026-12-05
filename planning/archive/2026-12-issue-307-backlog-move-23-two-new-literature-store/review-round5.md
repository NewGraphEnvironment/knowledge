# Code check, round 5 (#307 carrying #304): the closing enumeration over round 4's fix

## Checklist read

- code-check-python.md: in full. The diff has no Python, so nothing applies.
- code-check.md: the prose of all fourteen H3s under `## Mechanisms`, without the `|` rows and the evidence blocks.
  Applied: "A proxy is not the property" (a verbatim-quote gate certifies the words, not the row built around them;
  "check the grain — an aggregate row is not a place"; a sentence describing a figure is a claim about the criterion
  the figure stands in for) and "A guard's scope, escape hatches, and remedies" (a guard that reads a coarser grain than
  its property; compression in both directions; a reviewer's prescribed wording is an unexecuted claim; termination by
  enumeration). The stand-alone, Security and Spreadsheets/PDFs headings were not read: none of their tools or shapes
  is in round 4's fix, which is prose only.
- code-check-r.md, by heading: none read (136 headings). Round 4's fix changed no R; the script was read only to see
  which columns it reads and prints.
- code-check-shell.md: none read (77 headings). No shell in the fix.
- code-check-spatial.md: none read (101 headings). No spatial code in the fix.

How this round was checked:

- `measures.csv` from `git -C ../link show v0.95.1:…`, md5 234bf7d8 (the script's pin), recounted in a scratch R
  script (removed): the KO rows with `flag` `absent_recorded` (137), the arm `n_above_barrier - n_ko_no_lake > 0` (91),
  `above_kinds` over those 91, and the arm without a lake record outside sockeye lakes (9).
- Read at link's tag v0.95.1: `R/lnk_presence_measures.R` (roxygen for `barrier_below`; `pm_bar`'s `LIMIT 1` nearest
  blocking barrier below; `pm_lake`; the per-group summary that builds `above_kinds` and `n_ko_no_lake`),
  `R/lnk_barriers_unify.R` (roxygen: falls and user-definite block all species; gradient by `access_gradient_max`),
  `inst/extdata/configs/default/parameters_fresh.csv` (KO and SK both 0.15).
- PDF pages with pdftotext: holtby2007 PDF p. 25 (printed 17) from `data/rag/pdf/sockeye_kokanee/`; Paigen et al.
  PDF pp. 35-37 from Zotero storage (the attachment holding the quoted sentence; found by text search).
- Copies: diff5 (`git diff origin/main...HEAD`) grepped for every added line naming a barrier, plus
  `scripts/logs/kokanee/20261204_kokanee_presence_rules.txt`, `planning/active/findings.md`, the backlog, both READMEs,
  CLAUDE.md and #307's body for "source names", "gradient alone", "nearest barrier", "above_kinds" and "modelled
  gradient".

## Findings

- **[severity: bug]** research/kokanee_sockeye.md:75-77. "For a record above a barrier, the file gives only the kind
  of the nearest barrier below it. Of the 91 groups with a record above a barrier with a lake above it, 50 have a
  modelled gradient barrier as that nearest barrier for every such record".
  - **What the column holds.** `measures.csv` is one row per group and species. Its `above_kinds` is
    `paste(sort(unique(d$barrier_below[above])))` over **every** KO record above a barrier in the group, those with a
    lake above the barrier and those without (`n_ko_no_lake`) pooled. The file gives no per-record kind, and cannot
    split the kinds by whether a lake lies above.
  - **What the sentence claims.** "Such record" is a record above a barrier with a lake above it. For the 50 groups
    whose `above_kinds` is `GRADIENT` alone the sentence holds. But 9 more of the 91 groups (KITR, LARL, NASC, QUES,
    REVL, SALM, TAKL, UARL, UPCE) have mixed kinds (`FALLS;GRADIENT` or `GRADIENT;USER_DEFINITE`) **and** records
    with no lake above. In each, the falls or user-definite barrier may sit only below the no-lake records, so every
    record with a lake above may have a gradient barrier as its nearest. The file cannot say. The number of groups
    with the property the sentence names is therefore 50 to 59, and the sentence states its lower bound as the count.
    (The other 32 groups, 20 `FALLS`, 1 `USER_DEFINITE` and 11 mixed with no no-lake record, certainly lack it.)
  - **Grain.** The first sentence ("for a record … the file gives") reads as a per-record field; it is a per-group set
    of kinds. That is the same coarser grain that makes the count a bound.
  - "Among them all nine" holds exactly: each of the nine has `above_kinds` `GRADIENT` and `n_ko_no_lake` 0.
  - Size: one count (50, true value 50 to 59, 9 groups undecidable) and one clause describing the file.
  - Wordings the column supports: "in 50, the nearest barrier below every record above a barrier is a modelled
    gradient barrier, as in all nine …" (scope: all records above a barrier, which is what `above_kinds` pools; it
    holds exactly), or keep the lake scope and say "at least 50 (up to 59; the file pools the kinds over records with
    and without a lake above)".
  - The 50 has no producer: `data-raw/kokanee_presence_rules.R` neither reads `above_kinds` (absent from `cols`) nor
    prints it, and the log carries no 50. The count holds on recount, but it is not re-derivable from the branch.
  - **Inside round 4's fix:** yes (round 4's prescribed wording "for every such record", adopted without being run
    against `above_kinds`'s pooling).
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" (a reading at a coarser grain than its
    property; a reviewer's prescribed wording is an unexecuted claim); code-check.md "A proxy is not the property"
    ("check the grain — an aggregate row is not a place").

No other row fails. The cut left the Paigen/Holtby paragraph claiming nothing by its position (rows P1-P3), and no copy
of the cut sentence or of "gradient barriers alone above their records" remains anywhere in the branch (rows C9-C10).

## Enumeration (34 rows)

### R. Claims in research/kokanee_sockeye.md:67-77 as they now read (18)

| # | location | claim | checked against | verdict |
|---|---|---|---|---|
| R1 | research:67 | kokanee live in Thutade Lake | Paigen PDF p. 35 (Thutade Lake kokanee clade, 2003, 2017), p. 37 ("Thutade Lake Kokanee") | holds |
| R2 | research:67-68 | "Cascadero Falls located downstream of the outlet from Thutade Lake is impassable", p. 36 | Paigen PDF p. 36, lines 1-2 (verbatim; "There is no opportunity for Kokanee to move … into Thutade Lake as") | holds |
| R3 | research:68-69 | the DFO method that classed sockeye conservation units | holtby2007 PDF p. 25 (site description for the CUs) | holds |
| R4 | research:69 | it treated a lake as reachable by sockeye unless a map showed a barrier | p. 25: the map step for known sockeye sites whose catalogue was silent, after the stream narrative on other species; lake ≥ ~50 ha is the lake-type size test, not reach | holds (scope carried by the colon clause) |
| R5 | research:69-71 | "there was no evidence of waterfalls, cataracts, or abrupt elevation changes, then the sockeye were assumed lake-type" | p. 25 lines 24-25, verbatim | holds |
| R6 | research:73 | a barrier is one whose `blocks_species` holds `KO` | `pm_bar`: `m.barrier_species = ANY (b.blocks_species)`; the caller passes no `barrier_species` | holds |
| R7 | research:73-74 | falls, a gradient over link's access limit, or user-defined | `pm_bar` sources `FALLS`, `GRADIENT`, `USER_DEFINITE`; unify roxygen (gradient blocks where `access_gradient_max <= class`) | holds |
| R8 | research:74 | same access gradient (0.15) | `parameters_fresh.csv`: KO 0.15, SK 0.15 | holds |
| R9 | research:74 | a falls blocks every species | `lnk_barriers_unify.R` roxygen: Falls "blocks all 8 species" | holds |
| R10 | research:74 | so a barrier that blocks one blocks the other | R7-R9 (user-definite also all species) | holds |
| R11 | research:75 | the barrier is below the record, the nearest one | roxygen `barrier_below` ("nearest natural barrier below"); `pm_bar` `fwa_downstream`, `LIMIT 1` | holds |
| R12 | research:75 | "for a record … the file gives only the kind" | `above_kinds` is a per-group set pooled over all records above a barrier | **short of its source** (finding, grain) |
| R13 | research:75-76 | 91 groups with a record above a barrier with a lake above it | log "91"; recount 91 of the 137 (94 over all 140 KO rows; the section's scope is the 137) | holds |
| R14 | research:76-77 | 50 have a gradient barrier as nearest "for every such record" | recount: 50 `GRADIENT`; 9 mixed groups with no-lake records undecidable | **short of its source** (finding; true count 50-59) |
| R15 | research:76 | the gradient barrier is modelled | `GRADIENT` rows from `gradient_barriers_raw` (network-derived) | holds |
| R16 | research:77 | the rule marks nine present on that ground alone | `above_lake & !lake_other` = 9; log 91 − 82 | holds |
| R17 | research:77 | "among them all nine" | all nine `above_kinds` `GRADIENT`, `n_ko_no_lake` 0 | holds |
| R18 | research:77-78 | the nine are CANO, FINL, INGR, KHOR, LOMI, MIDR, OSPK, PARA, TOOD | recount | holds |

### P. The paragraph after the cut (3)

| # | location | claim | checked against | verdict |
|---|---|---|---|---|
| P1 | research:67-71 | the paragraph, with no topic sentence, states two sourced facts and nothing by position | R1-R5; it no longer contrasts literature with link's barriers, and the cut "a barrier is one a source names" has no residue in it | holds |
| P2 | research:73 | "In link's measures" no longer sets up a claim about the literature's definition | read in sequence, :61-78 | holds |
| P3 | research:116-117 | the sources support reading a record as kokanee above a barrier sockeye cannot pass | Paigen p. 36; Nelson p. 1 (rows held in round 4, K4); names none of link's modelled barriers | holds |

### C. Other copies in the branch of the facts round 4's edits changed (13)

| # | location | claim | checked against | verdict |
|---|---|---|---|---|
| C1 | research:14-15 | present above a barrier that blocks O. nerka with a lake above it | script :105 | holds |
| C2 | research:19 | six groups with no record in a lake or above a barrier | recount: DRIR, LHAF, LPCE, MCGR, STUR, TABR all `n_above_barrier` 0, `n_lake_records` 0 | holds |
| C3 | research:171 | LHAF, LPCE, TABR records all in streams below any barrier, two or more sites | recount: sites 2, 31, 2 | holds |
| C4 | research:171-172 | MIDR, OSPK, PARA have records above a modelled gradient barrier with a lake above it | recount: `GRADIENT`, `n_ko_no_lake` 0; "above a … barrier" is the nearest below, direction right | holds |
| C5 | research:176 | 8 of the 91 have no lake record | recount 8 | holds |
| C6 | script:36-38 | `n_above_barrier`: above a natural barrier (falls, gradient, user-definite); same 0.15; a falls blocks both | as R6-R10 | holds |
| C7 | script:105, :123 | the arm is a record above a barrier with a lake above it | code | holds |
| C8 | log | "a record above a barrier with a lake above it: 91"; "both: 82" | recount | holds |
| C9 | diff5, all added lines | no copy of "a barrier is one a source names" | grep of every added line naming a barrier | holds |
| C10 | diff5, #307 body, READMEs, CLAUDE.md | no copy of "gradient barriers alone above their records" or of the 50 | grep | holds |
| C11 | findings.md:68 | the file's 24 columns, `above_kinds` among them | measures.csv header | holds |
| C12 | findings.md:431-432 | the drafter's criterion: a gradient or map feature alone is not a source's barrier | a reading rule for sources, not a claim about link's file; the research file calls no modelled barrier source-named | holds |
| C13 | findings.md:234, :462 | Holtby: where the catalogue was silent, sockeye assumed to reach a lake with no map evidence of falls; p. 17 | holtby2007 printed p. 17 = PDF p. 25 | holds |

Size: 34 rows (18 + 3 + 13). Two do not hold (R12, R14), in one finding, inside round 4's fix.

index, diff and changed files read from file
