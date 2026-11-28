# Task: Backlog move 17: layers for report repos (the no-fish layer, a snapshot pull, a planning-method vignette) (#248)

**If we do it:** the no-fish-captured layer and the groups it covers reach report repos through the same manifest that
governs every other background layer, with the knowledge commit that made them recorded in the file. **If we never
do:** the layer stays a per-group file in this repo, and the only way into a report project is a hand copy.

Members: #17 (cross-group no-fish roll-up plus a coverage layer), #2 (snapshot consumer: pull a layer at a recorded
commit), #1 (planning-method vignette). Owed from #176: the per-group tables carry Step 4's `average_gradient_percent`
as a fraction.

## Decided at the gate

No plan gate in this pane: a coordinator dispatched this session (`dispatch:knowledge_248`), so the phases below are a
draft parked for the coordinator's plan gate, and every owner fork is under `## Open decisions`. The phases are
written on the recommended answer to each; each phase says what changes on the other answer. A Plan review ran before
the baseline (`review-plan.md`); its corrections are folded in below. Mechanism decided in the plan (one line of why
each):

- **`average_gradient_percent` is converted to percent in `0220`, keeping its name** (was open decision 4; the review
  showed it is not an owner question: #248's body offers either fix, and nothing but `0220`, `0250`, `R/fiss_parse.R`'s
  column list and the tests reads the column). The name is then true in every file that carries it, and `0250` reads
  percent instead of converting a second time.
- **The conversion is an internal helper, `.knw_fiss_gradient_pct()` in `R/fiss_parse.R`**, beside `.knw_fiss_num`:
  internal, so no `_pkgdown.yml` reference entry or export. It is applied to the **site-level** value after `0220`'s
  Step 4 `summarise` (the first non-NA row per site), never per row, so a site whose first row is above 1 becomes NA
  rather than silently taking its second row: this is what `0250` does today, and what keeps
  `data/fiss_evidence.csv` byte-identical.
- **The ">1 is not a fraction" check moves into `0220`'s stage A** (`0220:135-197`, the reconcile that stops "before any
  site table is written"), not into its end-of-run reconcile: `0220` writes `_all.csv`, `.gpkg` and `.csv` before that
  final `stop()`, so a check there would leave NA'd tables for `0250` to read. And `0250` (and `0225`) refuse a group
  whose `fiss_xls_reconcile.csv` is missing or holds a FALSE row, so no reader takes a failed group's tables.
- **The roll-up is its own script, `scripts/0225-fiss-nfc-rollup.R`**, run after `0220` over every group: `0220` runs
  one group at a time, and a cross-group file written from inside it would be rewritten partially by each group's run.
- **`data/nfc.gpkg` holds the placeable no-fish sites only (`nfc` TRUE, the sites in each group's
  `fiss_sites_<wsg>.gpkg`)**, with `watershed_group_code`: the issue names a no-fish layer, and the per-group files
  keep every site with its flag. The coverage layer carries both counts (all sites and placeable), so the unplaceable
  no-fish sites (COTR: 394 of 736 sites are no-fish, 154 placeable sites in all) are stated, not lost.
- **The groups are found from `data/*/fiss_xls_manifest.csv` (five today), and `0225` stops if any lacks a fully
  passing reconcile**: skipping a group would drop it from the coverage layer, the "absence read as evidence" failure
  #17 exists to prevent. A passing group with nothing placeable (no GeoPackage, `0220:351-355`) still gets a coverage
  polygon with a count of 0.
- **The coverage layer is one polygon per group from the database's FWA watershed-group polygons**, with the group's
  counts (workbooks, sites, placeable sites, no-fish sites all and placeable, sites with no Step 2 record) and a
  `polygon_source` column naming the database, as `0220`'s `clip_polygon_source` does; `0225` stops on an unreachable
  database, as `0220:341` does, and uses the same database `0220` clipped with. Both layers carry
  `watershed_group_code`, which the report side filters on.
