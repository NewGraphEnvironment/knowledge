# Code check, round 2 (#382)

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all 14 H3s under `## Mechanisms`, table rows and evidence blocks skipped; no other
  section (the standalone, Security and Spreadsheets/PDFs headings name no tool or shape this diff uses; 30 not read).
- `code-check-r.md`: "Read-back shape must match write-back shape", "`on.exit()` at a script's top level never fires",
  "`$` on a list partial-matches, so a longer sibling key answers for a missing one", "`dbConnect(SQLite(), path)`
  CREATES the file, so a read has a write side effect", "CSV whitespace: `trim_ws` and `strip.white` do not do what
  the name suggests", "`match()` treats NA as a matchable VALUE, so two unknowns join to each other", "`[[` on a named
  ATOMIC vector with an absent key is an error, not `NULL`", "Copy a live SQLite database with its `-wal`"; the rest
  not read (about 128).
- `code-check-shell.md`: none (the diff's shell content is logs only); 77 not read.
- `code-check-spatial.md`: none (nothing spatial in the diff); 101 not read.

What was checked beyond reading: `do_merge_items()` traced again for a first run, a crash between move and
collection patch, a crash between patch and trash, a rerun, a standalone-attachment `other`, a move key that names the
item itself, and the dry run's `pending`; the nine pre-branch `merge-items` rows each name one attachment, so the new
meaning of further keys and the new `parentItem` refusal leave them as they were; every CSV the diff writes parsed with
Python's `csv` (verdicts 115 rows, pine 5, peace 115, key map 272, corpus tags 272; every row the header's field
count); NEWS, CLAUDE.md, `scripts/README.md`, `data-raw/README.md`, the 0150 and 0275 comments, the verdict `why`
cells (citations checked by `git grep`: `stamford_etal2017FWCPArctic` in `literature_evidence.csv`,
`grayling_members.csv` and five `research/` files; `beaudry2014Assessmentassignment` in `grayling_members.csv`) and
the members `source` cells checked against the 0156, 0153, 0150 build/check/compare/push, 0270, 0275 and key map logs
and the key map itself (272 `fraser` rows, 0 `ambiguous`, 0 `none`; 36 trashed into 29 kept in the synced check;
98 + 17 skipped = 115 members); added files and branch commit messages grepped for home paths, hosts and private names.

## Round 1's fixes

- Verdict `why` cells for `F5WWNW8K` and `AJTTPI8P`: complete. Both are quoted, every row of the file parses to 7
  fields, and the commit changed nothing else in the file.
- The published-PDF claim: fixed in `CLAUDE.md` and `scripts/README.md`, and NEWS already said four. Incomplete: a
  third copy of the same claim survives in `task_plan.md` (finding 1).
- The host label in `progress.md`'s headings: complete in the tree. The two earlier commits that carried it are already
  on the pushed branch, so the label stays in history; this repo's CLAUDE.md lets `planning/` name hosts, so no rewrite
  is needed.

## Findings

- **[severity: fragile]** `planning/active/task_plan.md`:98-100 ("Decision 2 as carried out") — says that each of the
  five New Graph reports' items now holds "its report repository's published PDF (two uploaded where the item had
  none, a `replace` row where it held an earlier version, two already held one)". `findings.md` ("Phases 3 and 4")
  and the `irvine2020ParsnipRiver` row of `data/peace_members.csv` record that the 2020 Parsnip report's repository
  publishes HTML only, and that the item's own 139-page PDF was kept. So the "each" and one of the "two already held
  one" are false for one of the five. This is the claim round 1 corrected in CLAUDE.md and `scripts/README.md`;
  the fix missed this copy, which sits in the plan's decision record, the part of the plan the next session reads.
  - **Rule:** code-check.md "Written data outlives the fix"

- **[severity: fragile]** `planning/active/findings.md`:204-206 — "the other 11 are the two scans now OCRed, the four
  EcoCat copies now the published versions (0.66 to 0.87), the 2020 report on its item's PDF (0.92), and the three
  that followed merges" lists 2 + 4 + 1 + 3 = 10. The eleventh is `F5RQI6F7.pdf`, the earlier version of the 2023
  report on `YYXBQE24`, which the compare log lists among the "pairs on another attachment"
  (`scripts/logs/rag/20261207_0150_382_peace_compare.log`, last line, overlap 0.661). The count is right; the list
  leaves out one member, so it does not match its own total.
  - **Rule:** none

No defect found in the code. In `do_merge_items()`, the move runs before the collection patch and the trash, and the
PDF check counts the row's own moving PDFs and runs again after the move. A rerun after a crash at any step finds the
moved attachments on the kept item and finishes the row. A key in `atts[1:]` that is neither the other copy's child nor
the item's is refused before any write, and `pending` is read only in dry runs. In `store_key_map.R`, `stores <-
"fraser"` and `LISTED <- character()` run cleanly: an unnamed empty lookup returns `NA`, and `setdiff(NULL, …)` is
empty. The 2026-12-07 logs show that run.

index, diff and changed files read from file

## Triage (the session, 2026-12-07)

- Finding 1 is inside round 1's fix (a copy of the claim it corrected): fixed in `task_plan.md`. Enumeration of every
  tracked copy of the claim that New Graph's reports carry their published PDF (`git grep` of "published PDF",
  "published version", "publish a PDF", "their published", "five ... reports" outside the archive and logs):
  `CLAUDE.md:289`, `scripts/README.md:209`, `NEWS.md:3`, `task_plan.md:98`, `data/peace_members.csv`'s five
  New Graph rows, `findings.md` ("Phases 3 and 4"), `progress.md:53`: each now holds for every report it names.
  `task_plan.md:90-91` and `:163` quote the owner's decision and the plan as written; `task_plan.md:94-100` records how
  it was carried out.
- Finding 2 fixed: the eleventh pair (`F5RQI6F7`) named.
- Found in the enumeration: `scripts/README.md`'s `pine` line called the five reports "grayling and crossing
  reports" (Tredger & Wightman is a barrier reconnaissance); now "the five reports the harvest store held".
