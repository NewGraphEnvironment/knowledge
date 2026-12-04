# Plan review of #306 (backlog move 22), before the baseline, 2026-12-03

Blockers raised: 2
Owner forks: 2

A Plan agent read `task_plan.md` against #306, its five members, the scripts they touch and cred 0.17.0's source.
Each finding below with its verdict; the probes cited were run before folding.

## Blockers

- **B1, the key-map extension changes `0154`'s output.** Confirmed: `scripts/0154-corpus-tag.R` sets `origin_kind`
  to `zotero-key` wherever the map matched, so a harvest row relabels a harvest document; the map today points
  key-named files to report ids; `peace` is key-named (CLAUDE.md). Folded: the extension is split off to an issue
  naming move 22, with #14's remaining asks (decision 2).
- **B2, a trash inside `upload()` can destroy a good upload and misses raised failures.** Confirmed: `api()` retries
  429 and 503 with `If-None-Match: *`, so a retried call that had succeeded reads 412; `URLError` and timeouts raise.
  Folded: one `try` over every step after the create, an `md5` read before any trash, a trash that never raises, and
  test cases (d), (e).

## Gaps

- G1, Phase 1 used cred before installing it. Folded: Phase 0 installs cred.
- G2, the copy check's refusal matching, hook granularity, waits, and cred's immutable read path. Folded into Phase 2's
  copy-check step.
- G3, `collection_keys()` loses tolerance for a sync. Folded: `tries = 6` and a 15 s retry on the unstable class;
  research file names the missing pieces.
- G4, `0153` may create a second parent after a trashed upload. Folded: a measured check of `numChildren` and a fix
  if needed.
- G5, `has_pdf()` counts trashed children. Folded: test (g) and the shared GET.
- G6, no failure step for a failed trash. Folded: `TRASH-FAIL`, test (i).
- G7, #14's filename-named documents and `peace`. Folded into decision 2 (owner).
- G8, rebuild steps missing (pull first, stop on drops, run from this branch, sync first). Folded into Phase 2.
- G9, stale docs not listed. Folded into Phase 3, including the NEWS development heading.

## Ordering

- O1, the "before" dry run moved ahead of the edits. O2, sync before the rebuild. O3, the install first. All folded.

## Assumptions

- A1, the held-item conclusion stands but its evidence was weak. Folded: the DOI is grepped once measured; `--only`
  and the citation key on the patch row.
- A2, #290 needs only a floor: confirmed by the reviewer in cred's source. No change.
- A3, the cred upgrade migrates audit rows in report repos. Decided in the plan as a first-party install, named in the
  final report; not an owner fork.
- A4, the Python check is buildable; patch `m270.z`, stub `urlopen`. Folded.

## Acceptance

- C1, `--collection coho` needs `--parent 9U54XAND`. Confirmed (`scripts/README.md`). Folded.
- C2, the #290 grep was mis-specified. Folded: one `"repo":` line per dry-run log.
- C3, report the entity count, do not hold to one. Folded.
- C4, "every row ok" too strict. Folded.
- C5, no live `0270` run. Folded: one live run on the coho collection.

## Scope

- S1, two independent PRs. Written under `## Open decisions` (decision 3, owner).
- S2, split the key map. Done (B1), #14's closure is decision 2.
- S3, a second `trash()` beside `0275`'s; move 28's wait. The `0153` helper stays (`0275`'s records its own list and
  raises, and changing `0275` is outside the batch); move 28's wait folded into Phase 3.

## Files the plan names

```
scripts/0150-store.R
scripts/0153-reports-to-zotero.py
scripts/0270-habitat-collection-build.py
scripts/0275-zotero-attachments-tidy.py
scripts/0276-zotero-libraries-merge.py
scripts/0154-corpus-tag.R
scripts/0280-literature-verify.R
scripts/README.md
data-raw/zotero_copy_check.R
data-raw/zotero_upload_check.py
data/zotero_attachment_verdicts.csv
data/zotero_key_map.csv
research/zotero_database.md
research/README.md
CLAUDE.md
NEWS.md
planning/backlog.md
```
