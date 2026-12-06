# Task: Backlog move 30: research files folded, the last PR (#344)

Backlog move 30 in `planning/backlog.md` (batch 43). `research/bull_trout_life_history.md` and
`research/grayling_life_history.md` each read as one statement of what the literature says, under the research-file
check's limits, every quote still verbatim. Members: #264 (bull trout, 8,745 prose words) and #292 (grayling,
12,690). The last of #272's three PRs; moves 29 (#343, PR #364) and 31 (#342, PR #356) have merged.

## Decided at the gate

Drafted 2026-12-05 and parked; the owner answered the one open decision on 2026-12-06 (below). Nothing else here was
approved by the owner except what is under "Decided before this plan".

Decided before this plan: three PRs, this the last (#272's plan, 2026-11-28); every quote that stays stays verbatim and
the prose around it shortens; `research/bull_trout_life_history.md` keeps the heading of `research/habitat_literature.md`
it cites ("Bull trout: what the literature does and does not give", which move 31 kept).

### Answered at the plan gate, 2026-12-06 (the owner, in the issue body)

1. **The quotes alone are over the limit: (a)**, split each file by topic, every quote kept whole. Decided here, as
   mechanism: the number of files and the split map. The check's whole-line count (quote lines 4,754 and 6,969 words)
   and the lumpy sections need four bull trout files and six grayling files, none with a passage trimmed or dropped:
   a three-way bull trout and a four-way grayling split each left one file hundreds of words over, and the grayling
   spawning section (2,845 words) is cut at the place its sites and homing begin. Map in `findings.md`.

## Phase 1: Measure before editing

- [x] Before building: `bash "$T/skills/_shared/members_check.sh" <origin> 344 344-backlog-move-30-research-files-folded-th --batch 43` (the shared skills tree's script); on any line but `FREE`, build nothing of this batch and write the line under `## Open decisions`
- [x] Read the owner's answer to open decision 1 in the issue body's last `### Answered at the plan gate` subsection (the plan gate has not run when this was written, and the issue body's "Nothing left to decide" was written before the quotes were measured), record it under "Decided at the gate" and take the item out of `## Open decisions`; the split map and which passages go are the plan's to decide, not asked
- [x] The shared `research_check.sh` over both files on `main`: record words, sections and `verified` date in `findings.md` (2026-12-05: `words=8745 sections=0 verified=2026-11-16`, `words=12690 sections=0 verified=2026-11-26`)
- [x] The baseline for the quote check is the committed `scripts/logs/habitat/20261205_literature_verify_research.csv` (bull trout 168 `verified_text` and 2 `verified_ocr`; grayling 218 and 27): every passage a new file holds must appear in it verbatim. Do not rerun `0280` here: a same-day run overwrites that tracked log; the real run is Phase 5's
- [x] List each citer of each file and of the section names inside them (grep `research/`, `scripts/`, `R/`, `tests/`, `data-raw/`, `NEWS.md`, `CLAUDE.md`) in `findings.md`

## Phase 2: #264, `research/bull_trout_life_history.md`

- [x] Fold per the answer to open decision 1 (four files), each with its own `**Verified:**` line and no `**Issues:**` history, no heading naming `#N`, its own "Not settled" and "How the quotes are checked": the answer first (today's "In brief"), then what it rests on, then its limits; delete superseded runs and the order the work was done in; no section named for an issue
- [x] Every passage that stays is copied verbatim with its `(key, p. N)`; none reworded, none merged; the prose around it shortens
- [x] Put the sentence that names `research/habitat_literature.md`'s heading, and the pointers to `bt_spawning.md`, `thermal_requirements.md`, `bull_trout_tuned.md`
- [x] Research-file check on the result: under 3,000 words (or each split file), under 3 issue-headed sections, a `**Verified:**` date of the day the quotes were rechecked

## Phase 3: #292, `research/grayling_life_history.md`

- [x] Before building: the member re-check as in Phase 1, with `--skip` for any member the gate settled
- [x] Same fold as Phase 2 for grayling (six files); keep what `research/grayling_habitat.md` cites (lines 20, 308, 314 name this file)
- [x] Research-file check on the result

## Phase 4: Citers and the README (the wording edits land in the same commit as each split, so no pointer is stale mid-branch)

- [x] `research/README.md`: each row says what its folded file (or each split file) now covers
- [x] Each citer gets a per-topic pointer, not only a new path: `research/habitat_literature.md` (lines 17 and 153, "life history ... is `bull_trout_life_history.md`"), `research/bt_spawning.md` (line 32), `research/grayling_habitat.md` (lines 6, 20 to 22 "that file sets the studies out", 308 and 314 "both in `research/grayling_life_history.md`"); and `QUOTED_DEFAULT` in `scripts/0280-literature-verify.R` for every new file. `.Rbuildignore` already ignores `research/` and `_pkgdown.yml` lists none, so neither changes. The committed `scripts/logs/habitat/*_literature_verify_research.csv` and `planning/archive/` name the old paths as history and stay
- [x] The file holding the sentence that names `research/habitat_literature.md`'s heading ("Bull trout: what the literature does and does not give") is the one that carries the forms and redd material that heading points to
- [x] `planning/backlog.md`: nothing here; the tick is owed at the end

## Phase 5: Quote check and review

- [x] `scripts/0280-literature-verify.R` over the folded files: every quote `ok`, none with a fragment, quotation mark or markup failure; compare its passage count with Phase 1's and account for each passage dropped (the log, and `findings.md`)
- [x] `research_check.sh` over every touched file: no `FLAG`
- [x] `/code-check branch` over the diff; one citation sweep over both files' kept quotes against their PDF pages for the claim each carries (the gate proves words, not meaning)
- [x] `/planning-archive`, then `/gh-pr-push` with `Closes #264`, `Closes #292` and `Closes #344` outside any code span

## Owed at the end (reported, done after merge)

- [ ] Mark move 30 done in `planning/backlog.md` by hand once the PR merges, with its link

## Validation

- [x] Tests pass (`devtools::test()` for `test-literature.R`; no test reads these two files)
- [x] `/code-check` clean (once over the branch with `/code-check branch`)
- [x] PWF checkboxes match landed work
- [x] `/planning-archive` on completion
- [x] `research_check.sh` and `scripts/0280-literature-verify.R` agree with the sections above
