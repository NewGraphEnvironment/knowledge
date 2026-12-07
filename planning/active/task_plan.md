# Task: research/stream_temperature.md: re-verify against what it describes (#383)

`research/stream_temperature.md` (1,079 prose words, under the length limit) was last verified on 2026-10-06, and the
research-file check flags it for age (`research_check.sh`, 2026-12-06). Re-read it against what it describes: the
model memos and code its header names, the issues in other repos it cites, and the group library's temperature
collection and the `temperature` store. Revise what has moved, say which version each figure is on, and give it a
current `**Verified:**` date; its `research/README.md` row says what it covers today. Its header names the company
as "NGE": write "New Graph", the public form. The next `/backlog-sweep` places it.

## Decided at the gate

No plan gate in this pane: parked for the coordinator's plan gate, drafted 2026-12-06 from the issue (no comments
beyond the claim) and a first read of the sources.

- **The move is one issue, one file.** `planning/backlog.md` move 41 (the section headed `### 60.`, batch 60)
  carries it alone, `**Touches:** research/stream_temperature.md`; the `research/README.md` row is a line edit the
  move names in words. No neighbour is edited: where `thermal_requirements.md` (verified 2026-10-15) or another
  file is found wrong, the build reports it in the PR and leaves it.
- **What moved since 2026-10-06, found while drafting** (each is a Phase 1 check, not yet a verdict):
  - The planning machine's sibling checkouts are all behind their remotes (wet by 314 commits, link by 713, the
    two Nechako repositories and the logger archive by 2), so the first read below is not current: **Phase 1 starts by
    fetching each and reading `origin/main`** (the plan review's blocker). wet's `origin/main` is 0.11.0, not the 0.7.1
    the first read took, and has since added per-segment daily air temperature, Upper Bulkley loggers, a screened
    fill rerun at 1,005 station-years and catchment traits per segment (which bears on the file's "no covariates"
    and "unmonitored segments: no" claims).
  - The station-temperature work the file calls open or planned has shipped in the wet package: daily water
    temperature at hydrometric stations and small-stream loggers (`wet_temp_daily()`), a gap filler that runs
    air2stream open-loop plus a Kalman smoother with peer stations (`wet_temp_fill()`), and growing-season degree
    days per station-year (`wet_temp_gsdd()`). wet's station-temperature, daily-fill and PCIC channel-scale pilot
    issues are closed; its kriging and whole-station baseline issues are open. The file's "gap-filling: open-loop",
    "conditioning on the shared anomaly is the cheapest improvement" and "External layers named but not obtained
    (PCIC Raven channel-scale temperature)" bullets need re-reading against that.
  - `fish-passage-22` and `fish-passage-22b` are public repositories now, each two commits past the pinned ones
    (a bibliography clean-up and a settings file; no model code). The Skeena model is two private repositories: our
    fork (last push 2025-09-24) and the upstream it was forked from, three commits ahead since 2026-06-16, one of
    them model code (a Stan file without the network term). Neither is public, so claims about its code are read at
    the upstream's tip, say which commit they rest on, and are checked against the public rendered memo as well.
  - `thermal_requirements.md` and the literature table moved on with #38, #40, #47 and #48 (verified 2026-10-15);
    the file's evidence and Zotero bullets must agree with them and with the collection as it is now.
- **A repository that is not public is named in words, never by name** (a mechanism, decided here): the file's
  header and prose say "the Skeena model's code (not public)" and cite the public rendered memo; a repository
  whose current visibility is public may be named. The planning notes name no other repository's issue by number:
  they say "wet's closed station-temperature issue". The research file itself keeps `repo#N` citations of public
  repositories, as the other research files do. The plan's notes and `findings.md` cite another repository's issue
  by description, never by number.
- **No model is re-run.** Re-verifying means re-reading code, memos, issues, the collection and the store; the
  fitted values are re-read from the rendered memos, and the file's own computed figures (the implied SDs) are
  recomputed from them.
- **The file keeps its path and its headings that other files cite.** Consumers: `research/README.md`,
  `research/thermal_requirements.md` (background) and wet's station-fill research file and archived plan, which name
  it as the method's model; Phase 1 greps each before the rewrite, and a heading is renamed only where its text said
  "NGE". "New Graph" is the issue's instruction for the public form.
- **Words for the models.** Where the file passes a verdict on the Nechako and Skeena models ("overstates",
  "thrown away", "cheapest improvement", "Validation: none"), the revision states what the code and memos do and what
  each lacks, with the evidence, and leaves the Skeena 2025 report's sentence quoted as what it says; whether the
  file keeps verdict wording at all is the owner's (see Open decisions).

## Phase 1: Re-read each source against the file's claims

Record a verdict per claim in `findings.md` (held, moved, wrong, unreadable), each with the thing read and when.
Cite another repository's issue by description there, never `repo#N`. Anything unreadable (the store's manifest, a
bucket, a private repository) is a verdict of its own, never a held claim.

