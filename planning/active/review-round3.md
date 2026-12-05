# Code-check round 3 (branch review of #365)

## Checklist read

- `code-check-python.md`: in full (the diff has no Python).
- `code-check-r.md`: by heading. Read 8: "`identical()` on two reader results tests the reader, not the file", "CSV
  whitespace: `trim_ws` and `strip.white` do not do what the name suggests", "`match()` treats NA as a matchable VALUE,
  so two unknowns join to each other", "`paste()` with a zero-length argument returns length ONE, not zero",
  "Postgres row order is never fixed unless the query fixes it, …", "An `information_schema` lookup by the literal
  table name misses what Postgres resolves", "Inside a dplyr verb, a column named like a local variable wins",
  "`[[` on a named ATOMIC vector with an absent key is an error, not `NULL`". 128 not read.
- `code-check-shell.md`: by heading. 0 read, because the diff adds no shell. 77 not read.
- `code-check-spatial.md`: by heading. 0 read, because the diff has no spatial code. 101 not read.
- `code-check.md`: the prose of the H3s under `## Mechanisms`, with "A guard that fails toward pass", "A fixture that
  cannot reach the failure mode" and "A proxy is not the property" read closely. Standalone headings not read.

## Mechanism

Every defect in rounds 1 and 2 has the same cause. A property of **the evidence build** was read from something that
sits next to the build, not from the build itself:

- the keys' records, where the build is its visit tables;
- an environment variable or a literal (`fresh_default`, the hard-coded run);
- the settle log's schema, where the property is the schema 0310 read;
- a reduced build-record lookup, which dropped the log-runs check.

Each of those stand-ins agrees with the build in the cases the author had in mind. None is equivalent to it. Round 3's
one finding has the same shape: **a link run treated as if it named one build**. One link run can carry several
evidence builds. The tracked ledgers show three untagged builds on run `20261017_004619-3f4c713b` (the 1017, 1022 and
1027 ledgers) and six on `20261103_163715-269b585a`.

## Enumeration (every place, held to what, holds?)

Columns for the builds a place can meet: **P** is the published pre-receipt build; **R** is a post-#160 build with a
receipt; **T** is a tagged EVIDENCE_DIR build; **G** is a later regrade on the same build.

