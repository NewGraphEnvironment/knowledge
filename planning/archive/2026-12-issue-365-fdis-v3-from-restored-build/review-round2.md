# Code-check round 2 (branch review of #365)

## Checklist read

- `code-check-python.md`: in full (no Python in the diff).
- `code-check-r.md`: by heading, 6 read ("`identical()` on two reader results tests the reader, not the file",
  "CSV whitespace: `trim_ws` and `strip.white` do not do what the name suggests", "`match()` treats NA as a matchable
  VALUE, so two unknowns join to each other", "Postgres row order is never fixed unless the query fixes it, …",
  "An `information_schema` lookup by the literal table name misses what Postgres resolves", "Inside a dplyr verb, a
  column named like a local variable wins"); 130 not read.
- `code-check-shell.md`: by heading, 0 read (the diff adds no shell); 77 not read.
- `code-check-spatial.md`: by heading, 0 read (no spatial code in the diff); 101 not read.
- `code-check.md`: the prose of all 14 H3s under `## Mechanisms`; 25 standalone headings not read.

Index, diff and changed files read from file.

## The tokens, against what they stand for

| Token | Computed from | What the guarded code reads or publishes | Not covered by the token | Covered elsewhere? |
|---|---|---|---|---|
| `evidence_md5` in `.knw_fdis_evidence_input()` (fallback path) | md5s of `visits_link`, `visits_species`, `walks` | v3's `inputs.evidence` (`version_id`) for the 16 tables 0299 publishes | `bcfishobs_fdis_match`, `access_check` | Yes, `.knw_evidence_extras_check()` against the records' one ledger. It checks per-class counts, which don't discriminate between builds (accepted), and the link run. `.knw_receipt_evidence()` holds the local visit tables to the md5 and refuses a ledger that names a receipt |
| same | same | same | `fdis_sites`, pass and age tables, species tables (0290/0294/0296) | No. Accepted, and stated in 0299's WHY note |
| `evidence_id` (MANIFEST md5) | the 7 MANIFEST files | the archived build, and which extras a restore brings back | `evidence_receipt.json`, the two extras | Extras: the ledger check at plan time, `knw_archive_put()`'s refusal of an object stored with other bytes, and the restore's md5 check against the index. The restore collects evidence objects by `evidence_id` across batches, so extras added later by `EVIDENCE_ONLY` come back. The round-1 guard against archiving without extras keys on the **records**, not on the build's ledger or visit tables (finding 1) |
| `run_uid` in `access_check.csv`, in `.knw_evidence_schema()` | 0310's settle log (`st$run_uid`), which 0310 held its `SCHEMA` to through `knw_build_record()` | 0294: which schema the barriers are read from (default) and the run the database schema must have. 0296: the `barrier_schema` label | The schema name 0310 actually read from. The function returns the ledger's `settle_schema`, which 0310 does not require to equal its `SCHEMA` (finding 2). Also whether the schema was written to after its build (finding 3) | The run itself: yes, `.knw_schema_run()` in 0294. The name: no |
| `log_recompute` run in `.knw_schema_run()` | `<schema>.log_recompute` | that the database schema is the evidence build's | link runs logged into `<schema>.log` after the build | No. `knw_build_record()` refused these through `.knw_build_log_runs()`, and the round-1 fix dropped that call along with the flow load (finding 3) |

## Findings

- **[severity: fragile]** R/archive.R:303-315 (`knw_archive_plan()`, the branch with no extras present). The round-1
  guard only refuses when the index holds **these same records** on a build that has the two tables. The harm it
  exists to prevent comes from the build: a restore of a run graded on that build would lose the extras. That harm
  is reached just as well by **new** records that name the same visit tables and ledger. Case: a regrade on the
  published pre-receipt evidence (a gate or prior change regrades every key), archived (0335 → 0336) from a checkout
  that has no extras and a different `fdis_sites.csv` or `reconcile.csv`. That checkout gets a new `evidence_id`, and
  `had` is empty because the new record md5s are not in the index. So the build is archived without the tables, with
  only a message. A restore of the newly published records takes that build, gets no extras, and 0299 v3 stops,
  although the archive holds them under `cf4f0020…` for the same ledger and visit tables. Probed in a detached worktree
  with the test fixtures:
  1. Archive run A with extras.
  2. Write a second run (another `tune_run` and grade) on the same evidence and ledger.
  3. Delete the extras and change `reconcile.csv`.
  4. `plan_of()` did not refuse. A pull of the new record restored neither table.

  Keying `had` on the plan's `ev_md5` and ledger (the `evidence_md5` that the archived tune rows' records carry, or
  the evidence build's tables), rather than on the record md5s, covers both cases.
  - **Rule:** code-check.md "A proxy is not the property" ; code-check.md "A guard's scope, escape hatches, and remedies"
  - **Inside a round-1 fix?** yes

- **[severity: fragile]** R/run_ledger.R:121-122 (`.knw_evidence_schema()`), used by scripts/0296-ch-rule-build.R:21
  and scripts/0294-ch-mad-build.R:30. The function returns the ledger's `settle_schema` as "the schema the build was
  built on". That value is the schema the **settle log** names (scripts/0310-evidence-build.R:151). It is not the
  schema 0310 read `barrier_dnstr_ch` from, which is 0310's own `SCHEMA`.
  - 0310 allows the two to differ by design: its comment at lines 139-140 says the #92 build ran
    `SCHEMA=fresh_default_20261017` on fresh_default's settle log, because a provincial schema is renamed after its
    run.
  - The schema 0310 really read is in every ledger since 20261027 as the `build_record` line
    (`build: schema <x>, run <y>; …`).
  - For such a build, 0296 writes `barrier_schema = fresh_default` into the published `ch_rule_visits`. That names a
    schema that by then holds another run. 0299's v3 text states the barrier columns were "read from that build's
    schema".
  - 0294's default fails loudly in this case (the run check refuses), so the wrong value persists only in 0296's
    label.
  - All of today's post-#120 ledgers have `settle_schema` equal to the `build_record` schema, so the published build
    is unaffected. Reading the schema from `build_record` (or checking the two agree) makes it the property itself.
  - **Rule:** code-check.md "A proxy is not the property"
  - **Inside a round-1 fix?** yes

- **[severity: fragile]** R/build_record.R:151-158 (`.knw_schema_run()`), called at scripts/0294-ch-mad-build.R:63.
  The round-1 fix for finding 3 replaced `knw_build_record()` to avoid its flow-load check. `knw_build_record()` also
  ran `.knw_build_log_runs()`, which refuses a schema where a link run was logged in `<schema>.log` at or after the run
  `log_recompute` names ("link wrote to the schema after its build", #145), and a schema whose tokens disagree.
  `.knw_schema_run()` reads only `log_recompute`. So 0294 now accepts a schema that a later partial link run wrote
  into, as long as `log_recompute` still names the evidence build's run, and reads its barrier tables as that build's.
  `.knw_build_log_runs()` reads no flow load, so calling it in `.knw_schema_run()` (or from 0294) restores the check
  without bringing back round-1 finding 3.
  - **Rule:** code-check.md "A guard that fails toward pass" ("Where a new guard replaces an old one, prove they catch
    disjoint sets by restoring the old")
  - **Inside a round-1 fix?** yes

- **[severity: fragile]** scripts/0299-fdis-publish.R:115 and :262. v3's `visits_link` description and dataset
  description hard-code `fresh_default_minimal, link run 20261102_203300-60ab009d` as the build v3 is on. Nothing
  compares this with the build being published. The run is already in hand from `access_check.csv`'s `run_uid`, which
  the fallback path's extras check holds to the ledger. So `PUBLISH=TRUE` from any other evidence build would publish
  descriptions naming a network and run the tables are not from, with no refusal. That includes a later
  receipt-bearing build on another link run, for which the receipt path is the one 0299 is designed for.
  - **Rule:** code-check.md "A guard that fails toward pass" ("A comment stating a property is an unexecuted claim")
  - **Inside a round-1 fix?** no

## What holds

- **Round-1 finding 1's fix:** for the records it names, the guard fires. In the fixture test, and in the restore
  path, `evidence_id` dedup means re-archiving the same build without extras would lose nothing (the guard
  over-refuses there, which is harmless). Its scope is finding 1 above.
- **Round-1 finding 3's fix:** `.knw_schema_run()` validates the identifier before `sprintf` into SQL and returns the
  same `string_agg` that `knw_build_record()$run_uid` does. So it compares like with like against the
  `access_check.csv` run that 0310 held to that value.
- **0296:** `visits_link` has no `schema` column, so the bare `schema` in its `transmute()` is the local value.
- **`.knw_evidence_extras_check()`:** a missing `run_uid` column, an NA run, partial extras and class-count
  differences in either direction each stop.
- **Tests:** in a detached worktree at HEAD, under `NOT_CRAN=true`: test-archive.R 164, test-run_ledger.R 28,
  test-receipt.R 108 and test-evidence_receipt.R 40 expectations passed, with 0 failed and 0 errors.

Index, diff and changed files read from file.

## Verdicts (session, 2026-12-05)

Three of four findings are inside round 1's fixes, so from here only an enumeration ends the loop.

- Finding 1 **fixed.** The re-archive refusal is keyed on the build (its three visit tables' md5s in the index), not on
  the records; a later run graded on the same build is held too. Test added; the round-1 key fails it.
- Finding 2 **fixed.** `.knw_evidence_schema()` reads the schema 0310 read from the ledger's `build_record` line
  (schema and run), and `settle_schema` only for a ledger without one. Test added; a settle-only reader fails it.
- Finding 3 **fixed.** `.knw_schema_run()` calls `.knw_build_log_runs()` again (it reads no flow load).
- Finding 4 **fixed.** 0299 fills v3's schema and run from the build (`{schema}`, `{run}`), refuses a build whose link
  run is not every published grade record's, and one whose schema is not a minimal network's, which the text calls it.
  Rerun on the restored build: the 16 tables byte-identical to round 1's, the text filled.
