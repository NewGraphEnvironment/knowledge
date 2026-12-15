# Review round 3 of #344 (branch 344-backlog-move-30-research-files-folded-th, BASE 78bbd2ab)

## Checklist read

- `code-check-python.md`: in full (the diff holds no Python; nothing in it applies).
- `code-check.md`: the prose of the H3s "A guard's scope, escape hatches, and remedies" (the "pin scope against its source
  of truth / terminate by enumeration" paragraphs) and "One fact derived twice" (the "re-derive every line number against one
  commit" paragraph), which are the two mechanisms this diff uses. The other H3s under `## Mechanisms` and all of
  `## Rules that stand alone`, `## Security`, `## Spreadsheets and PDFs` were not read (12 of 14 mechanism H3s unread; the diff
  is prose, a vector in `QUOTED_DEFAULT` and committed CSV logs, none of which those headings touch).
- `code-check-r.md`: headings only, none matched: `QUOTED_DEFAULT` is a plain `c(paste0(...))` with no pattern from the index
  (no `paste()` with a zero-length argument: both `paste0` calls take a length-4 and a length-6 literal vector). 0 sections read in full.
- `code-check-shell.md`, `code-check-spatial.md`: headings only, nothing matched (0 sections read).
- Index read from file.

## Findings

- **[severity: fragile]** research/grayling_movements.md:225-231 — the gap bullet "Winter habitat of fry and juveniles in BC"
  states that the Sukunka study infers, "from fry in ice-covered cobble riffles in November and yearlings moving downstream in
  June", that fry may winter "in the cobbles of frozen side channels (its summary) or in the tributary (its discussion)". The three
  quotes that carry this (stuart_chislett1979AspectsLife p. 3 "...fry may overwinter in the cobbles of frozen sidechannels." and
  "there was no downstream movement of fry from the tributaries in", and p. 68 "Fry were observed in cobbles in ice-covered
  riffles in November and a downstream movement of one year old grayling in June suggests fry over-wintered in the tributary.")
  are in `grayling_fry.md:165-173`, not in `grayling_movements.md`. Only the Adsett Creek half of the bullet
  (movements.md:182-187, "tributaries similar in size to (and including) Adsett Creek ...") and the Williston-syntheses/
  telemetry half (movements.md:150-176) have their quotes in this file. The bullet has no pointer to `grayling_fry.md`, so a
  reader of the movements file, or the 0280 gate, cannot find the Sukunka passages in it. This is the same mechanism round 2
  found for the "6 of 13 tributaries" gap (a bullet moved to one file while the supporting quotes stayed in a sibling); round 2
  fixed that bullet and the others, and this one was missed. Fix: add a pointer sentence at the end of the bullet, in the form
  the other bullets use, for example "The Sukunka quotes are in `grayling_fry.md`." (the file exists and holds both).
  - **Rule:** code-check.md, "A guard's scope, escape hatches, and remedies" (pin scope against its source of truth; terminate
    by enumeration) and "One fact derived twice" (a claim must be re-derived against the artifact that holds it).

No other issues found. Not findings, noted for the record:

- research/grayling_fry.md:177-178 ("the Table and Anzac not sampled") has no quote in any of the ten files; it is carried
  verbatim from the original (`gr_orig` line 1024), so the split did not introduce it. The pointer line beside it covers only the
  6-of-13 count, which is quoted in `grayling_spawning.md:149`; the "none were caught or seen in the Table's tributaries" half is
  quoted in `grayling_fry.md:67`.
- NEWS.md:73 (a released-version entry) still names `research/grayling_life_history.md`; it describes what shipped then, not a live
  pointer. No other file outside `planning/` and `scripts/logs/` names either removed file (`git grep`; the one other hit,
  `data/bull_trout_additions.csv:119`, is a PDF filename).

## Enumeration

### Set 1: bullets in "## In brief" and "## What the documents read here do not settle" (built by script, `bul.py`): 40 bullets in 10 files

Verdict key: S = supported in this file by a quote or section (line named); P = pointer, target checked to hold it; N = neither.

| file:line | bullet | verdict |
|---|---|---|
| bull_trout_forms:22 | Three forms inland, a fourth on the south coast | S: 36-60, 148-160 (forms, size, sea-run, lineage), 114 (share a watershed) |
| bull_trout_forms:27 | Five units, four in BC; two on Schedule 1 | S: 173-231 (DUs, "Four of the five", Schedule 1, 2025 move) |
| bull_trout_forms:237 | Forms by place (gap) | S: absence claim, nothing to quote; names Appendix 4 as not quoted |
| bull_trout_forms:239 | The sea-run form (gap) | S: sea-run quotes at 153-160 are reviews and federal documents only |
| bull_trout_forms:240 | What the store cannot see | S: this is the file the siblings point to |
| bull_trout_migration:21 | Spawning runs in summer... | S: runs 42-75, 86-88; return 150-164 (early Nov 156, end Nov 158, 31 Dec 164); every-year/alternate 109-131 (41 % at 123); cue 90-105 |
| bull_trout_migration:28 | Cold water throughout | P: `thermal_requirements.md` exists; rows listed at 172-190 |
| bull_trout_migration:193 | Spawning cue in BC (gap) | S: photoperiod 95, 99; Hagen and Weber doubt a threshold 105 |
| bull_trout_migration:195 | Skip spawning by form (gap) | S: 109-131 (Flathead, BC samples counting different things 119-127) |
| bull_trout_migration:197 | Resident spawning dates (gap) | S: absence; spawning dates at 30-88 are migrants' |
| bull_trout_migration:198 | Read and not quoted: mochnacz2021 | S: row 1117 at 189 |
| bull_trout_migration:199 | What the store cannot see | P: bull_trout_forms.md:240 holds it |
| bull_trout_redds:20 | Redds go where groundwater comes up | S: 43-76 (upwelling, Chowade survival and warmth 72-76), 114 (<500 m), 120 (same sites) |
| bull_trout_redds:24 | Eggs winter in the gravel | S: 129-160 (hatch January, late winter or early spring, fry mid April) |
| bull_trout_redds:168 | Redd sites beyond two basins (gap) | S: Chowade and Swan quotes 43-102; absence claims |
| bull_trout_redds:171 | Read and not quoted (baxter items) | S: baxter1997AspectsReproductive quoted 72-101, 157-159 |
| bull_trout_redds:176 | What the store cannot see | P: bull_trout_forms.md:240 |
| bull_trout_juveniles:20 | Juveniles live on the bed | S: fry 27-49, Chowade 60, Arrow Lakes 67-76, 3-year ages 97-126, residents 147-153 |
| bull_trout_juveniles:182 | Size at leaving the natal stream (gap) | S: Line Creek 110, Skagit 142-145, Fraley and Shepard p. 139 at 102 |
| bull_trout_juveniles:185 | Winter juvenile habitat (gap) | S: absence; sections are summer |
| bull_trout_juveniles:186 | Read and not quoted | S: kang_warnock2020 quoted 124-126; prince2009 not quoted (stated) |
| bull_trout_juveniles:189 | What the store cannot see | P: bull_trout_forms.md:240 |
| grayling_forms:28 | Mostly river fish in the upper Peace | S: 57, 64 (Toodoggone, reservoir, eDNA) |
| grayling_forms:32 | What limits them (new) | S: 155-220 (loss of habitat 161-163, temperature, sediment 177-181, Sukunka year class 185-190, barriers 212-218) |
| grayling_forms:223 | Lacustrine grayling in BC (gap) | S: Toodoggone 64, Mesilinka 80-82 |
| grayling_forms:226 | Primary studies cited only through reviews | S: the list's source files are the six files; this is the target of the others' pointers |
| grayling_movements:29 | Three habitats a year | S: 50-58 (Martins), 61-65, 74-80 (Blackman) |
| grayling_movements:32 | Winter in big water | S: movements 152-212 for wintering; reservoir flooding part P: grayling_forms.md:161-163 hold it, pointer stated in the bullet |
| grayling_movements:225 | Winter habitat of fry and juveniles in BC (gap) | **N for the Sukunka half**: quotes are in grayling_fry.md:165-173, no pointer (finding above). Adsett and adult halves S (182-187, 150-176) |
| grayling_movements:232 | Primary studies cited only through reviews | P: grayling_forms.md:226 |
| grayling_spawning:28 | Spring spawners | S: 38-44, 59-68, 46-47, 84; "no redd ... small, loose gravel" P: grayling_spawning_sites.md:51-61 holds both, pointer stated |
| grayling_spawning:193 | Spawning sites in the Williston watershed (gap) | S: 123-130, 140-144 (Anzac egg search), 176 (Sukunka), 151-187 (Osilinka, Nation, Ospika, Finlay), Hagen quote follows the bullet, Adsett turbidity 55-57 |
| grayling_spawning:204 | Spawning dates seen, not inferred | S: Sukunka 59-61, Parsnip 63-68, Adsett "apparently" 46-47 |
| grayling_spawning:206 | Primary studies cited only through reviews | P: grayling_forms.md:226 |
| grayling_spawning_sites:29 | Small, loose gravel, and no redd (new) | S: 51-61 ("They do not build a redd" 61) |
| grayling_spawning_sites:31 | Eggs hatch in weeks | S: 124-152 (Adsett 25 June 139, Sukunka 27 June 146, Nation June 152; "June" after round 2) |
| grayling_fry:28 | Fry need slow, shallow margins | S: 39, 100-104, 142, 157-159 |
| grayling_fry:177 | Rearing in the Parsnip's other tributaries (gap) | P: count quote at grayling_spawning.md:149 (pointer stated); Table tributaries S at fry:60-67; "Table and Anzac not sampled" unquoted, pre-existing |
| grayling_fry:180 | Primary studies cited only through reviews | P: grayling_forms.md:226 |
| grayling_summer:28 | Juveniles downstream, adults upstream | S: 40-44, 67-100, 152 (below fourth order) |

Totals: 40 bullets; 39 supported in the file or pointed at a file that holds the passage (pointer targets checked: bull_trout_forms.md:240, grayling_forms.md:226, grayling_forms.md:161-163, grayling_spawning_sites.md:51-61, grayling_spawning.md:149, thermal_requirements.md); 1 with an unpointed half (grayling_movements.md:225, the finding). Nothing else sits above its source. Two files (sites, summer) have no gap bullet of their own and a sentence saying so; their named targets (grayling_spawning.md and grayling_movements.md/grayling_forms.md) hold the gaps those sentences refer to.

### Set 2: non-quote lines outside those sections with a backticked `*.md` name or above/below/earlier/later/same/this file/sibling/"file" (script `ptr.py`): 126 lines

- 32 lines are the shared head ("read in four/six files: `x.md` (...)", "habitat thresholds ... `bt_spawning.md` and `habitat_literature.md`, `bull_trout_tuned.md`", "`grayling_habitat.md`"): every named file exists (script check below).
- 20 lines are "How the quotes are checked" / head boilerplate naming `0280` and `QUOTED` (and "lists this file in `QUOTED`"): true, `QUOTED_DEFAULT` lists all ten files.
- 12 lines are "cited by data row (row N is file line N + 1)" / "evidence table's grayling rows ... this file does not weigh them": generic, no claim to support.
- 62 lines are intra-file "same/above/later/earlier" in prose. Each antecedent checked in the same file: forms:61 (Rieman and McIntyre "same contrast", McPhail and Baxter at 55-57), forms:65-66, forms:101, forms:129; migration:33, :54, :154 ("the O'Brien quote above" is at 52/127), :174, :183 (thermal_requirements.md exists); juveniles:43, :67-76, :128, :147 (P: bull_trout_forms.md holds "spends its entire life in small streams", 33-35), :152; grayling_forms:57, :80-82, :137, :150, :173; movements:60 ("Blackman's earlier ... similar" to Martins at 50-58), :89; spawning:75, :113-114 (P: Martins in grayling_movements.md:50-58), :130, :151, :157; sites:63-64 (gravel size and depth are evidence rows, stated); fry:113; summer:152-153, :174 ("Hawkshaw and Shrimpton, above" is at 152). All S or P to a target that holds it. None N.
- redds:28-29 P: `bt_spawning.md` and `habitat_literature.md` ("Bull trout: what the literature does and does not give" exists, habitat_literature.md:151).

### Re-measures (by script, read-only)

- (a) Quote-line multisets (lines whose lstrip starts with `>`): original bull trout 170, new four files 170, `Counter` equal; original grayling 245, new six files 245, equal; nothing added or lost.
- (b) Every backticked `*.md`, `*.R`, `*.csv` name in the ten files: 91 distinct (file, name) pairs, all resolve to an existing file (`research/`, repo root or `data/`). `git grep` finds no live reference to `bull_trout_life_history`/`grayling_life_history` outside `planning/`, `scripts/logs/` and the NEWS.md release entry noted above. The citers (research/README.md, habitat_literature.md, bt_spawning.md, grayling_habitat.md, inst/NOTICE.md, `QUOTED_DEFAULT`) were read in the diff: each pointer was checked against the target (grayling_habitat.md's Table/Anzac spawning limit is at grayling_spawning.md:157-160; its Stamford pools and Hagen and Stamford meanders are at grayling_summer.md:102-119).
- (c) `research_check.sh` on the ten files: every line `OK`, no FLAG; words 1792 to 2919 (all under 3000); `verified=2026-12-06`; `sections=0`. No heading in the ten files contains `#<number>`.
- (d) Research log `scripts/logs/habitat/20261206_literature_verify_research.csv`: not a 30-row sample but all 415 rows for the ten files (446 data rows in total; the others are coho and kokanee): for each, the first 40 characters of the quote occur at the row's `line` in the current file (0 mismatches); rows per file equal the file's quote-line count in every file (54, 40, 33, 43, 47, 48, 42, 30, 36, 42). Statuses are all `verified_text` or `verified_ocr`.
- Headers: the page-number exceptions in each file's head (Stuart and Chislett summary, Tack abstract, Metolius executive summary, COSEWIC covers and web-print pages) match the quotes the file holds (checked per file; one grammar slip, "which carry" for a singular subject, in grayling_forms.md:11, is style and not a finding).
