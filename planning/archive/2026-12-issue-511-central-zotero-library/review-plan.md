# Plan review for #511, 2026-12-23

Blockers raised: 0
Owner forks: 0

One independent read-only reviewer read the plan against the issue, its members and the code before the baseline commit.
It raised no new owner question; findings 4 and 5 corrected facts in the questions the plan already asked. Counts were
re-measured from the guarded copy of the database, and code claims read in the scripts.

| # | label | finding | verdict |
|---|---|---|---|
| 1 | Gap | A merge drops the EcoCat report id when the kept record lacks it, so `0153` would file the report again | Confirmed (10 store groups mix records with and without an id, 4 carry different ids). Folded: Phase 2 report id step; different ids are not merged |
| 2 | Gap | Moving the trashed record's PDF could put two PDFs on one record, and a byte-matched `script` triage row changes | Confirmed in `0275`, `0276` and the triage. Folded: Phase 2 files and triage steps |
| 3 | Gap | The live runs do not print the attachment keys the store list was to be built from | Confirmed in `0275`. Folded: the store list is computed in Phase 2 and checked in Phase 4 |
| 4 | Assumption | Decision 3 said a store push can only be undone by rebuilding | Wrong as written: the bucket keeps previous versions 30 days. Folded |
| 5 | Assumption | Decision 1 overstated what the 39 groups gain and left out the store updates | Confirmed (12 groups with two copies in stores, 9 of them in the same store). Folded |
| 6 | Ordering | `9X2YUIGR` would be filed beside `XEN469RH`, which holds the same bytes | True. The proposed merge is declined: both keys are cited, so the pair is decision 2's. The `file` row stays and the plan says the duplicate remains |
| 7 | Acceptance | The proof for #482 could not pass, and verdicts other than a merge had no tracked place | Confirmed. Folded: `data/zotero_duplicate_groups.csv`, and the test covers the groups in scope |
| 8 | Assumption | 2,894 counted standalone attachments, which the 106 groups leave out | Confirmed: 2,584 without them. Folded |
| 9 | Gap | The two triage rows' cells were not written out | Folded, cell for cell |
| 10 | Gap | The corrected Hooft title was not written out | Folded |
| 11 | Acceptance | `0276` never prints "done" | Confirmed. Folded |
| 12 | Gap | No `0280` run after the merges | Folded, before the pushes |
| 13 | Gap | The Missinka report's own row in the `peace` members list goes stale | Confirmed. Folded |
| 14 | Gap | Two cases missing for the profile lookup | Folded, with what each returns |

## Files the plan names

scripts/0270-habitat-collection-build.py
scripts/0275-zotero-attachments-tidy.py
scripts/0276-zotero-libraries-merge.py
scripts/0153-reports-to-zotero.py
scripts/0150-store.R
scripts/0154-corpus-tag.R
scripts/0280-literature-verify.R
scripts/README.md
data-raw/zotero_upload_check.py
data-raw/zotero_library_triage.py
data-raw/vignette_bib.R
data-raw/store_key_map.R
data/zotero_attachment_verdicts.csv
data/zotero_library_merges.csv
data/zotero_library_triage.csv
data/zotero_key_map.csv
data/peace_members.csv
vignettes/planning-method.bib
research/zotero_libraries.md
CLAUDE.md
NEWS.md
