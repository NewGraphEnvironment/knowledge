# Task: Backlog move 30: research files folded, the last PR (#344)

Backlog move 30 in `planning/backlog.md` (batch 43). `research/bull_trout_life_history.md` and
`research/grayling_life_history.md` each read as one statement of what the literature says, under the research-file
check's limits, every quote still verbatim. Members: #264 (bull trout, 8,745 prose words) and #292 (grayling,
12,690). The last of #272's three PRs; moves 29 (#343, PR #364) and 31 (#342, PR #356) have merged.

## Decided at the gate

No plan gate in this pane: drafted and parked for the coordinator's plan gate (2026-12-05). Nothing below was
approved by the owner except what is under "Decided before this plan".

Decided before this plan: three PRs, this the last (#272's plan, 2026-11-28); every quote that stays stays verbatim and
the prose around it shortens; `research/bull_trout_life_history.md` keeps the heading of `research/habitat_literature.md`
it cites ("Bull trout: what the literature does and does not give", which move 31 kept).

## Open decisions

1. **The quotes alone are over the limit, so the issues' acceptance cannot hold as written.** The research-file check
   counts every word on a line outside fences that does not open with `|`; each passage is one `> "…" (key, p. N)` line,
   so the `>` mark and the citation count too. Measured 2026-12-05: `research/bull_trout_life_history.md` has 4,754
   words on its 170 quote lines and `research/grayling_life_history.md` 6,944 on 244, against 3,000 per file. "Every
   quote kept verbatim, the prose around them shortened, one file each under the limit" cannot be met. Options:
   - **(a) Split each file by topic, every quote kept whole** (recommended). Bull trout into three files, grayling
     into four, each under 3,000 words with room for its own head, "Not settled" and "How the quotes are checked"
     (the split map is in `findings.md`; per-file quote lines 1,138 to 2,084 words for bull trout, 1,632 to 1,880 for
     grayling). Departs from #264's and #292's "one topic statement" per file (one per new file) and from "keep the file
     name"; changes `QUOTED_DEFAULT` in `scripts/0280-literature-verify.R`, the README rows and each citer's wording
     (not only its path).
   - **(b) Keep one file each and drop passages** until quote lines plus a short statement are under 3,000: about half
     of the bull trout passages and two thirds of the grayling's go (about 85 of each file's 170 and 244 kept, at the current 28 words a line), each a
     claim the file no longer carries (git keeps them). Departs from #264's "the fold shortens the prose around them, not
     the quotes".
   - **(d) Trim each passage to its load-bearing fragment, still verbatim** (at least 4 word tokens each): keeps every
     claim, but alone it is not enough (about 3,060 words on quote lines for bull trout at 12 words a passage, before any
     prose) so it combines with (a) or (b). Departs from the same line of #264.
   - Rejected, so no one reaches for them: moving quotes into table rows (the check skips `|` lines, and `0280` still
     parses them), into fenced blocks (the check skips them and `0280` cannot see them), or into a subdirectory (the
     default glob `research/*.md` does not reach it). Each defeats the check, not the log.
   - Leaving the files flagged is not an option: it does not meet "under the research-file check's limits" and the next
     backlog pass re-files it.
   The plan builds (a) with no trimming unless the answer says otherwise.

## Phase 1: Measure before editing

