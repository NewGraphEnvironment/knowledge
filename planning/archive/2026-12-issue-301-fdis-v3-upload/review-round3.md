## Checklist read

- code-check-python.md: in full. Nothing in the diff is Python.
- code-check.md: the prose of every H3 under `## Mechanisms` (table rows skipped), plus "Documentation Staleness" and "\"Public bucket\" ≠ listable: GetObject vs ListBucket". The other stand-alone, Security and Spreadsheets headings were not read (about 22). The diff is prose, ledgers, planning text and one R comment block.
- code-check-r.md: no heading read. The only R change is a comment block, and no heading names a tool or shape it uses (about 150 not read).
- code-check-shell.md: no heading read (about 110 not read). The only shell is the accepted verbatim resume block.
- code-check-spatial.md: no heading read, since the diff has no spatial code (about 110 not read).

## The mechanism behind rounds 1 and 2

All six earlier findings come from one assumption: that a sentence true when it was drafted stays true after the run. Each sentence was either edited only for the token that changed ("unpublished" became "uploaded"), or written from the planner's picture of a script, repo or issue. None was re-derived from the code, the bucket or the issue state after the upload.

The upload changed three facts that other sentences depend on:
- v3's publication state.
- What a default `PULL=TRUE` returns. Before the upload only `VERSION=v2` could succeed; now the default pull is v3, which carries the md5-pinned evidence tables.
- Which moves and gates are still open.

The plan's sentences about `0294`, the detection package and the PR's closing keyword were written without reading the thing they describe.

## Where the mechanism reaches, checked

- CLAUDE.md `data/fdis/` paragraph (273-275) and FDIS section (497-498): publication state and `PULL` behaviour match `0299`. The one exception is the frozen-range wording in finding 2.
- research/fdis_export.md, header and v3 bullet (3-11, 35-39): the manifest fields (`producing_script`, `source_csv`, commit) match `R/publish.R`, and the receipt is present. The frozen-range wording is finding 2.
- scripts/0299 header: the edited lines are right. The unedited `PULL=TRUE is the way back` bullet is finding 1.
- scripts/README.md, the `0299` block: finding 1.
- NEWS.md bullet: the claims hold. The heading is finding 3.
- planning/backlog.md, the three edited places: PR #366 merged 2026-12-18. #491's body records the route answer. Main's new lines since the merge add no v3 claim.
- task_plan.md:
  - The `0294` schema sentence matches lines 30-67.
  - `0230 PLACE=FALSE` leaves `sites.rds` untouched (lines 541-559).
  - `knw_publish()` refuses changed contents unless `republish` (publish.R:170).
  - `published_from_commit` is the first 7 characters of HEAD.
  - The `ambiguous` count reads `discharge.fwa_v1_segment_monthly` live.
- findings.md:
  - The ledgers are byte-identical to 2026-12-05's (`cmp`).
  - `12f0bc26` is on main and is 0.20.5.
  - The upload order (Parquet, receipt, manifest, then the README) matches the code.
  - The `recipe_id` carries the commit (`.knw_receipt_code`).
  - The answer line's numbering matches the renumbered Open decisions (commit 1eeafde8).
- progress.md:
  - The commit shas exist.
  - Both merges are at the versions stated.
  - The "comments and wording only" sentence is finding 4.
- Issue #219's body records the upload and its ticked box. #301's table row matches.

Private text: I searched the diff's added lines for home paths, host names, tunnel, port and service references, credential and password-manager references, private repository links, and client identifiers. None were found outside the accepted resume block and the earlier review files' own descriptions.

## Findings

- **[severity: fragile]** scripts/README.md:172 and scripts/0299-fdis-publish.R:50-52 (an unedited bullet in the header this diff edits): this is round 2's finding 4, one file over, and outside the lines rounds 1 and 2 changed. scripts/README.md still says `PULL=TRUE [VERSION=v2] restores data/fdis/derived/*.csv from the published Parquet`. The 0299 header still calls `PULL=TRUE` "the way back" that "writes data/fdis/derived/*.csv for 0291-0298".
  - Before the upload, a pull could only succeed with `VERSION=v2`, whose readers pin no md5.
  - Now the default pull is the published v3. It writes `visits_link`, `visits_species`, `walks`, `bcfishobs_fdis_match` and `access_check` with `arrow::write_csv_arrow()`, whose bytes are not the `evidence_md5` every grade record names. So `0320`, `0330`, `vignette_method.R` and `test-vignette-data.R` refuse them.
  - CLAUDE.md and research now say this, and that `0336 PULL=TRUE` is the restore. These two copies, one of them in the script that does the pulling, still direct a reader to the wrong restore.
  - **Rule:** code-check.md "Documentation Staleness"

- **[severity: fragile]** CLAUDE.md:497-498 ("v2 is the set before #57's evidence, which the frozen `0291`–`0298` read"), research/fdis_export.md:38 (the same words) and CLAUDE.md:273-274 ("`VERSION=v2` the pre-#57 set that `0291`–`0298` read"): the range takes in `0294` and `0296`.
  - Neither is frozen, and neither reads v2. They write v3's `ch_mad_visits` and `ch_rule_*` from 0310's `visits_link`, and this branch's run reran them to build v3.
  - scripts/README.md:161-164 lists the frozen set as 0291-0293, 0295, 0297 and 0298, and the headers of 0294 and 0296 say the same.
  - The range was copied from older sibling text (CLAUDE.md:537, the 0299 RUN line) rather than from the scripts.
  - A reader told that 0294 and 0296 are frozen on v2 would not rerun them after an evidence rebuild. The 0299 header says they must be rerun before publishing.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** NEWS.md:1-5: origin/main has moved since the last merge (af5da2d3). It released 0.21.0 (33d244c3, origin/main now 61acae4b). `git merge-tree --write-tree HEAD origin/main` reports a content conflict in NEWS.md (CLAUDE.md and planning/backlog.md auto-merge).
  - As it stands, the PR will read `dirty`, and GitHub starts no `pull_request` run while it does.
  - The development heading and bullet must end up above `# knowledge 0.21.0`, not under it.
  - Main's lines added since the merge carry no v3 claim to re-point.
  - **Rule:** none

- **[severity: fragile]** planning/active/progress.md:309: the sentence says "the plan files that moved on main changed comments and wording only". Between 667ed90 and 12f0bc26, main's research/fdis_export.md also changed measured values: passes per visit 2–8 became 2–24, the gradient median 3 became 4, and the channel-width median 2.2 became 2.6 (#470). That is not wording. Nothing the plan edits depends on those lines (the header and the v3 bullet only), so no work was wrong, but the record misstates what moved.
  - **Rule:** none

index, diff and changed files read from file
