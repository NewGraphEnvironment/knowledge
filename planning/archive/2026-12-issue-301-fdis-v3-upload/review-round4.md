# Code-check round 4 (enumeration): knowledge#301 branch, base 678c09c7, head 41a5d465

## Checklist read

- code-check-python.md: read in full. No Python in the diff, so no rule applies.
- code-check.md: the prose of every H3 under `## Mechanisms` (read in full: "A guard's scope, escape hatches, and remedies", "Written data outlives the fix", "Verification that reads its own output", "One fact derived twice"), and "Documentation Staleness" under the rules that stand alone.
- code-check-r.md: headings only. The only R change is a comment block in `scripts/0299-fdis-publish.R`. I read the code it describes (L50-53 against L165-196) and found no heading whose tool it uses.
- code-check-shell.md and code-check-spatial.md: headings only, since no shell or spatial code changed. I used three-dot `git diff`, which is "`git diff a..b` compares TIPS".
- Index, diff and changed files read from file.

## Sources used

- Code: `scripts/0299-fdis-publish.R` at HEAD (all 314 lines) and `scripts/README.md` L155-173.
- Bucket, read by unsigned GET on 2026-12-23:
  - `knowledge/fdis/v3/manifest.json`: 16 files, `published_from_commit` 12f0bc2, `built` 2026-12-23T16:00:39Z, Last-Modified 16:07:13Z.
  - `knowledge/fdis/v3/receipt.json`: commit 12f0bc26…, `dirty` false, version 0.20.5, evidence `version_id` c746c582…;6a2e28f1…;2e0f0f41…, `recipe_id` 466aada7….
  - `fdis/README.md`: Last-Modified 16:07:16Z, and `command cmp` finds it identical to `data/fdis_README.md` at both 12f0bc26 and HEAD.
  - `knowledge/fdis/v2/manifest.json` answers 200 with 6 tables, and `knowledge/thresholds/v1/manifest.json` answers 200.
- Git objects:
  - The three 20261223 ledgers are `cmp`-identical to the 20261205 ones.
  - All 7 `data/tune/*_grades_record.csv` name evidence_md5 c746c582…;6a2e28f1…;2e0f0f41….
  - `data/thresholds.csv`: 43 of 43 rows carry `evidence_version` knowledge/fdis/v3.
  - #365's archived `findings.md` L62-66 gives the 2026-12-05 row counts and `recipe_id` 857e6150….
  - The first merge, dc589b4e, has 12f0bc26 (0.20.5) as its second parent, and 12f0bc26 is on origin/main.
  - `git diff 667ed90 12f0bc26` over the plan files.
- gh:
  - #219, #491 and #301 are open, with bodies edited 16:10-16:11Z on 2026-12-23. #219 L35 and #491 L35 carry the route decision. #301 L95-97 is the plan-gate answer.
  - PR #366 merged 2026-12-18T03:55Z. PR #319 merged 2026-12-02.
  - The detection package is `peek`, a public repo. Its PR 77 merged 2026-11-25, and a comment giving v3 dated 2026-12-23T16:09:45Z is on it. None of its open issues (4, 5, 15, 137) waits on v3.
- Script table in findings.md compared with the bucket manifest, 16 rows of table, rows, bytes and sha256: 0 differ.

## (a) Every sentence the diff wrote or changed outside planning/active/

