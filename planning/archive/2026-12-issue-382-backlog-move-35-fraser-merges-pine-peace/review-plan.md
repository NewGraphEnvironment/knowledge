# Plan review of #382 (backlog move 35), 2026-12-06

Blockers raised: 2
Owner forks: 2

A Plan agent read `task_plan.md` against #382, #372, #373, #375, #376 and #374, backlog batches 52 to 54, the code
the plan names and the move 33 and 34 archives, read-only. Each finding was probed before it was folded or declined;
`findings.md`'s "Plan review" section holds the probes.

## Findings and verdicts

1. **Blocker (ordering): the map rerun after the merges empties Phase 2's dedup.** 10 of the 11 `twin_same` rows
   sit on duplicate parents, and the map joins a key-named document only through a live parent. Confirmed against
   `data/zotero_key_map.csv`. Folded: the dedup is Phase 1, on the committed map; the merges are Phase 2; one rerun
   after them, then `0154`.
2. **Blocker: the attachment-move rule contradicts itself and moves PDFs only.** Confirmed by reading the rule
   against the same-text pairs whose md5s differ. Folded: each `merge-items` row names the attachments to move, any
   content type; a same-text pair names none; the PDF refusal runs after the move; `done` checks each named
   attachment's parent.
3. **Gap: `peace_members.csv` read from the map after the merges drops documents whose copy was trashed.**
   Confirmed (8088's pair, `AG4ZUSRD`, `9U26CVS5`). Folded: the members come from the map as it stood before the
   merges, translated through the merge table; the expected count is one document per live PDF, not 117.
4. **Gap: `0270`'s members file is keyed by citation key, with a `source` column.** Confirmed in `0270`. Folded.
5. **Gap: no step updates the cred-built stores the merges touch.** Folded: Phase 2 lists them and updates and
   pushes each, and runs `0280` where a kept PDF changes, as move 33 did.
6. **Gap: copies with no report id are missed** (Beaudry 2014's PDF on `IWJYZFS6`). Confirmed in
   `data/grayling_members.csv`. Folded: Phase 2 searches by title; decision 1 names it.
7. **Gap: report 7296 described two ways.** Folded: three works, not merged with each other; the 1999 pair compared
   by text.
8. **Gap: seven more key-named `fraser` documents lose their join.** Confirmed. Folded: uncited copies keep the one
   a store document is named by; forced `none` rows are listed before the run and checked after.
9. **Gap: the collections' parent was the Fraser region collection.** Folded: Fisheries, `0270`'s default, with why
   the stores are not built from the extent collections.
10. **Gap: a merge with no PDF on any copy takes a `patch` pair, not one row.** Confirmed against move 33's rows.
    Folded.
11. **Gap: a false acceptance line, and `0153` never checked.** Folded: the line says "each kept item that had a PDF",
    and Phase 2 runs `0153 --from-store --dry-run`.
12. **Gap: Phase 5 misses lines** (`0150`'s header example, the key map's header, `scripts/README.md`'s key map line,
    CLAUDE.md's key map line), and how text is checked. Folded: Phase 5 names them; text is read from each store's
    `documents` table.
13. **Assumption: decision 1(a) misstated move 33's precedent and mixed `.bib` entries with citations in text.**
    Folded into decision 1: "keep the key current work cites", and Phase 2 splits the counts.
14. **Assumption: two facts wrong** (five `research/` files cite the FWCP key, not seven;
    `research/bull_trout_life_history.md` does not exist). Confirmed; both corrected.
15. **Assumption: report id 52757 and the kept keys need checking after the sync.** Folded into Phase 2.
16. **Scope: decision 2's options (b) and (c) do not deliver #376's Plan, and (c) misused the split rule.** Folded:
    (b) declines #376's first task and says so; (c) leaves #376 open; (a) delivers it.
17. **Scope: `data/peace_additions.csv` would name report repositories in public.** Folded into decision 2(a): the
    PDF from the ignored `data/rag/pdf/`, a URL only where the report repository is public.

## Files the plan names

```
data/zotero_attachment_verdicts.csv
scripts/0275-zotero-attachments-tidy.py
scripts/0153-reports-to-zotero.py
scripts/0270-habitat-collection-build.py
scripts/0150-store.R
scripts/0156-rag-dedup.R
scripts/0154-corpus-tag.R
scripts/0280-literature-verify.R
data-raw/store_key_map.R
data/zotero_key_map.csv
data/corpus_tags.csv
data/grayling_members.csv
data/literature_evidence.csv
data/pine_members.csv
data/peace_members.csv
data/peace_additions.csv
research/grayling_forms.md
research/grayling_fry.md
research/grayling_movements.md
research/grayling_spawning_sites.md
research/grayling_summer.md
research/bull_trout_forms.md
research/bull_trout_juveniles.md
scripts/README.md
CLAUDE.md
planning/backlog.md
```
