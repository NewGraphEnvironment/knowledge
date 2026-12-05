# Findings — 0299 publishes knowledge/fdis/v3 from the restored published evidence build (#365)

## Issue context

**If we do it:** `knowledge/fdis/v3` can be published from the published evidence build as the run archive restores it, with every table and a receipt that names that build. **If we never do:** v3 cannot go up without rebuilding the evidence with `0310`. That moves the evidence md5s away from what every grade record and `knowledge/thresholds/v1` name, so it would need a regrade and a promotion.

Member of the publish umbrella, #301. It comes before the last open box in #219, the `knowledge/fdis/v3` upload.

## Problem

On 2026-12-04, #219's recipe ran on a clean checkout of `main` at `15a08d58`. `0336 PULL=TRUE`, `PLACE=FALSE 0230` and `ONLY=passes 0240` all ran clean. Then `0299` (no `PUBLISH`) stopped on two gaps:

- **Six inputs are missing.** `bcfishobs_fdis_match` and `access_check` are `0310` outputs the run archive does not store. `bt_use_visits`, `ch_mad_visits`, `ch_rule_visits` and `ch_rule_walks` are written by `0290`, `0294` and `0296`, and no step of the recipe runs them. The archive restores only `visits_link`, `visits_species`, `walks` and `fdis_sites`.
- **There is no evidence receipt.** v3 names its evidence by the `recipe_id` of the `evidence_receipt.json` that `0310` writes, and refuses a directory without one. The published build (ledger `scripts/logs/habitat/20261103_evidence_build_ledger.csv`) predates #160 and has none. A receipt records the run that wrote the tables, so one cannot be written for this build after the fact. The two receipt test builds from #165 match the published `visits_species` and `walks`, but their `visits_link` differs (`84256108…` against `c746c582…`), so `0299` would refuse their receipts too.

## Proposed

- [ ] `0299` names an evidence build from before receipts by its visit tables' md5s, as a grade receipt already does (`inputs$evidence`), and only when those md5s are the ones the published grade records' `evidence_md5` name. A build after #160 with no receipt is still refused. `inst/receipt/fdis.yaml` and `test-receipt.R` follow.
- [ ] `0336` archives and restores `bcfishobs_fdis_match.csv` and `access_check.csv` with their evidence build. They are held to the build's ledger wherever it records them, and to the `visits_link` written in the same run. The published build's two tables are uploaded once, from a checkout whose `visits_link` is `c746c582…`.
- [ ] #219's recipe gains a step after the restore and before `0299`: `0290`, `0294` and `0296` on the restored evidence (`0294` connects to the database holding the published build). Edit the recipe in #219's body.
- [ ] Rerun the recipe through `0299` without `PUBLISH` and read what it would publish. The upload itself stays in #219, on Al's word.

## Not this

- Rebuilding the evidence with `0310`, for the reason above.

## The published build's ledger is the minimal network's (2026-12-05)

Every `data/tune/*_grades_record.csv` (7) names one evidence, `c746c582…;6a2e28f1…;2e0f0f41…`, and one ledger,
`scripts/logs/habitat/20261103_evidence_build_ledger-derived_minimal.csv` (schema `fresh_default_minimal`, link run
`20261102_203300-60ab009d`), not `20261103_evidence_build_ledger.csv` (#145's full build, `fresh_default`, run
`20261103_163715-269b585a`) as the issue body says. The main checkout's `data/fdis/derived` and `derived_minimal` hold
the same five 0310 tables (md5s equal; `bcfishobs_fdis_match` `e39563a1…`, `access_check` `29371f22…`), and
`access_check.csv`'s `run_uid` is `20261102_203300-60ab009d`, the minimal ledger's `link_run_uid`. The checks read the
ledger the records name, so the plan holds; the issue body's ledger name is corrected in Phase 5.

