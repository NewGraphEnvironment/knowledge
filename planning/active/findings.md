# Findings — research/run_archive.md: re-verify against what it describes (#574)

## Issue context

**If we do it:** whoever restores a tuning run reads what the archive holds today. **If we never do:** the file goes on saying the first entry is still to come.

Move 85 of `planning/backlog.md`, batch 104, which holds the detail. It waits on nothing: start it with `/planning-init <this issue>`. When the plan finds that it is more than one pull request's work, it carries the first piece and files each other piece as its own issue naming move 85, and places it nowhere in the backlog file.

The research-file check flags `research/run_archive.md` for age: it was verified on 2026-10-30, with two later additions. Its status line says the first entry, the published run, is pending, and `data/archive_index.csv` holds 285 rows (2026-12-31).

- [ ] Each statement read against `R/archive.R`, `scripts/0336-archive.R`, `R/grade_receipt.R`, `R/evidence_receipt.R`, the declarations in `inst/receipt/` and `data/archive_index.csv`
- [ ] The receipts said as they stand on the date read: some published sets already have one beside their manifest, so the bucket is listed for which, and what is still to come is said
- [ ] A current `**Verified:**` date, and `research/README.md`'s row agrees

Found by the backlog pass of 2026-12-31 (#572) and placed by the pass of 2027-01-02 (#580).

Five ignored folders on one machine are not in `data/archive_index.csv`. What each is, read on 2027-01-02:

- `data/tune/candidate/20261102_173001` and `20261102_173002`: the bull trout rearing runs of the test on four watershed groups that came before the province-wide minimal run, each with its comparison in the folder of the same name under `data/compare/candidate/`. No threshold rests on them, and `research/minimal_network_tuning.md` holds what they found.
- `data/fdis/derived_zz415_default` and `derived_zz415_minimal`: the evidence those two runs were scored on. `data-raw/minimal_network_check.R` reads both by default.
- `data/fdis/derived_window`: the input of `data-raw/chinook_window_tune.R`, made on a flow load `wet` no longer publishes, so once the kept copy of that load is gone it cannot be made again.

This move deletes and uploads nothing.

- [ ] The file says of each what it is for and whether it is worth keeping, and the pull request lists what could go or be archived, for the owner to decide

## Exploration, 2027-01-02

Read at `36cf4240`. Each is to be confirmed in Phase 1, not taken from here.

**Index** (`data/archive_index.csv`): 285 rows, 249 `archived`, 22 `promoted`, 14 `superseded`, no `undone`; 10 batches
from 2026-10-30 to 2026-12-15. 143 distinct object versions, 8.32 GB, so a row is not one stored object. Five tuning
runs, six evidence builds, one `rag_fraser` row (`archive/knowledge/rag/`, the retired harvest store, reached by neither
restore function).

**Bucket, read-only:** versioning `Enabled`. Under `archive/knowledge/`: 143 current objects, 143 versions, no delete
markers; none of the index's version ids is missing, no listed version is absent from the index, sizes agree. 25
lifecycle rules (the file says 15); `archive/knowledge/` expires previous versions at 180 days, and so do two other
top-level prefixes (the file says every other one is 30). Every current top-level prefix and child of `archive/` has a
rule.

**Published run:** replaying the events, the seven tracked keys are published from batch `20261113T170305Z-d1ee1c33`
(`cut-min.acc-v5.grad-seg.q-fwapg`, run `20261103_0838`); `RB_rear` still reads as published from the first batch,
since its key was dropped, not superseded. A restore of any of the seven tracked records takes the later batch
`20261129T005822Z-df34a038`, and with it evidence build `cf4f0020…`, not the promoted batch's.

**Receipts on 2027-01-02:** `receipt.json` beside the manifest for `knowledge/thresholds/v1`, `knowledge/fdis/v3`,
`knowledge/nuseds/v1` and the private `habitat/review_grade/`. No `knowledge/fdis/v1` or `v2` receipt (v2 is declared
to carry none). No `data/tune/*_grades_receipt.json` is tracked and the index holds no receipt object, grade or
evidence.

**The grade set:** nothing under `knowledge/habitat_grade/`, no version and no delete marker, and its manifest's public
URL answers 403 where `thresholds/v1`'s answers 200. `research/habitat_thresholds_tuned.md` says both sets were
published 2026-10-25, and three species files (coho, grayling, rainbow) name `knowledge/habitat_grade/v1` too.

**Stale or wrong in the file so far:** the status line (first entry pending, receipts with the next retune); "all 11
tables" for the visit set (the declaration lists 16); the receipt table lacks `nuseds` and `review_grade`; "each grade
table and each published set also carries a receipt" (no grade table does yet, and the grade set is not uploaded);
15 lifecycle rules and "30 days under each other" prefix; "one row per stored object". The link issue that was to name
the untokened builds' tokens closed 2026-11-13 and the index's `setup` column still reads `untokened/`.

**The five folders:** none is in the index. The two `zz415` evidence folders each share one file's bytes with an
archived copy (`bcfishobs_fdis_match.csv`), and `derived_window` shares `visits_species.csv`. Sizes: candidates 111 and
127 MB, their comparisons 143 and 149 MB, evidence 34 MB each, window 219 MB. Other ignored run and evidence folders
sit beside them (the `replaced_*` candidates are tens of GB); the issue asks about these five only.

## Plan review and its probes, 2027-01-02

- The link issue that was to name tokens for older builds closed with the opposite decision (2026-11-09): older builds
  stay filed by run id and are given no tokens. The comments in `R/archive.R` (header and `knw_archive_setup()`'s
  roxygen) and `scripts/0336-archive.R` still promise them.
- The two candidate runs' records carry tokens `cut-min.acc-v5.grad-seg.q-fwapg` (`173001`) and
  `cut-full-top.acc-v5.grad-seg.q-fwapg` (`173002`), and flow load built 2026-10-15. The oldest version of any
  `discharge/fwa/v1/segment_monthly` part in the bucket is 2026-10-19.
- `knw_archive_put()` refuses an unpromoted put only over the **published** batch's folder (`R/archive.R`, the
  `if (!promoted)` block), so `173002` would be accepted over run `20261104_0543`'s `BT_rear`. Read from the code, not
  run.
