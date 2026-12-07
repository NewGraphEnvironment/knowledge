# Findings — research/stream_temperature.md: re-verify against what it describes (#383)

## Issue context

**If we do it:** `research/stream_temperature.md` says what the stream-temperature network models do as of a current
date, so a reader can rely on it. **If we never do:** the file keeps a `**Verified:**` date of 2026-10-06 and the
research-file check flags it at every pass.

`research/stream_temperature.md` (1,079 prose words, under the length limit) was last verified on 2026-10-06, and the
research-file check flags it for age (`research_check.sh`, 2026-12-06). Re-read it against what it describes: the
model memos and code its header names, the issues in other repos it cites, and the group library's temperature
collection and the `temperature` store. Revise what has moved, say which version each figure is on, and give it a
current `**Verified:**` date; its `research/README.md` row says what it covers today. Its header names the company
as "NGE": write "New Graph", the public form. The next `/backlog-sweep` places it.

## First read (2026-12-06, while drafting the plan; none of it is a verdict yet)

Taken from `gh`, `git` and the checkouts on the planning machine. Phase 1 turns each line into a verdict.

- **Correction from the plan review (2026-12-06):** the sibling checkouts used above are behind their remotes (wet by
  314 commits, link by 713, the two Nechako repositories and the logger archive by 2), so every wet and link
  statement below that comes from a checkout is stale: wet's `origin/main` is 0.11.0, and Phase 1 re-reads all of it
  at `origin/main`.
- The file's header pins `fish-passage-22` `526d02c` and `fish-passage-22b` `1464c9d`. Both exist. Each repository is
  public now and two commits past its pin, 2026-11-01 (a bibliography change that drops local attachment paths) and
  2026-11-09 (a `.claude/settings.json` that keeps session links out); the remote's compare for each shows only those
  two files. The Skeena model is two private repositories: our fork and its
  upstream (last push 2026-06-16, three commits ahead of the fork, one adding a Stan file without the network term).
  The two rendered memos return 200 today; the Zenodo DOI redirects (302) and a check must follow it.
- The file's cited issues, by state today: wet's station-temperature issue (closed 2026-10-06), its PCIC
  channel-scale pilot (closed 2026-11-23); link's growing-season issue (open, last updated April 2026); this
  repository's DFO-layers issue, which the file's `#20` names (closed); the 22 repository's kriging issue (closed
  2024-07-11) and its warm-phase issue (open). wet's daily-fill issue (closed 2026-10-08) and link's
  literature-evidence issue (open) are not cited by the file. The first read took the file's `#20` for link's.
- wet (0.7.1 in the stale checkout; 0.11.0 at its remote, to be re-read) now has `wet_temp_daily()` (hydrometric stations, then small-stream loggers),
  `wet_temp_fill()` (open-loop air2stream plus a Kalman smoother and peer stations; held out at 999 station-years it
  gives 0.48 °C on 7-day gaps against 1.31 for air2stream alone) and `wet_temp_gsdd()`. Its research files include
  station water temperature, the fill, the network model and a Bayesian alignment. Open wet work: kriging on the
  network, the whole-station baseline on the logger pool.
- The file's "Fisheries/temperature holds 47 items": `data/temperature_members.csv` has 48 rows (49 lines with the
  header; the first read said 47) and `data/temperature_additions.csv` 15. The temperature evidence rows by variable today: temperature 217,
  degree_days 39, air_temperature 14 (of 1,304 rows).
- `research/thermal_requirements.md` is verified 2026-10-15 and names this file as its background; `research/README.md`
  line 23 is the row to edit.

## Phase 1 verdicts (2026-12-06 to 2026-12-07)

Verdicts: held, moved, wrong, unreadable. Other repositories' issues are cited by description. Read at: wet
`origin/main` `ee38c4e1` (0.11.0, tag `v0.11.0` 2026-12-05), link `origin/main` `a3e0b879` (0.107.1),
`fish-passage-22` tip `072b7ba`, `fish-passage-22b` tip `e141e05` (each two commits past its pin; the diff of each
is a bibliography change and `.claude/settings.json`, nothing else), water-temp-bc `3be084c`, the Skeena model's
upstream tip `fe587e5` (2026-06-16; three commits past our fork's tip, one of them the model-code change: a new
Stan file with a nugget and no network term, added "for comparison"), the 2025 Skeena reporting repository `5450e84`
(public). Both Skeena model repositories are private: named in words in the research file.

