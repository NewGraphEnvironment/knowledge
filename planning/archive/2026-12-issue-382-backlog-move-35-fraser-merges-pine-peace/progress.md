# Progress — Backlog move 35: fraser's twice-filed reports merged, pine and peace rebuilt through cred (#382)

## Session 2026-12-06

- Explored and drafted the phases; no plan gate in this pane: parked for the coordinator's plan gate
- Created branch `382-backlog-move-35-fraser-s-twice-filed-rep` off origin/main
- Scaffolded PWF baseline from issue #382 with the drafted phases
- Next: parked 2026-12-06; paste the block under ### Resume

### Resume

The resume block was used on 2026-12-07 and removed: it named a local checkout path, which no planning
file carries.

## Phase 1, 2026-12-07 (UTC)

- Resumed from the park: nothing the plan names moved on main; the owner's answers to decisions 1 and 2 (both (a))
  read from #382's body and recorded.
- `members_check.sh`: batches 52 and 53 all `FREE`.
- `fraser` copied from the main checkout and verified against the bucket (`642d874e…`, the map's `store_md5`).
- `0156` dry run, then live: exactly the 11 `twin_same` rows dropped, 283 → 272 documents, 22,883 → 22,132 chunks,
  0 orphaned embeddings, a query returns. 75 documents hold an empty `documents.text` before and after (fraser's own,
  rebuilt by move 36).
- Pushed: the bucket holds `1ea95f22…` (313,012,224 bytes); the push log names `fraser`'s entry alone, and a verified
  reconnect kept the local file.
- Logs: `scripts/logs/rag/20261207_0156_382_*`, `20261207_0150_382_fraser_push.log`.

## Phase 2, 2026-12-07 (UTC)

- Read every copy of the 29 report ids and the FWCP pair (snapshot, PDF text, local and GitHub citation search):
  36 copies merged into 29 kept items, 7296 left as four works; `findings.md` has each choice.
- `0275` `merge-items` moves named attachments; dry run proved against `main`'s refusal; live run (one fix to the
  pre-move check), second run `done` throughout, whole verdicts file 0 not done (a dry run over the whole file, logged after the review as `20261207_0275_382_wholefile_dryrun.log`: 115 rows, every one `done`, with Phases 3 and 4's two `replace` rows); synced and checked locally.
- Three swap issues filed (two public report repositories, one private).
- `bull_trout_grayling` and `habitat_modelling` updated: unchanged bytes, nothing to push.
- Key map rerun (no `ambiguous`), `0154` rerun (11 rows dropped), `0153` dry run 0 ambiguous.
- Logs: `scripts/logs/rag/20261207_0275_382_*`, `20261207_0150_382_*`, `20261207_store_key_map.txt`,
  `20261207_0154_382_fraser.log`, `20261207_0153_382_fraser_dryrun.log`.

## Phase 3, 2026-12-07 (UTC)

- Tredger & Wightman 1977 OCRed (`ocrmypdf --deskew`, 48 pages, 5,632 words by `pdftotext`), uploaded by a `replace`
  row (`ZGBHIQ7F` replaces `5QHVCWSE`); `0275` dry, live, then `done`.
- `data/pine_members.csv`; `0270 --collection pine` created `M4MDENDH` under Fisheries with the five members.
- `pine` built through cred: 5 documents, 2,285 chunks, none without text (the old store had 1,795 chunks and two
  textless documents, Stuart & Chislett's and Tredger & Wightman's); Culling and Guppy hold the same text as before;
  the FWCP document is now `DWW6U2TF`'s PDF (same text). `ACTION=check` 5 `ok`. Pushed (`17285479`).
- The key map drops `pine`; rerun changes nothing else.
- Logs this branch wrote were sanitized (home path as `~`, duckdb's tempdir notice dropped), as #223 did.

## Phase 4, 2026-12-07 (UTC)

- Five New Graph reports identified; their existing group items used (no additions); two published PDFs uploaded
  through `peace_members.csv`, the 2023 report's by a `replace` row.
- `data/peace_members.csv` (115 keys); `0270 --collection peace` created `TU9SEDAI`; `peace` built (98 documents, none
  without text), compared with the old store document by document, checked (98 `ok`) and pushed (`adb6539b`).
- #397 filed for the 17 scans cred skips. The key map covers `fraser` alone.
