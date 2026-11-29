# Code-check round 3 (#248)

## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of all fourteen H3s under `## Mechanisms` (table rows and evidence blocks skipped). The 24
  standalone, security and spreadsheet headings not read (none names a tool or shape this diff uses).
- code-check-r.md: read 7 headings: "`data.frame()` recycles a scalar against a zero-length column"; "`system2(stdout =
  TRUE)` warns on a non-zero exit instead of raising, so a `tryCatch(error =)` around it never fires"; "Rscript reads a
  script as it runs, so never edit a script while a run of it is in flight"; "`sort()` and `order()` collate by
  `LC_COLLATE`, so a canonical form is locale-dependent"; "Postgres row order is never fixed unless the query fixes it,
  so a pick, a float sum and a presence check can each depend on it"; "Inside a dplyr verb, a column named like a local
  variable wins"; "`ifelse()` with an all-NA test returns a logical vector, whatever `yes` and `no` are". 127 not read.
- code-check-shell.md: read 4 headings: "Git plumbing calls whose default answers a different question"; "git pathspec
  excludes: use the long form"; "Quoting"; "`git check-ignore -v` prints the matching pattern, and its exit status is
  not a per-file verdict". 71 not read.
- code-check-spatial.md: read 4 headings: "A GeoPackage is a SQLite database, and that leaks in three ways"; "The same
  leak reaches R and OGR SQL, and a GeoPackage's bytes are not its content"; "`sf::st_read()` promotes a mixed
  POLYGON/MULTIPOLYGON layer to all-MULTIPOLYGON"; "`summarise()` on a grouped `sf` returns an `sf`, and the geometry
  rides into your CSV". 95 not read.

## The token against what 0225 reads

`knowledge_commit` = `git log -1 --format=%H -- scripts/0225-fiss-nfc-rollup.R 'data/*/fiss_xls_manifest.csv'
'data/*/fiss_xls_reconcile.csv' 'data/*/fiss_xls_fetch_log.csv' 'data/*/fiss_sites_*'`, after `git status --porcelain
--untracked-files=all` over the same pathspecs is empty.

| what 0225 reads (line) | covered |
|---|---|
| its own code | yes (script path) |
| group set, `Sys.glob("data/*/fiss_xls_manifest.csv")` (42) | yes; git's `*` crosses `/`, so the pathspec is a superset |
| `fiss_xls_reconcile.csv` (75), incl. the gradient marker row and `with_coords_placed_clipped`, `nfc_na_no_step2` | yes |
| `fiss_xls_fetch_log.csv` (n_workbooks) | yes |
| `fiss_sites_<wsg>_all.csv`, `fiss_sites_<wsg>.csv`, `fiss_sites_<wsg>.gpkg` | yes (`fiss_sites_*`, deletion included) |
| watershed-group polygons and `polygon_source` from the PG* database | no; accepted and documented |
| sf/GDAL/GEOS/SQLite, dplyr, readr, glue, withr builds; project `.Rprofile` | no; accepted / documented |
| `R/` | not read: 0225 does not `load_all()` |
| its own outputs `data/nfc*.gpkg` | correctly outside the pathspecs (`data/*/...` needs a directory level), so committing them does not move the stamp |

None of the input paths is matched by `.gitignore` or the global excludes file (checked), so status and log see them.
Every input 0225 reads is in the token. Nothing new here.

## The mechanism behind round 1, and where it reaches now

Round 1's three findings share one assumption: **a guard took its population from a second list that agrees with the
guarded set only in the usual state, so presence or a pass stood in for provenance** (code-check.md "A proxy is not
the property"; "A guard's scope, escape hatches, and remedies"). (1) The stamp and dirty check listed the inputs present
now, not the inputs the code reads; they agree only while the tree is complete. (2) The stamp claimed "every file it
reads" while the code also reads a database. (3) The reconcile gate took `pass == TRUE` as "these tables were written by
the code whose units the reader assumes", which agrees only while every 0220 run is post-#248.

Every place in this diff that rests on two lists agreeing, or on a marker standing for a producer:

| where | the two sides | holds now? |
|---|---|---|
| 0225 `inputs` (45-46) vs. the files the `groups` loop opens (73-113) | two hand-written lists | yes: pathspecs are a superset. Nothing ties them, so a future read outside those four patterns would escape; latent, not a defect |
| 0225 stamp vs. non-file inputs (database, library builds) | "any file it reads" vs. what it reads | yes as documented ("one database", "one sf/GDAL/SQLite build") |
| 0225 gradient marker (78) vs. "per-group tables are in percent" | a reconcile row vs. the run that wrote the tables | yes: 0220 unlinks the reconcile at start (84), writes it on a stage A failure (with that row failing) or last after every table (406); so row-present-and-all-pass means tables from that #248 run; a crash in between leaves none, refused |
| 0250 gradient marker (80) vs. the step3 / step2fishcoll / sites_all tables it reads | same | yes, same reasoning; all three are written before the reconcile in one run |
| 0250 group set (`fiss_step3_fish_*.csv`) vs. the reconcile loop | same `wsgs` vector | yes |
| 0220 stage A `grad_site` (156-160) vs. the value `step4_site` converts (241-255) | one per-site value derived twice | yes: both `num()` every row, then `first(na.omit())` per `site_key` over the same `step4` in the same order; the summarise's value is either the gate's value or NA |
| `.knw_fiss_gradient_pct()`'s NA rule vs. the stage A predicate | `x > 1 | x < 0` written twice | yes, same predicate |
| the marker literal `site_gradient_raw_outside_0_1` | 0220:205, 0225:78, 0250:80 | yes, all three spell it the same |
| 0225 header "(the one 0220 clipped with)" vs. `polygon_source` and each reconcile's `clip_polygon_source` | a documented equality nothing compares | **no**: finding 1 |

## Findings

- **[severity: fragile]** scripts/0225-fiss-nfc-rollup.R:26-27 (INPUT: "Watershed-group polygons from the fwapg
  database the PG* environment variables name (the one 0220 clipped with)"). The parenthetical states that the coverage
  polygons come from the database each group was clipped with. Nothing makes it so: 0225 never compares its
  `polygon_source` (`current_database()`, 279) with `rc_val("clip_polygon_source")`, which every group's reconcile
  carries. The repository's own state contradicts it: the five committed reconciles name two different databases
  (four groups one, one group the other, compared by hash, values not printed), so no single 0225 run can use "the one
  0220 clipped with" for every group; the committed `nfc_coverage.gpkg`'s `polygon_source` matches one group's
  reconcile and differs from the other four. Since the polygons are accepted as coming from whatever database PG*
  names, the sentence is the defect: either drop the parenthetical or compare and refuse (an NA `clip_polygon_source`
  is legitimate where 0220 placed nothing). Same mechanism as round 1 finding 2 (a provenance claim the code does not
  hold), in a sentence round 1's fix did not touch. Not inside a round-1 fix.
  - **Rule:** code-check.md "A guard that fails toward pass" ; code-check.md "A proxy is not the property"

- **[severity: fragile]** scripts/0225-fiss-nfc-rollup.R:266-273. When no group has a placeable no-fish site, the run
  dies before writing either layer, though "parsed, none placed" is the state the coverage layer exists to show. If
  every group's GeoPackage exists but holds no `nfc` TRUE row, `nfc` is a 0-row sf and `nfc$knowledge_commit <- stamp`
  (273) raises "replacement has 1 row, data has 0" (probed on a 0-row sf, sf with `$<-`). If no group has a GeoPackage,
  `nfc_parts` is empty, `do.call(rbind, list())` is NULL and `st_crs(nfc) == st_crs(3005)` fails the `stopifnot` (267).
  Both fail loudly, so no wrong file is written; today's five groups all hold no-fish points, so it is latent. A
  0-row template (or `nfc$knowledge_commit <- rep(stamp, nrow(nfc))`) closes it. Not inside a round-1 fix.
  - **Rule:** code-check.md "Zero-length, empty, and unset are three different things" ; code-check-r.md "`data.frame()`
    recycles a scalar against a zero-length column"

- **[severity: fragile, docs]** scripts/0220-fiss-xls-parse-nfc.R:25-26 (header: "fails stage A before any table is
  written"). 0220 writes `fiss_xls_parse_log.csv` (128) before stage A, and on that failure writes
  `fiss_xls_reconcile.csv` (209). The README's wording, "before any site table is written", and the code comment at
  153-155 are right; the header overstates it. No reader is misled into a wrong output (0225 and 0250 read neither the
  parse log nor a failing reconcile as passing). Not inside a round-1 fix.
  - **Rule:** code-check.md "A guard that fails toward pass" (its "A comment stating a property is an unexecuted claim")

## Docs checked, by sentence

| file | sentence | verdict |
|---|---|---|
| CLAUDE.md layout | `nfc.gpkg` / `nfc_coverage.gpkg`: "every group `0220` parsed ... each row stamped with the commit that built them" | holds (0225 refuses unless every manifest group passes; the stamp is the commit whose code and inputs build them) |
| CLAUDE.md FISS | "`average_gradient_percent` is in percent: ... which `0220` converts and refuses outside 0 to 1" | holds for 0220's tables; `knw_fiss_parse_step()` itself still returns the fraction, which "which `0220` converts" conveys |
| scripts/README.md 0220 | x 100, 4 decimals, refused outside 0-1 "before any site table is written" | holds |
| scripts/README.md 0225 | counts, groups, refusals, stamp, "a deletion included", same bytes on one build and one database | holds |
| scripts/README.md 0250 | gradient in percent; refuses a group without a passing reconcile or the row; "`0225` refuses the same" | holds |
| inst/NOTICE.md | outlines in `nfc_coverage.gpkg` under the Atlas; `nfc.gpkg` and the counts under #76 | holds |
| research/bt_spawning.md | "since #248 the per-group tables carry it in percent too" | holds |
| 0225 header | stamp, dirty check, same bytes | holds, except the INPUT parenthetical (finding 1) |
| 0250 header | "each group read only when its `fiss_xls_reconcile.csv` passed every check" | holds (the marker row is an extra condition, stated in the code and README) |
| 0220 header | GRADIENT IN PERCENT note | "before any table" overstated (finding 3) |

index, diff and changed files read from file
