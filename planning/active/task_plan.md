# Task: Backlog move 32: the workbook second source (#345)

**If we do it:** each Fish Data Submission workbook site × species × date is classed against bcfishobs (in the FDIS
export, in bcfishobs only, or new), so the workbook years and methods the export lacks bring their catch, effort and
fished span. **If we never do:** those records join bcfishobs as presence only, with no count, effort or span.

Backlog move 32: batch 45, #346 (the workbook effort read) then #333 (the workbook second source beside bcfishobs), and
batch 51, #359 (`research/grayling_habitat.md` folded, after #346 rewrites its workbook-effort sentences). One phase
per batch member, one PR. It waits on move 30 (#344), whose folds edit `research/README.md`, which batch 51 also edits
(the owner's word, 2026-12-06); moves 23 (#307) and 29 (#343) have merged.

## Decided at the gate

No plan gate in this pane: this park was drafted for the coordinator's plan gate (dispatched on the owner's yes) and
was reviewed before the baseline (`review-plan.md`). Mechanism decisions made while planning, each with its reason
(mechanism is the plan's to decide):

- **Phase 3 after move 30.** Phases 1 and 2 build at once; Phase 3 and the PR wait until #344 has merged and `main` is
  merged in (the owner, at the resume, 2026-12-06).
- **One shared method reading.** `0250`'s script-local `method_of()` moves into the package as `knw_fiss_method()`
  (its own file, exported, in `_pkgdown.yml` in Phase 1), and `0250` and `knw_fiss_visits()` both call it, as #346 asks
  ("one shared function, not a second list"). `0250`'s `is_ef()` (its FDIS-dedupe test, which counts boat
  electrofishing as electrofishing) stays in `0250`: it is a test on the reading, not a second list of labels.
  `knw_fiss_visits()` reads effort from rows whose reading is exactly `"electrofishing"` (boat by gate answer 1: presence-only), and
  keys effort by site × method, so boat seconds can never sum with backpack seconds at one site. The new export runs over
  five groups' workbooks, which meets "code that has run on two regions".
- **A pass's seconds once.** The seconds key is site × `method_number` × pass, summed over passes; a pass whose rows
  disagree on seconds is counted and reads no seconds (never summed as two passes). The binding of every group's Step 2
  rows repeats a report parsed in two groups, so the read takes distinct rows ignoring the group, and that repeat is
  counted on its own. Phase 1 measures all three before the code is fixed.
- **The FDIS matcher keeps its signature.** `knw_bcfishobs_match()` keys on the FDIS collection id; the workbook match is
  a second exported function in its own file, `knw_bcfishobs_match_workbook()`, so `0310` and
  `data-raw/fdis_downstream_end_check.R` are untouched. The `fshclctn_id` parsing (`R/bcfishobs_match.R:46-47`) moves to
  an internal helper both call. The matching core is an internal function taking data frames, tested on fixtures with no
  database. (Past the backlog's Touches: `R/fiss_method.R`, `R/bcfishobs_match_workbook.R`, their tests and two new
  `data-raw/` scripts.)
- **`0250` writes the classing input.** Class 1 needs `0250`'s `in_fdis` judgement, and the rows it drops never reach
  `data/fiss_evidence.csv`; the site's date and UTM are parsed only in `0250`. So `0250` writes one more tracked table,
  `data/fiss_site_species.csv`: one row per workbook site × species × method, for every species (not only the ones with
  a size-class group), with `site_key`, `report_id`, `wsg`, the Step 1 date, the Step 2 `date_in` and `date_out`, UTM,
  `placeable`, `species_code`, `method`, the fish counted and `in_fdis`. The class script reads it, with no copy of
  `0250`'s logic. `inst/NOTICE.md`'s `data/fiss_*.csv` line covers it.
- **The classes, by collection.** Every bcfishobs record of the 84 workbook reports is FDIS-keyed (19,671 records on the
  database's current snapshot), so a record matched to a workbook unit is split by its collection: class 1, matched and
  its collection in the export (repeat copies in `data/fdis_repeat_surveys.csv` included); class 2, matched and its
  collection not in the export; class 3, no match. A fourth, counted bucket, `unmatchable`, holds the units with no date,
  no placeable UTM or no Step 1 site, each with its reason. Classes are cross-tabulated against `0250`'s `in_fdis`, and
  "in the export, not in bcfishobs" gets its own row.
- **The unit is site × species × date** (#333's), carrying the list of methods; a unit is class 1 when any of its rows
  is. A per-method breakdown is labelled as not additive, and the non-electrofishing rows at class-1 units, which do add
  catch, are counted on their own. Blank-method rows merge into their unit.
- **The match tolerances by a sensitivity table**, not by an owner question: the key is the record's EcoCat report
  (`acat_report_url`), species and date within a distance; the table runs 0 and ± 1 day (± 1 for trap sets, from
  Step 2's dates), 50, 100 and 250 m, and exact species against char pooled (BT/DV and their hybrids). The default is the
  same date, 100 m and exact species; the owner is asked only if the class counts move materially across the table.
  The distances are measured on report-keyed matches first.
- **No evidence rebuild.** The fixed effort read changes what the next `0310` writes (and the evidence recipe moves
  with every commit anyway, since it names the knowledge commit and hashes the Step 2 CSVs); the rebuild rides move 8's
  retune (batch 46), as #345's body says. `0320` reads no workbook table today, so no published number moves here.
- **Pinned installs stay.** `check_pkg_stale.sh` lists link 0.78.1, fresh 0.57.1 and wet 0.4.39 behind their releases;
  they are held at the published build's versions for its reproductions, and this move installs nothing.
- **The sibling defect is filed, not fixed.** `knw_fiss_nfc()`'s `total_ef_secs` and `total_ef_len_m`
  (`R/fiss_nfc.R:67-68`) sum every Step 2 row too, into the tracked site tables; fixing it reruns `0220` on the
  workbooks, so it goes to its own issue naming move 32 (#345's split rule).

### Answered at the plan gate (the owner, #345's body, 2026-12-06)

1. **Boat electrofishing's effort:** presence-only (`scores = FALSE`), its count reported by group.
2. **What the class table holds:** the tracked row-level table `data/fiss_bcfishobs_class.csv`, as recommended (with
   its `inst/NOTICE.md` row under OGL-BC).
3. **Which bcfishobs the class-3 rate is read against:** a fresh load into a schema of its own (`bcfishobs_<yyyymmdd>`),
   filed as its own issue naming move 32, with a table argument on `knw_bcfishobs_match()`; no crate entry needed. So
   this PR gives the matchers a `table` argument (default `bcfishobs.observations`) and reads the class-3 rate on the
   current snapshot, stated with its count and newest real date; the filed issue loads the fresh schema and rereads
   class 3 through that argument.

### Decided in Phase 2 (the owner, 2026-12-06)

4. **The match tolerance:** the same day and 100 m, exact species (asked because the class-3 count moved across the
   sensitivity table: 4,338 rows at 50 m, 3,505 at 100 m, 2,934 at ±1 day and 250 m, of 26,493 placeable dated
   rows, counting rows with a label read as no code as unmatched; these were site × species × method rows, though the
   question said units: on units, the script's table, class 3
   is 3,755, 2,953 and 2,423 of 25,579 matchable, 15 %, 11.5 % and 9.5 %). The full table goes in the log and `research/fdis_export.md`, so the spread is stated beside the rate.

## Phase 0: start conditions

- [x] At the resume (2026-12-06) #344 (move 30) was a parked plan, unmerged; the owner's word then: build Phases 1 and 2
  now (they edit neither `research/README.md` nor the pointer lines move 30 rewrites), push them, and hold Phase 3 and
  the PR until #344 has merged.
- [x] Before Phase 3: #344 merged (PR #378, 2026-12-06); `git fetch -q origin && git merge origin/main`; otherwise build nothing of Phase 3.
- [x] Re-read #345's body against this plan, and read the owner's answers in its last `### Answered at the plan gate`
  subsection; record each under "Decided at the gate" and take it out of `## Open decisions` (the heading goes with the
  last one).

## Phase 1: the workbook effort read (batch 45, #346)

- [x] Before building: `bash "$T/skills/_shared/members_check.sh" <origin> 345 <branch> --batch 45` (T from
  `soul_published_tree`); on a non-zero exit or any line but `FREE`, build nothing of this batch, write the line under
  `## Open decisions` and stop.
- [x] Copy `data/fdis/build/{sites,fish}.rds` from the main checkout and hold their md5s to the published run's
  evidence ledger or receipt (as `data-raw/fdis_downstream_end_check.R:16-17` does); rerun `0250` unchanged
  (`PGSERVICE` pointing at the database's host) as the baseline: its four outputs must be byte-identical (#281 did so).
  If only placement columns differ, the database differs, not the code.
- [x] `R/fiss_method.R`: `knw_fiss_method()`, roxygen with a runnable example, `_pkgdown.yml` entry;
  `tests/testthat/test-fiss_method.R` pins a fixed label → reading table over every distinct label in the tracked Step 2
  and Step 3 CSVs (`EF`, `electrofishing`, `Electrofishing`, `boat electrofishing`, `MT`, `Minnow trapping`, `SN`,
  `TN`, `trap net`, `RS`, `VO`, `method unknown`, blank, `NA`, …), written out in the test so it runs in CI.
- [x] `scripts/0250-fiss-evidence.R` calls `knw_fiss_method()`; rerun `0250`: byte-identical again.
- [x] Measure before the seconds fix: Step 2 electrofishing rows per site × `method_number` × pass; site × pass with two
  different seconds; rows with no pass number; reports parsed in two groups; write to `findings.md`.
- [x] `knw_fiss_visits()`: effort from every row whose reading is `"electrofishing"` (boat stays presence-only, gate answer 1), keyed by
  site × method; each pass's seconds once, summed over passes; conflicting passes read no seconds; area stays the first
  pass's length × width; roxygen updated (`man/` by `devtools::document()`).
- [x] `tests/testthat/test-fiss_visits.R`: spelled-out `electrofishing` reads effort; species rows repeating one pass's
  seconds count once; two passes sum; a missing pass number; a boat row that stays presence-only (gate answer 1); two `method_number`s; one report bound from two groups; the existing 550 s fixture holds. Restore each
  defect and watch its test fail.
- [x] `data-raw/fiss_visits_effort_check.R` (new; `data-raw/README.md` row): sites and species rows that score under the
  old read (the function at the branch point, by `git show`) and the new, by group and method, seconds before and after;
  it stops unless site 58721:179 reads 1,936 s, site 17042:72 reads 327 s (from 1,962), every newly scoring row is
  `electrofishing`, no site's seconds rise except sites read for the first time, and the total equals a distinct
  site × pass sum taken straight from the CSVs. Log `scripts/logs/fdis/<yyyymmdd>_fiss_visits_effort.txt`. Tracked
  inputs only, no database.
- [x] File the `knw_fiss_nfc()` sibling as its own issue naming move 32: #381.
- [x] Rerun `data-raw/grayling_workbook_use.R` for `data/gr_use_workbook.csv` (and its log under
  `scripts/logs/habitat/`): copy the published evidence (`visits_link`, `visits_species`, `walks`) into
  `data/fdis/derived/` first, md5s held to `thresholds.csv`'s `evidence_md5`, on the database holding the published run
  and flow load; fix the script header's #346 sentences; revise the numbers `research/grayling_habitat.md` quotes.
- [x] `research/fdis_export.md`: the passes paragraph's "the workbook passes stay summed (#333)" replaced by the fixed
  read, and that the published evidence predates it (rebuilt with move 8's retune).
- [x] `NEWS.md` bullet.

## Phase 2: workbook records classed against bcfishobs (batch 45, #333)

- [x] Before building: the same member re-check as Phase 1 (`--batch 45`).
- [x] Measure first, on report-keyed matches: workbook-site-to-record distances; how many units each date and species
  rule takes; the sensitivity table; settle the default in `findings.md` (ask the owner only if the counts move
  materially).
- [x] `0250` writes `data/fiss_site_species.csv` (decided above); rerun `0250`: the four existing outputs byte-identical,
  the new one written.
- [x] `R/bcfishobs_match.R`: the `fshclctn_id` parsing to an internal helper, `knw_bcfishobs_match()` unchanged in
  signature and result.
- [x] `R/bcfishobs_match_workbook.R`: `knw_bcfishobs_match_workbook()`, reading `bcfishobs.observations` and classing
  each unit (1, 2, 3, `unmatchable`), a record matched to two units flagged as `knw_bcfishobs_match()` flags `many`;
  `tests/testthat/test-bcfishobs_match_workbook.R` on the internal core, with fixtures for each class, an undated unit,
  an unplaced unit, a two-method unit and a pooled char code.
- [x] `data-raw/workbook_bcfishobs_class.R` (new; `data-raw/README.md` row): counts per class by year and species
  (per method, labelled not additive), the `in_fdis` cross-tab, the sensitivity table and the snapshot's count and newest
  date; it stops unless units and `n_caught` over the classes and `unmatchable` equal those of `fiss_site_species.csv`,
  every class-1 record's collection is in the export, and the `in_fdis` agreement falls inside a band stated in the
  script before the run. Log `scripts/logs/fdis/<yyyymmdd>_workbook_bcfishobs_class.txt`; the table gate answer 2
  names.
- [x] The class-3 rate against the current snapshot (gate answer 3), stated with that snapshot's count and newest date.
- [x] `research/fdis_export.md`, "The submission workbooks": the classes and counts, the effort read, the "no workbook
  postdates 2020" sentence re-verified; header `**Verified:**`, `**Issues:**` (#345, #346, #333) and `**Produced by:**`
  (the new scripts and logs).
- [x] `NAMESPACE`, `_pkgdown.yml` (`knw_bcfishobs_match_workbook`), `scripts/README.md` (`0250`'s new output),
  `CLAUDE.md` (the new tracked table(s) in the `data/` root list), `inst/NOTICE.md` (gate answer 2's table),
  `NEWS.md`.

## Phase 3: `research/grayling_habitat.md` folded (batch 51, #359)

- [x] Before building: `bash "$T/skills/_shared/members_check.sh" <origin> 345 <branch> --batch 51`; the same stop rule.
- [x] Fold the file into one topic statement under the research-file check's limits (3,000 prose words; 4,793 words
  today with Phase 1's edits still to come), leading with what is now known, keeping its path and every heading
  `research/README.md`, `research/baseline_anchoring.md`, `CLAUDE.md`, `data-raw/README.md`, `inst/NOTICE.md` and
  `NEWS.md` cite (grep each before and after); header `**Produced by:**` carries the reruns.
- [x] `research/README.md`'s row says what the file now covers.
- [x] `research_check.sh` passes on `research/grayling_habitat.md` and `research/fdis_export.md`.

## Owed at the end (reported, done after merge)

- [ ] The evidence rebuild on the fixed effort read rides move 8's retune (batch 46): mark it in #177's body by hand
  once this PR merges.

## Validation

- [x] Tests pass (`devtools::test()`, `NOT_CRAN=true` for single-file reruns)
- [x] `lintr` per file, linter and line against a worktree of `origin/main`: no new lint
- [x] `devtools::document()` and `pkgdown::check_pkgdown()` clean
- [x] `/code-check branch` clean (three-round floor): Phases 1 and 2, five rounds, ended by enumeration; Phase 3 needs its own round
- [ ] The public sweep over the branch's tracked files and commit messages: no host, machine or service names in the new
  logs, research files, NEWS or the PR body
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive`, then `/gh-pr-push` (`Closes #346`, `Closes #333`, `Closes #359`, `Closes #345`)

How each change is proved: the method move by a pinned label table and `0250`'s byte-identical reruns; the effort fix
by tests that fail with each defect restored and by the effort check's stops on #346's two examples and a direct
site × pass sum; the classes by fixture tests on the core and by totals across the classes and `unmatchable` that must
equal the input's, with class 1 held to the export's collections; the fold by `research_check.sh` and a grep of every
citing heading.
