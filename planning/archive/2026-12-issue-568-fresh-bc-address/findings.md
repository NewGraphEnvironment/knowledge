# Findings — Read the published fresh-bc files at their new address, fresh-bc.data.a11s.one (#568)

## Issue context

**If we do this**, our readers of the published NuSEDS and FDIS files use an address with a free monthly transfer allowance. **If we never do**, the links keep working from S3; the files are small, so little is billed.

### Problem

The public files under `https://fresh-bc.s3.us-west-2.amazonaws.com/` are now also served at `https://fresh-bc.data.a11s.one/`, with the same keys, bytes and ETags. This repo names the S3 address in:

- `data-raw/nuseds_dates_read.R` (the base address), and the `INPUT:` headers of `data-raw/nuseds_dates_check.R` and `data-raw/timing_nuseds.R`
- the links in `README.md`, `inst/NOTICE.md`, `data/fdis_README.md` and `data-raw/vignette_method.R`

### Proposed solution

- [ ] Point those at the new address, key paths unchanged
- [ ] Leave the records of past runs (`data/**/*_record.csv`, `*_run.csv`) as written: they say what was read then
- [ ] Leave `data-raw/review_grade_check.R`'s check that a private file is refused on S3 as it is: it tests S3's own answer. A second line for the new address would be worth having

- [ ] Two more places carry the old address. The methodology article's flow figure is drawn into `inst/vignette-data/method.rds`, so its link moves when that bundle is built again, with every other element but the build stamp identical. And `vignettes/tuning-chinook-rearing.bib`, `tuning-method.bib` and `tuning-stream-splits.bib` cite the FDIS extract at `fresh-bc.s3.amazonaws.com`: change that item's URL in the group library, then run `data-raw/vignette_bib.R`

`data/fdis_README.md` is the source of the published provenance note. `scripts/0299-fdis-publish.R` uploads the note with its tables, so it goes up with the next publication (#491, backlog move 65), not here.

The old address keeps working.

Move 83 of `planning/backlog.md` (batch 102), its own umbrella. Start it with `/planning-init 568`.

## Exploration (2026-12-31, at `b4997a01`)

- **Where the address is.** A search of the tracked files for both forms finds the places the issue names, and no
  others that should move. The rest are records: `data/segment_low_flow_run.csv`, `data/tune/*_grades_record.csv`,
  `data/tune/**/*_run.csv`, the flow-load line in three `research/tuning/` pages, and `method.rds`'s
  `meta$flow_load`. `planning/backlog.md` describes the move and stays.
- **The two addresses answer alike** for the NuSEDS manifest, records and README, `fdis/README.md`, and the FDIS
  `v2` and `v3` manifests: 200, same ETag and length, at the new address and at both S3 forms.
  `habitat/review_grade/manifest.json` answers 403 at all three.
- **`nuseds_read()` prints the records file's sha256**, checked against the manifest from the same address, so the
  old-against-new comparison needs no change to the reader. Its other users source the same file
  (`timing_nuseds.R`, `nuseds_dates_check.R`, `coho_upper_fraser_records.R`, `nuseds_psf_compare.R`).
- **The bundle.** `method.rds` holds the link in `svg$flow` only. Its tracked sources have not moved since it was
  built: since its build commit, of the files the script reads or loads, only `inst/method/baselines.csv` (not a
  pinned source) and the bundle itself have changed. The script reads the database only for the three worked
  examples, and its `fn:` settings rows all name this package's own functions.
- **Two copies of `fdis_sites.csv` exist.** The bundle pins md5 `081ef5be…`. A copy from before it gained
  `upstream_route_measure` and `flag_span_capped` (`2de46c60…`) is still on disk in places; the script accepts it.
- **`data-raw/review_grade_check.R` is part of the review grades' code token** (`.knw_review_code()`). So is
  `DESCRIPTION`, which every release changes, so editing the script costs no extra rerun. A URL string does not match
  the path pattern `test-review_grade.R` scans the script for.
- **The bibliographies.** `vignette_bib.R` writes six files and needs Zotero running with Better BibTeX. One item in
  the group library cites the bucket: `243TD7QM`, at `https://fresh-bc.s3.amazonaws.com/fdis/README.md`.

## Plan review (2026-12-31)

No blockers and no owner forks. Seven findings, folded into `task_plan.md`; `review-plan.md` holds each with what was
probed.
