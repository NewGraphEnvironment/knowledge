## Outcome

`fraser` is rebuilt through cred from `regions/fraser` and its nine extent collections (0153's), so every document
carries its Zotero item record and `0150 ACTION=check` reads it. `data-raw/store_key_map.R` now reads that record and
gives each document its report id and watershed group (the extent collections its item sits in, joined by `;` for an
item in several, `fraser` for an item in `regions/fraser` and none of them), which `0154` reads; `0152`, `0156` and
`0153 --from-store`, which read harvest names, are retired; `0161` refuses a farm target whose code joins several
groups. The owner answered the five gate decisions with the recommended options (1a-5a) and, when the first build
showed 25 harvest documents whose text the rebuild did not carry, chose 6a: each was found on its EcoCat page by text
and attached to its item, then the store was updated. What was learned: the harvest's "first PDF" was often an
appendix, field-form set or lake inventory where 0153 filed the main report (18 cases), and 7 filed PDFs read no text
where the harvest's did; a comparison by item and shingle overlap, not by count, is what found them. The branch review
ran seven rounds; rounds 2 to 5 each found copies of a changed fact the prose still stated the old way, three of them
inside earlier fixes, and ended on an enumeration of every copy.

## Measurement

- Harvest store (archived to `archive/knowledge/rag/fraser_harvest_1ea95f22….duckdb`, row `rag_fraser` in
  `data/archive_index.csv`): 272 documents, 265 items, 75 without text, 22,132 chunks, md5 `1ea95f22`.
- First cred build: 339 members, 296 keys, 298 PDFs, 230 documents, 32,502 chunks; 33 pairs under 0.5 shingle
  overlap (15 one document read by two readers, 18 another document of the report) and 7 items whose filed PDF read no
  text.
- After decision 6a (24 PDFs attached from EcoCat, 17 uploaded and 7 already on the server, plus `HESXZD5I`'s): 323
  build-list PDFs, 68 skipped as no text (#437), 255 documents, 234 items, 37,829 chunks, md5 `3436cf01`; every
  harvest document with text paired (median overlap 0.86); the 65 unpaired all textless; `ACTION=check` 255 `ok`;
  pushed, the manifest equal to the local file.
- Key map 255 rows, every one a group; `corpus_tags.csv` 272 to 255 rows, every tag more frequent, report ids 258 to
  201 (the 60 that leave held only textless harvest documents; 33 of them farmed).
- Build 16 minutes, update 2 minutes (m4).

## Evidence

`scripts/logs/rag/20261215_*` (archive, attach, build, update, compare, check, push, key map, corpus tags, upload check).

## Owed

- Tick move 36 and batch 54 in `planning/backlog.md`, with the PR link; moves 11 and 28 waited on this move.
- Mark #374's two open tasks done by hand once the PR has merged.

Closed by: the pull request for branch 374-rebuild-fraser-through-cred-from-the-gro
