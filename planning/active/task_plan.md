# Task: 0299 publishes knowledge/fdis/v3 from the restored published evidence build (#365)

## Problem

On 2026-12-04, #219's recipe ran on a clean checkout of `main` at `15a08d58`. `0336 PULL=TRUE`, `PLACE=FALSE 0230` and `ONLY=passes 0240` all ran clean. Then `0299` (no `PUBLISH`) stopped on two gaps:

- **Six inputs are missing.** `bcfishobs_fdis_match` and `access_check` are `0310` outputs the run archive does not store. `bt_use_visits`, `ch_mad_visits`, `ch_rule_visits` and `ch_rule_walks` are written by `0290`, `0294` and `0296`, and no step of the recipe runs them. The archive restores only `visits_link`, `visits_species`, `walks` and `fdis_sites`.
- **There is no evidence receipt.** v3 names its evidence by the `recipe_id` of the `evidence_receipt.json` that `0310` writes, and refuses a directory without one. The published build (ledger `scripts/logs/habitat/20261103_evidence_build_ledger-derived_minimal.csv`; the issue named the full build's ledger, findings.md) predates #160 and has none. A receipt records the run that wrote the tables, so one cannot be written for this build after the fact. The two receipt test builds from #165 match the published `visits_species` and `walks`, but their `visits_link` differs (`84256108…` against `c746c582…`), so `0299` would refuse their receipts too.

Plan approved at the plan gate by Al, 2026-12-05.


Branch `365-0299-publishes-knowledge-fdis-v3-from-th` off `origin/main` (`2dfe4d75`). Member of the publish umbrella #301 (`track:habitat-map`), claimed at step 5b. Runs on the database's host, which holds the published build's database and the only copy of its two extra 0310 tables (the main checkout's `data/fdis/derived`, beside `visits_link` `c746c582…`).

## Context

#219's recipe for the `knowledge/fdis/v3` upload stopped at `0299` on 2026-12-04: six inputs missing (`bcfishobs_fdis_match`, `access_check` from 0310, which the run archive never stored; `bt_use_visits`, `ch_mad_visits`, `ch_rule_visits`, `ch_rule_walks`, which no recipe step writes), and no `evidence_receipt.json`, which the published build (ledger `scripts/logs/habitat/20261103_evidence_build_ledger-derived_minimal.csv`; the issue named the full build's ledger, findings.md) predates. Rebuilding the evidence with `0310` would move every grade record's `evidence_md5` and `knowledge/thresholds/v1`, so it is not this.

What I found in the code:
- `R/receipt.R:105` `.knw_receipt_evidence()` already names a pre-receipt build by its visit tables' md5s (`list(version_id = evidence_md5)`) for the grade receipts, and refuses where the build's ledger names a receipt (a post-#160 build whose receipt went missing). `0299` (lines ~200-215) calls only `.knw_evidence_recipe_id()` and stops on `NULL`.
- `R/archive.R:25` `.knw_archive_evidence_files` lists the archived evidence; the MANIFEST over those files is the evidence folder's id. The evidence receipt is already stored in the folder **outside** the MANIFEST (`R/archive.R:189-197`) so the id stays the tables'; `knw_archive_pull()` restores every non-MANIFEST object of the folder (`R/archive.R:596`), so a new object there is restored with no pull change.
- The ledger records no md5 for the two tables, but it records what they hold: `bcfishobs_<sp>_<match>` (records per species and match class, `knw_bcfishobs_match()$summary`) and `link_run_uid`, which 0310 writes into `access_check.csv`'s `run_uid` column (`scripts/0310:468`). A post-#160 build's receipt carries each table's sha256 in `result$parts`.
- `knw_archive_plan()` needs each key's grade table (0.3-2.5 GB) present, which an upload of two evidence tables should not.
- `0294` reads `fresh_default` (hard-coded) for natural barriers; on the database's host that schema is run `20261103_163715-269b585a`, the ledger's `link_run_uid` (checked before running it).

## Decided at the gate

Mechanism, decided in the plan (promoted class):
1. **The two tables go in the evidence folder outside its MANIFEST**, as the receipt does, so the published build's `evidence_id` does not move and every index row and record that names it stays true.
2. **One check holds them, shared by 0336 and 0299**: `.knw_evidence_extras_check(evidence_dir, ledger)` — distinct `observation_key` per species × match in `bcfishobs_fdis_match.csv` equal to the ledger's `bcfishobs_<sp>_<match>` rows (both directions); `access_check.csv`'s `run_uid` one value, the ledger's `link_run_uid`; where the build has a receipt, each table's sha256 equal to its `result$parts` entry. The ledger is the one the grade records name, whose build's `visits_link` the grades' `evidence_md5` already pins, which is how the tables are held to the `visits_link` written in the same run.
3. **An evidence-only archive, `EVIDENCE_ONLY=TRUE 0336`** (`knw_archive_plan(evidence_only = TRUE)`): every check of the evidence and the records' `evidence_md5` and ledger as now, no grade table needed, tune rows dropped; it refuses an `evidence_id` the index holds no archive of (it adds objects to an archived build, never starts one). Objects already stored with the same md5 are recorded, not resent (existing `knw_archive_put()` behaviour).
4. **Absent tables**: a build whose ledger names a receipt (post-#160) is refused without them; an older build is archived without them, with a message, as today.
5. **0299's fallback** (`.knw_fdis_evidence_input(dir_in, tune_dir)`, `R/receipt.R`): a receipt present → its `recipe_id`, held to every evidence table v3 publishes (as now). None → every `data/tune/*_grades_record.csv` must name one `evidence_md5` and one ledger, the ledger must be present (tracked) and pass the extras check, then `.knw_receipt_evidence(dir_in, md5, ledger)` gives `version_id`, refusing a ledger that names a receipt. The input key stays `evidence`, as the grade receipts already use both forms.

For the owner's yes with this plan:
- **The once-only upload of the published build's two tables to the bucket's private archive** (`s3://fresh-bc/archive/knowledge/evidence/<id>/`, two new objects and their index rows, `data/archive_index.csv` committed) runs in Phase 3 of this build, as the issue's second box says. The `knowledge/fdis/v3` upload stays in #219, on Al's word.

## Phase 1: The extras check
- [x] Test first (`tests/testthat/test-evidence_receipt.R` or `test-archive.R`, fixtures in tempdirs): a matching pair passes; a count off by one species × class, a class missing either side, two `run_uid` values, a `run_uid` not the ledger's, and a table whose sha256 is not its receipt part each refuse with a message naming the table.
- [x] `.knw_evidence_extras_check()` in `R/archive.R` (or `R/evidence_receipt.R`), reading the CSVs as text.

## Phase 2: 0336 archives and restores the two tables
- [x] Tests in `tests/testthat/test-archive.R` (the existing `.knw_aws`/`.knw_zstd` mocks): the plan lists both tables outside the MANIFEST and the `evidence_id` is unchanged; a restore brings them back and refuses a present copy of other bytes; a post-#160 build without them is refused, a pre-#160 one archives without them; `evidence_only = TRUE` plans no tune rows, needs no grade table, and refuses an `evidence_id` the index lacks.
- [x] `knw_archive_plan()`: the two tables as optional evidence objects (`R/archive.R`), the extras check, `evidence_only`; roxygen and `man/` regenerated.
- [x] `scripts/0336-archive.R`: `EVIDENCE_ONLY=TRUE`, its header's INPUT/OUTPUT/RUN lines.

## Phase 2b: Review fixes to the archive (review-plan.md findings 5, 7, 9, 11)
- [x] `knw_archive_plan(evidence_only = TRUE)` resolves each key's record through the index as a restore does (`.knw_archive_batch_rows`) and refuses an evidence build other than the one a restore takes (5)
- [x] `knw_archive_put()` refuses an extra table whose object the index holds with other bytes (7)
- [x] `knw_archive_pull()` of a build archived without the two tables refuses copies of them already in the target (11)
- [x] `0336`'s listing marks the objects the index already holds with the same bytes (9)
- [x] Tests for each, each mutation-checked

## Phase 3: Upload the published build's two tables (the database's host; after Phase 4 and its local 0299 run, review finding 10)
- [x] In this worktree: `PULL=TRUE Rscript scripts/0336-archive.R` restores the published build; check the main checkout's `data/fdis/derived/visits_link.csv` md5 is `c746c582…` and equal to the restored one; copy its `bcfishobs_fdis_match.csv` and `access_check.csv` in (`cp -p`).
- [x] `EVIDENCE_ONLY=TRUE DRY=1 0336`, read that the `evidence_id` is the published batch's and only the two tables are new; then `EVIDENCE_ONLY=TRUE 0336`; commit the index rows.
- [x] Prove the restore: a fresh `0336 PULL=TRUE` into a scratch `DEST=` holding only the 7 grade records (review finding 8) brings both back at the same md5s.

## Phase 4: 0299 names a pre-receipt build by its md5s
- [x] Tests in `tests/testthat/test-receipt.R`: receipt → `recipe_id`; no receipt, records' md5s match, ledger names none → `version_id`; md5s differ from the records → refused; records disagreeing → refused; ledger names a receipt → refused; ledger absent → refused; extras failing the ledger → refused.
- [x] `.knw_fdis_evidence_input()` and `scripts/0299-fdis-publish.R` calling it; the WHY note and INPUT line say what names the evidence now.
- [x] `0294` and `0296` take `SCHEMA` (default `fresh_default`, today's behaviour) for the barrier lookup and the `barrier_schema` column (review findings 1, 3)
- [x] v3's descriptions and note in `0299` name the minimal network and its run, not "province-wide `fresh_default`" (review finding 4)
- [x] Before the upload: the recipe's species tables on the restored worktree and a local `0299` with the two tables copied in from the main checkout (review finding 10)
- [x] `inst/receipt/fdis.yaml`'s comment: `evidence` is the receipt's `recipe_id`, or the visit tables' md5s as a version id for the build from before receipts that the grades name; `test-receipt.R`'s pins still hold.

## Phase 5: #219's recipe and the dry run
- [x] Edit #219's body: after the restore and `PLACE=FALSE 0230` / `ONLY=passes 0240`, run `0290`, `SCHEMA=fresh_default_minimal 0294` (on the host holding the published build; check that schema's run is the ledger's `link_run_uid` first) and `SCHEMA=fresh_default_minimal 0296`, then `0299`; the restore now brings the two 0310 tables; drop the `fdis_sites` copy-in sentence if the restore gives `081ef5be…`. Update its "Blocked" line to point at this work's outcome, correct the ledger it names to `-derived_minimal`, and say the recipe needs `main` after this PR (review finding 13). Correct #365's own body the same way.
- [x] Run that recipe in this worktree through `0299` without `PUBLISH`; read `data/fdis/publish/manifest.json` (16 tables, rows, schemas) and `receipt.json` (`inputs.evidence.version_id` = the three md5s). Record the numbers in `findings.md` and in #219's body.

## Phase 6: Docs and close
- [x] `CLAUDE.md` (the FDIS and archive paragraphs: the archive now keeps the two tables, under the build a default restore takes only, review finding 6; v3 names a pre-receipt build by md5s), `scripts/README.md` where it lists the recipe, `NEWS.md` bullet; `research/run_archive.md` if it lists the archived files.
- [x] Update the memory note `published-evidence-extra-tables` once the tables are in the archive.

## Owed at the end (reported, done after merge)
- [ ] The `knowledge/fdis/v3` upload, `PUBLISH=TRUE 0299`, stays #219's box, on Al's word.

## Validation
- [ ] Tests pass (`devtools::test()`, with `NOT_CRAN=true` on single-file reruns)
- [ ] `lintr` per file, linter and line against `origin/main` in a worktree: no new lint
- [ ] `/code-check branch` clean (three-round floor)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion


How each change is proved: the guards by tests that restore each defect (Phases 1, 2, 4); the archive by a restore into an empty tree at the same md5s (Phase 3); the whole by #219's recipe reaching `0299`'s local write on a restored checkout (Phase 5).
