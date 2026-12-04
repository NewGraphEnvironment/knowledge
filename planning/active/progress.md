# Progress — Backlog move 22, batch 32 (#306)

## Session 2026-12-03

- Cut from batch 31's branch after its archive (decision 3); batch 31 is #335.
- Next: Phase 2.

## Phase 2 and Phase 3, 2026-12-03 to 2026-12-04

- Batch 32 members check: all FREE. `0150` on one cred floor (0.13.0), `collection_keys()` through
  `crd_zot_snapshot()`, `ACTION=check`; `data-raw/zotero_copy_check.R` on cred's guards (passes fixtures,
  interference, 90 s stress, live); research file and README row; #337 (`0280`'s move) and #338 (#14's remaining
  asks) filed.
- The ten cred-built stores rebuilt on the store build host from this branch (nothing dropped, every document `ok`
  under `ACTION=check`) and pushed; the bucket manifest's md5s equal the local files'.
- Docs (CLAUDE.md, scripts/README.md, NEWS.md); #130, #290 and #14 bodies updated.
- `/code-check` over batch 32's own range (789ea6fd...HEAD; batch 31 was reviewed on #335), four rounds, all prose
  findings, no code bug; round 2 found a copy of a round 1 fact left stale, so it ended on round 3's enumeration of
  49 sentences and copies, re-walked clean in round 4. A home-relative path round 2 found in `findings.md` was folded
  out of the unpushed history.
- Next: archive, PR.
