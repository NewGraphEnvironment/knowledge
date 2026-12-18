# Task: Backlog move 51: research/chinook_stream_size.md and research/thermal_requirements.md re-verified (#451)

Move 51 of `planning/backlog.md`: one phase per batch, one pull request. Batch 70 is one read of each file's sources:
`research/chinook_stream_size.md` (#432) and `research/thermal_requirements.md` (#433), each given a current
`**Verified:**` date and its `research/README.md` row, so a reader can rely on them and the research-file check
stops flagging them. No open move edits either file. Pull request #457 (move 27, open) edits `research/README.md`
(other rows), so the two rows are edited narrowly and the later merge brings `main` in.

**Touches:** `research/chinook_stream_size.md`, `research/thermal_requirements.md`, their two rows of `research/README.md`.
Nothing under `scripts/`, `data/` or `R/` changes: this is a re-read, and a statement that the sources no longer
support is revised in the file, not fixed in code.

## Decided at the gate

No plan gate in this pane (a headless-style coordinator park): the plan was drafted from the code as of 2026-12-18 and
reviewed before the baseline (`review-plan.md`).

- A re-verification revises statements in place and deletes what it supersedes (`planning.md`, "One topic file,
  revised in place"); no dated sibling, no section per issue.
- A statement of the frozen v2 build and a statement that holds now are labelled as such in the file (#432 asks for it).
- Mechanism (decided here, no owner fork): both files are re-read by hand against the files and tables they name; no
  script is edited and no table regenerated. A figure that only a rerun can refresh is labelled with the build it
  holds for, and an owed rerun is filed as its own issue, not done in this pull request.
- The Verified date is the day each file's last statement is checked, UTC date of that commit.

## Phase 1: Batch 70, both files re-verified

- [ ] Before building: `bash "$T/skills/_shared/members_check.sh" origin 451 451-backlog-move-51-research-chinook-stream --batch 70` (T from `soul_published_tree`); anything but `FREE #432` and `FREE #433` stops the batch.

### 1a. `research/chinook_stream_size.md` (#432)

- [ ] Header: `**Verified:**`, `**Issues:**` and `**Produced by:**` lines say what holds now. Check that each path and log it names exists (`scripts/0294-ch-mad-build.R`, `scripts/sql/ch_dist_large.sql`, the `20261015_` and `20261017_` logs, `scripts/0295-ch-mad-use.R`, `data/ch_mad_use.csv`, the #52 archive folder). Say 0294 now selects chinook's rows from the evidence build (`scripts/0310`, #57), reads `data/fdis/derived/{visits_link,visits_species,walks}.csv`. List the ledgers with `ls scripts/logs/habitat | grep ch_mad_build` before naming any: there are four (`20261015_`, `20261017_`, `20261022_`, `20261205_`), and the 2026-12-05 one is from the rewritten script on the published build (`visits_in` 45,529 against 40,552 on 2026-10-22). Rewrite the stale sentence "a rebuild on the current `fresh_default` is part of #57" (#57 is done), and name the "In and dropped" figures (53,018 visits, 21,325 kept, 106 WSGs, 3 CH dropped) as the 2026-10 build's, before #35 and before #57, or replace them from the 2026-12-05 ledger.
- [ ] State which numbers are of the frozen v2 build: `0295` and `data/ch_mad_use.csv` (written 2026-10-17, from the v2 visit table: `0299 PULL=TRUE VERSION=v2`) and everything in "Short answer", "Data", "Results" and "Sensitivities" (the 19,085-visit, 978-CH, 102-WSG and 7,319-visit populations). Compare each headline count with `data/ch_mad_use.csv` and the 2026-10-17 `ch_mad_use.txt` log (read, no rerun); where the file and the log disagree, the file takes the log's value. Name where a number has no table behind it today.
- [ ] Re-read "What it means for link's CH bounds" against what holds now: link's `default` `rear_mad_min` 0.28 and `rear_mad_max` 100 (evidence data rows 118, 119) and Woll 2015's 0.5 (row 412) are still the rows' values (read `data/literature_evidence.csv`, data row N is file line N + 1); the published chinook rearing rule's values, its range and its build are read from `data/thresholds.csv`, `data/thresholds_groups.csv` and `research/tuning/chinook_rearing.md` (the minimal network's promotion, 2026-11-13, replaced the rule #54 tuned); the sentence "link's CH MAD bounds act in no group today (all 188 size streams by channel width)" is checked against link's `default` at the version the thresholds table names (`data/thresholds.csv` carries a link version per row; `../link` checked out at that tag, `link::lnk_config("default")`, read-only). `research/tuning/chinook_rearing.md` says `default` sizes streams by width of 1.5 m or more and `default_tuned` by MAD 0.28 or more, so the claim is probably true of `default` only: revise it with the config it holds for and the version, or remove it. The "188" has no source named: derive it or drop it. The "#54 tuned one" pointer moves to the generated page and names that rule as the published one.
- [ ] Re-read "Limits" and the window-flow sentence against `research/chinook_window_flow.md` (#226, 2026-11-22) and `research/minimal_network_tuning.md`; link's move onto wet's flow is checked against the `default_tuned` status in CLAUDE.md and `research/modelled_discharge.md`, and the sentence says what holds today.
- [ ] Status line, "Produced by" and the opening populations carry the build each belongs to (v2 evidence, link 0.66.0 `fresh_default_20261017`, as `CLAUDE.md` says for #92's), so no sentence reads as holding for the published minimal network. A rerun on the published evidence is filed as its own issue only if the file's own claim needs it (not done here).
- [ ] Give the file a current `**Verified:**` date and `research/README.md`'s `chinook_stream_size.md` row what it covers today (including that its counts are of v2, and where the published rule lives).
- [ ] Check the file's length (under the research-file limit) and that every figure it quotes was checked, or is labelled as v2's.

### 1b. `research/thermal_requirements.md` (#433)

- [ ] Count the rows of `data/literature_evidence.csv` whose `variable` is `temperature`, `air_temperature`, `degree_days` or `fish_length` now (at 2026-12-18: 296, of 1,304 rows; at the 2026-10-15 revision 295 of 1,145) and name the one row added since (compare the two by row key, `species_code`, `life_stage`, `variable`, `parameter`, `bound`, `citation_key`, `page` and `value_*`, never by count: a net +1 hides a re-code or a removal; `git show fda8d704d:data/literature_evidence.csv` is the old table), with its `variable`, species, source and the commit that added it, and every re-coded row (notes, regions, from the 2026-12-05 pass) whose change bears on a statement in the file. Revise the header's row ranges (rows 511 onward #38's, 1071 onward #40's, 1103 onward #47's, 1137 onward #48's) to the table as it stands: the last such row is data row 1151.
- [ ] Re-read the `Fisheries/temperature` collection against `data/temperature_members.csv` (48 data rows, 49 lines; the file names 46 members) and `data/temperature_additions.csv` (15 data rows, 16 lines; the file names 8 + 7 works): `5871082a0` (#273, 2026-11-28) changed the member lists, so the counts and the member statement are re-derived, not copied.
- [ ] Re-read the `temperature` store's contents against the bucket manifest (`cred:::.crd_manifest_read("s3://fresh-bc/rag/")`, read-only) and the latest `0280` log, `scripts/logs/habitat/20261215_literature_verify.csv` (its `_research` log has no row for this file), replacing the 2026-10-15 log named in the header. The log's counts of these variables' rows and its verdict are quoted as it holds.
- [ ] Walk every statement in "Status" and each species section to the rows it rests on (`knw_literature_read()` per species and variable), saying the data row numbers; revise any "every cell has a value or a `none` row" and "no source found" claim against the table as it stands; the file is a verdict on the rows, so a row added or re-coded since 2026-10-15 (EFN flow-sensitivity classes, DFO threat metrics, the #122 re-key) is checked for whether it bears on a temperature claim. Where a statement names a downstream need (the "what the consumers should use" section; the link and wet issues it names are closed, read with `gh`), the section says what was delivered for the published build, never advice for open work.
- [ ] Quote check, decided here (the review's fork; mechanism, stays in `research/`): `scripts/0280-literature-verify.R` accepts a quote in a research file only as `"<passage>" (<citekey>, p. N)`, and `thermal_requirements.md` is not in its `QUOTED_DEFAULT`, so `QUOTED=research/thermal_requirements.md` fails on its first run on `quote_mark_outside_passage`. Rewrite the file's roughly ten bare quotes (e.g. "in some years", "relatively uninformative", "not dependent on fish size", "exceeded 22°C for even short periods", "across the logger deployment", "the median value between 7DADM and MWAT") into that form, or take them out of quotation marks, each checked against the evidence row's `quote` column; run `QUOTED=research/thermal_requirements.md` with the cut copies of the two tables (`EVIDENCE=`, `REGISTRY=`) and `LOG=<scratch>` and record its verdict in `progress.md`. Do not edit `scripts/0280-literature-verify.R`: file adding the file to `QUOTED_DEFAULT` as its own issue and name it in the pull request body.
- [ ] Give the file a current `**Verified:**` date and `research/README.md`'s `thermal_requirements.md` row what it covers today.

### 1c. Both files

- [ ] Claim-by-source table in `progress.md` (statement, source, value read, match or revised) for every figure, row number, path and date each file states; the PR body links it.
- [ ] `git grep -n "20261015_\|archive/2026-10" research/chinook_stream_size.md research/thermal_requirements.md` returns only paths that exist (`ls` each).
- [ ] Give each file its `**Verified:**` date last, after the final edit, then run soul's `research_check.sh` on both (`$T/skills/_shared/research_check.sh`, from the published tree; the age limit is 60 days, the word limit 3,000 prose words outside tables, `RESEARCH_NOW` set to the day) and confirm neither is flagged; cut what no reader needs where a length flag appears.
- [ ] Scope guard: `git diff --stat origin/main` lists only the two research files, `research/README.md` (their two rows, edited in place) and the `planning/` files; the two issue bodies are also edited (outside "Touches": each of #432 and #433 gets a line saying the file was re-verified, on what date). Do not run `0294`, `0295`, `0299` or any script that writes `data/`. The open move-27 pull request also edits `research/README.md`, so edit only the two rows and `git merge origin/main` before the pull request.
- [ ] `/code-check branch` over the diff (three rounds as the floor; each claim in the two files read against its source). No test suite is run for these files: only the research-file checks above.

## Owed at the end (reported, done after merge)

- [ ] Mark #432 and #433 done by hand once the pull request merges (the pull request body carries `Fixes` for both, so they close at the merge; check the closure).
- [ ] File adding `research/thermal_requirements.md` to `QUOTED_DEFAULT` in `scripts/0280-literature-verify.R` as its own issue, after the quotes are in the checked form.
- [ ] If the re-read finds a number that only a rerun on the published evidence can refresh, file it as its own issue (not in this pull request) and name it in the pull request body.

## Validation

- [ ] Tests pass
- [ ] `/code-check` clean (once over the branch with `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

Verification (checkable): the claim-by-source table has no unmatched row, the `grep` above finds only existing paths, `QUOTED=` passes on the thermal file, `research_check.sh` flags neither file, and the diff stays inside the scope guard. Each statement in each file is read against the table, script or log it names, the file's `**Verified:**`
date is the date of that read, and `research_check.sh` no longer flags either file.