| # | file:line | claim | checked against | verdict |
|---|---|---|---|---|
| A1 | CLAUDE.md:272-273 | `0299` publishes the visit tables as `knowledge/fdis/v3`, uploaded 2026-12-23 from the published evidence build (#219) | bucket manifest Last-Modified 2026-12-23; receipt evidence = the grade records' evidence_md5 | holds |
| A2 | CLAUDE.md:273-274 | `PULL=TRUE` writes a published version's tables as CSV; v3 by default; `VERSION=v2` is the pre-#57 set that the frozen 0291–0293, 0295, 0297 and 0298 read | 0299 L81 (default v3), L180-193; scripts/README L161-164 (frozen list) | holds |
| A3 | CLAUDE.md:274-275 | it rewrites them from the Parquet, so its evidence tables are not the bytes the grade records pin; the published evidence comes back with `0336 PULL=TRUE` | 0299 L189 (`write_csv_arrow`) against 0310 L464-465 (readr `write_csv`, `na = ""`); findings Phase 1 restore md5s | holds |
| A4 | CLAUDE.md:501-502 | the visit tables are published under v3/; a change of columns or meaning is a new version; v2 is the set before #57's evidence, read by the frozen set; v1 predates #35 | bucket (v3 and v2 manifests 200); 0299 L12-18; scripts/README L161 | holds |
| A5 | NEWS.md:3 s1 | the fish records are published as v3 (#219), the evidence the published tuning was graded on, which the already-public thresholds name as their evidence | receipt evidence = grade records; thresholds.csv 43/43 rows; thresholds/v1 manifest 200 | holds |
| A6 | NEWS.md:3 s2 | "Its 16 tables, with their manifest and provenance receipt, were rebuilt from the run archive's copy of that build, and each table's rows match the earlier local write." | 0299 L89-141 (sources); findings Phase 1 | **wrong as a whole**: 2 of the 16 are tracked files; see Findings. The second half holds: the row counts equal #365 L62-65. |
| A7 | NEWS.md:3 s3 | the set carries the electrofishing passes and the counts by age code beside the visit tables | manifest tables `fdis_passes`, `fdis_pass_catch`, `fdis_catch_age`, `fdis_pass_catch_age`, `fdis_age_codes` | holds |
| A8 | NEWS.md:3 s4 | `v2` stays as published for the scripts frozen on it | v2 manifest 200; the v3 manifest note says the same | holds |
| A9 | NEWS.md:3 s5 | the bucket's FDIS README gains v3's paragraph | bucket copy `cmp`-identical to `data/fdis_README.md`, whose L39 is the v3 paragraph (added 2026-11-19 to 12-03, after v2's upload); Last-Modified 16:07:16Z | holds |
| A10 | NEWS.md:1 | the bullet sits under `# knowledge (development version)`, above 0.21.0 | main released 0.21.0 (33d244c3) | holds |
| A11 | backlog.md:335 | #219's code merged in PR #319; thresholds/v1 uploaded 2026-12-04; v3 uploaded 2026-12-23 from the published build (Al, 2026-12-22: before #491's evidence rebuild, which publishes a later version) | gh PR #319; #219 body L26 and L35; #491 body L35; bucket | holds |
| A12 | backlog.md:335-336 | #365 made `0299` publish v3 from the restored published build (PR #366, merged 2026-12-18), which the upload ran on | gh PR #366 merged 2026-12-18T03:55Z; 12f0bc26 contains it | holds |
| A13 | backlog.md:425 | row 46's gate column, with the v3 route item removed; the remaining items are unchanged | #491 body "Decided" | holds |
| A14 | backlog.md:1082 | v3 went up first, from the published build (Al, 2026-12-22; uploaded 2026-12-23), so this batch's evidence rebuild publishes as a later version | #219 and #491 bodies; bucket | holds |
| A15 | backlog.md:1906-1907 | any edit to the code table is a new evidence recipe; v3 went up on 2026-12-23 without it, so the edit publishes as a later version | #277 open; bucket date | holds |
| A16 | research/fdis_export.md:3-5 | Verified 2026-12-23 (v3 uploaded, #219); the other dates are re-flowed and unchanged | diff (the old dates are kept as they were) | holds |
| A17 | research/fdis_export.md:6-7 | the Issues list adds #219 | gh #219 | holds |
| A18 | research/fdis_export.md:10-11 | Status: built and published (v3 uploaded 2026-12-23, #219; v2 kept for the frozen scripts) | bucket | holds |
| A19 | research/fdis_export.md:35-36 | v3/ holds Parquet with a `manifest.json` of each table's rows, checksum, script, source CSV and commit, and a `receipt.json` | manifest keys `rows`, `sha256`, `producing_script`, `source_csv`, `provenance.published_from_commit`; receipt 200 | holds |
| A20 | research/fdis_export.md:36-38 | `0299` writes them; `PULL=TRUE` writes them back to `data/fdis/derived/` as CSV rewritten from the Parquet, not the md5s the grade records pin (`0336 PULL=TRUE` restores those) | 0299 L180-193 | holds |
| A21 | research/fdis_export.md:38 | v2/ is the set before #57's evidence, read by the frozen 0291–0293, 0295, 0297, 0298 | scripts/README L161-164 | holds |
| A22 | research/fdis_export.md:38-39 | v1/ predates #35, counting repeated surveys once per copy; `fdis_repeat_surveys` maps its ids to v2's | 0299 L16-18 | holds |
| A23 | 0299:10 | the tables go under `knowledge/fdis/<version>/` | 0299 L83-85 | holds |
| A24 | 0299:19 | v3, uploaded 2026-12-23 (#219), places the visits with fresh's snap and the 1:50k code | bucket; manifest `fdis_sites` columns | holds |
| A25 | 0299:21 | "A change to its tables is now a v4." | L13-14 and L28-30 (republish refuses); a statement of policy. Note: L82 admits only v2 or v3, so a v4 needs a code edit; the sentence does not say otherwise | holds |
| A26 | 0299:50-51 | `PULL=TRUE` fetches a version's Parquet, checks each sha256 against the manifest, and writes `data/fdis/derived/*.csv` rewritten from it | L170-192 | holds |
| A27 | 0299:51-52 | it is the way back to v2's tables for the frozen 0291-0293, 0295, 0297, 0298 | scripts/README L161-164 | holds |
| A28 | 0299:52-53 | v3's evidence CSVs written this way are not the bytes the grade records pin; `0336 PULL=TRUE` restores those | as A3 | holds |
| A29 | 0299:53 | `NO_SIGN=TRUE` reads without AWS credentials: the prefix is public | L155; the unsigned GETs above | holds |
| A30 | scripts/README.md:172-173 | `PULL=TRUE [VERSION=v2]` writes `data/fdis/derived/*.csv` rewritten from the Parquet (`NO_SIGN=TRUE`: no credentials); v3's evidence CSVs written this way are not the pinned bytes (`0336 PULL=TRUE` restores them) | 0299 L165-196 | holds |

## (b) Measured facts and shas added in findings.md and progress.md

"Accepted" means the fact cannot be re-derived from this checkout (a database, a run log not committed, or a test run, which this round may not do). In each case it agrees with every artifact that can be read.

| # | where | claim | checked against | verdict |
|---|---|---|---|---|
| B1 | findings Phase 1 | #301's answer line is decision 1, option (a) | #301 body L95-97, under "Answered at the plan gate, 2026-12-22" | holds |
| B2 | findings Phase 1 | before the upload, v3's manifest answered 403 and v2's 200 | v3 objects first Last-Modified 2026-12-23 16:07Z; v2 still 200 | accepted (consistent) |
| B3 | findings Phase 1 | crate 0.26.0 installed; NEWS since 0.25.0 adds one optional column to the habitat segment schema and nothing to the receipt | installed crate's version and NEWS.md | holds |
| B4 | findings Phase 1 | `test-receipt.R`: 0 failed, 0 errors, 0 skipped | not run, by this round's rules | accepted |
| B5 | findings Phase 1 | the database holds `fresh_default_minimal`, 4,987,761 segments, run 20261102_203300-60ab009d, wet 2026-10-24 | the run uid matches the manifest note and thresholds.csv; the segment count needs the database | accepted (consistent) |
| B6 | findings Phase 1 | run worktree detached at origin/main 12f0bc26 | receipt commit 12f0bc26, `dirty` false; on origin/main | holds |
| B7 | findings Phase 1 | `0336 PULL=TRUE` restored or kept 30 files | no committed log | accepted |
| B8 | findings Phase 1 | md5s: visits c746c582/6a2e28f1/2e0f0f41 (each grade record's), fdis_sites 081ef5be, extras e39563a1 and 29371f22, fish.rds 8cf27351 | 7/7 grade records; `data/archive_index.csv` (the md5s appear in it); the derived_minimal ledger's `md5_fish` | holds |
| B9 | findings Phase 1 | `PLACE=FALSE 0230`: 26 extract files match; 61,388 passes; 73,567 pass × species rows | manifest rows of `fdis_passes` and `fdis_pass_catch` | holds (counts); accepted (26 files) |
| B10 | findings Phase 1 | the three species ledgers are byte-identical to 2026-12-05's, including `0294`'s 132 ambiguous placements | `cmp` of the git objects; ch_mad ledger row `ambiguous_placement,132` | holds |
| B11 | findings Phase 2 | 16 tables written; every row count equals 2026-12-05 | #365 findings L62-65 | holds (times accepted) |
| B12 | findings Phase 2 | manifest `id`, `supersedes`, `published_from_commit` 12f0bc2 (a commit on main) | bucket manifest; `merge-base --is-ancestor` | holds |
| B13 | findings Phase 2 | table of 16 rows, bytes and sha256 | bucket manifest, compared by script: 0 differ | holds |
| B14 | findings Phase 2 | receipt: output `fdis`, evidence `version_id`, fdis_export caf35eb3…, `recipe_id` 466aada7…; 857e6150… on 2026-12-05, since the recipe carries the commit | bucket receipt; #365 findings L66; receipt `recipe.code.knowledge.commit` | holds |
| B15 | findings Phase 2 | before the upload, the bucket README differed from the tracked copy only in "Built from it"; `PUBLISH=TRUE` uploads the tracked copy | 0299 L313; the copy from before the upload is gone | holds (upload); accepted (prior diff) |
| B16 | findings Phase 3 | `PUBLISH=TRUE` ran 15:58:28 to 16:07:16 UTC from 12f0bc2 | README Last-Modified 16:07:16Z; manifest 16:07:13Z | holds |
| B17 | findings Phase 3 | bucket manifest 200; 16 tables' sha256, bytes and rows equal (0 differ); commit; `built`; receipt 200 | bucket | holds |
| B18 | findings Phase 3 | bucket `fdis/README.md` byte-identical to `data/fdis_README.md` | `cmp` | holds |
| B19 | findings Phase 3 | credential-free `PULL` in a scratch worktree: rc 0, 16 tables checked | no log | accepted |
| B20 | findings Phase 3 | the detection package's pass reader (its PR 77, merged before this) got a comment giving v3's manifest address; no open issue there waited on the upload | gh: `peek` (public) PR 77 merged 2026-11-25; comment 2026-12-23T16:09:45Z; open issues 4, 5, 15, 137 | holds |
| B21 | findings Phase 3 | both worktrees removed | `git worktree list` (two entries, neither a run tree) | holds |
| B22 | progress 12-23 | merged origin/main (0.20.5) with no conflict | dc589b4e's second parent 12f0bc26; receipt version 0.20.5 | holds |
| B23 | progress 12-23 | of the plan files that moved on main, `0230`'s header and `fdis_export.md` changed measured values, "and the rest wording"; none touches the lines this branch edits | `git diff 667ed90 12f0bc26`: CLAUDE.md, NEWS.md, backlog.md, fdis_export.md, 0230 | **wrong** ("the rest wording"); see Findings. "None touches" holds (the hunks are apart). |
| B24 | progress 12-23 | #301's plan-gate answer recorded: option (a) | #301 body | holds |
| B25 | progress 12-23 | Phase 1 is a21bdeb9 (bucket empty at v3, crate, restore, ledgers) | commit on branch, subject matches | holds |
| B26 | progress 12-23 | Phase 2 is d62dd892 | commit on branch, subject matches | holds |
| B27 | progress 12-23 | Phase 3 is aced17b3 (upload, manifest matched, credential-free pull, note on the detection package's PR) | commit on branch, subject matches; B20 | holds |
| B28 | progress 12-23 | Phase 4 is 25b88902 and b628f8d6; #219, #491 and #301's bodies edited; the backlog records the route answer | commits on branch; gh bodies (B sources) | holds |
| B29 | progress 12-23 | this PR does not close #301 (umbrella); it says Closes #219 and Relates to #301, per task_plan | task_plan L45, L140; no PR yet (a stated intention) | holds |
| B30 | progress 12-23 | tests: 3,728 pass, 0 fail, 0 errors, 4 skipped | not run, by this round's rules | accepted |

## (c) Copies elsewhere in the tracked tree (outside planning/archive/ and scripts/logs/)

Searched with `git grep` over these phrasings: not yet uploaded, unpublished, not been published, not yet published, newest published, v2 is the newest, `fdis/v3` near wait/upload/publish, v3 upload/built, before … upload, waits on/for … v3, two routes, goes up first, evidence rebuild, #491, `fdis/v2`, `fdis/v3`, `VERSION=v2`, frozen, `PULL=TRUE`, #219, #512, move 69. Hits that are about other subjects (NuSEDS, literature "unpublished", a Zotero upload, auto mode's "two routes") are left out.

| # | file:line | claim | touched by the diff? | verdict |
|---|---|---|---|---|
| C1 | CLAUDE.md:540-541 | "`0291`–`0298` are frozen on the published v2 tables" | no | Loose before this branch (0294 and 0296 build v3's tables), and the upload did not change it. Now worded differently from the diff's L274 and L502 in the same file. Not a finding under the brief. |
| C2 | scripts/0299:69 | "v2 is the pre-#57 set that 0291-0298 read" | no | the same looseness, pre-existing; not a finding |
| C3 | scripts/0299:186-187 | "0291-0298 would read as whole" | no | pre-existing loose; not a finding |
| C4 | scripts/0299:43 | "v2 is published and frozen, and carries none" | no | holds |
| C5 | scripts/0299:291 | manifest note: "v2 stays as published for the scripts frozen on it" | no | holds (the published note reads the same) |
| C6 | inst/receipt/fdis.yaml:1-2 | "the published visit set, knowledge/fdis/v3"; "v2 is published and frozen" | no | holds (true since the upload) |
| C7 | scripts/0290:10; 0294:7; 0296:7-8; scripts/README:161-164 | the frozen set is 0291–0293, 0295, 0297, 0298 on v2 | no | holds |
| C8 | scripts/0320:5; 0330:9 | 0291/0292/0297 and 0298 stay frozen on v2 | no | holds |
| C9 | research/bt_spawning.md:10-11; research/habitat_weights.md:13-14 | "`0299 PULL=TRUE VERSION=v2` restores them" (v2 tables for 0291–0293) | no | holds: v2's readers pin no md5; the v3 caveat does not apply |
| C10 | research/chinook_stream_size.md:9,14; research/README.md:18,28 | measured on the frozen v2 build | no | holds |
| C11 | data/fdis_README.md:37 | example manifest address is v2's | no (accepted: the branch does not edit it) | holds (v2 answers 200; "for example") |
| C12 | README.md:43-45 | the visit tables are public under `s3://fresh-bc/knowledge/fdis/` | no | holds |
| C13 | backlog.md:397 | move 18 gate: "whether the per-pass tables join `fdis/v3` before its first upload (#219)" | no | holds (a gate question of a carried move) |
| C14 | backlog.md:640 | move 18 (carried): "…join `knowledge/fdis/v3`, which no upload has published yet (#219 owes it), or wait for a v4" | no | **made false by the upload**; see Findings |
| C15 | backlog.md:754 | "whether they join `knowledge/fdis/v3` before its first upload (#219)" | no | holds (a gate question) |
| C16 | backlog.md:1936 | #219 records a fresh `PULL=TRUE` restore that gave `081ef5be` (0336's pull) | no | holds |
| C17 | data-raw/fdis_downstream_end_check.R:21 | `PULL=TRUE scripts/0336-archive.R` restores `sites.rds` and `fdis_sites.csv` | no | holds |
| C18 | scripts/README.md:150 | 0336 `PULL=TRUE` restores the run its records name, md5-checked | no | holds |
| C19 | backlog.md:329 | move 65 (#491) waits on link's builds and #162, not on v3 | no | holds |
| C20 | backlog.md:371, 1029, 1299, 1433 | "move 8's evidence rebuild" now means move 65's | no | holds (no v3 wait stated) |
| C21 | NEWS.md:66, 551 | old release entries (#365's "can be published"; "`0291`–`0298` read the published v2 visit tables") | no | historical entries under released versions; not a finding |
| C22 | scripts/0325:9,13,53; R/thresholds_table.R:57; man/knw_thresholds_table.Rd:80 | the thresholds name `knowledge/fdis/v3` | no | holds |
| C23 | CLAUDE.md:859; inst/sql/ch_dist_profile.sql:2; tests/testthat/test-link_place.R:36-44 | the frozen `0298` keeps #54's walk | no | holds |

Outside the defined set, noted for the coordinator (issue bodies, not the tree):
- #512's body (L6, L9) says its move waits on "#219's `knowledge/fdis/v3` upload".
- #277's body (L23, edited 15:17Z, before the 16:07Z upload) says the same.
- Both waits are now met.
- #512 calls itself "Move 69 of `planning/backlog.md`", but move 69 on main's backlog (read through gh at 678c09c7) is #430, so that pointer belongs to a backlog pass that has not landed.

## Findings

- **[severity: fragile]** NEWS.md:3: "Its 16 tables, with their manifest and provenance receipt, were rebuilt from the run archive's copy of that build". Measured against `0299`'s source list (L89-141) and findings Phase 1, the 16 tables came three ways:
  - 6 (`visits_link`, `visits_species`, `walks`, `bcfishobs_fdis_match`, `access_check` and `fdis_sites`) were restored as the archived bytes, not rebuilt.
  - 8 were rebuilt from the restore: the four species tables by `0290`/`0294`/`0296`, and the four pass and age tables by `PLACE=FALSE 0230` with `ONLY=passes 0240`.
  - 2 (`fdis_repeat_surveys`, `fdis_age_codes`) are tracked files (`data/fdis_repeat_surveys.csv`, `data/fdis_age_codes.csv`) at 12f0bc2, not part of the archive's copy of the build.

  The quantifier covers all 16, and the public changelog says something the code path does not do. One wording that holds: "written from the run archive's restore of that build and the tracked code and age tables". "Each table's rows match the earlier local write" holds (row counts against #365's 2026-12-05 write).
  - **Rule:** code-check.md, "A guard's scope, escape hatches, and remedies" (an `every`/`all N` claim walked per member, as in Documentation Staleness's enumeration line).
- **[severity: fragile]** planning/active/progress.md, the 2026-12-23 session's first bullet: "Of the plan files that moved on main, `0230`'s header and `research/fdis_export.md` changed measured values … and the rest wording". Between 667ed90 and 12f0bc26 the other plan files that moved were not only reworded:
  - CLAUDE.md gained new content: the NuSEDS comparison files (`data/nuseds_psf_changes.csv`, `data/cu_du_decoder.csv`, #285), the personal-library triage (#295, #313), the outcomes' check values (#455) and the fixed GeoPackage date (#449).
  - NEWS.md gained four release sections (0.20.2 to 0.20.5).
  - planning/backlog.md changed move states.

  Round 3's fix split the measured values out and still calls everything else "wording": the same mechanism, a fix made only to the token a review named. "None touches the lines this branch edits" holds. One reading of "the rest" as the rest of those two files' changes holds, but the sentence's subject is "the plan files that moved", so the natural reading does not.
  - **Rule:** code-check.md, "Documentation Staleness" (list each copy of a changed fact by the claim it makes).
- **[severity: fragile]** planning/backlog.md:640, in move 18's description (carried by move 6, PR #247): "the per-pass tables join `knowledge/fdis/v3`, which no upload has published yet (#219 owes it)". The diff did not touch it, but the upload made the present-tense clause false: v3 is published (bucket, 2026-12-23), and #219's upload is done. The same move's gate questions at L397 and L754 ("before its first upload") still read as questions and hold. One fix is to put it in the past tense ("which no upload had published then").
  - **Rule:** code-check.md, "Documentation Staleness".

## Counts

| part | members | hold | findings |
|---|---|---|---|
| (a) diff sentences outside planning/active/ | 30 | 29 | 1 (A6) |
| (b) findings.md and progress.md measured facts and shas | 30 | 29 (of them 8 accepted as not re-derivable here and consistent with every readable artifact) | 1 (B23) |
| (c) copies elsewhere in the tree | 23 | 22 (C1-C3 pre-existing loose, untouched, not made false by the upload) | 1 (C14) |
| total | 83 | 80 | 3 |

No private fact found in the added lines: no host names, home paths, ports or service names. The detection package named in findings.md is `peek`, a public repo.
