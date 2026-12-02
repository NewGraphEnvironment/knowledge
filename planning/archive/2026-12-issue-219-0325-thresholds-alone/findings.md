# Findings — 0325 names the minimal network and can publish the thresholds alone (#219)

## Issue context

**If we do it:** `0325` describes the published run truly (link's minimal network, run `20261103_0838`, promoted 2026-11-13 in #120) and can upload the thresholds set alone, so `knowledge/thresholds/v1` can go to the bucket for NewGraphEnvironment/link#346 while the grade set waits. **If we never do:** the first public upload of either set says it was tuned on link's province-wide `default` run (#57) with `config = "default"`, which a published version keeps until a forced republish; and the thresholds cannot be published without the grades.

Member 1 of the publish umbrella, #301 (which folded in #220).

## Problem

- The thresholds set's `note` reads "on link's province-wide default run (knowledge#57)"; the grade set's description says "One row per link default segment"; every row of both carries `config = "default"`. Since the promotion the segments and picks are the minimal network's (`fresh_default_minimal`, link run `20261102_203300-60ab009d`).
- `0325` uploads both sets in one run; there is no way to upload the thresholds alone.
- Nothing has been uploaded under `knowledge/thresholds/` or `knowledge/habitat_grade/` (checked 2026-11-15), so this is the first version either set publishes.

## Proposed

- [ ] Decide at the gate what names the network on each row: `config` plus a `network` column, or the schema name in `config`. A stored-data decision.
- [ ] The two sets' `note` and `description` say the minimal network and the run, in words that stay true after the next promotion.
- [ ] An option that publishes the thresholds set alone (the grade set waits for a province-wide `default_parent` build, NewGraphEnvironment/link#490, and a regrade on it).
- [ ] The receipt yamls and `test-receipt.R` follow any column added.

## Owed after the merge (each upload on Al's word, on the database's host)

- [ ] `PUBLISH=TRUE 0299`: `knowledge/fdis/v3`, which every row names as its evidence (the bucket holds v1 and v2 only). From move 6 (#175) v3 has 13 tables, the two pass tables (`fdis_passes`, `fdis_pass_catch`, #225) among them: restore the published build with `0336 PULL=TRUE` (its `sites.rds`, which a `0230` rerun does not reproduce, #246), `PLACE=FALSE 0230` for the passes (written before placement, byte for byte, with no database, leaving the restored `sites.rds` and `reconcile.csv` alone), then `ONLY=passes 0240`, which writes the pass CSVs and leaves the restored `fdis_sites.csv` (md5 `2de46c60…`) as archived. Then tell the private detection package's issue that the pass tables are up.
- [ ] `PUBLISH=TRUE 0325` with the thresholds-only option: `knowledge/thresholds/v1`, checked against its manifest after it lands.

## Exploration (2026-12-01)

- `config` is set in two places, `R/thresholds_table.R:180` (argument, default `"default"`; `0325` never passes it)
  and `scripts/0325-publish.R:55,180` (the provenance and the grade rows). Nothing in R/, scripts/, data-raw/ or
  tests reads the column.
- The grade records (`data/tune/<key>_grades_record.csv`, tracked) carry link's tokens: for the published run
  `cut-min acc-v5 grad-seg q-fwapg`, link 0.78.1, tune_run `20261103_0838`. The evidence ledger
  (`scripts/logs/habitat/20261103_evidence_build_ledger-derived_minimal.csv`) names `settle_schema =
  fresh_default_minimal`. link's bundle name (`default_minimal`) is recorded nowhere in knowledge.
- `knw_thresholds_table()` reads only tracked files (`data/tune/*_{summary,tune,groups}.csv`, `data/compare/*_compare.csv`),
  so a thresholds-only `0325` that takes its grade-side checks from the records needs no ignored data and no database.
- `data/thresholds.csv` is pinned by `method.rds` (`meta$md5`, the whole file) and `chinook_rearing.rds`
  (`meta$md5_rows`, the CH rearing rows with the header line, `.knw_rows_md5()`); `test-vignette-data.R` fails when
  either moves. Both bundle scripts need the published build's database (m4, `PGSERVICE=fresh_local`).
- The receipt yamls `inst/receipt/{thresholds,habitat_grade}.yaml` list tables and summaries, not columns.
- Nothing is uploaded under `knowledge/thresholds/` or `knowledge/habitat_grade/` (issue body, checked 2026-11-15).

## Errors Encountered

| Error | Resolution |
|-------|------------|
