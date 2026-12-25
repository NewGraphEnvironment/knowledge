## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of all 14 headings under Mechanisms; also "Documentation Staleness", "A preview flag is only safe if it previews" and the first part of "An assertion that matches an interpolated value cannot see the claim around it". The other headings under "Rules that stand alone", "Security" and "Spreadsheets and PDFs" not read.
- code-check-r.md: "Copy a live SQLite database with its `-wal`", "`dbConnect(SQLite(), path)` CREATES the file, so a read has a write side effect" (first part). 2 read, 136 not.
- code-check-shell.md: "Paths", "A list read page by page repeats an item when the list grows between pages", "A verification command can be shadowed by a shell function or alias" (first part). 3 read, 74 not.
- code-check-spatial.md: none read, 103 not; the fixes use no spatial tool.

index, diff and changed files read from file

## Enumeration

Two sets. Set 1 is round 3's: 121 claims, 25 changed facts and 4 definition rows, 150 in all; the ones it marked wrong are in table 1, and its other rows were not re-measured one by one except where a table below names them. Set 2 is this round's: 47 rows in tables 1 to 4. **Members that disagree with their source now: 0 of the 47, and none of round 3's rows is left wrong.**

### 1. Every row round 3 marked wrong, and further copies

8 rows. Copies were searched for in the tracked tree outside planning/archive/ and scripts/logs/, by the claim and by the keys.

| round 3's row | text now | measured against | further copy | verdict |
|---|---|---|---|---|
| A, research/zotero_libraries.md:18 (15 rows) | 16 | triage table: 16 group rows whose reason starts `same document:` | none; line 52's "12, and 3 carried in part" is dated 2026-11-21 | holds |
| B, the same fact | as above | as above | as above | holds |
| A, data/zotero_library_triage.csv:76 (C885QIV2) | `doi`, `other` | a database snapshot of 2026-09-20 that still holds the retired group: the item's DOI is NDTB37G6's; its one PDF's md5 is not on any live file of NDTB37G6 | the personal row of the same file, line 634, already read `doi`, `other` | holds |
| B, the same row's evidence columns | as above | as above | none | holds |
| A, data/zotero_duplicate_groups.csv:20 | the others are cited; GGQI5PI7 in a bibliography file only | saved search: 1 bibliography file, no document, data file or mention; 9CKC9KTU cited in documents, PJKEP8P6 in this repository's research and an article | none | holds |
| A, data/zotero_duplicate_groups.csv:26 | the others are cited; JQ79N33U in a bibliography file only | saved search: 1 bibliography file, nothing else; DSV49VIG in this repository's research, YYK6JRBL in documents | none | holds |
| A, data/zotero_duplicate_groups.csv:34 | the others are cited; TV74532E in a bibliography file only | saved search: 1 bibliography file, nothing else; the other three in documents | none | holds |
| A, research/zotero_libraries.md:146 (left) | two keys or more in 10, three of which hold one more record cited by no document; 2 with different report ids; 1 with a note | 7 groups of two, both cited; 3 groups with 2, 2 and 3 cited and one uncited each; ids 61991/62087 and 676/2239/3535; one live note, on ZBQX4NDZ; 10 + 2 + 1 = 13 | planning/active/progress.md, Phase 2, "10 whose copies are both cited": a dated log entry from before the reading was refined, not a present-tense claim | holds |

The mechanism round 3 named (a repointed triage row whose evidence columns stay behind) was checked over its population. All 67 rows of the two groups the snapshot or live database still holds were compared, file by file, with the live central record: 0 `match_kind` or `central_file` cells disagree. The 98 rows of the other three retired groups have no database left to read here; the branch repointed one of them, XG3IA2HN, which holds no file and reads `doi` with a blank `central_file`, as it should. Every `library9_key` in the table (all 1,036 rows) names a live record or is blank. The live libraries' rows are the script's own (`--check` reads current).

### 2. The answer paragraph, every number (research/zotero_libraries.md:15-21)

16 rows.

| number | measured against | verdict |
|---|---|---|
| 168 live items | triage table: 168 rows not `user` | holds |
| five satellite group libraries | 5 group ids | holds |
| group 4733734 | the scripts' central group; in the database | holds |
| 164 `present` | 164 | holds |
| 4 `discard` | 4; 164 + 4 = 168 | holds |
| 51 copied in | merges table: 51 group `copy` rows | holds |
| on 2026-11-29, each with a note naming the item | all 51 triage reasons carry the date; all 51 central records hold a note naming the item key; 49 hold a stored file, the 2 others being the two with no PDF that line 68 names | holds |
| 12 central copies took the satellite's file | merges table: 12 group `upload` rows | holds |
| 3 took a better copy | data/zotero_attachment_verdicts.csv:50-52, 3 `replace` rows for #251 | holds |
| 16 rows, the same document | 16 | holds |
| four of the five retired | the triage script's `RETIRED`: 4 | holds |
| the fifth kept | `--check`: group 2517476 kept | holds |
| 868 personal items | 868 `user` rows | holds |
| 597 held | 597 `present` | holds |
| 16 of them copied in | 16 `user` `copy` rows, all `present` | holds |
| 271 stay | 271 `keep`; 597 + 271 = 868 | holds |

