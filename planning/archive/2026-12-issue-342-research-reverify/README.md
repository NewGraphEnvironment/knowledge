## Outcome

Batch 44 of backlog move 31: `research/habitat_literature.md`, `research/bt_spawning.md`, `research/habitat_weights.md` and `research/ip_models.md` were re-read against the evidence and registry rows, the BT tables and the logs they cite, and each header now carries a `**Verified:**` date of 2026-12-05 and names the build its figures are on. The evidence gate was cited, not rerun: no quote, value, page or key of the evidence table, and nothing in the registry, changed after the passing 2026-12-01 run. Corrections: the width-against-MAD paragraph of `ip_models.md` was overtaken by wet's flow; `habitat_literature.md` gained a scope paragraph and its BT access pointer; `bt_spawning.md`'s Status paragraph lost its orphan fragment and now says what the #57/#73 tuning found; `habitat_weights.md` and `bt_spawning.md` name the 2026-10-02 build (link 0.55.0) their frozen figures are on. Four `/code-check` rounds (the last two enumerations) each found wording errors in claims written from the nearest remembered set instead of the set the source defines, one inside a previous fix.

## Measurement

The figures re-derived from tracked tables and logs all held: the 8-class candidate weight table, the 30 BT spawner-evidence rates, the 17 models and 81 registry rows, 324 tagged evidence rows, 1,304 evidence rows (1,244 quoted, 60 `none`). The reading changed one assumption: the data-row convention (row N is file line N + 1) means a list of cited rows has to be checked in Python index N-1, and a first draft of the bt_spawning row list was wrong until a reviewer diffed the CSV column by column.

## Evidence

`scripts/logs/habitat/20261201_literature_verify*` (the gate), `20261017_bt_spawn_evidence.txt`, `20261017_bt_use_curve.txt`, `2026100*_bt_use_build_ledger.csv` and `2026101*_bt_use_build_ledger.csv`; review rounds `review-round*.md` and `review-verdict.md` in this directory.

## Owed

- Mark #311, #326, #327 and #328 done by hand if the PR body's closes did not take them

Closed by: the pull request for branch 342-backlog-move-31-research-files-re-verifi
