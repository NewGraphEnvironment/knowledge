# Findings — Backlog move 31: research files re-verified (#342)

## Issue context

Batch 44 of move 31 (see task_plan.md). Four files verified 2026-09-30 to 2026-10-02 are past the 60-day limit. Exploration at the park (2026-12-04):

- `data/literature_evidence.csv`: 1304 rows; last changes 2026-12-01 (#308 re-quoted 42 OCR rows, row 698 to qual) and 2026-11-26 (#140). Newest `0280` logs: `scripts/logs/habitat/20261201_literature_verify{,_research,_ip_registry}.csv`.
- `data/ip_model_registry.csv`: 81 rows, last changed 2026-10-01 (the file's Verified date).
- Last edits: habitat_literature 2026-11-16 (#198 pointer only), bt_spawning 2026-11-28 (#248 gradient in percent), habitat_weights 2026-10-17, ip_models 2026-10-07.
- `0290` now writes from the evidence build; `0291`–`0293` are frozen on the published v2 visit tables.

## Errors Encountered

| Error | Resolution |
|-------|------------|
