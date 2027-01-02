# Task: research/run_archive.md: re-verify against what it describes (#574)

**If we do it:** whoever restores a tuning run reads what the archive holds today. **If we never do:** the file goes
on saying the first entry is still to come.

Move 85 of `planning/backlog.md`, batch 104. One pull request: `research/run_archive.md` revised in place and its row
in `research/README.md`. `findings.md` holds what exploration and the plan review measured.

## Decided at the gate

No approval in this pane (parked for the coordinator's plan gate); these are the drafting session's mechanism calls,
2027-01-02.

- One pull request. No code, test or tracked table changes.
- Read-only against the bucket and the database: list, head, get and select. Nothing is uploaded, copied or deleted,
  no local folder is removed, and no `0310`, `0320` or publish script is run. **`scripts/0336-archive.R` is not run at
  all, with or without `DRY=1`:** what an archive would do is tried through the package (Phase 2), where a dropped
  flag cannot upload.
- The five folders are ignored files and are **not in this worktree**: they are under the main checkout's `data/`
  (`../knowledge/data/`), read only.
- `planning/` and the PR body are public: they name no host, database or service entry.
- The file keeps its headings (`CLAUDE.md` cites one by name), and a new heading carries no issue number. It stays at
  about 2,850 prose words or fewer (table rows excluded): the research-file check flags one over 3,000, and it is at
  2,528.
- The dated measurements (#119's costs and round trip, #160's and #165's rebuilds) stay as records of their date. Each
  is checked against its committed log or archive, not rerun.
- The five unarchived folders get their own section in `research/run_archive.md`. Whether each is worth keeping is said
  there; deleting or archiving any is the owner's call, listed in the PR body.
- The file names no host: "the machine that ran them".
- Things outside the two files become one issue naming move 85, not an edit here, and it is placed nowhere in the
  backlog file: the grade set that was never uploaded and the sentence about it in
  `research/habitat_thresholds_tuned.md`, and the comments that still promise tokens for the untokened builds
  (`R/archive.R`, `man/knw_archive_setup.Rd`, `scripts/0336-archive.R`). The issue also carries: the comments that
  say an unpromoted run is refused over any promoted run's folder (`R/archive.R`, `scripts/0336-archive.R`) and the
  question whether the guard should protect a once-published run; `research/habitat_thresholds_tuned.md` being wrong
  about **both** sets (`thresholds/v1` has one version, 2026-12-04); and `CLAUDE.md` saying a rebuild is compared with
  "the archived receipt", where a published set's receipt is not archived.
- `Bump: none`: `research/` is outside the package.

## Phase 1: measure every statement

- [ ] A claim table in `findings.md`, **one row per sentence or table cell of every section of the file**, with what it
  was read against and a verdict (holds, stale, wrong). Sources: `R/archive.R`, `scripts/0336-archive.R`,
  `R/grade_receipt.R`, `R/evidence_receipt.R`, `R/grade_record.R`, the seven declarations in `inst/receipt/`,
  `data/archive_index.csv`; who writes each receipt (`scripts/0299`, `0310`, `0320`, `0325`, `0326`, `0340`,
  `R/publish.R`) and who archives (`scripts/0335`); `data-raw/vignette_method.R` and `vignette_chinook.R` for what the
  bundles pin; the installed crate for how it rounds, bands and refuses; `scripts/logs/habitat/receipt_165/`,
  `evidence_receipt_160/` and `database_second/`, and `research/database_builds.md`, for the measured rebuilds (the
  review grades' older receipt versions are other builds, so comparing them tries no rounding);
  `scripts/logs/rag/20261215_374_archive_fraser_harvest.log` for the search store's row; #119's planning archive for
  the round trip, the review rounds and the cost projection. Some sentences are known to be wrong and are easy to
  pass, because the code's own comments repeat them:
  - "An unpromoted run is refused over a folder whose current objects belong to a promoted run": **false**. The guard
    protects only the batch published now (`knw_archive_put()`'s `if (!promoted)` block). The sentence about an
    unpromoted archive under "Which archive is the run" is the right one;
  - "the build's four tokens": a `grad-parent` or `grad-fwa` setup's grad token names the gradient graded on, not the
    build's (`knw_archive_setup()`);
  - "the archived one" (receipts): only grade and evidence receipts are ever archived; a published set's sits beside
    its manifest, where an overwritten one lasts 30 days;
  - "Both published sets'": there are five published-set declarations;
  - the restore paragraph omits that batches holding identical key files give the **latest**, and its evidence build
    with it (`.knw_archive_batch_rows()`)
- [ ] The bucket, read-only, with the date read: which of the sets knowledge's seven declarations cover hold a
  `receipt.json` beside their manifest and which do not (other repos' receipts under `habitat/` are not ours);
  versioning; the lifecycle rules by prefix; the bucket policy (which prefixes a stranger can read); the storage class
  of the archived objects; the index's version ids against the versions listed. For any set with more than one receipt
  version, and from the planning archives, whether two published receipts were ever compared
- [ ] The index replayed: which batch is published per key, and which batch and evidence build a restore of each tracked
  record takes today

## Phase 2: the five folders, and what could go

- [ ] One row per folder in `findings.md` (five folders asked about; the two candidates' comparison directories are
  part of them, and most of each is a GeoPackage, which the archive never takes): what is in it, what reads it, size,
  what of it the index holds, and **whether it can be made again**. The candidates' scores and curves need only their
  evidence folders and the code; their grading and comparison need the schema and flow load, and their records say
  `3cfd8ce+dirty`, so the exact code is not in git. So the advice on a candidate depends on whether its evidence is
  kept. Making a folder again as it was takes all of: the database schema it was read from, the flow load it names (the two candidate runs name a load
  built 2026-10-15, which the bucket no longer holds a version of), `0230`'s inputs and the code. Read
  `data-raw/chinook_window_evidence.R`, the folders' records, ledgers and run table, and
  `research/minimal_network_tuning.md`; which database still holds which schema and flow load is a read-only query (the
  flow table's comment and `information_schema`, through `Rscript`: `psql` fails from an agent's shell). Where the
  load is not found, write "not found on the databases reached on <date>", not that it is held nowhere
- [ ] Per folder, **what archiving it would do**, tried without `0336`:
  `knw_archive_plan("BT_rear", tune_dir = "../knowledge/data/tune/candidate/<run>", compare_dir =
  "../knowledge/data/compare/candidate/<run>", evidence_dir = "../knowledge/data/fdis/derived_zz415_<minimal|default>",
  build_dir = "../knowledge/data/fdis/build", sites_dir = "../knowledge/data/fdis/derived")`, then
  `knw_archive_put(plan, dry_run = TRUE)`, never without `dry_run = TRUE`. The second review found:
  - `20261102_173001` is **refused** (its tokens are the published `BT_rear` folder's), which rejects the whole plan,
    so `derived_zz415_minimal` has no route either (`evidence_only` refuses a build no archived run names);
  - `20261102_173002` is **accepted**, over the folder of run `20261104_0543`'s `BT_rear`. That run was published from
    2026-11-04 to 11-13: its objects would become previous versions, and after 180 days a restore from a commit of
    those days (`91ae2f5db`) would fail for `BT_rear`. `derived_zz415_default` can be archived only with it;
  - `derived_window` has no route at all (no grade record names it)
- [ ] The list for the PR body, in `findings.md` under `## For the PR body`: per folder, keep, could go, or could be
  archived and what that would overwrite, with sizes, for the owner to decide

## Phase 3: revise the file in place

Every section is revised from the claim table, not only those named here.

- [ ] Header: the `**Verified:**` date, the status line as of that date, **Produced by** with its sources and dates as
  read now (it dates the grade table sizes 2026-11-12), and the Issues list with #574 and Phase 4's issue
- [ ] "Why a run needs keeping", "The record is what the bundles pin": grade table sizes and a run's total from today's
  tracked records, and the compression ratio of today's tables beside #119's
- [ ] "What is kept, and where": the retired search store under `rag/`; what a row of the index is (one per object per
  archive call, so one stored version can have several); that builds older than the vocabulary **stay filed by run id
  and are given no tokens** (decided 2026-11-09, so the sentence saying tokens come later goes, in the header too);
  which evidence build a restore of the published records brings; a "Not kept" list that includes `0230`'s `catch.rds`,
  pass and age tables
- [ ] Receipts: every declared output in the table (the visit set's table count, NuSEDS and the review grades added);
  which receipts exist on the date read, which do not yet and what would write each; "published ones sit on a public
  prefix" corrected (the review grades' is private)
- [ ] "Which archive is the run", "Overwrite with versioning" and "Cost": as the code and the bucket read today; what
  the 180-day expiry does to a run overwritten in a shared folder; "(15 rules, read back)" stays as the dated record
  with today's count beside it, and no other project's prefix is named; cost priced by the storage class the objects
  are in on the date read (`STANDARD_IA` also charges to retrieve, so a restore costs that too), with the archive's
  measured size beside #119's projection, and list prices said to be as #119 took them, not re-read
- [ ] A section for the five folders: what each is for, whether it is worth keeping, and what archiving it would
  overwrite, **what reads it and whether it can be made again**, agreeing with Phase 2's list; it says other ignored
  run and evidence folders exist and are not covered
- [ ] `research/README.md`'s row adds the receipts, the retired search store and what is not archived
- [ ] A second pass of the claim table over the **revised** file, one row per sentence and table cell

## Phase 4: what goes outside the two files

- [ ] Draft the issue for what is stale outside these two files (everything "Decided at the gate" lists for it), naming
  move 85; load `data-raw/public_sweep.py`'s `RX` patterns and apply them to the drafted issue and PR text before
  posting either (the script has no text mode); file the issue, then `python3 data-raw/public_sweep.py github`
- [ ] Add to `## For the PR body`, after the folders: if `derived_window` should stay reproducible, the database holding
  the 2026-10-24 flow load must not be reloaded; whether the guard should protect once-published runs; whether the
  grade set gets uploaded; and that the two older review-grade receipt versions expire around 2027-01-27

## Validation

- [ ] Tests pass (no code changes; no test reads `research/run_archive.md`, confirmed by grep)
- [ ] `/code-check` clean (`/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

Verification:

- every sentence of the revised file has a row in the claim table;
- the PR body carries `findings.md`'s `## For the PR body` section, read back with `gh pr view`;
- `python3 data-raw/public_sweep.py tree` and `python3 data-raw/public_sweep.py commits` are clean;
- `git diff origin/main...HEAD --stat` shows the two research files and `planning/` only, and `data/archive_index.csv`
  unmoved;
- every version id in `data/archive_index.csv` is still listed in the bucket; a version listed there and absent from
  the index is reported, not a failure (another session may archive before its index row merges);
- the revised file is at most about 2,850 prose words and the research-file check reads it OK.
