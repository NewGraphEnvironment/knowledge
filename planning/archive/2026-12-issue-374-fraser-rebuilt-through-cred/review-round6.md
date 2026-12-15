# Code-check round 6 of #374 (terminal; HEAD 054bfe36, base origin/main e0eafede)

## Checklist read

- `code-check.md`: "Documentation Staleness" and "A guard's scope, escape hatches, and remedies", both in full. Applied:
  the latter's termination paragraph (a restatement names its population by member list; sweep every copy) and its
  compression paragraph (a sentence that gained a quantifier or a scope is unsupported until its source is read).
- Not read this round: the rest of `code-check.md`, `code-check-r.md`, `code-check-shell.md`, `code-check-spatial.md`,
  `code-check-python.md`. Commit 054bfe36 changes `scripts/README.md` prose only (6 lines) and adds the round-5 file;
  no code path moved since round 5.
- Index, diff and changed files read from file.

## Method

- The four rows round 5 found stale (14, 17, 20, 32) re-read at HEAD with their neighbours.
- Code read: the build line `scripts/README.md:212` (ten keys); `scripts/0153-reports-to-zotero.py:82-86`
  (`COLLECTIONS`, nine keys, in the build line's order after its first); `data-raw/store_key_map.R:104-110`
  (the region read as the extent collections' one parent) and `:125-131` (`coll_group()`).
- Committed logs: `scripts/logs/rag/20261215_store_key_map.txt:2` (`region fraser XC9H2B6Q`, the build line's first
  key); `20261215_0150_374_build_fraser.log:52` and `..._update_fraser.log:52` ("296 keys across 10 collections");
  `..._build_fraser.log:429` and `..._update_fraser.log:109` ("Skipped 68 PDF(s)", `scripts/README.md:215`'s 68);
  `..._update_fraser.log:96` (docs 255, chunks 37829), `..._check_fraser.log:3` (`ok 255`), `..._push_fraser.log:18-19`.
- Candidate set re-derived: `git grep -n "regions/fraser" -- ':!planning' ':!scripts/logs' ':!*.csv'` gives **14**
  hits, all above CLAUDE.md's soul marker (line 889). The brief's list names the same 14 lines; its count of 15 is a
  miscount of that list, not a missed hit. Because a copy can state the fact without the literal, a second grep for
  `files into|what it files|0153 files|0153's)|extent collections|items filed in|built from` adds 9 copies that do not
  name `regions/fraser` (rows 15-23). No other phrasing of the build list was found.

## Enumeration at HEAD (23 rows)

| # | place | text (abridged) | verdict | evidence |
|---|---|---|---|---|
| 1 (r14) | `scripts/README.md:18` | "fraser is built from the collections it files into and regions/fraser" | holds | 0153 files only into `COLLECTIONS[code]` (`0153:700-707`, `:792-795`); the nine plus `XC9H2B6Q` (= region, key-map log) are the build line's ten |
| 2 (r17) | `scripts/README.md:213-214` | "(regions/fraser and its nine extent collections, 0153's, by key, #374; then store_key_map.R and 0154)" | holds | build line `:212`: `XC9H2B6Q` + `KVAZMDU9…977GE58E`, identical to `COLLECTIONS`' nine; logs "10 collections"; no claim about who filed what remains |
| 3 (r20) | `scripts/README.md:308-309` | "`fraser` is built from Zotero (`regions/fraser` and the nine extent collections this files into), so a harvested report reaches the store only once it is in Zotero" | holds | build reads Zotero only (`0150` via cred); "only once" states a necessary condition, and the next bullet (`:312`) gives the update step; the "(Learned the hard way…)" neighbour is unchanged history |
| 4 (r32) | `scripts/README.md:791` | "`fraser` is built from `regions/fraser` and those nine extent collections (#374)" | holds | same ten collections; "those" resolves to the collections the preceding clause's `0153` files into (the bullet names none by count before it, so the antecedent is implied, not stated; no quantity or scope is wrong). Neighbours (a), (b) and "open work" are round 3's verified text, untouched |
| 5 | `CLAUDE.md:305-306` | "`fraser` is cred-built from `regions/fraser` and its nine extent collections, 0153's (#374)" | holds | as row 2 |
| 6 | `CLAUDE.md:308-310` | group: extent collections joined by `;`, "`fraser` for one in `regions/fraser` and none of its extent collections" | holds | `coll_group()` `:126-131`: extents first, else `REGION %in% cl`, else NA |
| 7 | `NEWS.md:3` | rebuilt "from `regions/fraser` and its nine extent collections"; "255 documents, 37,829 chunks, every one `ok`"; group rule as row 6 | holds | update log `:96`, check log `:3`, push log `:18-19`; group rule as row 6 (the 25 and 60 counts are round 5's rows, not re-derived here) |
| 8 | `data-raw/README.md:88-89` | group: "(0153's), joined by `;` … or `fraser` for one in `regions/fraser` and none of its extent collections" | holds | as row 6 |
| 9 | `data-raw/store_key_map.R:17-20` | extents joined by `;`, else the region's code "for an item in it and in none of the extent collections, whatever else holds the item, else blank" | holds | as row 6; key-map log: "with no group: 0" |
| 10 | `data-raw/store_key_map.R:104` | "the region the extent collections sit in (regions/fraser): one parent, whose name is the region's code" | holds | `:105-111`: refuses unless exactly one parent; name `tolower()`ed; log `region fraser XC9H2B6Q` |
| 11 | `data-raw/store_rebuild_compare.R:19-20` | "The build list is 0153's extent collections (COLLECTIONS) and their one parent, the region (`regions/fraser`), as 0150 built it" | holds | as row 2; `:99` refuses more than one parent |
| 12 | `scripts/0150-store.R:48` | "cred-built from regions/fraser and its extent collections since #374" | holds | as row 2 |
| 13 | `scripts/0150-store.R:49-51` | group "(fraser for an item in regions/fraser and none of them)" | holds | "them" = the extent collections of `:50`; as row 6 |
| 14 | `scripts/0153-reports-to-zotero.py:9-13` | built "from the collections this files into and their parent, regions/fraser"; a report reaches the store once filed and updated with the whole build list | holds | as row 1 |
| 15 | `data-raw/store_key_map.R:7` | "fraser is cred-built (0150, #374)" | holds | update log, check log |
| 16 | `data-raw/store_key_map.R:49` | "0153's extent collections, read from its source so there is one copy" | holds | `:49-…` parses `COLLECTIONS` from `0153` |
| 17 | `data-raw/store_key_map.R:110` | stop text "0153's extent collections sit in N parent collections, not one" | holds | the guard it voices |
| 18 | `data-raw/store_rebuild_compare.R:99` | stop text "…sit in N parents, not one" | holds | the guard it voices |
| 19 | `CLAUDE.md:360-362` | `corpus_tags.csv` "joins with `;` the groups of a report filed in several extent collections; `0161` refuses a joined code" | holds | groups come from `coll_group()`'s `;` join; `0161:58-60` refuses a code holding `;` |
| 20 | `scripts/0161-priority-farm-reconcile.R:9-11` | same as row 19 | holds | as row 19 |
| 21 | `scripts/0161-priority-farm-reconcile.R:58` | "joins with ";" the groups of an item filed in several extent collections" | holds | as row 19 |
| 22 | `scripts/README.md:215` | "(its 68 scans with no text layer are skipped until they are OCRed, #437)" | holds | build log `:429`, update log `:109`: "Skipped 68 PDF(s)" |
| 23 | `scripts/README.md:312` | "A report filed here joins `fraser` at its next `0150 ACTION=update` with the store's whole build list (#374)" | holds | `0150` update with the ten keys; consistent with row 3 |

Size: 23 rows (14 from the `regions/fraser` grep, 9 from the wider phrasing grep); 0 stale.

## Clean

No issues found. Rows 14, 17, 20 and 32 of round 5 now hold at HEAD: each names `regions/fraser` and the nine extent
collections and makes no claim about who filed the items, and the ten collections equal the build line's keys,
`0153`'s `COLLECTIONS` and the committed build and key-map logs. Every other copy of the build-list and region-group
facts holds.