### 3. Claims added or changed since 076f126d, not already above

6 rows.

| where | claim | measured against | verdict |
|---|---|---|---|
| data/zotero_duplicate_groups.csv:20, 26, 34 | "so it could go (#521)" | the saved text of #521's body names the three and says so; GGQI5PI7's PDF has the same bytes as both others', the other two records hold no file. The live issue was not read | holds |
| data/zotero_library_triage.csv:76, reason | the central copy holds the journal's PDF; the record with this file's bytes was merged into it | NDTB37G6 live with its own PDF; the bytes are on 3XFEFP3L and U37AMQK6, both trashed | holds |
| planning/active/progress.md, round 3 | 121 claims, 25 changed facts, every shared definition | review-round3.md: 121 and 25 table rows, and its table C | holds |
| the same | 3 false statements, all fixed; the three records are on #521 | tables 1 and 2 | holds |
| the same | 78 jobs, 3,774 expectations, 0 failed | the saved test output summed: 78, 3,774, no failure. It was written between the round 2 and round 3 commits; no test reads the files round 3's fixes changed | holds |
| planning/active/review-round3.md | the committed round file | it names keys and files only | holds |

### 4. The fixes of rounds 1 and 2, and the seven other "cite both keys" reasons

17 rows.

| where | claim or behaviour | measured against | verdict |
|---|---|---|---|
| data/zotero_duplicate_groups.csv:11 | both keys cited | saved search: both in documents | holds |
| :12 | both keys cited | one in a document, the other in data/literature_evidence.csv | holds |
| :14 | both keys cited | both in documents | holds |
| :18 | both keys cited | both in documents | holds |
| :28 | both keys cited | both in documents | holds |
| :32 | both keys cited | both in documents | holds |
| :36 | both keys cited | both in documents | holds |
| data/zotero_duplicate_groups.csv:25 (round 1) | two documents of one study | two PDFs, different bytes | holds |
| data-raw/zotero_duplicate_groups.py (round 1) | a merge is carried out when `kept` alone is live; exit 1 on either state, 2 on a refused table | code read; run: exit 0, 16 of 16 settled, 0 not carried out | holds |
| CLAUDE.md:236-237, scripts/README.md:198-199, research/zotero_libraries.md:156 (round 1) | the script's exit status | code read | holds |
| scripts/0275-zotero-attachments-tidy.py:298 (round 1) | a replacement on a record since merged away reads done | 3UNU9UVQ and its original trashed, 5S9NHZV2 live on GQU3NN9Y | holds |
| data/zotero_attachment_verdicts.csv:222 (round 2) | 6 of 9 documents not attached | 6 listed, 3 live on the record, none of them listed; the live `extra` equals the row | holds |
| its siblings, lines 214, 216, 229, 238 | the `extra` each merge patch wrote | each equals the live record; only 214 has a not-attached list (3 of 4), and the record holds the fourth | holds |
| scripts/logs/zotero/20261224_0275_batch86-note.txt (round 2) | the note was set, then read done | the live record | holds |
| data-raw/zotero_upload_check.py (round 2) | `refused` and `profiles_refused` are two functions, each reached | no function defined twice in the four changed scripts; in copies with 0153's guard removed, the check before the fix passed 57 of 57 and the fixed one fails case `al` alone (56 of 57) | holds |
| research/zotero_libraries.md:120-125 (round 2) | 271 stay: 123, 146 and two more; two others stayed until 2026-12-24 | `keep` reasons: 123, 146, 1 and 1; 8D6IEC4I and RZ4AH385 read `present` | holds |
| research/zotero_libraries.md:145 (round 2) | 24 records into 23, their collections, a file where the kept one lacked the document, another copy left behind | every attachment on the 24 trashed records listed: what stayed is the same bytes, another download or scan of a document the kept record holds, a second snapshot of one page, a linked address, or an already replaced scan | holds |

## Clean
No issues found.

## What was run, and what was not

- `zotero_duplicate_groups.py` exit 0; `zotero_library_triage.py --check` current, 0 undecided; `zotero_upload_check.py` 57 of 57; `public_sweep.py tree` no hits. The working tree was clean after each.
- Not run: anything that reads or writes the Zotero Web API, any store, any GitHub call. The search for which documents cite a key was read, not rerun.
- Private text: the fixes' added lines were searched for home and temporary paths, addresses, ports, password-manager references, credential words; none found that is not the name of the kind itself.
