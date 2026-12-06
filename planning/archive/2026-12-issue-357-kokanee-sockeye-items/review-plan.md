# Plan review for #357 (2026-12-05)

Blockers raised: 2
Owner forks: 0

A read-only Plan review of the drafted `task_plan.md` against #357, #353, #352, #318 and the code. It made no Zotero or S3 calls. Each finding was probed against the code before it was folded in; the claims were all confirmed (`do_replace` calls `own()`, which refuses a key that is not a child of the item; `NEWS.md` has no development heading; no Python test is tracked and `0275`'s import of `0153` exits without a key).

## Findings and verdicts

1. **Blocker, folded in.** The seven scan keys are item keys, not attachment keys: a `replace` row needs the item and its child scan. Phase 1 now reads the seven items' children, and Phase 2 names the OCR files by item key (finding 7 too: one citation key holds a semicolon, which `0275` splits on).
2. **Blocker, resolved by removing its cause.** The plan's guard change to `0275` had no home for its test (no Python test is tracked; importing `0275` exits without a key). The change is dropped: only Ericksen needs a route outside `merge-items`, and it takes two `patch` rows each, in the verdicts record, with no code change and no new test (finding 3's cheaper alternative).
3. **Gap, folded in.** The guard account was right but the rule under-specified: a two-PDF pair is compared by md5 before the dropped item is trashed, and non-PDF children (snapshots, notes, tags) of the catalogue captures are read before any merge.
4. **Gap, folded in.** `merge-items` trashes the item only; Phase 3 reads each child's `deleted` through the Web API.
5. **Gap, folded in.** Stores are found from each item's collections against the build lists, plus any collection the kept item newly joins; the harvest stores are noted, not updated.
6. **Gap, folded in.** Phase 5 pulls each store local and checks the embedder first; the sync is proved by a read of the local database and the files under `~/Zotero/storage`.
7. **Gap, folded in.** See 1.
8. **Gap, folded in.** Phase 4 gains the evidence-file step for a kept key that differs from a cited one (none expected: the cited Gottesfeld key is the kept one).
9. **Gap, folded in.** `Closes #318` only if every capture was settled; the remainder is filed naming move 33.
10. **Ordering, folded in.** The verdict rows come before the first `0275` dry run.
11. **Ordering, folded in.** `0270` runs only for a collection whose member file changed a key, with `flow` and `habitat_modelling` on their default parent.
12. **Assumption, noted.** The member re-check line names the shared skills repository's published tree, as earlier plans in this repository do; it stays out of the PR body and NEWS.
13. **Assumption, folded in.** `NEWS.md` needs a development heading added; the PR body carries `Bump: patch`.
14. **Assumption, noted.** The issue's three Gate questions are settled by stated rules under "Decided at the gate", for the owner to overrule at the resume; none is an owner fork (nothing there is stored data that cannot be undone: trashed items stay in the Zotero trash).
15. **Scope, folded in.** The backlog tick is its own commit after the merge, listed under "Owed at the end"; the closing keywords sit in Validation only.
16. **Scope, folded in.** `research/kokanee_sockeye.md` names no scan; only `scripts/README.md`'s sentence changes.
17. **Acceptance.** Key greps of tracked files: the dropped keys appear only in notes of `data/sockeye_kokanee_members.csv`; `Reconnaissance1a` has no hit; the seven scans are cited nowhere but that file, so no `0280` run follows their replacement.
18. **Acceptance, folded in.** A checkbox files each other piece as its own issue naming move 33.

Not checked by the review: live Zotero state, which stores hold a dropped copy beyond the 2026-12-04 query log, the other local checkouts and GitHub code search, and the member re-check script's source.

## Files the plan names

planning/backlog.md
scripts/0275-zotero-attachments-tidy.py
scripts/0150-store.R
scripts/0270-habitat-collection-build.py
scripts/0280-literature-verify.R
scripts/README.md
data/zotero_attachment_verdicts.csv
data/sockeye_kokanee_members.csv
data/habitat_modelling_members.csv
data/flow_members.csv
data/literature_evidence.csv
data/life_history_timing.csv
data/ip_model_registry.csv
research/kokanee_sockeye.md
CLAUDE.md
NEWS.md
