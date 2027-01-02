# Plan review of #575 (2027-01-02)

Blockers raised: 1
Owner forks: 0
Second review blockers: 0
Second review owner forks: 0

One `Plan` agent read the plan against the issue, the batch in `planning/backlog.md`, the research file, the five
readers, the last check logs, installed cred 0.17.0 and Zotero 10.0.11's code. Verdicts below are the planning
session's, after probing.

## Findings

- **B1 (Blocker), folded.** The file check can move a hashless row with no file from `syncState` 0 or 2 to 1, so the
  stub rule may not hold. Confirmed by reading `checkForUpdatedFiles()` and `_checkForUpdatedFile()` in the installed
  `storageLocal.js`; not observed. Phase 3 box, with the conflict-resolution write of `storageHash` (confirmed).
- **A1 (Assumption), folded.** cred reads the live file `immutable=1` when the `-wal` is empty and on a refused copy, so
  "the readers here copy" is wrong for cred. Confirmed from the installed function bodies. Phases 3 and 4.
- **A2, folded.** The check's fixtures do re-measure the copy without its `-wal`. "Decided at the gate" corrected.
- **G1, folded.** The plain-open probe now gives both calls, read-only, no busy wait, and what counts as blocked.
- **G2, folded.** Newest `clientDateModified` and the `-wal` size recorded; the file claims only blocked or not.
- **G3, folded.** The Phase 2 counts are defined.
- **G4, folded.** What the hand log may hold, the greps on it, and snapshots removed after use.
- **G5, folded.** `scripts/README.md` added to the sweep (the sentence is there) and the allowed diff; comments in code
  go to the follow-up issue.
- **G6, folded.** The file is to say what each reader does at state 5.
- **O1, folded.** Versions read before the run and again after the hand readings.
- **C1, folded.** `PASS` does not assert the live tables (confirmed in the script); they are read by eye.
- **C2, folded.** A host-name grep added.
- **C3, folded.** A numbered claim list in `findings.md` before the readings.

## Second review

A fresh `Plan` agent read the amended plan and was told not to read this file. No Blocker, no owner fork.

- **G1, folded.** `0270` never calls `file_state()`; its callers are the triage and `0276` (confirmed by grep).
- **G2, folded.** The download-mode settings are read (defaults confirmed `on-sync` in the installed preferences).
- **G3, folded.** Hashless rows also counted by file on disk and server `mtime` (`_checkAttachmentForDownload()`
  returns early without one, confirmed).
- **G4, folded.** cred's `immutable` read in WAL mode added to the cred box, as not measured.
- **O1, O2, folded.** Boxes swapped; the Phase 2 additions above cover O2.
- **A1, folded.** "Not during a sync" has a test.
- **C1, folded.** The new date leads the `**Verified:**` line (the age check takes the first one, confirmed).
- **C2 to C6, folded.** Rerun rule, `syncState` scope, the upstream compare command, header decoding (bytes read
  `002e 862a`), and a three-dot diff.
- **Public text, folded.** Paths replaced in a failing log, and the privacy rule covers every output.

## Files the plan names

research/zotero_database.md
research/README.md
planning/backlog.md
data-raw/zotero_copy_check.R
scripts/0150-store.R
scripts/0280-literature-verify.R
scripts/0270-habitat-collection-build.py
R/zot_check_files.R
R/literature_verify.R
data-raw/zotero_library_triage.py
scripts/0276-zotero-libraries-merge.py
scripts/README.md
CLAUDE.md