- Tracked grade records: 0.24 to 2.26 GB a table, 10.1 GB a run of seven keys; today's compressed ratio 11.8 to 14.3.
- Bucket policy: anonymous `GetObject` on `knowledge/*` and other prefixes, not on `habitat/*` or `archive/*`.
- Storage class under `archive/knowledge/`: 104 objects, 7.98 GB, `STANDARD_IA`; 39 objects, 0.34 GB, `STANDARD`.
- `0310` reads `data/fdis/build/catch.rds`, which the archive does not take.
- All seven tracked keys restore batch `20261129T005822Z-df34a038` and evidence `cf4f0020…`.
- `derived_window`'s flow load is the published records' own (2026-10-24); remaking it needs a database that still
  holds that load, so a reload there ends that. Worth saying to the owner early.

## Second plan review and its probes, 2027-01-02

- The file's "An unpromoted run is refused over a folder whose current objects belong to a promoted run" is false: the
  guard reads only the batch published now. Run `20261104_0543` was published 2026-11-04 to 11-13 (`91ae2f5db` holds
  its `BT_rear` record, tokens `cut-full-top`), and `173002` would be accepted over its folder.
- `0336` from this worktree sees none of the folders. `knw_archive_plan()` with the main checkout's directories, then
  `knw_archive_put(dry_run = TRUE)`, returns before any bucket call. The reviewer built both plans that way: `173001`
  refused, `173002` accepted.
- The comparison folders are mostly GeoPackage: 130 and 136 MB of 143 and 149.
- The research-file check flags a file over 3,000 prose words; `run_archive.md` is at 2,528.
- `knowledge/thresholds/v1/manifest.json` has one version, 2026-12-04.
- A read of the default database by the reviewer: it holds the 2026-10-24 flow load and `knw.walk_cache_window`, and
  no `zz415` schema.

## Found after the park, 2027-01-02

- A local build of the grade set with its receipt, dated 2026-11-13, sits ignored under `data/publish/habitat_grade_v1/`
  in the checkout that built it. It was never uploaded.
- Stored versions of `discharge/fwa/v1/segment_monthly`, listed 2027-01-02: 43 parts, of which 41 have a version dated
  2026-10-24 or earlier and 2 have none. Those older versions are noncurrent and expire 30 days after they were
  superseded, so do not count on the bucket alone to give the 2026-10-24 load back. Whether they make up that load was
  not checked.
