# Task: Backlog move 43: workbook outputs after move 38: site GeoPackages that reproduce, fish seen and not caught (#405)

**If we do it:** a rerun of `0220` on unchanged workbooks leaves the five site GeoPackages byte-identical, and fish that
were only seen stop counting as fish caught. **If we never do:** every rerun rewrites all five GeoPackages, so each diff
has to be checked by content, and rows like site 51767:8's, 7 rainbow trout "not captured or measured", stay counted as
caught, in the evidence the tuning reads among other tables.

One phase per batch, one pull request (the move's body). Batch 62 is #402 and #403. Move 38 (#394) merged in PR #421,
so its chain and its `n_estimated` rule are on `main`; #277 and #322, which also add to `research/fdis_export.md`, have
no open branch or PR (read 2026-12-15), so nothing runs beside this move on that file.

The Plan review ran before the park (`planning/active/review-plan.md`); its corrections are folded in below. It found
that copying move 38's estimate pattern gives the wrong answer for seen fish in `knw_fiss_nfc()` and in `0250`, so the
mechanism under each decision is now written out, and it reordered the commits around `0220`'s new dirty check.

## Decided at the gate

No plan gate in this pane: a `park review` the coordinator dispatched, gated at the resume (the coordinator's plan
gate, 2026-12-15). Decided in the plan, as mechanism (each with its reason; the owner may overturn any):

- **The date `0220` pins** (#402; the body lists it for the gate, but it is mechanism): `0225`'s rule, per group. The
  stamp is the last commit touching `0220`'s code and tracked inputs: the script, `R/fiss_parse.R`, `R/fiss_nfc.R`,
  `R/fiss_visits.R`, `R/fiss_method.R`, `data/fdis_species_codes.csv` (`0220:223`), `data/fiss_seen_rows.csv`, and
  the group's `fiss_xls_fetch_log.csv`, `fiss_xls_manifest.csv` and `fiss_xls_reports.csv` (`0220:147-151`). Its commit
  date in UTC goes to the one `st_write()` (`0220:362`) as `OGR_CURRENT_DATE`. The stamp and its dirty check sit at the
  top of `0220`, before anything is written, copied from `0225:49-67` (the `git()` helper with `shQuote` and
  `--glob-pathspecs`, the UTC format string). Why: one rule for both scripts, and a date that moves only when what
  builds the file moves. The ignored workbooks carry no stamp; a change to them shows in content, never in the date.
  The seen list is a shared input, so a commit to it moves all five dates together. Consequences: parser work must be
  committed before `0220` will run (a line in `CLAUDE.md` and `scripts/README.md` says so), and any commit to a stamp
  path after the final rerun means rerunning `0220` → commit → `0225` → commit; the branch takes `main` by merge, never
  by rebase, which would rewrite committer dates and so the stamps.
- **`SN` is a seine net**, by the review's read of three reports' Step 2 sheets (19729, 48991, 17043 hold 1,590 of the
  1,733 `SN` rows; their net type "sinking"/"floating", net length 15-75 m and set "bottom"). One probe here did not
  find the cell the review read, so Phase 1 confirms it; if it is not a net, stop and ask before building #403.
- **How the seen rows are found: a tracked list** (the body's "by a list of the rows read or a rule on the comment's
  words"; mechanism, since a rule on the words provably miscounts: 58778:3's grayling row, "1 fish observed, 1 caught"
  under a total of 2, and the false hits "other species were not captured", "no fish caught/observed"). The list is
  `data/fiss_seen_rows.csv`, read row by row from a wide case-insensitive word search of every Step 2 comment (74 rows,
  72 distinct, at 51 sites on 2026-12-15). One line per form row read: report, site, species, method, method number,
  pass, total and comment as the key; `n_seen_in_total` (how many of the total were seen); `n_seen_beyond` and
  `seen_species` (seen fish the comment names beyond the total, and their code); `reading` (a short note). Rows whose
  method is an observation are found by their method (decision 2), not listed. Readings the list cannot settle from the
  comment alone (51793:1's "Observed while electrofishing" on Burbot 1 and Longnose Dace 20; 42618:5's dead fish;
  52789:1's "Observed 2 more RB" under 3; 52772:38's "3 CCG observed" on its own Slimy Sculpin row) go to the owner
  before the step that reads them.
- **The list's matching rules.** A key is matched on squished text, `0250`'s NA set (`"", "NA", "na", "n/a", "N/A",
  "UN", "-"`) and totals compared as numbers, the same in `0220` (raw cells) and `0250` (the CSV). `0220` refuses a line
  of a report it parsed that matches no form row; `0250` applies the list after `own()` (a report parsed in two groups
  repeats its rows) and refuses the same. A line matching k identical form rows carries `n_rows = k` and applies once;
  any other k refuses. A comment copied across a pass's rows (52772:38's "Cell 2- 2 CCG observed" on two MW rows)
  gives `n_seen_beyond` on one line only. `n_seen_beyond` is set only where no observation-method row at the site
  already holds those fish (49110:3's "other three were visual observation" are its WSU `VO` row of 3).
- **One seen reader**: `.knw_fiss_seen(step2, seen)` in `R/fiss_nfc.R` beside `.knw_fiss_estimated()`. `seen` is the
  list as a data frame (the scripts read the CSV and pass it); it returns, aligned to `step2`'s rows, `n_seen` (fish of
  the row's total seen: the list's `n_seen_in_total`, or the whole total where the row's method is an observation) and
  the beyond-total fish as rows of their own (site, species, method, `n_seen`). `knw_fiss_nfc(step2, codes, seen =
  NULL)` and `0250` both read it, and `0220` passes it. Tests in `tests/testthat/test-fiss_seen.R`.
- **`knw_fiss_nfc()` with a seen reading** (the opposite of move 38's estimate rule, which left `caught` alone): a row
  whose whole total was seen is not `caught`; `total_counted` and `total_fish` leave seen fish out, so a site whose only
  fish were seen has `total_fish` 0, `any_caught` FALSE and `species_caught` empty, and becomes `nfc` or not by decision
  4; `fish_seen` is TRUE where the reading names fish seen at the site, FALSE where it names none, and NA when `seen` is
  `NULL` (today's output otherwise unchanged).
- **`0250` with a seen reading**: seen fish leave `counts` only after method inheritance (`0250:207-214`) and
  `drop_fdis` (`:263-266`), so neither moves; they leave the `counts` that feed `catch` and the evidence, and stay in
  `ss_counts` as `n_seen`. Step 3 fish recorded by an observation method (and blank-method fish that inherit one) leave
  `fish` before `ff`, into a new `seen` bucket of `step3_fish_in_buckets_vs_owner_groups` (`:457-465, 505`). A unit's
  `n_seen` is the larger of its Step 2 seen fish and its Step 3 observation fish, as `n_caught` takes the larger of
  counted and measured (`:296`). `n_seen` is per unit and not additive across methods: one fish can be recorded under
  two (51767:8's electrofishing row and its 7 Step 3 fish seen from above the water). The label comparison
  (`data/fiss_stage_vs_class.csv`) keeps fish in hand only. `0220` adds no column to `step2` before writing it
  (`0220:280`), so the Step 2 forms stay byte-identical.
- **The class script joins `n_seen` as it joins `n_estimated`** (`data-raw/workbook_bcfishobs_class.R:256-272`), on
  the unit key, taking the largest over a site × species's methods (not the sum), with its own sum check.
- **The workbooks are linked, not copied**, and the inputs copied after an md5 check, as move 38 did: the five groups'
  `data/<wsg>/fiss_xls` symlinked from the main checkout (the exclude line `data/*/fiss_xls` is already in the shared
  `git rev-parse --git-path info/exclude`; check it), `data/fdis/build/{sites,fish}.rds` (md5s 39f751b1, 8cf27351) and
  `data/fdis/derived/{visits_link,visits_species,walks}.csv` (md5s c746c582, 6a2e28f1, 2e0f0f41, the ones
  `data/thresholds.csv` names; the review found all five matching in the main checkout). Every commit stages by path.
- **"The baseline holds" is move 38's rule**, against BASE fd3ece4f: every CSV byte-identical but
  `fiss_xls_reconcile.csv`'s `clip_polygon_source` (it records `current_database()`), every GeoPackage equal by content
  (attributes and geometry). If `0250`'s evidence does not reproduce, write it under `## Open decisions` and stop.
- **Both class tables are rerun.** `data/fiss_bcfishobs_class.csv` (`bcfishobs.observations`) and
  `data/fiss_bcfishobs_class_20261208.csv` (`TABLE=bcfishobs_20261208.observations`) both read
  `data/fiss_site_species.csv`; if that schema is gone, the log and research text say so and the dated table stays,
  named as built on the earlier catch.
- **The evidence rebuild is not here.** `scripts/0310`'s workbook tables are rebuilt by move 8's evidence build, which
  the backlog says carries this move. This PR measures what moves in `knw_fiss_visits()`'s rows on the new
  `data/fiss_evidence.csv` and logs it.
- **No package install.** `0220`, `0225`, `0250` and the two `data-raw/` scripts load the source tree.

## Open decisions

1. How is a fish that was seen and not caught kept? Today it is counted in `n_caught` (`0250:282-296`) and in the site
   tables' `total_fish`.
    a. (Recommended) Withheld from every count of fish caught and kept as a presence: in `data/fiss_site_species.csv`
       and the class tables a unit keeps its row, `n_caught` holds only fish in hand (blank where every fish was seen,
       so a blank now means either an uncounted presence or all fish seen, told apart by `n_seen`) and a new `n_seen`
       column holds the fish seen, as move 38 kept estimates in `n_estimated`. `data/fiss_evidence.csv`, which holds
       catch in the FDIS visits' shape, leaves them out, so the tuning never reads a seen fish as a detection (FDIS
       records only fish caught).
    b. A presence everywhere, `data/fiss_evidence.csv` included: a unit whose fish were all seen is an evidence row
       with `n` and `n_caught` blank, so the tuning's workbook population reads the species as detected at that site.
    c. Left out of every catch table: a unit whose fish were all seen leaves `data/fiss_site_species.csv`, the class
       tables and the evidence, and the record that the species was seen there is kept nowhere.
2. Which seen fish are in scope?
    a. (Recommended) All three ways they reach the catch: Step 2 rows whose comment says fish were seen, Step 3 fish
       recorded by an observation method (316 swimming/snorkeling, 9 visual observation above water, 8 `VO`), and
       Step 2 rows whose method is an observation (29, 25 and 15 in the groups `0250` reads). Under 1(a) this takes all
       21 observation-method rows out of `data/fiss_evidence.csv`, among them 11 classed adult and subadult bull trout
       rows from snorkel report 48876 (the adult evidence other methods add) and grayling units 48876:41 (2 fish) and
       48876:45 (200 fish), which moves `data/gr_use_workbook.csv`; with 4(a), up to 30 sites whose Step 2 records only
       observation methods enter `data/nfc.gpkg` (the review's count).
    b. Step 2 comments only (51767:8 and rows like it); rows and fish recorded by an observation method stay counted
       as caught, and the 48876 bull trout and grayling stay in the evidence.
3. Fish a comment names as seen beyond its row (another species, or on a no-fish row, as 52772:39's "3 MW adult
   observed not caught" on a "No Fish Caught" row):
    a. (Recommended) A unit of their own in `data/fiss_site_species.csv` and the class tables, `n_caught` blank and
       `n_seen` the number named, so the species is recorded as seen at the site.
    b. Only `fish_seen` at the site; no unit of their own.
4. Does a site where fish were only seen enter `data/nfc.gpkg`, the no-fish layer? `nfc` today means no Step 2 record
   caught anything (confirmed 2026-09-28).
    a. (Recommended) Yes, flagged: `nfc` keeps meaning no fish caught, so a site whose only fish were seen (51767:8,
       and observation-only sites under 2(a)) becomes `nfc` with `nfc_source` "seen" (neither "submitted" nor
       "derived", which says a count of 0 was entered), and the site tables and `data/nfc.gpkg` gain `fish_seen`, so a
       reader taking the layer as absence can drop those sites. 17119:8 and 42618:5 (a dead trout) are in the layer
       today and gain `fish_seen` TRUE; 52772:39, :44 and :90 caught fish and stay out.
    b. No: a site with fish seen is not a no-fish site. `nfc` reads FALSE wherever fish were seen, 17119:8 and
       42618:5 leave `data/nfc.gpkg`, and the definition confirmed on 2026-09-28 changes.

## Phase 1: Batch 62, site GeoPackages that reproduce, fish seen and not caught (#402, #403)

- [ ] Before building: `bash "$T/skills/_shared/members_check.sh" <origin> 405 405-backlog-move-43-workbook-outputs-after-m --batch 62`
  (T from `soul_published_tree`); on a non-zero exit or any line but `FREE`, build nothing of this batch: write the
  line under `## Open decisions` and stop
- [ ] Read the owner's answers first: the issue body's last `### Answered at the plan gate`; record each under "Decided
  at the gate" and take it out of `## Open decisions` (the last one out takes the heading); ask what is still listed
  before the step that needs it
- [ ] Set up the run as "The workbooks are linked" says; `PGSERVICE=fresh_local PGCONNECT_TIMEOUT=10`; confirm
  `bcfishobs` and `bcfishobs_20261208` are present and `fresh_default_minimal` is the published run; confirm `SN` is a
  net from a 19729, 48991 or 17043 Step 2 sheet (findings.md), else stop and ask
- [ ] The check script's first part, `data-raw/fiss_seen_check.R` (based on `data-raw/fiss_effort_area_check.R`, BASE
  fd3ece4f), committed before it runs, so its log names a commit that holds it
- [ ] Baseline: rerun `0220` (each group, `WSG_TARGET` in upper case), `0225` and `0250` on the unchanged code; hold
  them to "the baseline holds" with the first part; then `git checkout` the outputs
- [ ] #402: the stamp, dirty check and `OGR_CURRENT_DATE` in `0220` per the decided rule, header note; commit the code;
  then run one group twice and compare the GeoPackage md5s; `git checkout` the outputs (they are committed in the rerun)
- [ ] #403, the list: a `data-raw/` script running the word search over every owner group's Step 2 comments and writing
  the candidates; read each row and write `data/fiss_seen_rows.csv` per "How the seen rows are found"; put the readings
  it cannot settle to the owner; a `data-raw/README.md` row
- [ ] #403, the reader: `.knw_fiss_seen()` per "One seen reader", with `tests/testthat/test-fiss_seen.R` (a line
  matching no row and two rows refuses, `n_rows`, observation methods by method, the NA set and number matching, a
  copied comment counted once); each test fails with its rule removed
- [ ] #403, `knw_fiss_nfc()` per "with a seen reading" and decisions 1 and 4: the `seen` argument, `caught`,
  `total_counted`, `total_fish`, `fish_seen`, `nfc_source`; roxygen, `man/knw_fiss_nfc.Rd`; tests in
  `test-fiss_nfc.R`: 51767:8's row as a fixture (7 seen, 0 caught; the site's `nfc` per decision 4), a row partly
  seen, a no-fish row naming fish seen, each failing with the reading removed, and `seen = NULL` returning today's
  columns and values with `fish_seen` NA; `0220` reads the list and passes it
- [ ] #403, `0250` per "with a seen reading" and decisions 1 to 3: `n_seen`, the `seen` bucket, the evidence per
  decision 1, a reconcile row counting the fish withheld (held to the list and the forms; the reader's tests and the
  list's reading are what prove the list right); header notes
- [ ] #403, the class script: the `n_seen` join per the decided rule, with its sum check
- [ ] The check script's second part: each tracked table against `git show fd3ece4f:<file>`, stopping on any column
  outside the expected moves below; 51767:8 per unit (its electrofishing unit and its visual-observation unit, each
  per decisions 1 and 2); the rows of `knw_fiss_visits()` on the new evidence that leave scoring or change `n_caught`;
  log under `scripts/logs/fdis/`
- [ ] Rerun in order, committing where the next step needs it: `0220` (five groups) → commit → `0225` → commit →
  `0250` → commit → `data-raw/workbook_bcfishobs_class.R` (default table, then
  `TABLE=bcfishobs_20261208.observations`) → `data-raw/grayling_workbook_use.R` → commit. Expected moves:
  - group site tables (`_all.csv`, `.csv`, `.gpkg`): at the seen sites `total_fish`, `fish_seen`, and per decision 4
    `nfc`, `nfc_source`, `any_caught`, `species_caught`, `nfc_conflict`; the `.gpkg`'s `last_change` once, to the
    pinned date; the reconcile's `clip_polygon_source`, `nfc_sites_listing_a_species` (its note "explicit zero counts"
    reworded) and `nfc_conflict_sites`
  - `data/nfc.gpkg`, `data/nfc_coverage.gpkg`: the decision-4 sites and counts, `fish_seen`, `knowledge_commit`,
    `last_change`, `polygon_source` if the database differs
  - `data/fiss_site_species.csv`, both class tables: `n_caught` and `n_seen` at the seen units, new units per
    decision 3
  - `data/fiss_evidence.csv`, `data/fiss_evidence_reconcile.csv` (the buckets row, the new row),
    `data/fiss_stage_vs_class.csv`: the seen units' rows and fish
  - `data/gr_use_workbook.csv`: 58778:3's grayling under either option of decision 2, 48876's under 2(a)
  - unchanged, byte for byte: the Step 2 and Step 3 forms, `data/fiss_fdis_overlap.csv`
- [ ] `research/fdis_export.md` ("The submission workbooks": seen fish, what a blank `n_caught` now means, the pinned
  date) and `research/grayling_habitat.md` (its workbook section), each with its verified date; `CLAUDE.md`'s FISS
  workbook section (the no-fish rule and `fish_seen`), its `data/nfc.gpkg` line and the `0220` dirty check, and
  `scripts/README.md`'s `0220` line; the `0225` header's "no-fish sites" if decision 4 changes what they are
- [ ] `/code-check` on the phase's commits (folded into the branch review)

## Phase 2: Close

- [ ] `NEWS.md` bullet under the development heading (no version change; `Bump:` line in the PR body)
- [ ] `/code-check branch`, three-round floor
- [ ] #402's proof, last, after every commit to a stamp path: if any landed since the rerun, rerun `0220` → commit →
  `0225` → commit; then rerun `0220` (five groups) and `0225` once more: every GeoPackage's md5 equals the committed
  one, and `git status` shows nothing; the md5s in the log
- [ ] `/planning-archive`, then `/gh-pr-push`: `Closes #402`, `Closes #403`, `Closes #405`

## Validation

- [ ] Tests pass (`devtools::test()`, error grep)
- [ ] `/code-check` clean (once over the branch with `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

How each change is proved: the baseline rerun reproduces every tracked table before the fixes, by move 38's rule;
#402 by one group run twice, then two reruns of all five groups after the last commit to a stamp path giving the same
GeoPackage md5s; #403's reader and `knw_fiss_nfc()` by tests that fail with each rule removed; `0250` by a reconcile row
held to the list and the forms; the rerun's diff held by script to each table's expected moves, with 51767:8 read by
name per unit.
