# Code-check round 1 (#358 branch: #337 and #334)

## Checklist read

- code-check-python.md: in full.
- code-check-r.md, by heading: "`on.exit()` at a script's top level never fires", "`tempfile()` lives in the session
  tempdir, so a path printed in an error names a file R is about to delete", "Copy a live SQLite database with its
  `-wal`", "`dbConnect(SQLite(), path)` CREATES the file, so a read has a write side effect", "`tryCatch()` nests its
  handlers, so a `stop()` in one is caught by a later one", "`package_version()` errors on a pre-release version
  string", "`utils::URLencode()` returns its input unchanged once it holds any `%xx`" (7 read; the rest not, as no
  tool, shape or pattern of theirs is in the diff).
- code-check-shell.md, by heading: "A list read page by page repeats an item when the list grows between pages",
  "A Python CLI redirected to a log writes nothing until it exits, so the log cannot show progress" (2 read; the rest
  not).
- code-check-spatial.md: no heading names a tool or shape this diff uses; 0 read.
- code-check.md: the prose of every H3 under `## Mechanisms` (table rows skipped), plus "Percent-encode a URL at
  construction, not at consumption" and "A preview flag is only safe if it previews" under the stand-alone rules.

Probes run (read-only): `data-raw/zotero_upload_check.py` on the system python3 3.9.6, 30 of 30; both Python files
parse under 3.9.6; `quote(m, safe="/%")` then `doc_name()` gives the same attachment name as main's raw-href
unquote for names with a space, a literal `%`, an HTML entity and non-ASCII; cred 0.12.0, 0.13.0 and 0.17.0's
`crd_zot_snapshot()` all create a fresh `tempfile()` directory and return `<dir>/zotero.sqlite`, so 0280's
`unlink(dirname(snap), recursive = TRUE)` removes only cred's own directory; on a cred snapshot of the local
database (written to the scratchpad and removed), the nine regional collections hold 303 live items with a report
id in url or extra, none carrying two distinct ids, none an attachment (487 report, 4 document, 2 webpage
field rows), and no case variant of `reportId` that `RID_RE` misses.

## Findings

- **[severity: fragile]** scripts/0153-reports-to-zotero.py:208 — `collection_reports()` pages
  `/collections/<key>/items` by offset with the API's default sort (date modified), and now lists children as well
  as parents. A child trashed, or a parent edited, by another writer while the pages are read (0270, 0275 or 0276
  on the same group, or a desktop sync) shifts the offsets so that one item is never read. When that item is a
  report's only parent, `sort_reports()` puts the report in `new`, and line 532 creates a second parent for it;
  every later run then prints that report as `ambiguous` and skips it, so nothing repairs it. main's `/items/top`
  loop had the same exposure to parent edits; listing children widens it to every child trash or edit in the
  collection, which is exactly what the other upload scripts do. Remedies that close it: read with
  `sort=dateAdded&direction=asc` (new items then append, though a trash still shifts), or compare the
  `Last-Modified-Version` response header across pages and re-list when it moved (api() would need to return
  headers), or, before creating a `new` parent, list the collection a second time and require the report to be
  absent in both. Likelihood is low (a listing takes a few pages), and the cost is a duplicate parent no later run
  undoes.
  - **Rule:** code-check-shell.md "A list read page by page repeats an item when the list grows between pages"

Nothing else found. Checked and clean: the child-to-parent pairing does not depend on page order (held parents and
report ids are gathered across every page and combined only after the last); trashed items are skipped whether or
not the API omits them; report ids are read only from parent items' url and extra; a re-file creates no item and
re-reads children before attaching; attachment names compared in `live_children()` are the `filename` and `title`
that `upload()` sets from `doc_name()`; `u == chosen[0]` is safe because `chosen` has no repeats (selected from a
`sorted(set(...))` list, and the selection puts only one PDF first); `--dry-run` writes nothing (main loop
`continue`s before any filing); 0280's retry catches only `cred_zot_snapshot_unstable`, so copy and fold failures
still stop it, and its cred floor of 0.13.0 has the same snapshot function and condition class as 0.17.0;
`data-raw/zotero_copy_check.R` no longer refers to `fn_from` or `r_guard`, and its comments match the guards it
runs.

index, diff and changed files read from file
