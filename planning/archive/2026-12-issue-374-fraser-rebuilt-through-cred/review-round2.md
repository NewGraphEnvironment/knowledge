# Code-check round 2 (branch review, #374)

## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of every H3 under `## Mechanisms` (table rows and evidence blocks skipped), and
  "Documentation Staleness"; the other 33 headings not read.
- code-check-r.md, by heading: "`match()` treats NA as a matchable VALUE, so two unknowns join to each other";
  "`system2(stdout = TRUE)` warns on a non-zero exit instead of raising, so a `tryCatch(error =)` around it never
  fires"; "`on.exit()` at a script's top level never fires"; "CSV whitespace: `trim_ws` and `strip.white` do not do
  what the name suggests"; "Postgres row order is never fixed unless the query fixes it, so a pick, a float sum and a
  presence check can each depend on it"; "`sort()` and `order()` collate by `LC_COLLATE`, so a canonical form is
  locale-dependent". About 155 other headings not read.
- code-check-shell.md and code-check-spatial.md: no heading read (the diff has no shell or spatial code; its one git
  call is R's `system2()`, read above). All of their headings not read.

index, diff and changed files read from file.

## Round 1's token table, checked

Agreed, row by row. `store_md5` is `tools::md5sum()` of the main store file taken before the read-only open
(data-raw/store_key_map.R:59), and 0154 compares `unique(km$store_md5)` with the same file's md5 with `identical()`
(scripts/0154-corpus-tag.R:119), so two md5s in the map also stop it. The one-to-one check is the same predicate in
both scripts (RE_STORAGE ids: no NA, no duplicate on either side, set-equal with `cred_items.origin_id`), and a
cred-built store with no `cred_items` table reaches it with an empty record and stops. `match(docs$rec_item,
parents$key)` cannot join NA to NA (`parents$key` is never NA), so a blank recorded item stops at the liveness check.
0154's `lacks` check runs one way only, which is enough: an equal md5 means the map was read from these documents.

## Round 1's fix (bc7d8926), checked

`0161` now stops before flattening when any extract's `code` holds `;` (scripts/0161-priority-farm-reconcile.R:58-62),
after the `(code, report_id)` dedup and before any row is written, so no joined code reaches
`data/priority_farmed_all.csv`. `lapply(extracts, `[[`, "code")` returns NULL for an extract with no code, which the
Filter drops. The header and CLAUDE.md now say a target names one of the report's groups and that a joined code is
refused, which is what the code does. The tie-break's `code %in% cand$wsg` is unchanged. The `fraser` code is the
accepted, pre-existing case.

## Findings

- **[severity: fragile]** scripts/README.md:789-791 (Gotchas, "An EcoCat report is usually SEVERAL documents") — still
  reads "The harvest workflows take only the **first** PDF, so the rag store holds one document's text per report".
  The branch edited the same sentence in CLAUDE.md ("An EcoCat report is several documents") to drop "so the store
  holds one document's text per report", because `fraser` is now built from what `0153` files, not from the harvest;
  the README copy was missed. It is now false: `data/zotero_key_map.csv` holds 21 items with two documents each, and
  the comparison log (scripts/logs/rag/20261215_0150_374_compare_fraser.txt:230) counts 19 rebuilt documents as
  "another PDF of a held item". Consequence (a) in the same bullet ("the first PDF is not always the main report") is
  likewise about the harvest, not the store, since `0153` files the main PDF, not the first.
  - **Rule:** code-check.md "Documentation Staleness" ; code-check.md "A fix lands in one of two callers that share a harness"

- **[severity: fragile]** scripts/0150-store.R:54-55 — the header now says "data-raw/store_rebuild_compare.R lists
  those skipped from fraser's build list", in the present tense beside the general description of a build, as if it
  were the tool to run after a later build or update. At HEAD that script cannot run: it needs
  `data/rag/fraser_harvest.duckdb` and stops at data-raw/store_rebuild_compare.R:65 unless the tracked map's
  `store_md5` is the harvest copy's, which it no longer is (the map now reads 3436cf01…). data-raw/README.md states
  the one-time scope correctly ("set ... before the push", "runs only at a commit whose map is the harvest store's");
  the 0150 header does not. Relatedly, data-raw/store_rebuild_compare.R:40 says its words are "split as
  store_key_map.R splits them", but the branch removed the shingle code from store_key_map.R (it lived there for
  `twin_same`), so the cross-reference now points at nothing.
  - **Rule:** code-check.md "Documentation Staleness"

No other issue found. Checked and holding: the README's fraser build line lists ten keys for "regions/fraser and its
nine extent collections" (0153's COLLECTIONS holds nine, plus the region); NEWS's "255 documents, 37,829 chunks,
every one `ok`" matches the push manifest and the check log; the 60 harvest items with no rebuilt document are each
"all its harvest documents textless" in the comparison log (0 unexplained); `data/corpus_tags.csv` has no blank group
and 33 rows with no report id, matching the map's log; `data/priority_farmed_all.csv` has no NA `report_id`, so 0154's
`left_join(by = "report_id")` cannot join a blank id to farmed rows; no tracked code, test or workflow still calls
`0152`, `0156`, `--from-store`, `ids_from_store` or `twin_same`; `0153`'s argument parser no longer defines
`--from-store` and nothing reads `a.from_store`.
