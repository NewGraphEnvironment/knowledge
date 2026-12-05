# Code-check round 1 (branch review of #365)

## Checklist read

- `code-check-python.md`: in full (no Python in the diff).
- `code-check-r.md`: by heading, 5 read ("`$` on a list partial-matches…", "`identical()` on two reader results…",
  "CSV whitespace…", "`match()` treats NA as a matchable VALUE…", "Inside a dplyr verb, a column named like a local
  variable wins"); 131 not read.
- `code-check-shell.md`: by heading, 0 read (the diff adds no shell; `system2()` wrappers unchanged); 77 not read.
- `code-check-spatial.md`: by heading, 0 read (no spatial code in the diff); 101 not read.
- `code-check.md`: the prose of all 14 H3s under `## Mechanisms`; 25 standalone headings not read.

Index, diff and changed files read from file.

## The tokens, against what they stand for

Measured 2026-12-05 on the main checkout's nine local evidence builds and the tracked ledgers and index.

| Token | Computed from | Stands for (what the guarded code reads or publishes) | Not covered by the token | Covered elsewhere? |
|---|---|---|---|---|
| `evidence_md5` in `.knw_fdis_evidence_input()` (R/receipt.R) | md5s of `visits_link`, `visits_species`, `walks` | v3's `inputs.evidence` (`version_id`) for all 16 tables 0299 publishes | `bcfishobs_fdis_match`, `access_check` | Yes: `.knw_evidence_extras_check()` (counts per class and the link run). `bcfishobs_fdis_match.csv` is byte-identical in all 9 local builds; `access_check.csv` differs between builds of one link run only in `km` (max 9.5e-11, under the receipt's 1e-6 rounding), so the run check covers its content |
| same | same | same | `fdis_sites` (0240), passes/age tables (0230), species tables (0290/0294/0296) | No, in either path (receipt or fallback); declared in 0299's WHY note, so not a finding by itself. The new 0294/0296 `SCHEMA` makes it sharper: finding 2 |
| same | same | that the build predates receipts | a ledger naming a receipt | Yes: `.knw_receipt_evidence()` refuses it |
| `evidence_id` (MANIFEST md5) | 7 files: the three visit tables, `fdis_sites.csv`, `reconcile.csv`, `sites.rds`, `fish.rds` | the archived build, and which extras a restore brings | `evidence_receipt.json`, the two extras | Receipt: `.knw_evidence_recipe_id()` at plan. Extras: the ledger check at plan, `knw_archive_put()`'s refusal of other bytes, the restore's md5 against the index. But a restore finds the build by recency of the batch holding the records, which the `evidence_id` does not pin: finding 1 |
| `link_run_uid` in the extras check | the ledger | that `access_check.csv` is this build's | bytes | Content equivalent within a run (above); 6 ledgers share run `20261103_163715-269b585a` |

## Findings