| # | Place | Stands for | Held to | P | R | T | G |
|---|---|---|---|---|---|---|---|
| 1 | `knw_archive_plan()`: the extras check per ledger, `.knw_evidence_extras_check(evidence_dir, l)` | the two tables are this build's | `l` is the ledger the records name. The records are held to the build by `evidence_md5` equal to `ev_md5`, and the ledger is held to the build's sites/fish md5s by `.knw_archive_ledger_check()`. The extras are held to the ledger by per-class counts (accepted as not separating builds) and by the link run. For R, the receipt's sha256 holds them | yes (accepted) | yes | yes | yes |
| 2 | the same, `ledger names a receipt` ⇒ the extras are required | a post-#160 build always has them | the ledger's `evidence_receipt` row | yes | yes | yes | yes |
| 3 | `knw_archive_plan()`: refusal to re-archive without the extras, R/archive.R:306-319 | "this build was archived with them" | the three visit tables' md5s against the index's evidence rows (round-2 fix). Probed: fires for the same records and for new records on the same build | yes | yes | yes | yes |
| 4 | `knw_archive_plan(evidence_only=TRUE)`: the build a restore takes | the folder a pull of the records reads | `.knw_archive_batch_rows()`, the function the pull calls, with the same local-file narrowing. The live index resolves all 7 published records to `cf4f0020…`, which holds both tables with the local md5s | yes | yes | yes | yes |
| 5 | `knw_archive_put()`: a plan of the evidence alone needs a run archived on `ev_id` | the build is one a restore can reach | index rows for the `evidence_id` with a key | yes | yes | yes | yes |
| 6 | `knw_archive_put()`: an extra table stored with other bytes is refused | written once per build folder | the object path (`evidence/<id>/…`) and its `source_md5` | yes | yes | yes | yes |
| 7 | `knw_archive_pull()`: local extras refused where the archived build has none | a local copy is another build's | which files the archived build's objects list | yes | yes | yes | yes |
| 8 | `.knw_evidence_schema()` (0294, 0296, 0299): the run | the build's link run | `access_check.csv` in the same directory as the visit tables. 0310 writes it with them. 0299 also holds it to the ledger (P) or to the receipt (R) | yes | yes | yes | yes |
| 9 | `.knw_evidence_schema()`: the schema | the schema 0310 read | the ledger's `build_record` line (round-2 fix); `settle_schema` only where no ledger has the line; exactly one name per run, else it stops. Every tracked line matches the regex. Live: `fresh_default_minimal` for P | yes | yes | yes | yes |
| 10 | 0294: `schema` (`SCHEMA` or the build's) is the database schema the barriers are read from | the evidence build's tables in the database | `.knw_schema_run()`: `log_recompute`'s run must equal the build's run, and `.knw_build_log_runs()` refuses a schema written to later (round-2 fix). The identifier is validated before `sprintf` | yes | yes | yes | yes |
| 11 | 0294's `barrier_schema` ledger line | the schema read, and its run | the values just checked (#10) | yes | yes | yes | yes |
| 12 | 0296's `barrier_schema` column | the schema of `visits_link`'s `barrier_dnstr_ch` | #9, from the same directory as `visits_link`. Live: `fresh_default_minimal` | yes | yes | yes | yes |
| 13 | `.knw_fdis_evidence_input()`, the fallback path | v3's evidence input is the published build | one `evidence_md5` and one ledger across every record; `.knw_receipt_evidence()` holds the local visit tables to that md5 and refuses a ledger that names a receipt; extras held to that ledger | yes | n/a | n/a | yes |
| 14 | `.knw_fdis_evidence_input()`, the receipt path | v3's evidence input is the build in `dir_in` | the receipt's sha256 of every table published | n/a | yes | n/a | yes |
| 15 | 0299:239-247 and the v3 text ("`{schema}`, link run {run}, **the build the published tuning reads**"; the stop message "v3 is the evidence the published tables were graded on") | the build in `dir_in` is the one the published grade records were graded on | **the link run only** (`run_uid` of the records against `access_check.csv`). On path R nothing compares the visit tables with the records' `evidence_md5` | yes (via #13) | **no** | n/a (`dir_in` is fixed) | yes |
| 16 | 0299: `_minimal$` | the text's "minimal network" | the schema name in #9; the run check keeps out a 4-group proof such as `zz415_minimal` | yes | yes | n/a | yes |
| 17 | 0299: the species-table text ("barrier columns … read from that build's schema") | `ch_mad_visits` and `ch_rule_visits` came from this build | not checked in 0299. Accepted tradeoff: the species tables are not tied to the build, and the WHY note says rerun them. Branch-run 0294 and 0296 hold it themselves (#10, #12). Live `ch_rule_visits` carries `fresh_default_minimal` | accepted | accepted | n/a | accepted |
| 18 | CLAUDE.md, NEWS and `research/`: `cf4f0020…`, `fresh_default_minimal` | facts about the published run | measured here: the batch resolution in #4 and the schema in #9 | yes | n/a | n/a | n/a |
| 19 | 0336: the "already archived" markers and the "new" bytes count | display only | the index's `(object, source_md5)` | yes | yes | yes | yes |

## Findings

- **[severity: fragile]** scripts/0299-fdis-publish.R:239-247 (with R/receipt.R:135). The guard says it holds "the
  build v3 describes is the one the published tuning read". Its stop message says "v3 is the evidence the published
  tables were graded on". It compares only the **link run** in `access_check.csv` with the grade records' `run_uid`.
  - A link run is not a build: the tracked ledgers show three untagged evidence builds on run
    `20261017_004619-3f4c713b`.
  - On a build that has an evidence receipt, `.knw_fdis_evidence_input()` returns the receipt's `recipe_id` at line 135
    before it reads any record.
  - So no code compares the visit tables with the records' `evidence_md5`. A rebuild on the published run would pass
    and be published with the text "the build the published tuning reads". Examples: a 0310 rerun on another database
    or fresh version, which moved 245 placements in #246; a #160-era rebuild with a receipt.
  - Only the published pre-receipt build is safe, because the fallback path holds its md5 (#13 above).
  - Probe, read-only: a temporary directory with `access_check.csv` on run `20261102_203300-60ab009d`, visit tables of
    other bytes, and `.knw_evidence_recipe_id` mocked to return an id. Both 0299 checks passed (`runs_rec` identical,
    `_minimal$` TRUE), and `.knw_fdis_evidence_input()` returned the recipe_id. The directory's visit md5s were not the
    records' `c746c582…;6a2e28f1…;2e0f0f41…`.
  - Fix: hold the three visit tables' md5s to the records' single `evidence_md5` on both paths, or drop "the build the
    published tuning reads" from the text and the message.
  - **Rule:** code-check.md "A proxy is not the property"
  - **Inside a round-2 fix?** yes (round 2's finding 4 added the run check and the text it guards)

The other 18 places in the enumeration hold for every build they can meet, or sit under a stated accepted tradeoff.

Index, diff and changed files read from file.

## Verdicts (session, 2026-12-05)

- The one finding **fixed.** 0299 holds the three visit tables to the single `evidence_md5` every published grade
  record names before either evidence path (receipt or md5 fallback), so a build with a receipt on the published run
  but other visit tables is refused; the link-run check stays. Proved by a copy of the restored build with one visit
  table changed (below), and the restored build still writes its 16 tables.
