# Findings — Backlog move 60: the articles after move 27 (#466)

## Issue context

**If we do it:** the Bayesian-practice article's bibliography stops changing on every rerun of the bibliography
script, and the outcomes article can say which half of a check failed and give westslope cutthroat rearing a cited
sentence. **If we never do:** each bibliography rerun is reverted by hand, and the outcomes article keeps its coarser
wording.

Move 60 of `planning/backlog.md`. Start it with `/planning-init <this issue>` once move 27 has merged: one phase per
batch, one pull request. When the plan finds that a batch, or one of its members, is more than one pull request's
work, it carries the first piece and files each other piece as its own issue naming move 60, and places it nowhere in
the backlog file.

## Batch 75: Articles after move 27

**Why here:** both were filed from move 27 and need its merged articles and report helper, so this move waits on move
27; one bibliography rerun, one method-bundle rebuild and one regeneration of the tuning pages serve both. A promotion reruns the bibliography script, so
this move is best landed before move 8's promotion. Move 55 appends rows to the evidence table too: whichever merges
second brings `main` in and renumbers its new rows and their citations.

**Touches:** `data-raw/vignette_bib.R`, `vignettes/tuning-bayesian-practice.bib`, `vignettes/tuning-outcomes.Rmd`,
`vignettes/tuning-outcomes.bib`, `data-raw/vignette_method.R`, `inst/vignette-data/method.rds`,
`tests/testthat/test-vignette-data.R`, `R/tuning_report.R`, `tests/testthat/test-tuning-report.R`,
`research/tuning/`, `data/literature_evidence.csv`.

**To decide at the plan gate:** which `link` version the Bayesian-practice article cites (the tuning run's 0.78.1, or
the full build's 0.78.2, which its full-network discussion names); if no source states a westslope cutthroat rearing
gradient or stream size, whether that section keeps no life-history sentence or cites a source from outside the
region.

| issue | title |
|---|---|
| #454 | vignette_bib.R rewrites the Bayesian-practice bib's link version |
| #455 | Outcomes article: carry check values, and a WCT rearing literature row |




## Exploration, 2026-12-20

- Move 27 (#312) merged in PR #457; the outcomes article, `vignette_bib.R`'s five articles and `.knw_report_outcomes()`
  are on `main`.
- `vignettes/tuning-bayesian-practice.bib` carries `link` 0.78.2 (committed in #204); the other four article bibs carry
  0.78.1, the chinook bundle's `meta$versions$link`, which `vignette_bib.R` writes for every article. The article
  cites `[@link]` once (the "What does the tuning do?" section); its full-network section names builds in prose.
- `.knw_report_outcomes()` calls `.knw_checks_eval()` per tuned key and keeps only names (`checks_away`,
  `checks_not_run`); `.knw_checks_eval()` returns `value` and `limit` as list columns, so the values are in hand.
- `fdis_inside` evaluated on the tracked tables (inside, outside; value against limit): BT_rear 0.2143, 0.0796 against
  0.1690, 0.0626; GR_rear 0.1474, 0.0379 against 0.1540, 0.0467; WCT_rear 0.3077, 0.1984 against 0.3152, 0.2413.
  BT_spawn: NA (not run for spawning).
- `data/literature_evidence.csv` (1,304 data rows): WCT rearing rows are temperature (25), velocity (5), degree-days
  (3) and instream flow (1); no gradient, channel width, discharge or stream order row. The only WCT gradient row is
  an access row.
- `data-raw/vignette_method.R` refuses uncommitted code or registers and connects to the database for its worked
  examples; this worktree has no `data/fdis/`.
- The three "not both higher inside ... and lower outside" sentences are at `vignettes/tuning-outcomes.Rmd` lines 160,
  226 and 263; `research/tuning/` blocks carry no such wording.

## Part A: the westslope cutthroat rearing source, 2026-12-21

- `members_check.sh` (soul published tree 3a6a743c): `FREE #454`, `FREE #455`.
- Hybrid searches (six queries, every row `hybrid`) over `westslope_cutthroat` (bucket md5 8722762d) and
  `habitat_modelling` (708d1343; the main checkout's copy was stale, so both were pulled into this worktree's `data/rag/`).
- BC source found, so decision 2's fallback was not needed: Cope 2007, *Upper Kootenay Juvenile Bull Trout and Fish
  Habitat Monitoring Program: 2000-2005 Summary* (`cope2007UpperKootenay`, group item RKTSFF7G, attachment 7TAMJ58B,
  collection `bull_trout` only; already held, so no `0270`). Executive summary p. ii: the C3/C4 reaches, 0 to 2 %, "appear
  to be the dominant stream type for spawning, incubation and juvenile rearing bull trout and Westslope cutthroat
  trout"; conclusions p. 43 (and p. iii in digits): B3 reaches, 2 to 4 %, "appear to be ideal habitat for bull trout and
  Westslope cutthroat trout juveniles".
- Meaning caveats written into the notes: the gradients are the Rosgen types' classes, not measured site gradients
  (Table 15's measured slopes are 0.21 to 1.51 % at the C sites and 1.79 and 0.77 % at the two B3 sites, printed p. 40);
  the 13 index sites were chosen for bull trout fry (p. 35); westslope cutthroat were incidental captures (p. i), with
  no density estimate at 5 of 13 (p. 35), and the one westslope cutthroat density relation the report gives is with
  pool area (p = 0.05, p. 35). Both statements are the author's judgement ("appear to be"), so both rows are `expert`
  (round 1 of the branch review recoded row 1305 from `dist`).
- p. ii is quoted for the 0 to 2 % row because 0280's number words have no "zero" (p. 43 says "zero to two percent").
- Rejected: D'Angelo 2010 (Montana thesis; occurrence and density by width, fish >= 55 mm, not a rearing stage);
  the BC 2004 Identified Wildlife account (adult habitat "low to moderate gradients", no juvenile gradient); Cleator et
  al. 2009 (Alberta; "small streams", no number); Ford et al. 1995 (a review: CLAUDE.md says read the original).
- Data rows 1305 and 1306 verified by `0280` (PDF pages 3 and 50); every gate passed.

## Part D: the bibliography, 2026-12-21

- First run: the Bayesian-practice bib's `link` moved 0.78.2 to 0.78.1 (decision 1 (a)); the outcomes bib gained
  `cope2007UpperKootenay`; the FDIS data entry gained `url = {https://fresh-bc.s3.amazonaws.com/fdis/README.md}` in the
  chinook, method and stream-splits bibs, a Zotero correction (the item now carries its own link), kept and named in
  the PR. No `file =` path in any bib.
- Second run: all five bibs byte-identical to the first (`cmp`), the issue's acceptance for #454.

## Errors Encountered

| Error | Resolution |
|-------|------------|
