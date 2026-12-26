# Plan review: #529, backlog move 73, duplicate central Zotero records

Blockers raised: 0
Owner forks: 0

Run 2026-12-25 on the drafted plan, before the baseline commit. 14 findings, each probed; all folded in, none declined. None
raised a new fork: 9 and 10 corrected what the two open decisions, which come from the issue, tell the owner.

| # | kind | finding | verdict |
|---|---|---|---|
| 1 | Acceptance | the script cannot read a scratch table, and removing a merged group's row would still exit 0 | True (`TABLE` is fixed). A `--table` option; the proof names a `different` row |
| 2 | Acceptance | the key map changes on every row, not one | True: one `store_md5` on all 320 rows |
| 3 | Acceptance | older `keep` and `merge` rows break if their record's PDF moves, and no check would show it | True: rows of `EMX8DUDZ` and `3BQLPCSA`. Both are kept; the whole table is dry-run after the writes |
| 4 | Gap | a report has no version field | True: `PJKEP8P6` holds "Version 2.0" in `reportType`. Fields named exactly |
| 5 | Gap | a `patch` row's `relations` replace the record's own | True: `9BRJUBXK` holds an `owl:sameAs`. The whole value is carried |
| 6 | Gap | the triage rule missed saved pages | True: four personal rows match by title and read `same`. Rule widened; "not held" checked |
| 7 | Gap | rows of a retired library are never rewritten | True: `ADU8MC5Q`, `LLNEE3EQ`. Repointed by hand |
| 8 | Assumption | an archived planning file holds `4ICU2XDB`'s key and would flip the group to `left` | True. Planning files are not citations |
| 9 | Gap | decision 2 overstated what can be undone, and its count was low | True: 74 surplus records in the 67 groups before those left. Reworded |
| 10 | Gap | decision 1 left out #521's groups that stay double, and nothing said #521 closes | True: six by the local count. Reworded; Phase 5 names what closes |
| 11 | Acceptance | `ACTION=check` had no expected result | True: a kept document keeps its recorded version, so an edited record reads `changed`. Written in |
| 12 | Ordering | the Swales and Levings rows run in one order only | True: `YYK6JRBL` holds no PDF until the first row runs |
| 13 | Scope | existing verdict rows must be edited, or a leftover `left` row passes silently | True. Written in |
| 14 | Scope | the merges table needs no change | True: no row names a key of these groups. Dropped from the step |

Checked and found true: the counts of groups, records, notes and groups with no PDF; the six stores and their expected
document changes; the 77 evidence rows; the files whose cited keys change; the order of the phases.

## Files the plan names

```
data-raw/zotero_duplicate_groups.py
data-raw/zotero_library_triage.py
data-raw/vignette_bib.R
data-raw/store_key_map.R
scripts/0150-store.R
scripts/0154-corpus-tag.R
scripts/0275-zotero-attachments-tidy.py
scripts/0280-literature-verify.R
scripts/README.md
data/zotero_duplicate_groups.csv
data/zotero_attachment_verdicts.csv
data/zotero_library_triage.csv
data/zotero_key_map.csv
data/corpus_tags.csv
data/habitat_modelling_members.csv
data/coho_members.csv
data/bull_trout_members.csv
research/coho_rearing.md
research/coho_smolts.md
research/coho_overwintering.md
research/kokanee_sockeye.md
research/zotero_libraries.md
research/README.md
vignettes/planning-method.Rmd
vignettes/planning-method.bib
CLAUDE.md
NEWS.md
```
