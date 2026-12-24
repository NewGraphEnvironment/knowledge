## Checklist read

- code-check-python.md: in full (nothing in the diff is Python).
- code-check.md: the prose of every H3 under `## Mechanisms` (table rows skipped), plus "Documentation Staleness". The other stand-alone, Security and Spreadsheets headings were not read (about 20): the diff is prose, ledgers and planning text, plus one R comment block.
- code-check-r.md: no heading read in full. The only R change is a comment block, and no heading names a tool or shape it uses (about 150 not read). For finding 1 I checked by hand, in R, that readr and arrow write different CSV bytes.
- code-check-shell.md: no heading read, since the diff has no shell (about 110 not read).
- code-check-spatial.md: no heading read, since the diff has no spatial code (about 110 not read).

Facts checked against the repo, git history and the public bucket:
- The bucket's `knowledge/fdis/v3/manifest.json` and `receipt.json` answer 200 to an unsigned GET.
- All 16 manifest tables equal findings.md's Phase 2 table on rows, bytes and sha256 (compared by script: 0 differ).
- Manifest: `published_from_commit` `12f0bc2`, `built` `2026-12-23T16:00:39Z`.
- Receipt: commit `12f0bc26…`, version 0.20.5, evidence `version_id` (the three visit-table md5s) and `recipe_id` `466aada7…` as recorded.
- The bucket's `fdis/README.md` is byte-identical to `data/fdis_README.md` at HEAD.
- `12f0bc26` is on origin/main.
- progress.md's commit shas (a21bdeb9, d62dd892, aced17b3, 25b88902, b628f8d6) exist on the branch, with matching subjects.
- The three 20261223 ledgers are byte-identical to the 20261205 copies, and no reader globs the species ledgers.
- All 16 row counts appear in #365's archived findings. Its `recipe_id` there is `857e6150…`.
- PR #366 merged 2026-12-18. #339 and #365 are closed; #219 and #301 are open.
- The installed crate is 0.26.0, and its NEWS since 0.25.0 matches findings.md's summary.
- `0299`'s VERSION default is v3, and its PULL path refuses an existing CSV.
- NEWS's development heading sits above 0.20.6, as at earlier releases.
- Remaining copies of "v3 unpublished" outside the diff sit only in closed moves' records in the backlog (lines 397, 640, 754) and in historical research text.

Private text: I searched the diff for home paths, host names, tunnel, port and service references, credential paths, password-manager references, private repository links or `name#N` references, and client identifiers. None found, with one exception. progress.md line 37, inside the committed resume block, carries a bare private repository name. It is not a link or a `name#N`, the repo's public sweep does not match it, the same name already appears in tracked `CLAUDE.md` and in `planning/archive/`, and the block is round 1's accepted verbatim copy. So I do not raise it as a finding.

## Findings

- **[severity: fragile]** CLAUDE.md:273 (and research/fdis_export.md:36-37, "`PULL=TRUE` restores `data/fdis/derived/`") — the new sentence says `PULL=TRUE` restores a published version, v3 by default. Before this branch the text limited the pull to `VERSION=v2`, whose only readers (the frozen `0291`–`0298`) pin no md5. For v3, `0299`'s pull also writes the five evidence tables (`visits_link`, `visits_species`, `walks`, `bcfishobs_fdis_match`, `access_check`) into `data/fdis/derived/`, and it writes them with `arrow::write_csv_arrow()`. That writer quotes strings, writes `true`/`false` and leaves NA empty, unlike the readr CSVs `0310` wrote (checked by hand on a one-row frame). So the restored tables' md5s are not the `evidence_md5` (`c746c582…;6a2e28f1…;2e0f0f41…`) that every grade record names. `0320`'s keep-check, `0330`, `data-raw/vignette_method.R` and `test-vignette-data.R` (wherever the files exist) all refuse them. The sha256 check the pull runs is on the Parquet, not on the CSV the readers pin, so a reader taking "restores" at its word gets an evidence directory no md5-pinned step accepts. The build-faithful restore stays `0336 PULL=TRUE`, which CLAUDE.md names elsewhere. Nothing is lost, since the pull refuses an existing CSV, but the sentence now directs a restore that fails every md5 check downstream. Neither earlier round changed these lines.
  - **Rule:** code-check.md "A proxy is not the property"

- **[severity: fragile]** planning/active/task_plan.md:38 — "It takes no `SCHEMA`" about `0294` is wrong. `scripts/0294-ch-mad-build.R:31` reads `Sys.getenv("SCHEMA", ev_schema)`: the schema defaults to the evidence ledger's and is held to its run (lines 63-66), and the header's RUN line documents `[SCHEMA=<schema>]`. #365's archived findings ran it as `SCHEMA=fresh_default_minimal 0294`. This is a recorded claim about what a script does, in the planning record that gets archived.
  - **Rule:** none

- **[severity: fragile]** planning/active/task_plan.md:123-124 — this sentence calls the detection package private and says its issue "is named in no public text". The package's repository is public (checked with `gh repo view`). The note went on a merged pull request, not an issue, as findings.md:165 and progress.md:95 record by number. Nothing leaks, but the record misstates both the target and why it went unnamed, and findings.md then names what the plan says is never named.
  - **Rule:** none

index, diff and changed files read from file
