## Checklist read

I checked the NEWS bullet's claims against scripts/0276-zotero-libraries-merge.py, data-raw/zotero_library_triage.py (held(), same_document(), RETIRED, ready_at_retirement(), readiness()), data/zotero_library_triage.csv, data/zotero_library_merges.csv, data/zotero_attachment_verdicts.csv (last four rows), data/detection_members.csv, data/temperature_members.csv, scripts/0153-reports-to-zotero.py upload(), scripts/0275-zotero-attachments-tidy.py upload(), research/zotero_libraries.md and the #273 archive's progress.md. No convention files were assigned for this one-bullet round. Diff read from file.

## Counts, measured at HEAD

- merges.csv: 63 rows, 51 `copy` and 12 `upload`. Each of the 12 upload rows' triage row has `pdfs` = 1, so 12 files. Matches "51 works and 12 files".
- verdicts.csv, last four rows: 3 `replace` (DTIN22SC, 4DD7RSW2, 5EWXSR9X; the last is a .docx) and 1 `patch`. Matches "replaced 3 central files".
- triage.csv: 168 rows, 164 `present` and 4 `discard`. 15 rows are hand `present` with a reason starting `same document:`. Matches "15 rows".
- RETIRED lists 4 groups, and 2517476 is kept. Matches "four of the five are retired".
- held() counts a same-document row as held while its `library9_key` is in `with_file`, readiness() prints one line per group, and RETIRED's rows are carried only once the database no longer holds the group. All three match the bullet.
- Rows sourced `merged from a satellite library`: 26 in detection_members.csv and 1 in temperature_members.csv.
- progress.md records statistics 38 -> 68, temperature 54 -> 55 and habitat_modelling 463 -> 465, each updated and pushed. Matches.
- 0153 upload() gained `ctype=None`. 0275 passes `mimetypes.guess_type(fname)[0]` (for every file, and the Word file is the case that needed it). Matches.
- `git diff 0513ef17...HEAD --stat -- R/` is empty. "No package code changed" holds.
- Privacy: the bullet has no satellite group name or id, client or project name, host or home path. It names issues #251, #273 and #295, and each title matches its use.

## Findings

- **[severity: fragile]** NEWS.md:3. The bullet says `0276` "copies each `merge` verdict ... with every stored file". In fact the code carries a row's `files` subset when that cell is set (`chosen()`). One `copy` row in merges.csv (group 2517476, item F9AFFPEF, `files` = XM2JJHNK) carried one of its item's two files. Its `why` gives the other as a submitted version of the same paper, and its triage reason starts `same document:`. The bullet's later "15 rows record that a satellite file need not be kept" covers that row, so a reader can reconcile the two. Read alone, though, "every stored file" is contradicted by that row. A rewording would fix it, for example "with its stored files (or those `files` names) and their content types".
  - **Rule:** `code-check.md "A guard's scope, escape hatches, and remedies"` (the `every` quantifier, checked per member)
