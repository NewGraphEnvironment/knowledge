# Code-check round 3 of #382

## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of all 14 H3s under `## Mechanisms` (table rows and evidence blocks skipped), and
  "A preview flag is only safe if it previews" and "Documentation Staleness" under `## Rules that stand alone`
  (0275's `--dry-run`; the docs changed beside the code). The other 30 headings not read: no tool or shape of theirs
  is in the diff.
- code-check-r.md: "Read-back shape must match write-back shape", "`match()` treats NA as a matchable VALUE",
  "Copy a live SQLite database with its `-wal`", "A `data-raw/` script must load the source tree",
  "`paste()` with a zero-length argument returns length ONE" (store_key_map.R's empty `LISTED`, its Zotero read,
  its rewrite of the map). The rest not read: no other R shape in the diff.
- code-check-shell.md, code-check-spatial.md: no heading read; the diff has no shell, sed, git-scripting or spatial
  code.

## The mechanism

Every fact this branch settles is written by hand in several places, at different times: the plan's "Decided at the
gate" section and its checkbox and Validation wording (written before the run), findings' Exploration notes (before
the Phase 2 read), the later findings sections, progress, the verdict `why` cells, NEWS, CLAUDE.md, scripts/README.md
and 0275's own docstring. Nothing derives one copy from another. When a measurement or a decision changed a fact,
the copy in front of the author was revised (findings' Phase 2 read, task_plan's "as carried out" note,
scripts/README.md's 0275 paragraph) and the copies written earlier kept the old fact. Rounds 1 and 2 were this:
a `why` cell reworded without re-quoting, the published-PDF claim fixed in CLAUDE.md and README but not the plan, a
count typed beside a list it did not match. The two lists that happen to agree are a plan's acceptance wording and
the work as it ran: a box is ticked because the step ran, not because its stated acceptance was compared with the
log. That is where the findings below sit.

## Findings

- **[fragile]** planning/active/task_plan.md:136 and :210 — Phase 2's ticked box says the `bull_trout_grayling` and
  `habitat_modelling` updates end in "`ACTION=check` all `ok` and a push", and Validation says "`ACTION=check` all
  `ok`, and each push log names its own entry alone". The logs say neither:
  `20261207_0150_382_bull_trout_grayling_check.log` reads 109 `changed` of 208, the habitat_modelling check 140 of
  511 `changed` (findings.md line ~178 records both), and nothing was pushed (the files were byte-identical to the
  bucket). findings.md explains why, but the plan's ticked box and its Validation line still state an acceptance the
  run did not meet, and "PWF checkboxes match landed work" is a Validation item.
  - **Rule:** code-check.md, "A guard's scope, escape hatches, and remedies" (every copy of a changed fact, executed
    against its artifact)

- **[fragile]** planning/active/task_plan.md:126 and :208 — the ticked box says the attachment move was proved "in a
  dry run on report 58639's pair", with `main`'s `0275` refusing the same row, and Validation repeats it. 58639's
  row (`68NCXWR3` ← `FXXN4G5W`) names no attachment to move, and its kept item holds a PDF, so `main`'s 0275 would
  not refuse it. The proof was on 51630's row (`F9V4WDAD`), as `20261207_0275_382_dryrun.log` lines 1-6 and
  findings.md's last Phase 1 bullet say. The plan names a proof that was not, and could not have been, run.
  - **Rule:** code-check.md, "A guard's scope, escape hatches, and remedies"

- **[fragile]** planning/active/task_plan.md:43-45 and planning/active/findings.md:70-73 — the plan's decision record
  says "Report 7296's four parents are three works ... a 1999 metapopulation sample collection report under two author
  orders (`DRKN3NIU`, `S3WI5MTG`, same title ...)", and findings' Exploration says "four different works" while
  listing three and calling the 1999 pair "the same title". findings' Phase 2 read (line ~122) measured otherwise:
  "Report 7296 is four works, not three ... (titles differ; 1 % shared shingles)". The correction landed in one copy;
  the plan's decision section (unlike decision 2, which gained an "as carried out" note) and the Exploration bullet
  still state the disproved fact, and the Exploration bullet's count and list disagree. Nothing was merged on it, so
  no data is wrong; the record is.
  - **Rule:** code-check.md, "Written data outlives the fix" (enumerate every artifact quoting a value that changed)

- **[fragile]** scripts/0275-zotero-attachments-tidy.py:49 — the docstring's OUTPUT still says the script prints "the
  attachment keys added and trashed (for finding the stores to update ...)". The branch added a third list,
  `attachments moved:` (line ~395), and changed scripts/README.md's sibling sentence to "added, trashed and moved", so
  the script's own header is the copy left behind. A moved attachment changes its document's recorded parent in any
  cred-built store holding it, so it is one of the lists the header tells a reader to use for store updates.
  - **Rule:** code-check.md, "A fix lands in one of two callers that share a harness" (a changed contract diffed
    against its sibling statement); "Documentation Staleness"

- **[fragile]** scripts/0275-zotero-attachments-tidy.py:37 and scripts/README.md:685 — "Done when each named
  attachment's parent is `item`" / "the row is done once each one's parent is the kept item" state a necessary
  condition as the definition. The code's `done` (line ~335) also needs the other copy trashed, its collections joined
  and `dc:replaces` recorded; after a crash between the move and the trash, every named attachment's parent is the
  kept item and the row is not done. The script handles that case correctly; the two sentences describe a narrower
  predicate than the code's.
  - **Rule:** code-check.md, "A guard that fails toward pass" ("a comment stating a property ... worded more narrowly
    than the code reaches")

No code defect found in the diff. 0275's `merge-items`: the parent check, the move validation, the pre-move and
post-move PDF checks, the dry run's `pending`, the `done` test and resumption after a crash between move and trash
were each traced; the dry run returns before every write. store_key_map.R with `LISTED <- character()` and one store:
the lookup returns NA, `unused` is empty, and `20261207_store_key_map_peace.txt` shows the run. No private path, host
label or private repository name in the added lines beyond the accepted ones.

## Enumeration: every count, quantifier and list the diff wrote, and each copy of a changed fact

Verdicts: holds (H), does not hold (F, above), unverified (U, no artifact either way).

| claim (file) | artifact checked | verdict |
|---|---|---|
| 36 copies merged into 29 kept items (NEWS, findings, progress) | verdicts CSV: 34 `merge-items` rows (34 distinct dropped, 27 kept) + 2 patch pairs | H |
| 11 copies dropped, 283 to 272 (NEWS, task_plan, progress) | 0156 dedup log; old map's 11 `twin_same` rows; push manifest 272 | H |
| 22,883 → 22,132 chunks; 0 orphans; 75 empty texts before and after (progress) | 0156 dedup and check logs | H |
| bucket holds `1ea95f22…`, 313,012,224 bytes (progress) | push log; bucket manifest read 2026-12-06 | H |
| no `fraser` document joins ambiguously; key map covers fraser alone, 272 rows, none `none` (NEWS, CLAUDE.md, findings) | data/zotero_key_map.csv; store_key_map_peace log | H |
| 0153 finds no report ambiguous; BOWR 32, MCGR 19, WILL 11 targeted (NEWS, findings) | 0153 dry-run log | H |
| eight fraser reports skipped as ambiguous; 10 ambiguous map rows; 20 of 29 report ids fraser's (task_plan, findings) | #372's body; old map | H |
| pine 5 documents, 2,285 chunks, none without text; old 1,795 chunks, two textless (NEWS, progress) | pine build/check/compare logs | H |
| peace 98 documents, 14,908 chunks, none without text; old 117, 19 without text; 17 skipped (NEWS, findings, progress) | peace build, check, compare logs | H |
| 100 pairs = 89 same attachment + 11 listed (findings) | compare log; 2+4+1+1+3 = 11 | H |
| peace_members 115 keys; every old peace document named and translated through the merges (findings, progress) | data/peace_members.csv against the merge-base map, through the verdicts and A56NJA3Z → JSDILMU2 | H |
| pine and peace collections under Fisheries (CLAUDE.md, README, progress) | Zotero snapshot copy: `M4MDENDH`, `TU9SEDAI` under `TRXPJHQE` "Fisheries", 5 and 115 live members | H |
| the four Peace reports' items hold their repositories' published PDFs; the 2020 report publishes HTML only (NEWS, CLAUDE.md, README, task_plan) | git blob hash of each item's local file against each public repository's `docs/` PDF: 2021, 2022, 2023, 2024 equal; the 2020 repository tracks no PDF | H |
| five New Graph reports on their own group items in `peace` (CLAUDE.md, README) | 0270 peace log; compare log file names | H |
| Tredger & Wightman OCR: 48 pages, 5,632 words (progress, verdict) | pdfinfo and pdftotext on `ZGBHIQ7F`'s file | H |
| every `why` md5, "holds no PDF" and "PDF fraser/peace names (X)" phrase (verdicts) | Zotero snapshot copy: 20 md5 pairs, 9 no-PDF copies, 10 named attachments' parents | H |
| collection phrases in `why` cells ("both are in MCGR/BOWR", "extent collection (WILL/TABR/BOWR)") | snapshot collections of each kept and dropped item | H |
| every dropped key cited in a report's text has a swap issue; three issues (NEWS, verdicts, progress) | GitHub code search of all 36 dropped keys (2026-12-06): text citations only of `ncfdc1998MidBulkleyDetailed` (two repositories) and `beaudry2014Assessmentassignmentb` (one); an open swap issue in each, filed 2026-12-07 | H |
| no dropped key cited in this repository (verdicts, plan) | `git grep -w` of the 36 keys outside planning, logs and verdicts: none | H |
| an update keeps a kept document's old item version, so `changed` stays until a rebuild (CLAUDE.md) | cred 0.17.0's `crd_store_update()` copies `item_version` and `item_modified` from the old record for kept documents | H |
| fraser is the one knowledge store cred did not build (CLAUDE.md, README, 0150, store_key_map.R, data-raw/README) | bucket manifest: 14 knowledge stores, every other built by `crd_store_push`; the 15th belongs to another repository | H |
| bull_trout_grayling and habitat_modelling: check all `ok` and a push (task_plan:136, :210) | check logs: 109/208 and 140/511 `changed`; no push | F |
| attachment move proved on 58639's pair (task_plan:126, :208) | dryrun log: proof on 51630 | F |
| 7296 is three works, the 1999 pair same title (task_plan:43, findings:70) | findings Phase 2 read: four works, titles differ | F |
| 0275 prints attachments added and trashed (0275 docstring:49) | 0275 main(): three lists | F |
| a merge-items row is done once each named attachment's parent is the kept item (0275:37, README:685) | 0275 `do_merge_items` done test | F |
| whole verdicts file 0 not done (progress:33) | the committed second run (`noop.log`) is `--only` 31 items; no whole-file log | U |
| "All 67 parent items #372 names, and the FWCP pair" (findings) | #372's table names 65 parents; with the FWCP pair its body names 67 | H (the "and" is redundant, not wrong) |
| copies of the old three-store statement elsewhere in the tracked tree | `git grep` for "fraser, pine", "pine and peace", "three stores", `peace.duckdb`, MACK: only data/pine/context_pine.md (a dated draft pointing at `peace`, which still holds those reports) | H |

index, diff and changed files read from file

## Triage (the session, 2026-12-07)

All five findings fixed: the plan's Phase 2 boxes and Validation lines carry "as run" notes (the update check and push,
the 51630 proof row); 7296 is four works in task_plan.md and findings.md's Exploration bullet; 0275's docstring names
the moved list and the full `done` condition, as does scripts/README.md. The unverified progress claim now cites a
whole-file dry run logged after the review (115 rows, all `done`). The mechanism (one fact written by hand in several
places, revised only where the author stood) is the set round 4 enumerates.
