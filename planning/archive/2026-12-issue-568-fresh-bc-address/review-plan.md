# Plan review for #568 (2026-12-31)

Blockers raised: 0
Owner forks: 0

A review of the drafted plan against the issue, its comments and the code the plan names, by a read-only reviewer.
Each finding was probed before it was folded.

1. **The restore route.** One checkout's `data/fdis` can hold the older `fdis_sites.csv`, a restore refuses a file
   present with other bytes, and the script is run with `Rscript`. **Folded** (Phase 2): restore into an empty
   `data/fdis`, and keep the md5 check. Probed: the refusal is in `R/archive.R`, and the script is not executable.
2. **The NuSEDS proof could not fail.** The reader prints the sha256 but no address, and both addresses serve the same
   bytes. **Folded** (Phase 1): show each function's base address too.
3. **The closing search cannot read `.rds` files.** **Folded** (Phase 4): walk every tracked bundle. Probed: eight are
   tracked, and only `method.rds` holds the old address, in `svg$flow` and `meta$flow_load`.
4. **The link and refusal proofs could test something other than what was written.** **Folded** (Phase 1): URLs come
   from the diff, and the broken case is the new-address line.
5. **Zotero did not answer the reviewer's probe.** **Folded in part** (Phase 3): an export of the one key is checked
   before the library is written. Probed: the connector ping and the export both answered from this session.
6. **Nothing checked the bibliography restore.** **Folded** (Phase 3): `git diff --numstat`.
7. **`NEWS.md` has no development heading.** **Folded** (Phase 1).

The review also found, and this session did not re-run: the diagram code run in memory reproduces today's `svg` but for
the URL, and the three worked-example queries return results identical to the bundle's.

## Files the plan names

```
data-raw/nuseds_dates_read.R
data-raw/nuseds_dates_check.R
data-raw/timing_nuseds.R
data-raw/vignette_method.R
data-raw/review_grade_check.R
data-raw/vignette_bib.R
scripts/0336-archive.R
R/archive.R
README.md
inst/NOTICE.md
data/fdis_README.md
NEWS.md
inst/vignette-data/method.rds
inst/vignette-data/chinook_rearing.rds
vignettes/tuning-chinook-rearing.bib
vignettes/tuning-method.bib
vignettes/tuning-stream-splits.bib
vignettes/tuning-chinook-rearing.Rmd
vignettes/tuning-method.Rmd
vignettes/tuning-stream-splits.Rmd
```
