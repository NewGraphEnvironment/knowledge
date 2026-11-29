# Code-check round 1, branch 248-backlog-move-17-layers-for-report-repos (base 0513ef17)

## Checklist read

- code-check-python.md: in full.
- code-check-r.md: read "`system2(stdout = TRUE)` warns on a non-zero exit instead of raising, so a `tryCatch(error =)` around it never fires"; "`sort()` and `order()` collate by `LC_COLLATE`, so a canonical form is locale-dependent"; "Postgres row order is never fixed unless the query fixes it, so a pick, a float sum and a presence check can each depend on it"; "`on.exit()` at a script's top level never fires"; "Numeric routines that err at their edge, and `round()`"; "CSV whitespace: `trim_ws` and `strip.white` do not do what the name suggests"; "`ifelse()` with an all-NA test returns a logical vector, whatever `yes` and `no` are". The rest (about 110 headings) not read: their tools or shapes are not in this diff.
- code-check-shell.md: read "Git plumbing calls whose default answers a different question". The rest (about 95 headings) not read.
- code-check-spatial.md: read "A GeoPackage is a SQLite database, and that leaks in three ways"; "The same leak reaches R and OGR SQL, and a GeoPackage's bytes are not its content"; "`sf::st_read()` promotes a mixed POLYGON/MULTIPOLYGON layer to all-MULTIPOLYGON"; "`summarise()` on a grouped `sf` returns an `sf`, and the geometry rides into your CSV"; "An ogr2ogr load's column order depends on whether it was the database's first". The rest (about 105 headings) not read.
- code-check.md: the prose of all fourteen H3s under `## Mechanisms` (table rows skipped). The "Rules that stand alone" and later sections not read.

## What the stamp covers, against what 0225 reads

The token is `git log -1 --format=%H -- <script> <inputs>`, and the dirty check is
`git status --porcelain --untracked-files=all -- <script> <inputs>`. `inputs` is, for every group whose
`data/<wsg>/fiss_xls_manifest.csv` exists, the six per-group paths **filtered by `file.exists()`**
(0225 lines 187-194).

| What 0225 reads | In the token and the dirty check? |
|---|---|
| `scripts/0225-fiss-nfc-rollup.R` | yes |
| `data/<wsg>/fiss_xls_manifest.csv` (its presence picks the group set) | only while present. A tracked manifest deleted from the tree, or a group removed in a commit, drops out of both lists: see finding 1 |
| `fiss_xls_reconcile.csv`, `fiss_xls_fetch_log.csv`, `fiss_sites_<wsg>_all.csv`, `fiss_sites_<wsg>.csv` | only while present; a missing one stops the run later (reconcile check or `read_csv` error), so the gap cannot reach an output |
| `fiss_sites_<wsg>.gpkg` | only while present. Its absence is a valid state (nothing placed), so a tracked GeoPackage deleted in the tree passes the dirty check and the build goes on: finding 1 |
| `whse_basemapping.fwa_watershed_groups_poly` in the PG* database (coverage geometry, `area_km2`, the point-in-polygon gate) | no. `polygon_source` records only the database name: finding 2 |
| sf with its GDAL, GEOS and SQLite, dplyr, readr, DBI and RPostgres, glue, withr | no. The header and README limit the same-bytes claim to "one sf/GDAL/SQLite build", so this one is stated (GEOS, which does the union, is not named, but it comes with the sf build) |
| a tracked input marked `--assume-unchanged` or `--skip-worktree` | `git status` skips these paths, so an edit to a flagged input passes the dirty check (code-check-shell.md "Git plumbing calls whose default answers a different question"). That takes a deliberate flag, so it is noted here and not reported as a finding |

## Findings

