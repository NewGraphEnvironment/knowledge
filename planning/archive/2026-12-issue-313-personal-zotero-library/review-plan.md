# Plan review of #313 (backlog move 28: personal Zotero library triaged)

Blockers raised: 2
Owner forks: 2

A `Plan` agent read the plan against #313, #295, their comments and the code, 2026-12-20. Each finding was probed or
read against the code before it was folded or declined. The verdicts:

## Blockers

- **B1. Linked files resolve on m4** (the plan said none did). Probed: Zotero's prefs set the base attachment path to
  `~/zotero/storage`, and `0270`'s `local_pdf()` rebases the old Windows paths onto it; 170 of 177 resolve. Folded:
  the triage hashes them and `0276` carries them; decision 4 (is the old drive kept anywhere) withdrawn as false.
- **B2. `0276` cannot copy a standalone attachment** (53 of the unmatched items). Read: `0153`'s `upload()` makes a
  child attachment only, and `item_json()` gives an attachment no `linkMode`. Folded as mechanism: a carried loose file
  gets a parent record read from the file.

## Ordering

- **O1. A carried copy's key can differ from the cited key, and the plan asked only after the writes.** Folded: open
  decision 3, asked now (an owner fork: a cited key never moves, and setting one by hand breaks the key formula).
- **O2. A whole rerun of `0276` fails the 30 retired groups' rows.** Read: `lib_of` holds no retired group. Folded:
  Phase 3 runs with `--only` on the personal rows.

## Gaps

- **G1. 33 matched items carry a personal key the central library lacks.** Folded into the cited-set search and
  decision 3.
- **G2. libraryID 1 is whoever is signed in.** Folded: the script refuses another account, by a hash of the id.
- **G3. Edit sites left implicit, and no verdict for an item kept in place.** Folded: Phase 1 names the `int()` sites,
  the count sort, `gone`, the loop and the docstring, and the `keep` verdict; Phase 3 names `0276`'s note and reasons.
- **G4. A personal branch for `0275` and a trash script are understated.** Folded: `0153` and `0275` stay group-only
  (no personal item is fixed in place); the trash script, only under decision 1's (b), reads its account path from the
  key.
- **G5. Member lists and stores.** Folded into Phase 3, as #273 did.
- **G6. 3 fish passage items have a central copy outside the Fish Passage tree.** Folded: open decision 4 (scope), and
  a Phase 3 step for adding an existing copy to a collection. The review said the store would take them; it would not
  (`fish_passage` reads only `passage_limits`), and decision 4 says so.
- **G7. Notes, annotations and tags are not carried.** Folded: decided, and decision 1's (b) says what it would lose.
- **G8. 52 keys are held twice.** Probed: 52. Folded: one item per pair, in Phase 2; findings corrected (588 distinct
  keys, 640 items).
- **G9. Citation keys in `findings.md` can carry title words.** Folded: item keys only.
- **G10. Decisions written for the builder.** Folded: decision 3 (the `user` token) moved to "Decided at the gate";
  decision 4 withdrawn (B1); decision 2 says a copy can be undone.

## Assumptions and acceptance

- **A1.** A dry run posts nothing, so new item types are tried live one at a time first. Folded into Phase 3.
- **A2.** Code search is rate-limited. Folded: about 30 minutes budgeted.
- **AC1-AC3.** "Tests pass" checks nothing here; the sweep cannot see titles; a resolving key must name the same work.
  Folded into Validation.

## Files the plan names

data-raw/zotero_library_triage.py
scripts/0276-zotero-libraries-merge.py
scripts/0270-habitat-collection-build.py
scripts/0153-reports-to-zotero.py
scripts/0275-zotero-attachments-tidy.py
data/zotero_library_triage.csv
data/zotero_library_merges.csv
data/zotero_attachment_verdicts.csv
research/zotero_libraries.md
CLAUDE.md
scripts/README.md
data-raw/public_sweep.py
