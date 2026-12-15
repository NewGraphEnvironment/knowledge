# Plan review of #407 (2026-12-13)

Blockers raised: 2
Owner forks: 2

A Plan-agent review of `task_plan.md` against the issue, its comments (none) and the code. Verdicts after probing; the plan carries each fold.

## Blockers

- **B1, the target set.** Confirmed: `ids_from_store()` keeps only `CODE__<id>.pdf` origins (`scripts/0153-reports-to-zotero.py`), so a store-fed top-up reads about 260 of the 405 documents in `fraser`, `peace` and `pine`, and almost none of `peace`'s (`data/zotero_key_map.csv`'s `origin_kind`). Folded: `--top-up` reads the collections through `collection_reports()`, needs no store, takes `--codes`; reports that read `new` or ambiguous or with several ids are counted and printed.
- **B2, the acceptance check.** Confirmed: a dry run reads names only, so "nothing missing" cannot hold while over-cap, tiny and dead files keep failing. Folded: a Range probe gives sizes in the dry run, and the check is the second dry run's missing set equalling the live log's named not-attached set.

## Gaps

- G1 (a name match misses the same bytes under another name): folded as an md5 skip (`held-as-<name>`) before `upload()`, with `live_children()` keeping md5s.
- G2 (a trashed copy reads as missing): folded as counting apart via `includeTrashed`; what the live pass does with them is the owner's, decision 4.
- G3 (a parent with two report ids): folded, printed and never topped up.
- G4 (argument handling): folded into Phase 1 and 2 (no `--from-store`/`--reports`, `--all-docs` refused, new and re-file skipped, the `filed N` line).
- G5 (politeness): folded: pause, one retry, one fetch per report id, failed ids printed.
- G6 (avoidable API calls): folded: the dry run takes held names from the collection listing; the live pass reads again.
- G7 (the fake needs extending): folded into Phase 1, named separately.
- G8, G9 (docs and `.xlsm` lists): folded into Phase 2 and 5 (docstrings, backlog, `LISTED` and `AFTER_EXT`); the count lists every unread extension.

## Ordering

- O1 (settle the count's meaning before Phase 3): folded, the target set, md5, trash and size rules are Phase 1 and 2.
- O2 (one pre-attach read): folded, the top-up reuses the re-file's read.
- O3 (later moves also edit `0153`): noted, they wait on this move.

## Assumptions checked

- `live_children()` matches filename and title of live attachments with a stored file: right. A parent holding only a data file is `filed` and a top-up never restores its PDF: by design, the count lists such reports. A report filed under another group, or in a subcollection, reads `new` and is skipped: counted. A live pass can leave `UNSETTLED` empties that `0276` refuses: the log lists them. `0150` ingests `application/pdf` only: holds.

## Scope forks for the owner (under `## Open decisions`)

- Extension scope (decision 3): every `DATA_EXT` extension or only the files #399 freed.
- Trashed copies (decision 4): skip them or attach them again.
- Already there: decision 1 (live pass now or later) and decision 2 (`.xlsm`).

## Files the plan names

scripts/0153-reports-to-zotero.py
data-raw/zotero_upload_check.py
data-raw/ecocat_links_check.py
scripts/README.md
CLAUDE.md
planning/backlog.md
scripts/logs/zotero