| claim in the file as it stood | verdict | read |
|---|---|---|
| repo table: 22 (24 sites, logistic Mohseni, correlated site effects, memo not published) | held; "24 sites" is the Zenodo record's, what 22 used was not counted; memo URL 404 | `temperature.stan` (logistic `eAlpha/(1+exp(eGamma(eBeta-A)))`, LKJ-correlated effects); Zenodo API record 6426024; address probed |
| 22b: 21 sites × 157 weeks, 4-parameter air2stream with discharge | held | memo convergence `n` 3,297 = 21 × 157; `ssn-air2stream.stan` `a4`, `discharge^a4` |
| Skeena: 17 × 553, 3-parameter, no discharge, 60 % observed | held (17 × 553 = 9,401; "40 % of the grid": the memo's sensitivity table lists `y_mis` at 3,792 terms = 40.3 %; round 1 corrected an earlier derivation from K) | memo Table 4; `ssn-air2stream.stan` |
| Skeena years "2015–2025.07" | moved to "2015–2025" (memo text: "between 2015 and 2025"; GSDD tables run 2015–2024) | memo |
| shared structure (round 1: holds for 22b and Skeena only; 22 has the logistic curve and no recursion, and `ePrediction` is in the Skeena files only): recursion, shared initial temperature, floor at 0, random effects without covariates, ERA5-Land nearest cell, PCIC `ACCESS1-0_rcp85`, nugget + tail-down on km, `y_mis` | held | both Stan files, `prepare-data.R`, 22b report source; the covariance form is `exp(−3d/range)` in all memos (now said) |
| "abandoned before 22b: heat budget and 8-parameter air2stream, neither converged" | held | 22b report source ("full 8-parameter air2stream model did not converge"); 22 commit "Mechanistic temperature model (not converging)" 2024-10-21 |
| GSDD rules (start above 5, end below 4) from weekly predictions with `gsdd` | held; wording tightened to the memo's | Skeena memo Data/Methods |
| fitted values table (9,770 / 19,300 km; 1.37 / 0.835; 0.420 / 0.806; 1.43 / 1.16) | held, re-read; implied SDs recomputed: 1.433 and 1.161 | memo Table 3 of each |
| GSDD by year 1,815–2,233; by site 1,029 (08EE020) to 2,639 (08EC004) | held (2020 and 2023 named now) | Skeena memo Tables 7 and 8 |
| "grid takes in every site-week; Skeena fills 40 %" | held | Stan `y_mis`; derivation above |
| "fill is open-loop; observation never updates it" | held, and said for the Stan code (`eTemp`, `ePrediction` use neither `y` nor `y_mis`) | both Stan files |
| "conditional estimates are thrown away; `predict-air2stream.R` filters y_mis out" | **wrong as a mechanism**: the filter is on the printed coefficient table, not on predictions; the consequence (predictions do not use y_mis) holds by the Stan code. Reworded; the verdict adjectives dropped (decision 1) | `predict-air2stream.R` lines 8–13; `predict-air2stream-gsdd.R` predicts with `term = "eTemp"` commented out, so its term is unnamed |
| "30–60× the network size; correlation 0.9–0.95 at 300 km; about half the residual variance" | "30–60×" **unsupported** (the file stated no network size; the Nechako distance matrices in 22b do not load in R, bad magic number): dropped, replaced by the computed correlation at 300 km, 0.912 and 0.954 under `exp(−3d/range)`; "about half" held for Skeena (52 %), 22b is 91 % | memos' Stan covariance; arithmetic |
| "conditioning on it is the cheapest improvement" | removed (decision 1) | — |
| no unmonitored-segment prediction; no covariates; kriging planned (step 3) never coded | held; the issue is closed 2024-07-11; no kriging in either repository's code (grep) | 22 issue body and last comment; code grep |
| "the Skeena 2025 report overstates this", methods line 193 | sentence is at line 193 still (`5450e84`); verdict removed, sentence quoted beside the memo's own question | `0300-methods.Rmd` |
| validation: none out of sample; R̂ ≈ 1.01, ESS ≈ 500; prior sensitivity | held (R̂ 1.013 / 1.014, ESS 543 / 482; posterior predictive checks named in the Skeena memo only; sensitivity tables in both); "Validation: none" wording removed | memos |
| logistic runs warm in the warming phase (22's open issue) | held (open, last updated 2024-07-10) | issue |
| week 1 six days long | held; derived: `day = date − min(date) + 1`, `week = day %/% 7 + 1` | both `prepare-data.R` |
| Licence: none of the three | held for the two public repositories (no licence file, GitHub reports none) and the Skeena upstream's tree | `ls-tree` |
| Stan versions | held (22/22b `real x [n]` array syntax; Skeena `array[...]`) | Stan files |
| Packages list | **moved**: the Skeena header loads `poispkgs`, `smbr2`, `gsdd`, `SSNbler`, `SSN2`, calls `SSNbayes`; the old eight-package list is poispkgs' contents, not the header; `poisreport` still not public | `header.R`, `install-packages.R`, `ssnbler.R`, repository visibility |
| Skeena data URL 404 | held (re-probed 2026-12-07); water-temp-bc's read path `canonical/Parameter=5/` held per wet | curl |
| hard-coded paths; manual segments; "~8 h" ERA5; Cholesky each week | held ("~8 hours?" is the script's own comment) | `header.R`, `ssnbler.R` line 93, `zzz-run-all.R` |
| Reusable / study-specific lists | held, unchanged | code listings |
| "water-temp-bc has 306 stations, hourly, from 2002; wet's station-temperature issue reads it" | **moved**: 344 stations, 2002–2025 (wet's read of 2026-12-03, in its research file at v0.11.0); 306 was the README's and wet's October count | README, wet research |
| loggers: "Upper Bulkley, Nechako and Weigert Creek" | **moved**: wet reads the Nechako (32 sites 2019–2024) and the Upper Bulkley (18 sites 2016–2025); wet reads no Weigert logger and this repo holds none | wet research; grep |
| Zenodo 10.5281/zenodo.6426023 (24 sites) | held as a concept DOI that resolves to version 6426024; wet's 32-site record holds those 24 | Zenodo API, wet research |
| "FDIS and FISS spot temperatures parsed and not used" | held, restated: carried into the evidence tables, read by no rule or score | grep of `R/`, `scripts/`, `data-raw/` |
| Weigert Creek 693.5 °C-days "against a WCT requirement of 570–600" | **wrong figure**: WCT emergence is 575–600 (Thorley et al. 2022 p. 30); 570–600 is the Colorado River cutthroat row. Fixed in the first pass; the bullet is now a pointer to `thermal_requirements.md` (round 4), which carries how to compare the total | `thermal_requirements.md`; evidence rows |
| evidence: "BT, WCT, CH, CO, ST", metrics, 575–600, 800–900 | **moved**: 270 temperature-family rows of 1,304 (217 / 39 / 14), species now also RB and a species-less standard and CRCT/CT degree-days | `data/literature_evidence.csv` |
| Zotero: both memos have PDFs; 47 items | **moved**: 64 items in `Fisheries/temperature`, 55 with a PDF (copy with its `-wal`, read 2026-12-07); memo items' URLs point at the appendices; `/f/` link serves a page with no appendix text (checked for the Skeena one) | local library; curl |
| store | `temperature` store: 55 documents, 12,491 chunks, built 2026-12-04 (bucket manifest via `cred`'s reader, read 2026-12-07). `thermal_requirements.md`'s 46 members and 52 documents are 2026-10-15's | manifest |
| external layers: thermalscape, PCIC Raven channel-scale temperature, DFO 2025/013 layers | thermalscape and DFO layers still not obtained (the paper and document are in the library; the DFO issue closed after storing the document and evidence rows and leaving the layers to the Province's transfer); PCIC channel-scale water temperature was piloted at six outlets (wet's pilot issue closed 2026-11-23): at Hope PCIC runs 0.50 °C warm, RMSE 3.06 °C over 409 days | issues, wet research |
| link: no code uses temperature; link's growing-season issue waits on a per-segment product | held (grep of link `R/`, configs, `data-raw/`: no reading of temperature; the `default` config and two variants say it is a separate follow-up; the issue is open, last updated 2026-04-09) | link 0.107.1 |
| "anything daily, wet's station-temperature issue included, needs a daily step or an explicit weekly product" | held in spirit: that issue closed 2026-10-06, wet now has a daily fill; sentence kept as the models' time-step limit | wet |

Added to the file: wet 0.11.0's answers to the four limits (daily fill, station with no record, per-station GSDD,
small-stream loggers) with the one or two figures a reader needs and links at wet's `v0.11.0` tag; the as-of dates.

## Errors Encountered

| Error | Resolution |
|-------|------------|