- **[severity: fragile]** R/archive.R:289-301 (`knw_archive_plan()`, normal path) with R/archive.R:389-425
  (`.knw_archive_batch_rows()`) and R/archive.R:664-673 (`knw_archive_pull()`) — a later archive of the same
  records can quietly drop the two tables from the restore again. `EVIDENCE_ONLY` (R/archive.R:224-242) checks
  which build a restore takes now. A restore takes the newest batch holding the record whose tune objects match
  (`rows_of(utils::tail(cands, 1))`), and the tune-object sets don't include `evidence_id`. The `evidence_id` covers
  `fdis_sites.csv` and `reconcile.csv` bytes that no ledger pins. So re-archiving the published keys from a checkout
  with a different `fdis_sites.csv` (or `reconcile.csv`) and no extras gives a new build id. For a pre-receipt
  ledger, the plan then only prints a message (line 298) and archives without the tables. That batch becomes the
  newest, so every later restore of the published records takes it and gets no extras. Then 0299 stops on "missing
  input", and a restore into a tree holding the extras is refused (line 670). This has already happened once:
  batches `20261120T040634Z-6cd2c6ba` (build `7fa6ad14…`) and `20261129T005822Z-df34a038` (build `cf4f0020…`) hold
  the same seven records and differ only in `fdis_sites.csv` (`2de46c60…` against `081ef5be…`), and the restore
  moved to the newer one. The normal path doesn't check whether the index already holds the extras for another
  build of the same records. So the guarantee that `EVIDENCE_ONLY` checks (a file added here is restored) can
  break after the check passes.
  - **Rule:** code-check.md "A proxy is not the property" ; code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** scripts/0296-ch-rule-build.R:20,46 and scripts/0294-ch-mad-build.R:29,60-62 — the
  `SCHEMA` default makes the wrong choice for the published build, and nothing holds `SCHEMA` to the evidence
  build.
  - In 0296, `barrier_schema = schema` labels `natural_barrier_dnstr`, but that column comes from `visits_link`
    (`barrier_dnstr_ch`, which 0310 read from its own schema). The evidence ledger records that schema
    (`settle_schema`), so the label can be derived from the ledger. Taking it from an independent env var means a
    run without `SCHEMA` writes `fresh_default` into the published `ch_rule_visits.barrier_schema` for a build on
    `fresh_default_minimal`.
  - In 0294, a run without `SCHEMA` reads the barrier column from `fresh_default`. On the database's host that is
    #145's full build (run `20261103_163715-269b585a`), not the published one.
  - The comment at 0294:60 says the barrier run is "ledgered so a table can be held to its evidence build's run",
    but nothing reads that ledger row. 0299 does not, and 0294 doesn't compare it with the evidence ledger's
    `link_run_uid`.
  - Meanwhile 0299's v3 description (scripts/0299-fdis-publish.R:143) now tells readers that "the barrier columns of
    ch_mad_visits and ch_rule_visits [are] read from that build's schema".
  - Both scripts default to the old behaviour, which this branch has shown to be wrong for the build being
    published. The only safeguard is the operator remembering to pass `SCHEMA` in #219's recipe.
  - **Rule:** code-check.md "A guard that fails toward pass" (its "Defaults that decide" and "a rule stated in a
    comment is not an enforced rule") ; code-check.md "One fact derived twice"

- **[severity: fragile]** scripts/0294-ch-mad-build.R:61 — the new ledger line calls `knw_build_record(conn, schema)`,
  which also calls `knw_discharge_load(conn)` (R/build_record.R:76). That function stops when
  `discharge.fwa_v1_segment_monthly`'s comment does not name `scenario historical` (R/link_walks.R:361-364). That
  happens after any ssp load (CLAUDE.md, "The segment flows can change under a run"). 0294 reads no database flow:
  `mad_pick` comes from `visits_link`. So after an ssp load, 0294, a step in #219's recipe, now fails on a check
  unrelated to its output, where before it ran.
  - **Rule:** none

No other defects found. These hold:
- The extras check partitions `bcfishobs_*` both ways, refuses NA or several `run_uid`s, and checks the receipt's
  sha256 where one exists.
- `knw_archive_put()` refuses an extra stored with other bytes, and its evidence-only guards run before the dry-run
  return.
- `knw_archive_pull()` dedupes evidence objects by `evidence_id` across batches, so extras added by a later batch are
  restored.
- `test-archive.R` (28), `test-evidence_receipt.R` (9) and `test-receipt.R` (14) pass under `NOT_CRAN=true` in a
  detached worktree at `fe8e562d`, with no failures or errors.
- `visits_link.csv` has no `schema` column, so the bare `schema` inside 0296's `transmute()` reads the local value
  today.

## Verdicts (session, 2026-12-05)

- Finding 1 **fixed.** `knw_archive_plan()` refuses to archive records again on a build without the two tables where the
  index holds them on a build the records were archived on ("restore them first"); test and mutation check.
- Finding 2 **fixed, differently from an env var.** `.knw_evidence_schema()` (`R/run_ledger.R`) reads the build's link
  run from `access_check.csv` and the one schema the ledgers name for it; `0296` takes `barrier_schema` from it with no
  setting, `0294` reads barriers there (or on `SCHEMA=` where the schema was renamed) and refuses a schema built by
  another run. Rerun on the restored build: `ch_mad_visits`, `ch_rule_visits` and `ch_rule_walks` byte-identical to the
  `SCHEMA=fresh_default_minimal` run; `SCHEMA=fresh_default` refused.
- Finding 3 **fixed.** `0294` reads the schema's run with `.knw_schema_run()`, which reads no flow load.