- **[severity: bug]** scripts/0225-fiss-nfc-rollup.R:187-194, 203, 206. The token and the dirty check are built only from files that exist now (`p[file.exists(p)]`, and groups from `Sys.glob()` of the manifests). A tracked input that is gone from the tree is in neither list. Measured in a temporary worktree at HEAD: with `data/upce/fiss_xls_manifest.csv` and `data/pine/fiss_sites_pine.gpkg` deleted, `git status --porcelain` lists both as ` D`, but 0225's own `git status ... -- script inputs` returns no lines, and `wsgs` comes back as cotr, lnth, pine, unth. Two ways this reaches an output:
  (a) The GeoPackage case is a normal path. 0220 runs `unlink()` on `fiss_sites_<wsg>.gpkg` when a run places nothing (0220's `else` branch). The group's reconcile then reads `n / 0 / 0` and 0225's count checks agree (`n_mapped` 0, `placed_clipped[3]` 0). The run passes and stamps a commit whose tree still holds the GeoPackage and its no-fish points.
  (b) A deleted manifest, or a group directory removed and committed, takes the group out of the coverage layer without a word, though the header says dropping a group is "exactly the absence-read-as-evidence failure the layer exists to prevent". After the removal is committed, `git log -1 -- <remaining paths>` skips the removal commit, so the stamp is an older commit whose tree still has the group.
  In both cases `knowledge_commit` names a commit whose inputs are not the ones the file was built from, and a wrong stamp passes every guard built to catch a missing one. Fix: take the pathspec from what git tracks as well as from what exists. Union `inputs` with `git ls-files -- 'data/*/fiss_xls_*' 'data/*/fiss_sites_*'`, or pass glob pathspecs (`:(glob)data/*/fiss_xls_*.csv`, `:(glob)data/*/fiss_sites_*`) to both `git status` and `git log`. Over-keying (for example catching a commit that touches only a group's step 2 or 3 CSV) costs nothing more than a fresh stamp.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" ; code-check.md "A guard that fails toward pass"

- **[severity: fragile]** scripts/0225-fiss-nfc-rollup.R:276-289, 299-302 (and the header lines 163-167, README "0225" bullet). The coverage polygons, `area_km2` and the gate that each point lies in its own group's polygon all come from the PG* database. That database is in neither the stamp nor the dirty check. `polygon_source` is `current_database()`, the database's name only, which is the same for two hosts or two Freshwater Atlas loads. So two runs at one `knowledge_commit` against different databases write different `nfc_coverage.gpkg` bytes with the same stamp and the same `polygon_source`. That contradicts the header's "knowledge_commit ... the commit whose code and inputs build these files" and "Same bytes from two runs at one commit" (which names the sf/GDAL/SQLite build but no database). The stamp is an identity keyed on fewer inputs than the output depends on. Record something that identifies the polygon content (for example an md5 of the fetched `watershed_group_code` and WKB, or the fwapg load's own version), or limit the stated claim to one database.
  - **Rule:** code-check.md "Written data outlives the fix"

- **[severity: fragile]** scripts/0250-fiss-evidence.R:69-78 and scripts/0225-fiss-nfc-rollup.R:220-222. `average_gradient_percent` in the per-group tables changed units (fraction to percent) with no marker in the files. 0250 now reads it as percent, and 0225 copies it into `data/nfc.gpkg`. Both new guards accept any group whose reconcile passed, and a reconcile written by a 0220 from before #248 passes while its table holds fractions. A group parsed on a branch cut before this merge and merged afterwards would therefore be read 100x low. 0250's ratio gate is pooled over all sites, so a minority group can slip through it (README already concedes this for a workbook typed in percent). Today all five tracked groups' reconciles carry `site_gradient_raw_outside_0_1` (checked), so nothing current is affected. Requiring that row in both guards would close it.
  - **Rule:** code-check.md "Written data outlives the fix"

Nothing else found. The 0220 gate computes the same per-site value the Step 4 summarise takes (`first(na.omit(num(.)))` per `site_key`). The test's rounding identities hold (`round(100 * 0.0123456, 4)` is identical to 1.2346, and likewise for 2.5 and 43). `git()` reads `attr(out, "status")`. None of the six input paths is gitignored (`git check-ignore` rc 1), and every one present is tracked.

index, diff and changed files read from file
