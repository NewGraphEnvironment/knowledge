# Review round 3 for #357 (2026-12-06)

## Checklist read

- code-check-python.md: in full (no Python changed in the diff; none of its rules applies).
- code-check.md: the mechanisms "One fact derived twice", "Verification that reads its own output", "A guard's scope, escape hatches, and remedies", "Serialization loses meaning silently" and "Written data outlives the fix", read from the index lines and the full-text headings, applied to the verdict rows, the members file and the prose.
- code-check-r.md, code-check-shell.md, code-check-spatial.md: index only; no R, shell or spatial code changed.
- CLAUDE.md "One discipline: everything here is public" and feature-workflow.md "Public-repo text describes the package, and points nowhere private": applied to every tracked text the branch adds (logs and review files included).
- index, diff and changed files read from file

## The enumerated set (a), 69 units

Built by construction from the diff (`git diff 78bbd2ab..HEAD`), not from the review rounds:

| source | units |
|---|---|
| `data/zotero_attachment_verdicts.csv`, the 20 new rows' `why` and `fields` cells | 20 |
| `data/sockeye_kokanee_members.csv`, changed note cells (the diff changes four: rows 3, 13, 24, 34, not three) | 4 |
| `planning/active/findings.md` decision table | 8 |
| findings.md "Left separate (#318)" paragraph | 1 |
| findings.md "What each pair holds" table | 12 |
| findings.md "The dropped copies' collections..." paragraph | 1 |
| findings.md scans table and its two maps sentences | 8 |
| findings.md "Phases 3 to 5, as run" bullets | 9 |
| `planning/active/task_plan.md` added "Answered" bullets | 2 |
| `NEWS.md` bullet (one unit, nine claims) | 1 |
| `scripts/README.md` changed passages (OCR sentence; `0275` bullet) | 2 |
| `CLAUDE.md` added sentence | 1 |
| total | 69 |

Copies elsewhere of the facts they state were grepped by item key, citation key, md5 and count across the tracked tree (`git grep`, nothing outside the verdict rows, the members file and planning names a dropped key or item), the review files and the 17 logs.

## Measured against the artifacts (b), the claims that hold

Probes, all read-only: Web API GETs of the 20 verdict items, their `citationKey`, children (`includeTrashed`), collections, versions, fields, and the 138 `changed` rows of the `habitat_modelling` check; `rg` with word boundaries over every checkout under the repos folder (Rmd, qmd, md, R, tex, bib, csv, txt; 163 files hit, classified as text citation or `.bib` entry) for each dropped and kept key; `gh api search/code` and `search/issues` over the organisation; `pdftotext`, `pdfinfo` and `md5` on the seven `ocr352` files; the live, no-op and update logs; `gh repo view` for every private repository's name against all added text.

