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
