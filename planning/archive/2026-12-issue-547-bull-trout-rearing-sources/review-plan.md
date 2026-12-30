# Plan review: seven more sources on bull trout rearing's limits (#547)

Blockers raised: 0
Owner forks: 0

One reviewer, 2026-12-29, on the draft plan against the issue, its gate, the code and the data. 17 findings; each was checked in
the file it names before it was folded in, and none was declined.

| # | kind | finding | verdict |
|---|---|---|---|
| 1 | Ordering | the bull trout page pins row 124, so changing it a phase before the page is made again breaks the suite | true (`R/tuning_report.R`); pinned rows, register, block and page are one commit in Phase 3 |
| 2 | Ordering | if #351 merges first, renumbering needs the gate, the register's test and the page run again | true; Phase 4 says so |
| 3 | Gap | an item holding a PDF refuses an abstract row, so Isaak 2022's appendix rules one out | true (`scripts/0280`); in the decisions |
| 4 | Gap | the additions file has no columns for a proceedings chapter or a thesis | true (header read); Phase 2 adds them if needed |
| 5 | Gap | how a fitted effect or a null is coded was not said, and a value on one is refused | true (`R/literature.R`; rows 482, 1313, 1316, 1318); in the decisions |
| 6 | Gap | `research/habitat_weights.md` also dates the notes of rows 482 and 486 | true; Phase 3 |
| 7 | Gap | the page block's list of issues | true; Phase 3 |
| 8 | Gap | no rule for values Al-Chokhachy 2010 relays from others | true of its abstract; in the decisions |
| 9 | Gap | where PDFs go, and that the store must be pulled first | true; Phases 2 and 4 |
| 10 | Scope | the plan let the build change a baseline's standing | right, the owner's; the build now asks, if a source raises it. Nothing to ask today |
| 11 | Scope | "publisher abstract" narrowed to CrossRef's | true, and it follows the code; kept, and the write-up will say why |
| 12 | Scope | rows 151 and 547 are carried by two research files the plan did not name | true; Phase 1 |
| 13 | Assumption | #553 has no box to tick | true; the owed item edits its sentence |
| 14 | Assumption | `NEWS.md` has no development heading now | true; Phase 4 |
| 15 | Acceptance | "speaks against 15 % strongly enough" cannot be checked | true; Phase 1 lists what raises the question |
| 16 | Acceptance | the second reading of rows leaves no record | true; a table in findings.md |
| 17 | Acceptance | "one pass per source" leaves no record | true; routes, day and result per source |

## Files the plan names

data/literature_evidence.csv
data/habitat_modelling_additions.csv
data/habitat_modelling_members.csv
data/temperature_additions.csv
inst/method/baselines.csv
R/literature.R
R/literature_verify.R
R/baselines_register.R
R/tuning_report.R
scripts/0150-store.R
scripts/0153-reports-to-zotero.py
scripts/0270-habitat-collection-build.py
scripts/0280-literature-verify.R
scripts/README.md
data-raw/tuning_reports.R
tests/testthat/test-baselines-register.R
tests/testthat/test-tuning-report.R
research/habitat_literature.md
research/habitat_weights.md
research/flow_requirements.md
research/thermal_requirements.md
research/baseline_anchoring.md
research/bull_trout_migration.md
research/README.md
research/tuning/bull_trout_rearing.md
research/tuning/blocks/bull_trout_rearing.yml
NEWS.md
