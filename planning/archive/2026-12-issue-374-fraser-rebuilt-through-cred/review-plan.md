# Plan review of #374 (fraser rebuilt through cred), 2026-12-14, before the baseline

Blockers raised: 4
Owner forks: 3

A `Plan` reviewer read `task_plan.md` against the issue, the scripts it names, cred's `R/store.R` at origin/main
(0.17.0, as installed) and the local Zotero. Its three load-bearing facts were probed through cred's snapshot before
folding (2026-12-14): 90 of the 298 build-list PDFs carry harvest-shaped attachment names (BOWR 28, `fraser` 25, MCGR
20, WILL 10, UFRA 4, TABR 3; the reviewer counted 89 on an immutable read); `HESXZD5I` (`FRAN__16181.pdf`) is the one
`fraser` item with no live PDF; `2ZK7KDZI` is `fraser`'s `WILL__23772.pdf`, OCRed by PR #424's live run.

## Findings and verdicts

1. Blocker: base-name tests misread cred documents (90 harvest-shaped attachment names), so `0153 --from-store`'s
   planned refusal would not fire and `0154`/the map would class them `harvest`. Folded: cred-built decided by
   `cred_items` or the origin path, never the name.
2. Blocker: "0156 still reads the harvest copy" cannot pass (hard-coded `data/rag/<STORE>`, and the map loses its
   harvest rows). Folded: under 5a `0156` retires; under 5b its proof runs before the map rerun.
3. Blocker: the textless list never reaches the build log (cred's one warning is cut; #382's log truncated at 8 of 17).
   Folded: the comparison lists the build list's live PDFs minus `cred_items`.
4. Blocker: `HESXZD5I` has no PDF, so its text is lost. Probed true. Folded as owner fork 4 and a Phase 0 count.
5. Gap: the Phase 1 control was circular. Folded: the collection-read extent is checked against the name's.
6. Gap: the cred branch first ran on the real rebuild. Folded: a dry run on `pine` with `OUT=`, and expected counts.
7. Gap: the 17 key-named rows need a blank group for byte identity. Folded.
8. Gap: a store with `storage/` origins and no `cred_items` (the record write only warns). Folded: one-to-one stop.
9. Gap: take the item from `cred_items.item_key`, not the attachment. Folded.
10. Gap: `0154`'s duplication block names `0156`'s twin rule. Folded into Phase 1.
11. Gap: the archive copy needs a record. Folded: a `data/archive_index.csv` row, copied in Phase 0.
12. Gap: the map script's header says it retires with #374. Folded into Phase 1.
13. Ordering: the map script refuses to run uncommitted, so one commit with script and map cannot work. Folded: two.
14. Ordering: PR #424 is open and touches `2ZK7KDZI`, `scripts/README.md`, `NEWS.md`. Folded: the build waits on it.
15. Ordering: baseline the map unchanged before editing. Folded.
16. Acceptance: no overlap threshold. Folded: 0.5, key-named pairs exact by attachment key, map clean and md5-matched.
17. Acceptance: "every added document an item never held" is false by construction. Folded: three classes.
18. Acceptance: members `0150` leaves out are failures, not explanations. Folded.
19. Acceptance: refusal proofs could touch the Web API; `0152`'s check order. Folded under 5b; moot under 5a.
20. Assumption: "all 265 among the members" was read as "all hold a PDF". Corrected (264).
21. Scope (mechanical): `0150` header 44-57 and 210-214, `0153` docstring. Folded into Phases 3 and 4.
22. Scope (mechanical): batch 54's Touches line. Folded into Phase 4.
- F1: decision 1a's consequence for later filings into `regions/fraser`. Added to 1a.
- F2: the group of a `regions/fraser`-only item (new decision 3); `;`-joined groups and the farm target `code`, the
  reversal of the map's retirement, 2b as the `pine`/`peace` precedent (added to decision 2).
- F3: harvest text the rebuild loses (new decision 4).
- F4: retire or refuse `0152`, `0156`, `--from-store` (new decision 5).
- F5: the bucket archive object, the `file` key, `origin_kind` `cred` and the dropped twin columns: kept as decided
  (archive) or written into decision 2a's consequences, so the owner sees them.

## Files the plan names

scripts/0150-store.R
scripts/0152-rag-add-harvest.R
scripts/0153-reports-to-zotero.py
scripts/0154-corpus-tag.R
scripts/0156-rag-dedup.R
scripts/0161-priority-farm-reconcile.R
data-raw/store_key_map.R
data-raw/store_rebuild_compare.R
data-raw/README.md
data/zotero_key_map.csv
data/corpus_tags.csv
data/priority_farmed_all.csv
data/archive_index.csv
scripts/README.md
CLAUDE.md
NEWS.md
planning/backlog.md