- **The commit is a `knowledge_commit` column on both layers, defined as the commit whose code and inputs built the
  file**: `git log -1 --format=%H -- scripts/0225-fiss-nfc-rollup.R data/*/fiss_sites_*.gpkg data/*/fiss_xls_reconcile.csv data/*/fiss_xls_manifest.csv`,
  not HEAD, so an unrelated commit does not change the file's bytes. The file itself is committed later, so a raw URL
  pins the later commit that holds the file, and the stamp is an ancestor of it; the docs say so plainly. `0225`
  refuses a tree with uncommitted or untracked changes to any file it reads, itself included. A column survives every
  format and reader, where GeoPackage metadata does not (the report side's `url` tier overwrites
  `gpkg_contents.description`).
- **Bytes:** rows sorted (group, then `site_key`); `delete_dsn = TRUE`; GDAL's `OGR_CURRENT_DATE` set (through
  `sf::st_write(config_options =)`) to the stamped commit's committer date, which pins `gpkg_contents.last_change`.
  "Two runs, same bytes" holds on one sf/GDAL/SQLite build only, so the files are written through `sf` alone, never
  post-processed with the command-line GDAL.
- **The styles and the report-side lookup rows are issues, not part of this PR**: a gq issue for the two styles and a
  companion issue in the consuming report repo (named here only in words). One PR in this repo, so this PR alone does
  not make the layers reach report repos; #248's "If we do it" is met when the companion issue lands, and the PR body
  says so.

## Open decisions

1. **#2, the snapshot helper.** #17 stamps the building commit into both new files, and the repo is public, so any
   tracked layer at a commit is readable at
   `https://raw.githubusercontent.com/NewGraphEnvironment/knowledge/<sha>/data/<file>`, which the report side's `url`
   tier reads through GDAL once a lookup row names it. #2 also covers `data/rag_priorities.gpkg`, which carries no
   stamp, and a report-side record of SHA, date and md5, which the `url` tier does not keep (it records the licence).
   Options: **(a, recommended) close #2**, the PR body saying that a layer at a commit is its raw URL, that the stamp
   covers the two no-fish layers only, and that `rag_priorities.gpkg`'s stamp and the report-side record are left to
   the report-priority move (move 11), which rewrites `0162`; (b) leave #2 open, its body brought up to date (no
   `pkg/`, a public repo) and naming move 17, for the next sweep to place; (c) file `knw_snapshot_pull()` as its own
   issue naming move 17 and close #2 into it.
2. **#1, the planning-method vignette.** It shares no file with #17 or #2, and its prose (harvest, priority farming,
   reconciliation, provenance tiers) is a writing piece of its own. Options: **(a, recommended) leave it out of this
   PR**, its title and body brought up to date (the package is the repo root, the repo is public; `knitr`, `rmarkdown`
   and `VignetteBuilder` are already in `DESCRIPTION`; the `_pkgdown.yml` articles section it would join), naming move
   17, for the next sweep to place; (b) close it as no longer wanted.
3. **How the layers reach report repos.** Both routes are public, and the files' source, EcoCat fish data
   submissions, is under "Terms not yet settled" in `inst/NOTICE.md` (#76 open), while either route's report-side row
   needs a licence and attribution string. Options: **(a, recommended) no upload:** the tracked GeoPackages are the
   published copy, read by the `url` tier from the raw URL; the lookup row reads either a pinned commit (bumped each
   time the files are regenerated) or `main` (trusting the stamp column), the companion issue to say which; the data
   are already public in this repo, so this adds no exposure; (b) as #17 proposed, a versioned public set on the
   bucket's public `knowledge/` prefix (`s3://fresh-bc/knowledge/nfc/v1/`: each layer as GeoPackage and as
   `<layer>.fgb.zip` holding `<layer>.fgb`, which the `aws` tier reads with a per-layer base and path override, and a
   manifest), which adds a second public copy and an upload step to every regeneration. Either way: what licence and
   attribution string the row carries while #76 is open.

