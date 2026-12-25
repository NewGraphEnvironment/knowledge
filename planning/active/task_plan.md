# Task: Backlog move 69: FDIS hauls entered once per species, and unidentified-fish codes (#512)

**If we do it:** a site visit's fishing effort counts each haul once, and a catch of unidentified fish no longer counts
as an absence of brook trout or mountain whitefish. **If we never do:** up to 67 visits may carry too much effort, and
anyone reading those two species from the code table counts absences nobody recorded.

One batch, 88: #499 and #277. Move 65 (#491), the retune, waits on this move, since its evidence build carries both
changes. The published build and `knowledge/fdis/v3` are left as they are: nothing here uploads, tunes or promotes.

## Decisions (answered at the plan gate, 2026-12-24, on #512: all six (a))

1. **A haul typed in once per species has its effort counted once, and its rows become one pass.** Back-to-back rows of
   one visit with the same fishing time and a different single species each. No caught fish changes, and the published
   data set is not touched.
2. **The 67 visits and the about 30 more that show the same sign less cleanly are both corrected** (visit 151746_1_1, whose
   same four rows come back at each of three times, is among the 30).
3. **A "no fish caught" row with the same fishing time as a row with fish stays as recorded** (asked as about 20 visits; 62, counted in
   Phase 1): joining
   would erase a pass with no fish.
4. **"Unidentified fish" (`SP`, `AF`) hides the absence of every fish species**, not a list.
5. **Brook trout is not counted as char.** It stays a species of its own; `TR` and `SLV` hide its absence.
6. **The rule that protects bull trout absences protects Dolly Varden's too:** `BT/DV`, `DV/BT`, `DVxBT` and `SLV` hide its
   absence; a catch of plain bull trout still counts as no Dolly Varden.

## Decided while planning (mechanism; no owner decision)

- **A split haul is named in a tracked list, not found by a rule** (`data/fdis_split_hauls.csv`). Equal time does not
  settle it: 91 groups have equal times and the same species on every row, as a real repeat series can, and the
  electrofisher settings and clock times are equal in nearly every group of both kinds. This follows `data/fiss_seen_rows.csv`, which is also
  read row by row.
- **Rows joined into one haul must agree on method, time, length and width.** The load stops where a listed haul's rows do
  not, so the 4 strict groups and 3 wider ones whose length or width differ stay as recorded. Agree means equal, or
  missing on every row: visit `151746_1_1` has both blank throughout.
