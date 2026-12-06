# Code-check round 3 (#358, batches 48 and 49)

## Checklist read

- code-check-python.md: in full.
- code-check-r.md, by heading: "`on.exit()` at a script's top level never fires", "`system2(stdout = TRUE)` warns on a
  non-zero exit instead of raising, so a `tryCatch(error =)` around it never fires", "Copy a live SQLite database with
  its `-wal`", "`dbConnect(SQLite(), path)` CREATES the file, so a read has a write side effect", "`sort()` and
  `order()` collate by `LC_COLLATE`, so a canonical form is locale-dependent", "CSV whitespace: `trim_ws` and
  `strip.white` do not do what the name suggests", "`nzchar(NA)` is TRUE — non-empty checks silently pass NA",
  "`match()` treats NA as a matchable VALUE, so two unknowns join to each other", "`$` on a list partial-matches, so a
  longer sibling key answers for a missing one", "`ifelse()` with an all-NA test returns a logical vector, whatever
  `yes` and `no` are", "Read-back shape must match write-back shape" (11 read; the rest not, as no other heading names
  a tool or shape this diff uses).
- code-check-shell.md, by heading: "Git plumbing calls whose default answers a different question" (1 read; the rest
  not).
- code-check-spatial.md: no heading names a tool or shape this diff uses; 0 read.
- code-check.md: the prose of every H3 under `## Mechanisms` (14), table rows skipped.

## The mechanism

Rounds 1 and 2 share one assumption: **agreement on an identifier is taken as agreement on the thing it names.**
Round 1: a parent key seen on one page of a paged listing was taken as the collection's state across all pages.
Round 2: a store's typical document ("key-named", "every document joins") was taken as the store's whole population.
Each place this diff matches two artifacts by a name, a key or a typical member, checked:

| place | the two things matched | verdict |
|---|---|---|
| 0153 page N vs page N+1 of `/collections/<key>/items` | parent keys across pages | fixed in round 1 (sort by `dateAdded`, second listing before any new parent); re-checked |
| 0153 the first listing vs the moment of a re-file | the parent's held names | holds: `live_children()` re-reads just before attaching |
| 0153 `RID_RE` vs store_key_map.R `RE_RID` | the report-id grammar, typed twice | agree (same three forms, Extra and url, parents only) |
| 0153 `ids_from_store`, store_key_map.R `RE_HARVEST`/`RE_KEY`, 0154's `case_when`/`str_match` | the harvest and key-name grammars, typed three times | agree |
| 0153 "holds a file" (Web API `md5`) vs the map's `holds_file` (`storageHash`) | one server fact read two ways | agree |
| 0153 "parent" (any item with no `parentItem`) vs the map's (live, neither attachment nor note) | the parent set | differ: 0153 would read a standalone attachment whose `url` carries a report id as a parent. Measured on a cred snapshot: the nine region collections hold 2 standalone attachments, 0 notes, none carrying `reportId`; attachments have no Extra field. No instance today, not reported |
| the map's store (`RAG_DIR`) vs the store 0156 deletes from (`data/rag/`) | the store's documents, matched by file name only | **finding 1** |
| prose: 0154's join comment, CLAUDE.md's `peace` sentence | a set described by its typical member | **findings 2 and 3** |
| `COLLECTIONS` in the map vs 0153 | read from 0153's source | one copy; holds |

## Findings

- **[severity: fragile]** scripts/0156-rag-dedup.R:41-58 with data-raw/store_key_map.R:46 and :80 — 0156 deletes
  documents from `data/rag/<STORE>.duckdb` on the strength of `twin_same` verdicts the map computed from the texts of
  whatever store file `RAG_DIR` named, and the only link between the two files is the document base names. 0156 reads
  `doc_id, origin` and never `text`; its staleness guards are "every store name is in the map" and "every named twin is
  in the store". The map computes each store's md5 but prints it to stdout only; the CSV carries no column that
  identifies which copy of the store it describes. The documented workflow builds the map from another checkout
  (`RAG_DIR=` in data-raw/README.md:63; this worktree's `data/rag/` holds no store, so the committed map was built that
  way), so the store a verdict was measured on and the store 0156 edits are routinely two files. Where a document of
  the same name holds other text in the copy 0156 edits (a rebuild, an OCR pass, an older or newer pull), 0156 deletes
  a document the map never compared, and the only copy of its text is the `.bak` beside it, overwritten by the next
  run. File names identify a configuration, not an instance. Recording each store's md5 in the map and having 0156
  refuse a store whose md5 differs would make the guard read the property it stands in for.
  - **Rule:** code-check.md "A proxy is not the property" ; code-check.md "Written data outlives the fix"

- **[severity: fragile]** scripts/0154-corpus-tag.R:90-91 — "data/zotero_key_map.csv joins each of the store's
  documents to its Zotero item and that item's reportId (blank: a reference with none, not a duplicate)". Round 2's
  fix narrowed the "every" sentences but not this one, which says "each": 15 of the map's 405 rows join no single item
  (10 `ambiguous`, 5 `none`). A blank `report_id` also does not always mean "a reference with none": on
  `peace/KH425PGQ.pdf` (`join` `none`) it means the document joined no item at all. And a harvest row's `report_id` is
  the name's, not the item's (the four `peace/MACK__*.pdf` rows carry one with no item). The sentence sits beside the
  join that reads the column, so a reader takes it as the column's definition.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** CLAUDE.md:283 — "`peace.duckdb` is key-named and never deduped", in the paragraph this
  diff rewrote. The map the same paragraph introduces shows `peace` holding 117 documents, 113 key-named and 4
  harvest-named (`MACK__60017.pdf`, `MACK__62435.pdf`, `MACK__63072.pdf`, `MACK__63248.pdf`), as findings.md:53
  records. "Key-named" describes the store by its typical member; "most documents key-named" or the counts would hold.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

No other finding. Checked and holding: 0153's re-file reads children again before attaching and skips held names;
the second listing only removes reports from `new`; `--reports` parsing matches its docstring; `report_page()`'s
quoting keeps attachment names unchanged (`doc_name()` unquotes to the raw name for every name without a bare `%`);
`collection_reports()` does not depend on children following their parent, so `sort=dateAdded` is safe;
`unlink(dirname(snap))` removes only cred's own fresh directory (cred 0.17.0 returns `file.path(dest,
"zotero.sqlite")`), in store_key_map.R and 0280, with nothing read from the copy after it; "`0270`'s `db()` alone
keeps its own guard" holds (0276 and the triage script load 0270's `db()`); "the three scripts' guards as they stood
on 2026-10-31" holds (`zotero_copy_check.R` at 504f3722 lists 0280's, 0150's and 0270's); 0280's "three logs" are
the three CSVs it writes (lines 745-749); `zotero_copy_check.R` keeps no reference to the removed `r_guard()` or
`fn_from()`.

index, diff and changed files read from file