So `0294`, which reads `fresh_default` hard-coded for its natural-barrier column, would read #145's full build, not
the published one. Decided (mechanism, consistency with the evidence): `0294` takes `SCHEMA` (default `fresh_default`,
its behaviour today), and #219's recipe runs it with the published ledger's `settle_schema` after checking that
schema's build run is the ledger's `link_run_uid`.

## The bcfishobs counts do not tell builds apart (2026-12-05)

Distinct `observation_key` per species × match in `bcfishobs_fdis_match.csv` equals the minimal ledger's 50
`bcfishobs_<sp>_<match>` rows exactly, but it equals every one of the 12 evidence ledgers since 2026-10-17 too:
`knw_bcfishobs_match()` reads 0230's sites and catch and the database's bcfishobs, none of which link moves. (212,680
rows, 212,059 distinct keys: a `many` record has one row per matched visit.) So the count check catches a truncated
or wrong-kind table, not another build's copy. What does discriminate: `access_check`'s `run_uid` (the link run), and
for a build from #160 on the receipt's sha256 per table. For the published build, the two tables are tied to it by
being written in the same run as its `visits_link`: in both directories the five tables' mtimes run
2026-11-03T08:32:26.48Z to 08:32:27.10Z, in 0310's write order (`visits_link`, `visits_species`, `walks`,
`bcfishobs_fdis_match`, `access_check`). Phase 3 rests the upload on that; the code says what its check covers and no more.

## The recipe reaches 0299's local write (2026-12-05, 20:16-20:19Z, at `c68894b`)

In this worktree, from `0336 PULL=TRUE` (evidence build `cf4f0020…`, the one a restore of the records takes):
`PLACE=FALSE 0230` wrote the pass, age and catch tables and kept `fish.rds` and `sites.rds` (`catch.rds` `a31fd7bb…`,
the ledger's `md5_catch`); `ONLY=passes 0240`; `0290` (29,399 visits, 4,389 with BT); `SCHEMA=fresh_default_minimal
0294` (ledger: `barrier_schema fresh_default_minimal run 20261102_203300-60ab009d`; 24,908 visits kept, 1,244 with CH);
`SCHEMA=fresh_default_minimal 0296` (24,908); the two extra tables copied in from the main checkout (its `visits_link`
the restored `c746c582…`). `0299` without `PUBLISH` wrote all 16 tables, each through `knw_publish()`'s column-by-column
check: fdis_sites 51,587; fdis_repeat_surveys 1,517; visits_link 45,529 (229 cols); visits_species 500,819; walks
775,488; bcfishobs_fdis_match 212,680; access_check 2,193; bt_use_visits 29,399; ch_mad_visits 24,908; ch_rule_visits
24,908; ch_rule_walks 439,509; fdis_passes 61,388; fdis_pass_catch 73,567; fdis_catch_age 66,015; fdis_pass_catch_age
75,273; fdis_age_codes 126. The receipt's `inputs.evidence` is `version_id`
`c746c582…;6a2e28f1…;2e0f0f41…`, its `recipe_id` `857e6150…`. Ledgers: `scripts/logs/habitat/20261205_*`.

## The two tables are in the run archive (2026-12-05, 20:20Z)

`EVIDENCE_ONLY=TRUE 0336` (dry run first: 7 of the build's objects marked held, 2 new) stored `bcfishobs_fdis_match.csv`
(`e39563a1…`) and `access_check.csv` (`29371f22…`) under `archive/knowledge/evidence/cf4f0020…/`, batch
`20261205T202007Z-67dff62b`, 10 index rows. They came from the main checkout's `data/fdis/derived`, identical to its
`derived_minimal` (the ledger's `evidence_dir`), written 0.6 s after the published `visits_link` in 0310's order. A
`0336 PULL=TRUE` into a scratch tree holding only the 7 grade records restored both at those md5s, beside `visits_link`
`c746c582…` (20:20-20:23Z).


| Error | Resolution |
|-------|------------|