- **The placement is kept, not rerun** (#246). `PLACE=KEEP 0230` rebuilds everything that comes before placement and takes
  each visit's stream from the restored published `sites.rds`. It needs no database.
- **The corrected build goes in a directory of its own**, `data/fdis/build_hauls/`, with its site table in
  `data/fdis/derived_hauls/`, through `BUILD_DIR` and `SITES_DIR`, the names `0336` already takes. The published
  build stays at its path, so the methodology bundle, the archive and the tests that pin it keep passing.
- **Move 65 gets a recipe and a ledger, not an upload.** Both directories are ignored; the recipe is restore, then
  `PLACE=KEEP 0230`, then `0240`. A committed ledger holds each file's md5, the R version that wrote the RDS files and
  the counts that changed. It goes into #491's body.
- **`HAULS=recorded` loads the export as before this change**, so the published build's passes can still be rebuilt.
- **`fish.rds` comes back from the archive and `catch.rds` does not,** so today's `PLACE=FALSE 0230` rebuilds it first.
- **Comments:** neither #499 nor #277 has any; #512's one comment is the claim.

## Phase 1: Read the split hauls (#499)

- [x] Before building: the backlog's members re-check for batch 88, as /planning-init step 4 gives it
- [x] Take the owner's answers from #512's body; record them here and remove them from `## Open decisions`. Where 1 to 3
      differ from (a), the readings, the joins and the tests below follow the answer
- [x] Put the FDIS export in this worktree (its public prefix or a local copy, md5-checked against `MANIFEST.md5`), then
      `0336 PULL=TRUE` for the build: this checkout has no `data/fdis/`, and other local copies of `fdis_sites.csv` are the
      older `2de46c60…`, not `081ef5be…`
- [x] Before changing the load, run `PLACE=FALSE 0230`, which adds `catch.rds`, the passes and the age tables. Hold
      `catch.rds` to the ledger's `md5_catch` (`a31fd7bb…`); if only the R version in its header differs, compare contents.
      Keep a copy of `passes.rds` (`ef0edabb…`) for Phase 4
- [x] `data-raw/fdis_split_hauls.R`: list every group of rows of a kept visit that share method and fishing time (9999 left
      out), hold a fish code on each and two or more species between them, with time, length, width, haul numbers, counts
      and the visit's other passes; write it to `scripts/logs/fdis/` with the counts per shape below, #499's 67, and the
      visits with a no-fish row at the same time. Say why one count of the first shape gives 68 visits and #499's 67
- [x] Give each group a reading by its shape, then look at every group for a reason to depart from it:
      - one species a row, none repeated (76 groups, 68 visits): `one_haul`, by rule. A few false joins are expected. `unsure`
        where the same species also come as single rows at other times in the visit (173102_3_1, 173103_4_1, 173104_3_1)
      - one species a row, one repeated (26 groups, 24 visits; decision 2): `one_haul`, repeats side by side or not, so
        `CCG, BT, RB, BT` is one haul. `passes` where a whole run of species comes twice in order (A, B, A, B)
      - a row with several species, none repeated between rows (6 groups; decision 2): `one_haul` with three or more
        rows (233899_4_1), else `unsure`
      - a row with several species, one repeated (44 groups, 44 visits): `passes`, an ordinary repeat series
        (101380_38_1: BT and CH, BT, BT)
      - rows whose haul numbers are not consecutive: `unsure`
- [x] `data/fdis_split_hauls.csv`: one row per export row read: `KEY`, `site_visit`, `haul` (the KEY of the first row it
      joins, blank where left as recorded), `reading` (`one_haul`, `passes`, `unsure`), `shape`, `reason`. `inst/NOTICE.md` lists
      the file with the other FDIS-derived ones
- [x] The script, rerun, fails where a candidate group is not in the list or a listed `KEY` is not in the export

## Phase 2: The load counts each haul once (#499)

- [x] Tests first, `tests/testthat/test-fdis_hauls.R`: time and area once; the merged pass carries the first `KEY` and
      `n_rows`; a species on two joined rows sums; an unlisted visit is untouched; refusals for rows that disagree on
      method, time, length or width (blank on every row agrees, blank on some does not), a `KEY` listed twice or absent, a
      haul of one row, a no-fish row listed; `n_rows` present when the input has it and absent when not
- [x] `knw_fdis_hauls()` in `R/fdis_hauls.R` (exported, example, `_pkgdown.yml`): passes and the list in, joined passes and
      a `KEY` to pass-`KEY` map out. `knw_fdis_passes()` carries `n_rows` through only where its input has it, so
      `HAULS=recorded` writes the passes as today and `PLACE=FALSE`'s `identical()` check still holds
- [x] `0230`: join before the visit roll-up; remap `KEY` only in the counts and fish handed to `knw_fdis_passes()` and
      `knw_fdis_age_catch()`. `fish.rds` keeps its `KEY` as recorded and `flag_no_visit` reads the export's own keys, so
      `fish.rds` and `catch.rds` stay byte-identical; the pass-count check adds the rows joined
- [x] `0230 PLACE=KEEP` with `BUILD_DIR`: reads the placement from `data/fdis/build/sites.rds`, held to `md5_sites` in the
      ledger that `evidence_ledger` in `data/tune/CH_rear_grades_record.csv` names (never the newest ledger: 12 exist, two
      with another md5). Matches on `site_visit`; refuses unless visits, UTM and date are the same, and refuses to write where
      it reads; copies `fish.rds` and `catch.rds` when equal; requires `data/fdis_repeat_surveys.csv` to come out equal
      - the 20 columns, and it stops unless they are exactly what the rebuilt table lacks: `blue_line_key`,
        `downstream_route_measure`, `linear_feature_id`, `distance_to_stream`, `snap_method`, `snap_confirmed`, `snap_moved`,
        `nearest_distance_m`, `ws50_checked`, `flag_not_placed`, `flag_far_snap`, `flag_ws50_mismatch`, `gnis_name`,
        `stream_order`, `edge_type`, `watershed_group_code`, `modelled_channel_width_m`, `channel_width_source`, `mad_m3s`,
        `fwa_gradient_pct`
      - from the old `reconcile.csv`: `sites_snap_nearest_edge_6010_excluded`, `snap_limit_m`, `snap_limit_code_m`
      - never assign `snap_limit`, `snap_limit_code`, `snap_search`, `sentinel_min`, `snap_edges_excluded` or
        `maturity_coded` a second time at top level: `R/settings_register.R` stops on two assignments
- [x] `HAULS=recorded`; and `PLACE=FALSE` refuses to write passes beside a `sites.rds` whose `n_pass`, time or area they
      do not sum to, naming `HAULS=recorded` and `PLACE=KEEP`
- [x] `0240` takes `BUILD_DIR` and `SITES_DIR` (a `BUILD_DIR` of its own needs a `SITES_DIR`); `0310` takes `BUILD_DIR` and
      names it in its ledger. Defaults unchanged
- [x] `0230`'s header: a visit's 2 to 24 rows are passes of one or several methods, not "depletion passes" (#499)

## Phase 3: Codes that could be another species (#277), and the methodology bundle

- [x] Tests first in `test-fdis_species.R`: `SP` blocks EB, MW and a species in no list; `WF` blocks MW; `TR` and `SLV`
      block EB; an EB catch leaves BT absent; `BT/DV`, `DV/BT`, `DVxBT` and `SLV` block DV; a BT catch leaves DV absent
- [x] `data/fdis_species_codes.csv`: `SP` and `AF` gain the token `any` after their list, which stays, because `0230`, `0240`
      and others search `blocks_absence_of` for a code; `WF` gains `MW`; `TR` and `SLV` gain `EB`; notes give each reason
- [x] `knw_fdis_species()` reads `any` as every fish species, and holds the bull trout rule for Dolly Varden; roxygen says
      both. A test refuses a `blocks_absence_of` entry that is neither a code, a species group nor `any`
- [x] Check on the published build: `knw_fdis_species()` before and after gives identical rows for the eleven tuned species
- [x] Commit, then rerun `data-raw/vignette_method.R` with the published build in place. Every element of `method.rds` but
      `meta` must be identical to the old one, and in `meta$md5` only the code table's entry may move; anything else stops
      the phase. It needs the fwapg database and `../link` and `../wet` holding the run's commits

## Phase 4: The corrected site table, for move 65

- [x] `HAULS=recorded PLACE=FALSE 0230` on the restored build writes nothing and finds every file equal, and gives the
      `passes.rds` kept in Phase 1
- [x] `PLACE=KEEP BUILD_DIR=data/fdis/build_hauls Rscript scripts/0230-fdis-load.R`, then `0240` with that `BUILD_DIR` and
      `SITES_DIR=data/fdis/derived_hauls`
- [x] `data-raw/fdis_hauls_check.R`, corrected against published: the same 51,587 visits, and every column
      identical but `n_pass`, `fishing_time_s`, `area_m2` and `blocks_absence_of`; `n_pass`, time and area differ on the listed visits alone; `blocks_absence_of` differs only where a visit
      caught `SP`, `AF`, `WF`, `TR` or `SLV`; `fish.rds` and `catch.rds` byte-identical; `data/fdis_evidence.csv`,
      `data/fdis_summary_ch_bt.csv`, `data/fdis_maturity_check.csv` and `data/fdis_repeat_surveys.csv` unchanged in git
      (all but the last move if brook trout joins `char`, with `data/fiss_evidence.csv` through `0250`)
- [x] It also adds up the effort removed from the list and `visits.csv` alone, without the load's code, and stops where that
      differs from the difference between the two site tables
- [x] The same script reports what the retune will feel: visits changed on link's segments, on the stream branch within the
      fished-area limits, and per species; it scores nothing
- [x] Commit its ledger under `scripts/logs/fdis/`: md5s, R version, counts, the commands

## Phase 5: Say it where it is read

- [x] `research/fdis_export.md`: a short section on hauls entered once per species (what was read, how many, the effort
      removed, the false joins expected, the 91 same-species groups and the no-fish rows left alone), the code table's row, and that the published
      build and v3 predate both changes. Merge `main` first if PR #514 has landed
- [x] Text that becomes false: "one method number and haul" for a pass (`scripts/0299-fdis-publish.R`, `data/fdis_README.md`,
      `R/fdis_passes.R`), and the advice to run plain `PLACE=FALSE 0230` on a restored build, which now needs
      `HAULS=recorded` (`0240`, `0336`, `R/archive.R`, `data-raw/fdis_downstream_end_check.R`, `scripts/README.md`, `CLAUDE.md`)
- [x] `scripts/README.md` (`PLACE=KEEP`, `HAULS`, `BUILD_DIR`, the recipe) and `CLAUDE.md` (the list, the modes, the token),
      `NEWS.md` under the development heading
- [x] `lintr`, `devtools::document()`, `pkgdown::check_pkgdown()`, the whole suite, `R CMD check`'s data and docs parts
- [x] #491's body: the recipe, the ledger's path and md5s; that its evidence build runs with `BUILD_DIR`; that `0299` needs a
      new version for it, since `fdis_passes` gains a column, and today reads only `data/fdis/derived` and takes only v2 or v3; and that `inst/method/pipeline.csv`'s first step gains the
      haul rule when the corrected build is the published one

## Owed at the end (reported, done after merge)

- [ ] Tell the reader that keeps its own overlay of the code table that the overlay can go

## Validation

- [x] Tests pass
- [x] `/code-check` clean (each commit, or once over the branch with `/code-check branch`)
- [x] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

How each change is proved:

- **Effort:** visit `151746_1_1`'s time falls from 21,491 s to 10,919 s once its six groups are joined, and the total
  removed equals the sum over the list, computed apart from the load (Phase 4).
- **Nothing else moved:** Phase 4's column-by-column comparison, and `git status` clean on the tracked evidence tables.
- **The old build is still reachable:** `HAULS=recorded PLACE=FALSE 0230` on the restored build gives the passes it gave before this change
  (Phase 4).
- **The code table:** the identical-rows check for the eleven species, and the bundle's element-by-element comparison.