## Phase 1: Gradient in percent in `0220`'s outputs (owed from #176)

- [ ] Before building: `bash "$T/skills/_shared/members_check.sh" "$(git remote get-url origin)" 248 248-backlog-move-17-layers-for-report-repos`
  (T from `soul_published_tree`), with `--skip` naming each member an answer under Open decisions leaves out of this
  PR (#248's body has one `## Members` table, so no `--batch`). On a non-zero exit or any line but `FREE`, build
  nothing: write the line under `## Open decisions` and stop.
- [ ] Workbooks: copy `data/*/fiss_xls/` (249 workbooks: 30/56/38/48/77 across COTR, LNTH, UNTH, UPCE, PINE) from the
  checkout #176 ran in, and run where its database is reachable. Only if that copy is gone, `0210` re-fetches from
  each group's manifest (it needs `soffice` for conversion), and then `git diff --exit-code data/*/fiss_xls_fetch_log.csv`
  must be empty, or stop: EcoCat answering differently is a finding, not a baseline.
- [ ] Baseline: the unchanged `0220` on all five groups reproduces every tracked CSV byte for byte except the reconcile
  rows that name the database (`enumerate_db_source`, `clip_polygon_source`; #176 measured the same), and each
  GeoPackage by content (it carries its write time). Those reconcile rows are restored to the committed values before
  any commit, unless the run's own values are meant to land, which the commit message says.
- [ ] `.knw_fiss_gradient_pct()` in `R/fiss_parse.R`: fraction to percent, rounded to 4 decimals of a percent, a value
  above 1 returned NA, and a negative value returned NA (a slope the template cannot hold). Tests in
  `tests/testthat/test-fiss_parse.R` on vectors (`"0.025000000000000001"` to 2.5, 0.08 to 8, `"1.5"` to NA, NA and
  `""` to NA, a negative to NA), and the existing end-to-end test on `template_v2.xls` asserting 2.5 (the fixtures
  hold only 0.025 and 0.08, so no fixture is regenerated). Restore the old behaviour and confirm the tests go red.
- [ ] `0220` applies it to the site-level value after the Step 4 `summarise`, and stage A counts site-level raw values
  above 1 as a failing check `site_gradient_raw_above_1` (expected 0) before any site table is written.
- [ ] `0250` reads `average_gradient_percent` as `gradient_pct` directly (its FWA ratio check reads it with no ×100),
  drops the moved check, rewrites its comments at `:136-142` and `:368-370`, and refuses any group whose
  `fiss_xls_reconcile.csv` is missing or holds a FALSE row.
- [ ] Rerun `0220` on the five groups and then `0250`: in `0220`'s outputs only `average_gradient_percent` moves, each
  non-NA value ×100 (count the rows); `data/fiss_evidence.csv` and `0250`'s other tables byte-identical; its reconcile
  differs only by the moved row. Commit the code and the outputs.
- [ ] Docs: `0220`'s header, `scripts/README.md`'s two passages on the gradient (`:419-421`, `:462-467`), the FISS
  paragraph of `CLAUDE.md` (`:425-426`), and `research/bt_spawning.md`'s note on #34.

## Phase 2: The no-fish roll-up and its coverage (#17, steps 1–3)

- [ ] Commit `scripts/0225-fiss-nfc-rollup.R` before running it (it refuses an uncommitted tree): groups from
  `data/*/fiss_xls_manifest.csv`, each refused without a fully passing reconcile; each group's `fiss_sites_<wsg>.gpkg`
  with `nfc` TRUE bound into `data/nfc.gpkg` (layer `nfc`, BC Albers); `data/nfc_coverage.gpkg` (layer
  `nfc_coverage`) from the database's watershed-group polygons with each group's counts and `polygon_source`; both
  with `watershed_group_code` and `knowledge_commit`, sorted, `last_change` pinned (see Decided).
- [ ] Its checks before writing, each against another file:
  - each group's GeoPackage row count equals the third number of its reconcile's `with_coords_placed_clipped` (COTR
    `736 / 735 / 154`);
  - each group's `nfc` TRUE count in the layer equals its count in `fiss_sites_<wsg>.csv`;
  - each group's `nfc` NA count from `_all.csv` equals its reconcile's `nfc_na_no_step2`;
  - `site_key` is unique across groups (`0220`'s clip uses `st_intersects`, so a point on a shared boundary can land
    in two groups);
  - every no-fish point intersects its own group's unsimplified polygon.
- [ ] Measure the coverage file's size; simplify the polygons only if it passes about 1 MB, with area computed and the
  containment check run before simplifying.
- [ ] Run `0225` twice at one commit: the two runs' md5s match; `git merge-base --is-ancestor <stamp> HEAD` holds. Commit
  the outputs in their own commit. Rerun `0225` after any later change to `0220`'s outputs or to `0225`, and after any
  history rewrite.
- [ ] Render both layers once (a quick static map) to see the points sit in their polygons.
- [ ] `inst/NOTICE.md`: both `data/nfc.gpkg` and `data/nfc_coverage.gpkg` under "Terms not yet settled" (the
  coverage counts come from the EcoCat submissions), and the coverage geometry in the Open Government Licence – British
  Columbia paragraph with the Freshwater Atlas. `CLAUDE.md`'s `data/` root list and `scripts/README.md`'s run order
  gain `0225` and the two files.

## Phase 3: Reaching report repos (#17, steps 4–5)

- [ ] On option 3(a): `scripts/README.md` gives the raw URL as the way in, and says the stamp is the building commit,
  an ancestor of the commit the URL names. After the branch is pushed, fetch `data/nfc.gpkg` and
  `data/nfc_coverage.gpkg` from the raw URL at the branch's commit: each fetched file's md5 equals the local file's,
  and the stamp is an ancestor of that commit.
- [ ] On option 3(b) instead: `0225 PUBLISH=TRUE` writes `<layer>.fgb.zip` (holding `<layer>.fgb`) beside each
  GeoPackage and uploads both with a manifest (md5s, rows, commit) to `s3://fresh-bc/knowledge/nfc/v1/`, refusing to
  overwrite a published version with other contents; an HTTPS GET of each file answers 200 and its md5 matches.
- [ ] File the gq issue (two styles: no-fish points, coverage outlines that make "not processed" legible), and the
  companion issue in the consuming report repo: where the lookup rows live (the report-side package's shipped lookups
  or a per-project override), the layer names in the form the tier requires (lowercase `schema.table` for `url`,
  `<layer>.fgb.zip` and its source-list entry for `aws`), pinned commit or `main`, and the licence and attribution
  string open decision 3 settles. This repo's text names the companion issue's repo only in words.

## Phase 4: #2 and #1 (as the open decisions settle them)

- [ ] #2: on 1(a), the PR body closes #2 with the reason open decision 1 gives; on 1(b), #2's body is brought up to
  date and names move 17; on 1(c), the new issue is filed naming move 17 and #2 closed into it.
- [ ] #1: on 2(a), retitle and rewrite #1's body as open decision 2 says, naming move 17, and leave it open for the next
  sweep; on 2(b), the PR body closes it with the reason.
- [ ] Tick "Owed from #176" in #248's body.

## Validation

- [ ] Tests pass (`devtools::test()`), and `R CMD check` adds no error, warning or note
- [ ] `lintr` per file, linter and line against `origin/main` in a worktree: no new lint
- [ ] `/code-check` clean (once over the branch with `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

How each change is proved: Phase 1 by the baseline (CSVs byte-identical but the database-naming reconcile rows), the
×100-only diff and the unchanged `fiss_evidence.csv`; the helper by tests that go red with the old behaviour; Phase 2
by count checks held to the per-group files and reconciles, the two-run md5 match and the ancestor check; Phase 3 by
the md5 of the copy fetched back over HTTPS.