- [ ] Before building: `bash "$T/skills/_shared/members_check.sh" <origin> 344 344-backlog-move-30-research-files-folded-th --batch 43` (the shared skills tree's script); on any line but `FREE`, build nothing of this batch and write the line under `## Open decisions`
- [ ] Read the owner's answer to open decision 1 in the issue body's last `### Answered at the plan gate` subsection (the plan gate has not run when this was written, and the issue body's "Nothing left to decide" was written before the quotes were measured), record it under "Decided at the gate" and take the item out of `## Open decisions`; the split map and which passages go are the plan's to decide, not asked
- [ ] The shared `research_check.sh` over both files on `main`: record words, sections and `verified` date in `findings.md` (2026-12-05: `words=8745 sections=0 verified=2026-11-16`, `words=12690 sections=0 verified=2026-11-26`)
- [ ] The baseline for the quote check is the committed `scripts/logs/habitat/20261205_literature_verify_research.csv` (bull trout 168 `verified_text` and 2 `verified_ocr`; grayling 218 and 27): every passage a new file holds must appear in it verbatim. Do not rerun `0280` here: a same-day run overwrites that tracked log; the real run is Phase 5's
- [ ] List each citer of each file and of the section names inside them (grep `research/`, `scripts/`, `R/`, `tests/`, `data-raw/`, `NEWS.md`, `CLAUDE.md`) in `findings.md`

## Phase 2: #264, `research/bull_trout_life_history.md`

- [ ] Fold per the answer to open decision 1 (three files under (a)), each with its own `**Verified:**` line and no `**Issues:**` history, no heading naming `#N`, its own "Not settled" and "How the quotes are checked": the answer first (today's "In brief"), then what it rests on, then its limits; delete superseded runs and the order the work was done in; no section named for an issue
- [ ] Every passage that stays is copied verbatim with its `(key, p. N)`; none reworded, none merged; the prose around it shortens
- [ ] Put the sentence that names `research/habitat_literature.md`'s heading, and the pointers to `bt_spawning.md`, `thermal_requirements.md`, `bull_trout_tuned.md`
- [ ] Research-file check on the result: under 3,000 words (or each split file), under 3 issue-headed sections, a `**Verified:**` date of the day the quotes were rechecked

## Phase 3: #292, `research/grayling_life_history.md`

- [ ] Before building: the member re-check as in Phase 1, with `--skip` for any member the gate settled
- [ ] Same fold as Phase 2 for grayling (four files under (a)); keep what `research/grayling_habitat.md` cites (lines 20, 308, 314 name this file)
- [ ] Research-file check on the result

## Phase 4: Citers and the README (the wording edits land in the same commit as each split, so no pointer is stale mid-branch)

- [ ] `research/README.md`: each row says what its folded file (or each split file) now covers
- [ ] Each citer gets a per-topic pointer, not only a new path: `research/habitat_literature.md` (lines 17 and 153, "life history ... is `bull_trout_life_history.md`"), `research/bt_spawning.md` (line 32), `research/grayling_habitat.md` (lines 6, 20 to 22 "that file sets the studies out", 308 and 314 "both in `research/grayling_life_history.md`"); and `QUOTED_DEFAULT` in `scripts/0280-literature-verify.R` for every new file. `.Rbuildignore` already ignores `research/` and `_pkgdown.yml` lists none, so neither changes. The committed `scripts/logs/habitat/*_literature_verify_research.csv` and `planning/archive/` name the old paths as history and stay
- [ ] The file holding the sentence that names `research/habitat_literature.md`'s heading ("Bull trout: what the literature does and does not give") is the one that carries the forms and redd material that heading points to
- [ ] `planning/backlog.md`: nothing here; the tick is owed at the end

## Phase 5: Quote check and review

- [ ] `scripts/0280-literature-verify.R` over the folded files: every quote `ok`, none with a fragment, quotation mark or markup failure; compare its passage count with Phase 1's and account for each passage dropped (the log, and `findings.md`)
- [ ] `research_check.sh` over every touched file: no `FLAG`
- [ ] `/code-check branch` over the diff; one citation sweep over both files' kept quotes against their PDF pages for the claim each carries (the gate proves words, not meaning)
- [ ] `/planning-archive`, then `/gh-pr-push` with `Closes #264`, `Closes #292` and `Closes #344` outside any code span

## Owed at the end (reported, done after merge)

- [ ] Mark move 30 done in `planning/backlog.md` by hand once the PR merges, with its link

## Validation

- [ ] Tests pass (`devtools::test()` for `test-literature.R`; no test reads these two files)
- [ ] `/code-check` clean (once over the branch with `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion
- [ ] `research_check.sh` and `scripts/0280-literature-verify.R` agree with the sections above