- Key to item to type to date: every citation key in the verdict rows, decision table and members file is the item's own `citationKey` in the Web API (including `darwyns_coxson...`, `...Statuskokaneeb`, `...StatusKokaneea`, `...StatusKokanee`, `...Reconnaissance1a`, `moe2019StreamInventory`).
- 10 dropped into 8 kept; five dropped by `merge-items` rows and five by `patch` rows; all ten trashed and, in the local database, in `deletedItems`; each kept item holds the union of collections and the `dc:replaces` its row says (the string form for 42PRL6XM, the server's order for BCBNSQ7B and JXYDYBQF).
- md5s 9465ed5e, 01b2a69a, 64fd66a6, 4acf9edf, caac50a4, 58ac61fe, d180a33d match the attachments; 8B9ZE8HK, 42PRL6XM/B4XUZZ6P, the three Ericksen items, 9ST67T5H, PBJ87XTR, RM99UAKK have no child; same URL and abstract hold for the stream-inventory trio.
- Cited in text (the rg classification): `cosewic2017...` by the Fraser 2023 and 2025 reports and the template; `canada_etal2017...`, `coxson...` dropped key, `...StatusKokanee(a)`, `schell...a`, `...Reconnaissance1a`, `moe2019...` by no text; `...Statuskokaneeb` by one report (three chapters); `gottesfeld_rabnett2008...` by two reports (the one citing it on 8 lines is `wedzin_kwa_chinook`'s repository, which is a Zotero collection name already public in `scripts/README.md`); `pearce2019FirstNations` by three repositories; `moe2020StreamInventorya` by one report; `moe2024StreamInventory` (kept, RM99UAKK) by the Skeena 2023 report. The six issues exist in exactly those repositories (two Gottesfeld, three Pearce, one moe2020a), plus knowledge#385.
- Store logs: 49 to 56 and 505 to 511; 8 added in each; dropped CZJQVBTD (and 75GQ6DVS for `habitat_modelling`); the three skipped scans; both pushes read "Manifest updated"; the 138 changed rows are 135 at versions 13278-13284 and three (G47BESSB, JSDILMU2, ZVQW88AW) at 13392, 13388 and 13390, this move's writes; `sockeye_kokanee`'s two are JSDILMU2 and ZVQW88AW.
- The seven OCR files: words (1,727; 9,269; 2,859; 19,294; 125; 175; 14,806), pages (7, 31, 12, 86, 4, 1, 55) and md5s match the table, the rows and the live attachments; E26IZIB8 reads "Sheet-3", Quesnel, Bowron, McKinley, Horsefly; DN8J55CI reads Sheet 2, Francois, Fraser, Nadina; the item titles say Sheet 3 and Sheet 2. `0275`'s `do_replace` returns done with the file absent when the named attachment is live, as the rows' `why` says; `do_merge_items` refuses a kept item with no stored PDF, as the README says.
- 20 rows done on the live run, 73 rows and 0 not done on the no-op; `fields` is valid JSON in all 20.
- Public-repo discipline (c): no home path, host, machine name, credential path, port, URL to a private repository or `name#N` of one in the added text or the 17 logs. The only private-repository name found in added text is `wedzin_kwa_chinook` (findings.md:31 and review-round1.md:22), which is also the name of a Zotero collection already in `scripts/README.md` at the base commit, so it adds nothing. `~/Zotero/storage/...` paths are home-relative and already conventional in `CLAUDE.md`.

## Findings

1. **[bug]** `planning/active/findings.md:129` ("Phases 3 to 5, as run", the harvest-stores bullet): "The harvest stores (`fraser`, `pine`) are not updated by `0150`: a dropped copy there (A56NJA3Z in the PINE collection, BSV85PJ2's own harvest copy) waits for their next `0152` build." Two of its parts do not hold against the artifacts. (i) The one dropped copy a harvest store holds is A56NJA3Z's PDF (FK5CABQ2), and the store that holds it is `peace`, not `fraser` or `pine`: `data/zotero_key_map.csv` on `origin/main` (landed after this branch's base, so it is not in this checkout) has the row `peace,...,FK5CABQ2.pdf,zotero-key,A56NJA3Z,<its key>,58749,...`, and `scripts/README.md:4-5` puts the PINE extent under Peace. (ii) BSV85PJ2 is the kept item, not a dropped copy; no dropped item's file is in `fraser` (the same key map has no row for 9Z6EGR6J, CZJQVBTD, 75GQ6DVS or any other dropped or kept attachment of this move). The sentence was carried from the plan's "a dropped copy there is noted" (task_plan.md, "Stores affected") without reading which store holds which attachment. It matters because it is the record of which store is stale until a rebuild. Fix: "The `peace` store holds one dropped copy, A56NJA3Z's PDF (FK5CABQ2, PINE harvest), and waits for its next `0152` build; no other store holds a dropped item's file." Note for the merge with `origin/main`: after it, `data/zotero_key_map.csv` also names the dropped key and item A56NJA3Z, so the verdict row's "its key is cited nowhere" stays true of citations only; `NEWS.md` also conflicts (main released a version above the development heading), to resolve at that merge.
   - **Rule:** code-check.md "One fact derived twice"

2. **[fragile]** `data/zotero_attachment_verdicts.csv:62` (BCBNSQ7B row) and `planning/active/findings.md:12`: the `patch` merge of the three Ericksen items drops XBVCXFAG's abstractNote ("Contract report prepared for the Kootenai Tribe of Idaho documenting the status of kokanee populations in the Kootenai River in Idaho and Montana and South Arm Kootenay Lake, British Columbia", 192 characters), the only abstract of the three: the kept item BCBNSQ7B has none (Web API, 2026-12-06), and the row and the decision table list only the title and the collections as what the kept item takes. A route that sets "collections and relations" only, chosen because `merge-items` refuses, loses every field the kept item lacks and the record says nothing of it. Fix: either add `abstractNote` to the row's `fields` (the abstract is a hand-set one on XBVCXFAG, not CrossRef's, so keep it only if the owner wants it) or say in the `why` that the dropped item's abstract is not carried; the item stays recoverable in the trash.
   - **Rule:** code-check.md "Written data outlives the fix"

3. **[fragile]** `planning/active/findings.md:11` (Pearce row): "by item date the kept one is the later report listing". Both items carry `date` 2019; the only difference is `dateAdded`, 2024-01-19T17:18:49Z (42PRL6XM) against 17:18:44Z (B4XUZZ6P), five seconds apart in one import, so "item date" does not distinguish them and the parenthesis offers a reason the data cannot give. The Gottesfeld row's counterpart ("by item date the dropped 2008 item is the later one") does hold (date 2008 against 2007). Fix: delete the clause for the Pearce row or write "added five seconds later in the same import".
   - **Rule:** code-check.md "One fact derived twice"

## Not findings (checked and left)

- The `/User...` in the query logs' tibble cells is a truncated column, not a path (accepted in round 2).
- Items trashed by `merge-items` keep children at `deleted = 0` (accepted).
- "Row 3", "row 13", "row 34" of the members file are file lines, not data rows; the file has no row convention of its own and the references resolve.
- The branch's NEWS, README and CLAUDE.md wording was read against every claim above; none fails.
