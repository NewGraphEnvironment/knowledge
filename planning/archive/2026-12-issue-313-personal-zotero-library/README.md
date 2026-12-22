## Outcome

The personal Zotero library (868 live items) is triaged beside the group libraries in `data/zotero_library_triage.csv` (group_id `user`) and every row is decided: 595 `present` and 273 `keep` (left where it is: software, reading, and four specific items), none undecided. `0276` carried the 56 personal merges into the central library in one live run: 35 uploads of files the central copy lacked, 16 copies (three standalone attachments given a record through the new `fields` column), and 5 `file` rows adding central copies of the personal `fish_passage` collection to `Fisheries/Fish Passage`. Of the 14 citation keys our reports cite from the personal library, the 7 carried copies took the same Better BibTeX key; the 7 keys whose work the central library held under another key are listed privately for each report's next bibliography rebuild. `0153` and `0275` stay group-only: neither reads the personal library. Learned: the personal library is whoever is signed in, so the triage holds it to the item keys it records (a first version's hash of the account id was reversible and was taken out of the branch before any push); most of its PDFs are linked files whose Windows-era paths lose trailing dots and, once, a leading `/`; and every attachment is read by its bytes on disk through one reader in `0270` (`ROW_FILES`, `file_state()`), which seven review rounds converged on after each of rounds 2 to 6 found a defect inside the previous fix. The research file is `research/zotero_libraries.md`, "The personal library".

## Measurement

- 176 of the personal library's 177 linked PDFs resolve on disk (170 before the trailing-dot and rootless-path handling); the last is absent on both Macs and listed in `KNOWN_ABSENT`.
- Cited keys: a substring search found 81; whole-key matching, excluding knitr's `packages.bib` and requiring a citation in the documents, found 14.
- Zotero synced the run's 16 new items and 35 uploads to the local database within about 5 minutes of the run's end (06:17 to 06:22 UTC, 2026-12-21).
- The code review's last enumeration ran 840 synthetic attachment states through the triage and `0276`: they agree on all but the stub case, by design; the 168 group rows of the triage file are byte-identical to `main`.

## Evidence

`scripts/logs/zotero/20261221_0276_personal_*`

Closed by: the pull request for branch 313-backlog-move-28-personal-zotero-library
