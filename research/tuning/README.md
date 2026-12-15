# Tuning pages, one per key

**Verified:** generated with the pages it lists · **Issues:** #90, #64, #211, #232 · **Produced by:**
`data-raw/tuning_reports.R` · **Status:** generated; this opening is `blocks/_opening.md`, and the table is the
tracked tables'.

One research page per tuned species and stage, generated from the tracked tables by `data-raw/tuning_reports.R`. The
method is the methodology article, <https://newgraphenvironment.github.io/knowledge/articles/tuning-method.html>; a
page gives one key's result.

Every page has the same sections in the same order. A plain-language walk with a before/after table comes first; then
the life history and prior, the evidence, what the data supports, the recommended rule and why, what it draws on
link's segments, and what is left open; then the specification: the checks in the order of `inst/method/checks.csv`,
the nested selection by fold, the grade, what the rule is not, and the provenance, with the md5 of the files the
page is generated from. A page's
prose is its block, `blocks/<page>.yml`, which types no digit outside a placeholder, and whose expectations stop the
generator when a claim they test no longer holds; the tables fill the rest. A key with no block has a row below and no page yet. A page is
held to a fresh regeneration by `tests/testthat/test-tuning-report.R`, so a promotion that moves the tables stales it
until `data-raw/tuning_reports.R` is run again.

22 keys have a summary in `data/tune/`: 6 fitted, 8 no_response, 4 no_stream_rule, 3 not_modelled, 1 underpowered. "km changed" is the tuned rule's stream km less `default`'s under the comparison's tuned structure, its `ALL` row; "checks away or not run" names the checks of `inst/method/checks.csv` that point away from their rule or were not run for the stage, the reported checks aside.

| key | status | rule | km changed | grade | checks away or not run | page |
|---|---|---|---|---|---|---|
| BT_rear | fitted | MAD ≥ 0.35 m³/s, gradient ≤ 10.49 %, no near-a-river allowance | -106,967 (-43.1 %) | published | `fdis_inside` | [bull_trout_rearing.md](bull_trout_rearing.md) |
| BT_spawn | fitted | channel width ≥ 2 m, gradient ≤ 25 %, a ≥ 1 m³/s river within 500 m | 87,248 (65.0 %) | published | `bcfishobs_lift`; not run: `fdis_inside` | [bull_trout_spawning.md](bull_trout_spawning.md) |
| CH_rear | fitted | MAD ≥ 0.75 m³/s, gradient ≤ 9 %, a ≥ 3 m³/s river within 1,000 m | -17,145 (-16.4 %) | published | none | [chinook_rearing.md](chinook_rearing.md) |
| CH_spawn | no_response | — | — | — | — |  |
| CM_rear | no_stream_rule | — | — | — | — |  |
| CM_spawn | no_response | — | — | — | — |  |
| CO_rear | fitted | MAD ≥ 0.1 m³/s, gradient ≤ 5.49 %, a ≥ 3 m³/s river within 2,000 m | -2,344 (-2.6 %) | withheld | `curve_gate` |  |
| CO_spawn | no_response | — | — | — | — |  |
| GR_rear | fitted | channel width ≥ 1.5 m, gradient ≤ 5.49 %, no near-a-river allowance | 8,858 (11.3 %) | published | `nested`, `fdis_inside`, `bcfishobs_lift` |  |
| GR_spawn | no_response | — | — | — | — |  |
| KO_rear | no_stream_rule | — | — | — | — |  |
| KO_spawn | not_modelled | — | — | — | — |  |
| PK_rear | no_stream_rule | — | — | — | — |  |
| PK_spawn | no_response | — | — | — | — |  |
| RB_rear | not_modelled | — | — | — | — |  |
| RB_spawn | not_modelled | — | — | — | — |  |
| SK_rear | no_stream_rule | — | — | — | — |  |
| SK_spawn | no_response | — | — | — | — |  |
| ST_rear | fitted | MAD ≥ 0.5 m³/s, gradient ≤ 8.49 %, a ≥ 1 m³/s river within 250 m | -14,873 (-17.5 %) | published | `nested` |  |
| ST_spawn | no_response | — | — | — | — |  |
| WCT_rear | underpowered | MAD ≥ 0.03 m³/s, gradient ≤ 25 %, no near-a-river allowance | 3,803 (18.4 %) | withheld | `nested`, `curve_gate`, `power`, `fdis_inside`, `bcfishobs_lift` |  |
| WCT_spawn | no_response | — | — | — | — |  |
