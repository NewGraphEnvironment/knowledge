# Code-check round 2 (#358, batches 48 and 49)

## Checklist read

- code-check-python.md: in full.
- code-check-r.md, by heading: "Read-back shape must match write-back shape", "`on.exit()` at a script's top level never fires", "A `data-raw/` script must load the source tree, not the installed package", "`nzchar(NA)` is TRUE — non-empty checks silently pass NA", "`match()` treats NA as a matchable VALUE, so two unknowns join to each other", "`sort()` and `order()` collate by `LC_COLLATE`, so a canonical form is locale-dependent", "CSV whitespace: `trim_ws` and `strip.white` do not do what the name suggests", "`system2(stdout = TRUE)` warns on a non-zero exit instead of raising, so a `tryCatch(error =)` around it never fires", "`tryCatch()` nests its handlers, so a `stop()` in one is caught by a later one", "Copy a live SQLite database with its `-wal`", "`dbConnect(SQLite(), path)` CREATES the file, so a read has a write side effect" (11 read; the rest not, as no other heading names a tool or shape this diff uses).
- code-check-shell.md, by heading: "`git checkout <path>` restores from the index, not from HEAD", "Git plumbing calls whose default answers a different question" (2 read; the rest not).
- code-check-spatial.md: no heading names a tool or shape this diff uses; 0 read.
- code-check.md: the prose of every H3 under `## Mechanisms` (14), table rows skipped.

## What was run (all in a detached worktree under the scratchpad, since removed)

- The three stores copied into the copy (md5s matched the log's); `Rscript data-raw/store_key_map.R` wrote a
  `data/zotero_key_map.csv` byte-identical to the committed one (read-only Zotero snapshot through cred).
- The uncommitted-code refusal fires on a one-line edit to the script.
- `STORE=fraser Rscript scripts/0154-corpus-tag.R` reproduced `data/corpus_tags.csv` byte-identically.
- `DRY_RUN=1 scripts/0156-rag-dedup.R` per store: fraser drops 11 (the 10 key-named `twin_same` rows and `0.pdf`),
  pine and peace nothing.
- `python3 data-raw/zotero_upload_check.py` (system 3.9.6): 31 of 31; with round 1's fix undone (`new = again[0]`
  removed) only (ae) fails, so the case pins the fix.
- No other code reads the old map's columns (`zotero_key`, `title`, `note`): `git grep` finds the map read only by
  `0154` and `0156`, both by the new columns.

Round 1's second listing checked: it runs before any report is filed, only takes reports away from `new` (a report a
second listing finds is printed and left for the next run, whatever set it then falls in), and the dry run skips it
without writing. The `twin_same` round trip holds (`write_csv` writes `TRUE`/`FALSE`/`""`, read as character, `""`
to NA, `NA == "TRUE"` dropped by `filter`). `unlink(dirname(snap))` removes only cred's own fresh tempdir (cred
0.17.0 returns `file.path(dest, "zotero.sqlite")`).

## Findings

- **[severity: fragile]** CLAUDE.md:108 and :280-281, data-raw/README.md:58 and :60, scripts/0150-store.R:49,
  scripts/0154-corpus-tag.R:29 — the prose says the map joins *every* document of `fraser`, `pine` and `peace` to its
  Zotero item, and (CLAUDE.md:281, data-raw/README.md:60) that `twin_same` is about a *key-named* copy. The committed
  map has 15 of 405 documents joined to no single item (10 `ambiguous` harvest rows in fraser, 5 `none` rows in
  peace), which the script's own header states correctly. And the `twin_same` copies `0156` drops include
  `fraser/0.pdf`, a filename-named document (`origin_kind` `filename`, `join` `listed`): the dry run lists it among the 11
  drops. So the two sentences that say what `0156` deletes from a published store name a narrower set than the one
  it deletes. Suggested wording: "one row per document ..., joined to its item where one is found" and "a copy that is
  not harvest-named", as `0156`'s header already says.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

No other finding: the joins, the duplicate-name refusal, the sort and CSV writing (deterministic, reproduced byte
for byte), `0154`'s and `0156`'s per-store joins on `file`, and 0153's re-file and second listing are correct as far
as I could test them.

index, diff and changed files read from file