- [ ] Step 0: `git fetch` in `wet`, `link`, `fish-passage-22`, `fish-passage-22b` and `water-temp-bc`, and read each at
  `origin/main` (`git show origin/main:<path>`, or `gh api`), recording the commit and release read; read the
  Skeena model's upstream tip through `gh api` (three commits past our fork's) and name the commit; re-take
  every figure the first read took from a stale checkout (wet's version, its fill's held-out score)
- [ ] The three table rows: `fish-passage-22` (24 sites, the logistic Mohseni curve, correlated site effects, "not
  published"), `fish-passage-22b` (21 sites × 157 weeks, 4-parameter air2stream with discharge) and the Skeena
  model (17 stations × 553 weeks, 60 % observed, 40 % of the grid filled, 3-parameter, no discharge); and the shared
  structure's other sentences: the shared initial temperature, site effects with no covariates, `eTemp` open-loop from
  week 1, `ePrediction` an unconditional draw around it, "week 1 is six days long" (derived: say how)
- [ ] GSDD and validation: the Coleman & Fausch rules (start above 5 °C, end below 4 °C), computed with `gsdd` from the
  weekly predictions; "no out-of-sample validation" (R̂ ≈ 1.01, ESS ≈ 500, prior sensitivity, no holdout, RMSE or NSE)
  against the memos and against wet's parity check of its station GSDD with the Skeena model's output, whose own
  note says it is being rerun on the screened fill
- [ ] The computed claims: state which covariance form each memo gives (exponential in `d/range` or in `3d/range`),
  then re-derive "30–60× the network size" (the file states no network size: say what it is measured against),
  "correlation about 0.9–0.95 at 300 km" and "about half the residual variance"; the implied weekly SDs are
  recomputed from the memos (1.43 and 1.16 °C by the review's recomputation, to be re-done)
- [ ] The reuse and re-run bullets: the Packages list against the Skeena model's own install script, the hand-listed
  segments in `ssnbler.R`, the ~8 h ERA5 pull, the "Reusable as code" and "Study-specific" lists, the Stan versions
  and the licence files (none in either 22 repository at its tip; the Skeena ones)
- [ ] The Zenodo records: the file cites 10.5281/zenodo.6426023 (24 sites); wet's station-water-temperature file lists
  the Nechako loggers as two records (32 sites 2019–2024, and 24 sites 2019–2021 pinned for comparison): reconcile
  them with what each model read; a probe follows redirects and passes on a final 200
- [ ] The DFO CSAS 2025/013 layers and the Weller et al. thermalscape ("named but not obtained"): this repository's
  closed issue on the DFO layers and the evidence rows added since for DFO's threat metrics (2026-11-10) mean the
  statement may have moved; read each source for the thermalscape too

- [ ] The two Nechako model repositories: read `fish-passage-22` at `526d02c` and its tip, and `fish-passage-22b` at
  `1464c9d` and its tip; the diff of each is the two later commits, so confirm no model, Stan, prediction or data
  file moved; then re-check the structural bullets against the code at the tip (the recursion and its floor, the
  `(Q/Q̄)^a4_s` term in 22b only, ERA5-Land from the nearest cell, PCIC VIC-GL `ACCESS1-0_rcp85` for discharge, the
  residual's nugget plus exponential tail-down, `y_mis` filtered out in `predict-air2stream.R`, `week = day %/% 7 + 1`,
  the Stan array syntax, the licence files, the hard-coded data paths, the per-week Cholesky), and the file's
  "abandoned before 22b" line against the issues and history
- [ ] The Skeena model: read its tip (state the commit and date the file now rests on), the README it gained, and the
  public rendered memo; re-check the 3-parameter form, the 17 stations × 553 weeks and 60 % observed, the data URL's
  404 (probe it again) and `water-temp-bc`'s read path against that repository's current layout
- [ ] Fitted values: re-read both rendered memos' tail-down range, tail-down SD and nugget SD, the Skeena GSDD by year
  and by site, and recompute the implied weekly SDs; probe that the two memo URLs and the Zenodo DOI resolve
- [ ] Issue states: for each issue the file cites today (wet's station-temperature issue, link's growing-season
  issue, this repository's DFO-layers issue, the 22 repository's kriging and warm-phase issues, wet's PCIC pilot
  issue), read the state and the last few comments, and for each open one the body; add an issue the revised file
  will cite only after reading it (wet's daily-fill issue, link's literature-evidence issue are candidates; the
  file's `#20` is this repository's, not link's)
- [ ] The Skeena 2025 fish-passage report's methods sentence the file calls an overstatement: locate the report's
  current text (the report repository's visibility decides how it is named) and check the sentence and line cited
- [ ] What wet now holds: read `wet`'s DESCRIPTION version, NEWS entries and `R/wet_temp_*.R`, and its research files
  on station water temperature, the fill, the network model and the Bayesian alignment, for what a reader of this
  file should now be pointed to instead of repeating; take each figure the file borrows from wet from there
- [ ] Observed data: `water-temp-bc`'s station count and read path (the file says 306 stations from 2002, hourly),
  the small-stream loggers wet now reads (the file says Upper Bulkley, Nechako and Weigert Creek logger series),
  Weigert Creek's 693.5 °C-days against the WCT requirement, and the FDIS and FISS spot-temperature columns
  (`water_temp_c`, `temperature_c`) against `scripts/` and `R/` today ("parsed here and not used")
- [ ] link: at `origin/main`, grep link's R code, `inst/extdata/configs/` (the `default` configs' README and
  `config.yaml` now state a temperature dependency) and `data-raw/` for temperature, growing-season or
  degree-day inputs ("no code uses temperature"), and read its temperature issue's current plan
- [ ] Evidence: count `data/literature_evidence.csv`'s temperature, air-temperature and degree-day rows by species
  and life stage today; check each sentence of the file's "Evidence" bullet (rows' `metric`, WCT emergence 575 to
  600 thermal units from Thorley et al. 2022, the 800 to 900 degree-day Colorado River cutthroat row) against
  `research/thermal_requirements.md` and the rows; read `thermal_requirements.md`'s claims about this file for
  the reverse direction
- [ ] Zotero and the store: the two memos' items and PDFs and their URLs; the count of items in
  `Fisheries/temperature` from `data/temperature_members.csv` (48 rows, not 47: the first read miscounted; its
  member list changed on 2026-11-28) and the local Zotero database (copied with its `-wal`, read in group
  4733734), and the `temperature` store's document count from the store manifest in the run archive through `cred`
  (read only; `scripts/README.md` says where; unreadable is a verdict); `thermal_requirements.md` says 46 members and
  the 2026-10-15 store log 52 documents, so say what each of the counts is (items, PDFs, store documents)
- [ ] Consumers and words: grep this repository (outside `planning/archive/`) and wet's research and archived plan for
  the file's path and headings, so the rewrite keeps what they cite; read the file once as a stranger would, and list
  each sentence that restates what wet's research files now carry (duplication to cut) and each that says "NGE"
  (the title and the "What NGE holds" heading, and the `research/README.md` row)

## Phase 2: Revise the file

- [ ] Rewrite the header: `**Verified:**` today's date with each source's read date (code at its commit, memos,
  issues, collection, store), `**Issues:**` the cited ones that still matter and #383, `**Produced by:**` the
  repositories and commits read; "NGE" becomes "New Graph" in the title and the "What New Graph holds besides the
  models" heading; the table cell and prose name the Skeena model by what it is ("the Skeena model, code not
  public"), keeping only the two public memo URLs that carry its name
- [ ] Revise each claim Phase 1 marked moved or wrong, and say which version or commit each figure is on ("as of
  `<commit>`", "wet 0.11.0"), every figure taken from wet or a model carrying its own "as of", with the superseded wording deleted rather than annotated; where wet now answers a limit the
  file lists (gap-filling that is not open-loop, station GSDD, small-stream loggers, the whole-station baseline),
  state what the Nechako and Skeena models do, then in a sentence what wet does instead and link wet's research
  file, without restating wet's method or numbers beyond the one or two the reader needs
- [ ] Re-write "What New Graph holds" from the Phase 1 counts: observed data, evidence rows, the Zotero collection and
  the store, the external layers (obtained or still not), and link's state
- [ ] Keep the file at or under the research-file limits (`research_check.sh`: prose words, no issue-headed section,
  a date in the last 60 days) and keep its plain-language order: what the models do, what they can and cannot do,
  re-running, what is held
- [ ] `research/README.md`: edit the row for the file to say what it covers today (the model repositories now public
  or not, what it says of gap-filling and unmonitored segments given wet's station fill, the re-run state, the
  data and evidence held), a one-line edit

## Phase 3: Verify

- [ ] `research_check.sh research/stream_temperature.md` prints a line ending `OK` (today `FLAG age`) and
  `research_check.sh --added origin/main research/stream_temperature.md` prints nothing, both on the committed file
- [ ] `grep -n "NGE" research/stream_temperature.md research/README.md` finds nothing in the file or in its row
  (other rows are not this issue's); `grep -n "skeena-stream-temp" research/stream_temperature.md` finds only the two
  public memo URLs; `grep -nE "/Users|~/|/home/|localhost" research/stream_temperature.md` finds nothing; and
  soul's `private_refs.sh` on the branch's diff reports nothing (its usage is in its header)
- [ ] Every figure taken from wet or a model carries an "as of" phrase: a grep of the file's figure lines against the
  claim table, listing any without one
- [ ] A claim table in `findings.md`: every sentence the file changed or kept, with its verdict and the source read
  (the file's counts and quantifiers walked one by one: "three repos", "30–60×", "47 items", "306 stations",
  "none of the three code bases")
- [ ] Every cross-reference resolves: each `repo#N` in the file returns, through `gh issue view`, the state the file
  implies; each `https` URL and DOI ends in a final 200 through `curl -IL`; each file or heading another research
  file, `research/README.md` or wet's files cite is still there in the file as revised
- [ ] At the PR, `git merge-base` and a merge of `origin/main`: four other moves list `research/README.md`, so the
  one-row edit is checked for conflict

## Open decisions

- Whether the file keeps verdict wording about the Nechako and Skeena models ("overstates", "thrown away", "the
  cheapest improvement", "Validation: none"), or states only what each code and memo does and does not contain. An
  archived plan in wet for its own network-model file records that public text on this subject was to follow the
  owner's rules (one team, offer and need, the models cited by their public memos without a verdict) and waits for
  the owner's word. This plan states what the sources hold either way, without the verdicts' adjectives, and
  asks the owner to confirm before the Phase 2 rewrite of those four passages.

## Validation

- [ ] Tests pass (none touch the file; `devtools::test()` is not needed for a prose-only change, and none is run)
- [ ] `/code-check` clean (once over the branch with `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion, then `/gh-pr-push`, the PR body carrying `Closes #383`
