## Outcome

Backlog move 39 (batch 58): 20 scanned reports with no text layer were OCRed with `ocrmypdf --deskew --language eng`,
replaced in the group library by `replace` rows of `data/zotero_attachment_verdicts.csv` (#385: three for
`habitat_modelling`, two of them also in `coho` and one also in `bull_trout_grayling`; #397: 17 for `peace`), and the four
stores were updated with their whole build lists and pushed. The four Peace fish-passage report items now carry the title,
authors and date their report repositories' citation files give (#417), and the Stream Inventory Sample Sites catalogue
page is two references, one per year captured, by the owner's answer at the plan gate (#318): the two 2024 items merged
(the snapshot moved to the kept one, `moe2024StreamInventory`), the 2020 item unchanged, no cited key changed. The one
quoted scan, Stanislawski 1997, verified against the new file with `0280`'s counts unchanged; one research quote was
re-quoted around the OCR's "lt" for "It". The fourth store, `bull_trout_grayling`, was a mechanism choice the issue did not
name (the grayling scan is in its build list). What the run taught: the check after an update reads `changed` for kept
documents whose items were edited after their record (13 in `coho`, 111 in `bull_trout_grayling`, 147 in
`habitat_modelling`), none of them one of the 20; and a tool's own notices print a per-user temporary path into a log, which
a public repository must not carry, so the logs were scrubbed before they were committed.

## Measurement

20 scans, 1,459 pages, every output's page count equal to its source's (the 363-page file with a damaged cross-reference
table OCRed in 64 s to 56,167 words); the 20 hold 224 to 56,167 words each (`why` cells of the verdict rows). Pages with under
8 words were looked at and are blank backs, dividers, maps, photo plates and forms. `0275`: 142 rows, 27 applied and 0
failed, a no-op dry run with 0 not done. Stores: `coho` 53 to 55 documents, `bull_trout_grayling` 208 to 209, `peace` 98 to
115, `habitat_modelling` 511 to 514, 0 dropped; the 20 documents hold 4 to 1,137 chunks each. `ACTION=check`: `peace` reads
exactly the four patched report items as `changed`, as planned. `devtools::test()` 0 failed, 3,060 passed. Code-check: three
rounds, an enumeration of 126 statements ended it.

## Evidence

`scripts/logs/rag/20261215_0275_395_*`, `scripts/logs/rag/20261215_0150_395_*`, `scripts/logs/habitat/20261214_literature_verify*`.
Rounds and verdict: `review-round*.md`, `review-verdict.md`.

## Owed

- Tick move 39 and batch 58 in `planning/backlog.md`, with the PR link
- Mark the four member rows of #395 done by hand once the PR has merged

Closed by: the pull request for branch 395-backlog-move-39-habitat-modelling-and-pe
