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

## Errors Encountered

| Error | Resolution |
|-------|------------|
