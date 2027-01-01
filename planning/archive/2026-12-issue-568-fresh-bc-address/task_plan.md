# Task: Read the published fresh-bc files at their new address, fresh-bc.data.a11s.one (#568)

The public files under `https://fresh-bc.s3.us-west-2.amazonaws.com/` are also served at
`https://fresh-bc.data.a11s.one/`, with the same keys, bytes and ETags. This repo's readers and links still name the
S3 address, in scripts, the README, the notice, the provenance note, one figure inside `method.rds` and three
article bibliographies (the last as `fresh-bc.s3.amazonaws.com`). The old address keeps working.

## Decided at the gate

Nobody has approved this plan. Each line below is a choice of means, made while drafting it (2026-12-31).

- **The refused-file check gains a line for the new address** and keeps the S3 one: the issue calls it worth having.
- **The bundle is rebuilt in this work**, not left to the next promotion, as the issue's checklist asks.
- **The group library item's URL is changed in this work**, as the issue asks. It is one field and can be set back. A
  report that cites the extract prints the new address when it next rebuilds its references.
- **`data/fdis_README.md` changes here, and its published copy is not uploaded here.** The publishing script uploads the
  note with any publication of the FDIS tables, so nothing separate is owed.
- **No new test that forbids the old address.** The closing search in Phase 4 is the check.
- **No package install is part of the work.** Several first-party installs on the build machine are behind, and none
  reaches an output: the bundle takes the package from the source tree and the sibling repos at recorded commits, and
  of the bibliographies only the URL lines are kept.

## Phase 1: Point the readers and links at the new address

Key paths are unchanged throughout; `s3://` paths stay.

- [x] `data-raw/nuseds_dates_read.R`: the base address. `data-raw/nuseds_dates_check.R` and
      `data-raw/timing_nuseds.R`: the `INPUT:` header lines
- [x] `README.md`, `inst/NOTICE.md` (two links) and `data/fdis_README.md`: the links
- [x] `data-raw/vignette_method.R`: the FDIS source box's link (committed before Phase 2, which the script requires)
- [x] `data-raw/review_grade_check.R`, `STAGE=readback`: ask for the private manifest at both addresses with no
      credentials, and fail unless each answers 403
- [x] `NEWS.md`: add a `# knowledge (development version)` heading above the top release (there is none yet; the
      review) and one bullet under it; no version change
- [x] Prove the NuSEDS reader. After `pkgload::load_all()` (the reader calls a package internal), run `nuseds_read()`
      as on `origin/main` (copied out of the repo to a scratch file) and as changed. The two addresses serve the same
      bytes, so equal sha256 alone passes an edit that was never made (the review): print each function's `base <-` line
      (`grep("base <-", deparse(nuseds_read), value = TRUE)`) and require the S3 host for the first, the new host for
      the second, and equal sha256 of the records file
- [x] Prove each changed link: take the new URLs from the added lines of `git diff`, not from memory; each answers 200
      with the ETag the old address gives
- [x] Prove the new check can fail. Run only its lines, taken from the file (`STAGE=readback` itself needs a built set
      under `data/publish/`): as written both addresses answer 403 and it passes; with the new-address line pointed at a
      public object on the new address it fails

## Phase 2: Rebuild the methodology bundle

- [x] Restore the ignored inputs with `PULL=TRUE Rscript scripts/0336-archive.R` (AWS credentials) into a checkout whose
      `data/fdis` holds none of them yet: a restore refuses a file that is there with other bytes. The script needs seven,
      `data/fdis/build/{reconcile.csv,fish.rds,sites.rds}` and
      `data/fdis/derived/{visits_link,visits_species,walks,fdis_sites}.csv`. Do not copy them from another checkout's
      `data/` instead: one that looks complete can hold the older `fdis_sites.csv` below (the review)
- [x] Before building, hold six of them to the md5s in today's `method.rds` (`meta$md5_local`) and `sites.rds` to the
      ledger's `md5_sites`. An older copy of `fdis_sites.csv` (md5 `2de46c60…`, not `081ef5be…`) builds without error and
      silently drops two columns from the bundle's `examples`
- [x] Keep a copy of today's `method.rds` outside the repo, then `Rscript data-raw/vignette_method.R` (it needs the
      fwapg database through `PG*` and the `link` and `wet` checkouts beside the repo, holding the run's commits)
- [x] Compare old and new element by element: `svg$flow` identical once the old URL is replaced by the new one,
      `meta$written` and `meta$commit` free to differ, and every other element `identical()`. Anything else that differs
      stops the phase: commit no bundle, and report what moved

## Phase 3: The library item and the bibliographies

- [x] Before writing to the library, confirm Better BibTeX answers here (`rbbt::bbt_bib()` of that one key, library 9, returns the
      entry). If it does not, change nothing in the library and ask; do not quit or restart Zotero
- [x] In the group library (4733734), set the `url` of `provinceofbritishcolumbia2022FisheriesData` (item `243TD7QM`,
      the one item there citing the bucket) to `https://fresh-bc.data.a11s.one/fdis/README.md`, through the Web API,
      changing that field only
- [x] Once Zotero has synced (the local database shows the new URL), run `Rscript data-raw/vignette_bib.R`, after
      Phase 2, whose bundle it reads
- [x] Keep the three changed URL lines in `vignettes/{tuning-chinook-rearing,tuning-method,tuning-stream-splits}.bib`.
      The script rewrites six files: restore every other change and list it in the PR. Then `git diff --numstat --
      vignettes/` shows exactly those three files, one line added and one removed in each

## Phase 4: Check what a reader gets

- [x] Render the three articles whose bibliography changed, from the source tree (`pkgload::load_all()` then
      `rmarkdown::render()` into a scratch folder): each reference list, and the methodology article's flow figure,
      carry the new address and not the old
- [x] Search the tracked files for the old address in both forms, outside `planning/` and `scripts/logs/`. What is left
      is only: records of past runs (`data/**/*_record.csv`, `*_run.csv`), the flow-load line in three
      `research/tuning/` pages and in `method.rds`'s `meta$flow_load`, and the S3 line of the refused-file check
- [x] A text search cannot read the compressed bundles (the review), so also walk every character value of every tracked
      `.rds` (`git ls-files '*.rds'`, eight today): the only hit for an `amazonaws` address of the bucket is
      `method.rds`'s `meta$flow_load`

## Validation

- [x] Tests pass (`devtools::test()`, with Phase 2's inputs in place so the bundle's ignored sources are checked)
- [x] `/code-check` clean (each commit, or once over the branch with `/code-check branch`)
- [x] PWF checkboxes match landed work
- [x] `/planning-archive` on completion

The PR body carries `Bump: patch`.
