# Code-check round 4 (#248)

## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of every H3 under `## Mechanisms` (all fourteen, table rows skipped).
- code-check-shell.md: "Git plumbing calls whose default answers a different question", "git pathspec excludes: use
  the long form", "Quoting", "A verification command can be shadowed by a shell function or alias" (by index line);
  the rest not read (about 120 headings).
- code-check-r.md: "`system2(stdout = TRUE)` warns on a non-zero exit instead of raising", "`sort()` and `order()`
  collate by `LC_COLLATE`", "`data.frame()` recycles a scalar against a zero-length column", "`ifelse()` with an
  all-NA test returns a logical vector" (by index line); the rest not read (about 165 headings).
- code-check-spatial.md: "A GeoPackage is a SQLite database, and that leaks in three ways", "The same leak reaches R
  and OGR SQL, and a GeoPackage's bytes are not its content", "`summarise()` on a grouped `sf` returns an `sf`" (by
  index line); the rest not read (about 125 headings).

## Round 3's fixes

- 0225 header: the claim that the polygons come from the database 0220 clipped with is gone. Holds.
- Empty no-fish layer: `st_sf(..., geom = st_sfc(crs = 3005))`, `rep(stamp, 0)`, `order()` on `character(0)`,
  `st_intersects()` on 0 rows and `vapply(seq_len(0), ...)` (logical(0), so `all()` is TRUE) all go through. The
  branch is reached only when no group has a GeoPackage; a group whose GeoPackage holds no no-fish row gives a 0-row
  part, which `rbind` takes. Holds.
- 0220 header "before any site table": stage A writes only the parse log (no site table) before it stops, and 0220
  unlinks `fiss_xls_reconcile.csv` at its start. Holds.

## What the stamp covers against what 0225 reads

| 0225 reads | in the stamp and dirty check |
|---|---|
| `scripts/0225-fiss-nfc-rollup.R` | yes |
| `data/*/fiss_xls_manifest.csv` (group list; existence only) | yes |
| `fiss_xls_reconcile.csv`, `fiss_xls_fetch_log.csv` | yes |
| `fiss_sites_<wsg>_all.csv`, `fiss_sites_<wsg>.csv`, `fiss_sites_<wsg>.gpkg` (and any `-wal`/`-journal`, not ignored) | yes, `data/*/fiss_sites_*` |
| polygons and `current_database()` | no (accepted) |
| sf/GDAL/SQLite/PROJ builds, `.Rprofile` | no (accepted; nothing in 0225 reads an option they set) |
| git's pathspec mode, from the environment | no: see the finding |

## Where round 3's mechanism reaches, and whether it holds

- 0225 and 0250's reconcile gate as the token for "this group's tables come from one passing post-#248 0220 run":
  holds, because 0220 unlinks the reconcile first and writes it last (stage A failure writes it with a failed row; a
  crash or the no-database stop leaves none).
- 0220's `grad_site` gate against `step4_site`'s summarise: same `num()`, same grouping, same row order, same
  first-non-NA pick, and the gate is the stricter of the two at the 1.0 edge (`as.character()` inside
  `.knw_fiss_gradient_pct()` can round 1 + eps to 1; the gate refuses it). Holds.
- 0225's group list from manifests against the groups whose 0220 outputs exist: a passing 0220 needs a manifest
  (`manifest_urls_vs_fetch_log_*` fails without one), so they differ only after a committed deletion. Holds.
- 0225's pathspecs against git's reading of them: does not hold under an environment setting (finding below).

## Findings

- **[severity: fragile]** scripts/0225-fiss-nfc-rollup.R:189-203 — the dirty check and the stamp depend on git
  reading `data/*/...` as globs, which an environment variable switches off. With `GIT_LITERAL_PATHSPECS=1` or
  `GIT_NOGLOB_PATHSPECS=1` inherited by `Rscript`, `git status -- <script> 'data/*/...'` matches only the script and
  `git log -1` returns the script's last commit. So an edited, deleted or untracked input is not refused, and
  `knowledge_commit` names a commit that may not hold the inputs read, with no message. Measured read-only on this
  checkout: `git log -1 -- 'data/*/fiss_sites_*'` gives b9643ba2, and under either variable it gives nothing; over the
  full pathspec list the stamp is de60c3b3 either way, so the inputs' share of the stamp goes unseen.
  `git --glob-pathspecs status|log ...` turns both settings into a fatal error ("incompatible"), so the run stops
  instead. It also matches `Sys.glob()`'s one level (`*` stops at `/`) and lists the same 15 tracked files here. This
  sits inside round 1's fix (moving from present files to pathspecs).
  - **Rule:** code-check.md "A guard that fails toward pass" ; code-check-shell.md "Git plumbing calls whose default answers a different question"

index, diff and changed files read from file
