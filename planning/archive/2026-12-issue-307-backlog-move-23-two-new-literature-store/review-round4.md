# Code check, round 4 (#307 carrying #304): the closing enumeration

## Checklist read

- code-check-python.md: in full. The diff has no Python, so nothing applies.
- code-check.md: the prose of all fourteen H3s under `## Mechanisms`, without the `|` rows and the evidence blocks.
  Applied: "A proxy is not the property" (the verbatim-quote-gate paragraph and the paragraph on sentences that
  describe a figure), and "A guard's scope, escape hatches, and remedies" (compression in both directions; "a
  reviewer's prescribed wording is an unexecuted claim too"; termination by enumeration). The 24 stand-alone,
  Security and Spreadsheets/PDFs headings were not read: none of their tools or shapes is in the diff.
- code-check-r.md, by heading. Three sections read in full, for the shapes the script uses:
  - "`ifelse()` with an all-NA test returns a logical vector, whatever `yes` and `no` are"
  - "`sort()` and `order()` collate by `LC_COLLATE`, so a canonical form is locale-dependent"
  - "`download.file(quiet = TRUE)` never tells you the HTTP status — read it from `curl`"

  133 headings not read. Round 3's fixes touched only two comments in the script, so no code changed.
- code-check-shell.md: none read (77 headings). The diff has no shell code.
- code-check-spatial.md: none read (101 headings). The diff has no spatial code.

How this round was checked:

- `measures.csv` came from `git -C ../link show v0.95.1:…`, md5 234bf7d8 (the script's pin). Every group count and
  list below was recomputed from it in a scratch R script.
- Read at link's tag v0.95.1:
  - `R/lnk_presence_measures.R`, its roxygen and the `pm_bar`, `pm_lake` and `.lnk_presence_cell_measures` code;
  - `data-raw/wsg_species_presence_check.R`, the caller (it passes no `barrier_species`, so `SK` is measured against
    its own barriers).
- Read on GitHub: the body of link 516, #307's body (Decision D is now there) and #337's state.
- PDF pages were read with pdftotext:
  - godbout2011 p. 1, nelson1968a p. 1, wilson2021 pp. 2-3 and holtby2007 p. 25, from `data/rag/pdf/sockeye_kokanee/`;
  - Paigen et al. p. 36 and the Coxson et al. report pp. 1-6, from Zotero storage, with their keys resolved in group
    4733734 from a copy of `zotero.sqlite` (with its `-wal`).
- The log `scripts/logs/kokanee/20261204_kokanee_presence_rules.txt` was compared line by line with the script's
  current `sprintf` labels: they match. Round 3 changed comments only.

## Findings

- **[severity: bug]** research/kokanee_sockeye.md:75-77. The sentence reads "Most are modelled gradient barriers that
  no source names: of the 91 groups with a record above a barrier with a lake above it, 50 have gradient barriers alone
  above their records, as do all nine that the rule marks present on that ground alone (CANO, …, TOOD)".
  - The counts are right: 50 of the 91 groups have `above_kinds` = `GRADIENT`, and so do all nine listed groups. The
    sentence still says more than the column holds, in three ways.
  - **Which barrier.** `above_kinds` is `paste(sort(unique(d$barrier_below[above])))`, and link's roxygen says
    `barrier_below` is "the kind of the *nearest* natural barrier below the record". The SQL agrees: `pm_bar` takes
    `LIMIT 1`, deepest code first. So the file says only that the nearest blocking barrier below each such record is
    a gradient barrier. It cannot say that gradient barriers are the only ones: a named falls farther downstream
    shows nowhere in `measures.csv`. So "gradient barriers alone", and "as do all nine", are wider than the column
    (the same compression as round 3's FISS finding).
  - **Direction.** The barriers sit below the records, downstream, not "above their records". The column is literally
    named `barrier_below`. Line 171 states the direction correctly ("records above a modelled gradient barrier").
  - **Grain.** "Most are" is about barriers, but the evidence after the colon counts groups by the kind of their
    nearest barrier. The file has no count of barriers.
  - This is round 3's finding 2 wording ("have `above_kinds` = `GRADIENT` alone") adopted without being run against
    `above_kinds`'s definition.
  - Two wordings the column supports:
    - "of the 91 groups …, in 50 the nearest barrier below every such record is a gradient barrier, as in all nine …";
    - or, keeping the claim about barriers, say that the file records only the nearest barrier.
  - **Inside round 3's fix:** yes
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" (compression; a reviewer's prescribed
    wording is an unexecuted claim); global "A relative descriptor is meaningless without its anchor" for the
    direction.
- **[severity: bug]** research/kokanee_sockeye.md:67, against lines 68-71 and 75. "In the literature a barrier is one a
  source names" is contradicted by the second of the two sources cited for it.
  - holtby2007 p. 25 describes how a lake missing from the stream catalogue was classed. The authors "examined a
    1:50 000 topographical map of the system", and the sockeye were assumed lake-type where "there was no evidence of
    waterfalls, cataracts, or abrupt elevation changes".
  - An abrupt elevation change read off a topographic map is a barrier inferred from the terrain, not one a source
    names. It is the same kind of evidence as link's gradient barrier.
  - So DFO's method counted unnamed, map-inferred barriers. Line 75's contrast ("modelled gradient barriers that no
    source names") then makes the literature look stricter than its own cited method was.
  - Line 67 is round 3's rewrite of the normative "A barrier needs a source that names it". The rewrite turned a rule
    into a description of the literature, and nobody checked the description against the cited passage.
  - A sentence the sources support: one source names an impassable falls (Paigen et al.), and DFO's method also took
    map evidence of falls, cataracts or abrupt elevation changes.
  - **Inside round 3's fix:** yes
  - **Rule:** code-check.md "A proxy is not the property" (a verbatim-quote gate certifies the words, not the row built
    around them); "A guard's scope, escape hatches, and remedies" (a claim that compresses several sources is checked
    against each).

No other row fails. Round 3's eleven failing rows hold as the text now reads (table, part A).

## Enumeration (89 rows)

How the set was built:

- **Part A (11 rows):** round 3's failing rows, re-checked as the text now reads.
- **Part B (36 rows):** every `+` line of fix3.diff outside `planning/active/`, broken into its claims. That covers
  the script comments at :98 and :102, the two CSV `why` fields, backlog batch 33's Touches line, and research lines
  20-21, 38, 61-67, 73-77, 129-132, 166-167 and 171.
- **Part C (30 rows):** every other copy in diff4 of a fact that round 3's fixes changed: the barrier and its kind,
  lake-resident, the `SK` lake test, the historical-zone stand-in, the hedges in Godbout, Nelson and Wilson, Decision
  D, and Touches.
- **Part D (12 rows):** the round-3 "holds" rows whose lines fix3 touched, re-checked. The other 141 of round 3's 153
  held rows sit on lines fix3 did not change. Confirmed against fix3.diff's hunks: lines 20-21, 38, 61-67, 73-77,
  129-132, 166-167 and 171 of the research file; script :98 and :102; two additions rows; one backlog line.

The rows that do not hold are N22, N23, N26 and N27, in two findings.

### A. Round 3's failing rows, re-checked (11)

| # | location | claim | checked against | verdict |
|---|---|---|---|---|
| R11 | research:20-21 | introduced or native: only a stand-in (historical zone) is counted below | table :158; script :101 | holds |
| R23 | research:38-40 | low genetic diversity "suggests" the reservoir O. nerka "originated from…" | godbout2011 p. 1 ("Low genetic diversity and evidence of genetic bottlenecks suggest that") | holds |
| R33 | research:61-62 | KO above a barrier sockeye cannot pass cannot be anadromous; lake-resident where a lake lies above | logic; `rearing_lake_ha` = largest lake above the nearest barrier | holds |
| R34 | research:62-64 | an SK record above such a barrier is not anadromous; the file cannot say whether a lake is above it | `pm_lake` `WHERE barrier_species = 'KO'`; caller passes no `barrier_species` | holds |
| R36 | research:67 | "In the literature a barrier is one a source names" | holtby2007 p. 25 (map evidence of "abrupt elevation changes") | **short of its source** (finding 2) |
| R69 | research:130-132 | the zone is from the same pre-2001 database as bcfishobs's FISS records; their share is unmeasured | roxygen `in_hist_zone`: "pre-2001 FISS, the same source as bcfishobs's FISS records"; no FISS-share column | holds |
| R88 | research:166-167 | "partly tests the database against itself" | as R69 | holds |
| S21 | script:98 | the variants left to link's choice: SK above a barrier; introduced kokanee by a stand-in | #307 body, Decision D | holds |
| S24 | script:102 | "nearest to" link's alternative: KO above a barrier with a lake above it | `n_above_barrier - n_ko_no_lake > 0`; link 516 | holds |
| C13 | additions nelson `why` | "supports the hypothesis that most populations derived independently from sockeye" | nelson1968a p. 1 ("supports Ricker's (1940) hypothesis") | holds |
| C25 | additions wilson `why` | introduced kokanee "likely" replacing "the reservoir's native population" | wilson2021 p. 3 ("it is likely … extirpated in the reservoir"); p. 2 (Arctic and Tacheeda separate) | holds |

### B. Claims round 3's fixes wrote (36)

| # | location | claim | checked against | verdict |
|---|---|---|---|---|
| N1 | script:98 | the variants are left to link's choice | #307 Decision D ("the choice is made in link's issue") | holds |
| N2 | script:98 | one variant is SK above a barrier | script :99-100 | holds |
| N3 | script:98 | introduced kokanee are counted by a stand-in | script :101 | holds |
| N4 | script:98 | link's alternatives follow | script :102-103 | holds |
| N5 | script:102 | "nearest to" link's "a lake record above a barrier" | link 516 Decisions 3 ("a lake record sits above a barrier") | holds |
| N6 | script:102 | it counts KO above a barrier with a lake above it | `n_above_barrier` on the KO row minus `n_ko_no_lake` | holds |
| N7 | additions:4 | Nelson's distribution "supports the hypothesis" | nelson1968a p. 1 | holds |
| N8 | additions:24 | introduced kokanee "likely" replaced the native population | wilson2021 p. 3 | holds |
| N9 | additions:24 | it was the reservoir's native population | wilson2021 pp. 2-3 | holds |
| N10 | backlog:604 | the `**Touches:**` label with nothing before its colon | #307 body, Before the merge | holds |
| N11 | backlog:606 | 0280 changes by one line of its quoted-files list | `git diff origin/main...HEAD -- scripts/0280…` (one line, `QUOTED_DEFAULT`) | holds |
| N12 | backlog:606 | open #337 edits the same script | `gh issue view 337`: OPEN, "0280: read Zotero through …" | holds |
| N13 | research:20 | the SK choice adds 2 groups | log "adds 2"; recount | holds |
| N14 | research:20 | the file cannot test those SK records for a lake | `n_ko_no_lake` is KO only; `pm_lake` is KO only | holds |
| N15 | research:20-21 | the file cannot tell introduced from native | measures.csv's 24 columns | holds |
| N16 | research:21 | only a stand-in is counted below | table :158 | holds |
| N17 | research:21 | the stand-in is a record with a historical zone of kokanee | `n_hist_zone`; table :158 | holds |
| N18 | research:38 | the reservoir O. nerka's low genetic diversity suggests a few anadromous founders | godbout2011 p. 1 | holds |
| N19 | research:61 | KO above a barrier sockeye cannot pass is not anadromous, whatever its descent | logic | holds |
| N20 | research:62 | where a lake lies above the barrier, it is a lake-resident O. nerka, what link maps as kokanee | `rearing_lake_ha` (a lake above the nearest barrier, reachable downstream from it); Nelson p. 1; the reading stated at :41-43 | holds |
| N21 | research:62-63 | SK above such a barrier is not anadromous either | logic; the same 0.15 access (`parameters_fresh`) | holds |
| N22 | research:67 | "In the literature a barrier is one a source names" | holtby2007 p. 25 | **short of its source** (finding 2) |
| N23 | research:75 | "Most are modelled gradient barriers" | `above_kinds` is per group and per nearest barrier; no barrier count | **short of its source** (finding 1) |
| N24 | research:75 | gradient barriers are modelled and named by no source | link `GRADIENT` barriers are network-modelled | holds |
| N25 | research:75-76 | 91 groups with a record above a barrier with a lake above it | recount: 91 | holds |
| N26 | research:76 | 50 have "gradient barriers alone above their records" | recount 50 (`above_kinds` = `GRADIENT`); `barrier_below` is the nearest barrier, below the record | **wrong** (finding 1: direction and "alone") |
| N27 | research:76-77 | "as do all nine" | recount: all nine `GRADIENT`; the same "alone" and direction | **wrong** (finding 1) |
| N28 | research:77 | the nine: CANO, FINL, INGR, KHOR, LOMI, MIDR, OSPK, PARA, TOOD | recount (`above_lake & !lake_other`) | holds |
| N29 | research:129-130 | link's counting records leave out releases | `counting` roxygen | holds |
| N30 | research:131 | the zones come from the same pre-2001 database as bcfishobs's FISS records | roxygen `in_hist_zone` | holds |
| N31 | research:131-132 | so not independent of those records | roxygen ("so not independent of them") | holds |
| N32 | research:132 | the FISS share of the counting records is not in the file | measures.csv columns | holds |
| N33 | research:166-167 | the FISS records are among the counting records | roxygen; the `counting` definition | holds |
| N34 | research:167 | the variant partly tests the database against itself | as N30-N33 | holds |
| N35 | research:171 | MIDR, OSPK and PARA have records above a modelled gradient barrier | recount: `above_kinds` = `GRADIENT` for all three | holds |
| N36 | research:171 | …with a lake above it | `n_ko_no_lake` 0, `n_above_barrier` 2, 1, 1 | holds |

### C. Other copies of the facts round 3 changed (30)

| # | location | claim | checked against | verdict |
|---|---|---|---|---|
| K1 | research:14-15 | present above a barrier that blocks O. nerka with a lake above | script :84 | holds |
| K2 | research:29-31 | Nelson "supports the hypothesis" | nelson1968a p. 1 | holds |
| K3 | research:41-43 | so a lake-resident O. nerka above a barrier can descend from sockeye (read as kokanee) | godbout p. 1 ("suggest", "appear capable"); stated as a reading | holds |
| K4 | research:116-117 | the sources support reading kokanee above a barrier sockeye cannot pass | Paigen p. 36; nelson p. 1 | holds |
| K5 | research:117-118 | a record above a barrier with no lake above is not by itself a population | nelson p. 1 | holds |
| K6 | research:122 | the reservoir's native kokanee diverged from Thutade's; "it is likely" | wilson2021 p. 3 | holds |
| K7 | research:157 | the SK variant counts with or without a lake above: 128/9/0 | log; recount | holds |
| K8 | research:158 | the historical-zone row: 54/83/0 | log; recount | holds |
| K9 | research:160 | "nearest the file comes to link's alternative": 91/46/0 | log; recount | holds |
| K10 | research:164 | DRIR has no SK lake record; link computes the lake above for KO only | recount; `pm_lake` | holds |
| K11 | research:176 | the file cannot express link's alternative; 8 of the 91 have no lake record | recount: 8 | holds |
| K12 | script:15-17 | a natural barrier (falls, gradient, user-definite); the same 0.15; a falls blocks both | `pm_bar` sources; `parameters_fresh` | holds |
| K13 | script:20-22 | present above a barrier that blocks O. nerka with a lake above | script :84 | holds |
| K14 | script:100 | the SK variant has no lake test | code | holds |
| K15 | script:101 | only where a record carries a historical zone of KO | code | holds |
| K16 | script:127 (label) | the SK variant (no lake test: the file has none for SK) | code; log | holds |
| K17 | script:129 (label) | the historical-zone variant | code; log | holds |
| K18 | script:134 (label) | "nearest to a lake record above a barrier…; the file cannot join the two" | measures.csv columns; log | holds |
| K19 | log | the labels and counts as printed match the current script | line-by-line comparison | holds |
| K20 | additions godbout `why` | landlocked O. nerka returning as sockeye after 90 years | godbout2011 p. 1 title ("absence of nearly 90 years") | holds |
| K21 | members paigen `source` | Cascadero Falls bars kokanee from Thutade Lake | Paigen p. 36 ("no opportunity for Kokanee to move from the reservoir … into Thutade Lake") | holds |
| K22 | members coxson `source` | Williston kokanee, introduced | Coxson et al. pp. 1-6 (3,000,000 stocked, 1990-98) | holds |
| K23 | members shrimpton spawning-site `source` | Columbia-origin kokanee in Williston | title | holds |
| K24 | members triton and dwb `source` | stocked returns; spawner distribution | titles | holds |
| K25 | research/README.md:32 | a record counts in a lake off DFO's list, or above a barrier with a lake above | research file | holds |
| K26 | CLAUDE.md:147-150 | the collection's scope: kokanee above barriers, introduced kokanee | collection; research file | holds |
| K27 | scripts/README.md:643-648 | the store's scope: introduced and native kokanee | collection | holds |
| K28 | inst/NOTICE.md:73-75 | the research file quotes passages | file | holds |
| K29 | #307 body | Decision D is recorded | `gh issue view 307` | holds |
| K30 | backlog:123, :206 | move 23 carries one issue; one member unplaced | #307 body | holds |

### D. Round 3's held rows on lines fix3 touched (12)

| # | location | claim | checked against | verdict |
|---|---|---|---|---|
| R9 | research:20 | adds 2; no lake test | as N13, N14 | holds |
| R10 | research:20-21 | the file cannot tell introduced from native | as N15 | holds |
| R22 | research:37-38 | a population can move between the forms | godbout p. 1 ("appear capable of reverting") | holds |
| R24 | research:40-41 | "appear capable of reverting" | godbout p. 1 | holds |
| R35 | research:64-65 | whether they count is link's choice; the variant is counted | link 516 Decisions 1(b); table | holds |
| R37 | research:67-68 | kokanee in Thutade Lake; Cascadero Falls impassable | Paigen p. 36 | holds |
| R39 | research:73-74 | a barrier is one whose `blocks_species` holds KO: falls, gradient or user-defined | `pm_bar` | holds |
| R40 | research:74 | the same access gradient (0.15) | `parameters_fresh.csv` | holds |
| R68 | research:129-130 | nothing marks a record as introduced | measures.csv columns | holds |
| R87 | research:166 | drops 72 | log; recount | holds |
| R91 | research:170-172 | MIDR, OSPK and PARA alone; MIDR's lake records in sockeye lakes; one site each | recount (MIDR 2 of 2; OSPK and PARA one site) | holds |
| C12 | backlog:604-607 | Touches; open #337 | as N10-N12 | holds |

Size: 89 rows (11 + 36 + 30 + 12). Four do not hold (N22, N23, N26, N27; R36 is N22's line), in two findings,
both inside round 3's fix. Round 3's other 141 held rows sit on lines fix3 did not change.

index, diff and changed files read from file
