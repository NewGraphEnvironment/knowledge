# Review round 2 of #395

## Checklist read

- code-check-python.md, code-check-r.md, code-check-shell.md, code-check-spatial.md: not read in full this round. The tracked change is data rows, notes, one re-quoted passage and generated logs, with no Python, R, shell or spatial code, so I read only their index lines and none of their section texts.
- code-check.md: index headings only ("Documentation Staleness", "Written data outlives the fix", "One fact derived twice", "A guard's scope, escape hatches, and remedies"); I did not read the prose of the Mechanisms H3s this round.
- index, diff and changed files read from file

## The mechanism, and how far it reaches

Round 1's two leaks share one assumption. Tool output and the session's own working context were committed as they came: the duckdb notice prints the session's per-user temporary directory and was captured verbatim into the logs, and the parked resume block was copied into `progress.md` with the commands the author typed. The pre-commit read was a pattern read for "host names and home paths", and a per-user temporary directory is neither. The public sweep exempts `scripts/logs/` and only checks two classes in `planning/active/`. So the check only finds what it has a pattern for, and the logs have no sweep at all.

I enumerated the reach by grepping every file this branch adds or changes (the 10 changed files, all 20 new logs under `scripts/logs/rag/20261215_*` and `scripts/logs/habitat/20261214_*`, and `planning/active/*`) for: `/var/`, `/private`, `/Users`, `/home/`, `~/`, `$HOME`, `Rtmp`, temporary-directory shapes, the two Mac names, tailnet, cloud-sync folder names, database ports, key-file and credential words, addresses, URLs, ARNs and AWS names. Results:

- Per-user temporary paths: 0 left. The round-1 commit changed 40 lines (12 logs) from the per-user form to the generic `/tmp/Rtmp<id>/duckdb` form, which earlier committed logs (for example the 20261204 logs) already print. Each log keeps one id throughout, so no rewritten line misreads. A log read of the push and update logs shows the same lines as before otherwise.
- Home-relative paths and the resume block: 0 left in tracked files this branch adds. `public_sweep.py tree` now reports `db 1, host 33, private_repo 12, project_repo 5` and no `local_path` hits (it was 2 before the fix). The other counts are the baseline; none is in a file this branch changes.
- Host names, tunnels, ports, cloud-sync folders, credential or key-file words: 0 in the new logs and planning files. The `s3://fresh-bc/rag/...` store URLs, the bucket name and the manifest's repo, branch and head_sha are public facts already in CLAUDE.md and earlier logs. The one address-shaped hit is a citation key containing `@`, as in earlier logs.
- `ACTION=check` logs print the Zotero storage path from `Zotero/storage/` down only; no home prefix.
- The 0275, 0280 and chunk-count logs, and `added_dropped.txt`, carry no path or host text.

## Claims checked

- NEWS.md bullet, sentence by sentence, against `20261215_0150_395_added_dropped.txt`, the update logs and the verdict rows: 20 `replace` rows (3 + 17); `habitat_modelling` gets IU42WVBF, I6DF7I8T and 86WEZZQF; `coho` gets the first two; `bull_trout_grayling` gets 86WEZZQF; `peace` gets 17; counts 53 to 55, 208 to 209, 98 to 115, 511 to 514 equal the "before, after" lines and each update's "removed: 0 / dropped 0". The 2024 catalogue merge direction (TISWFWZ2 into RM99UAKK, snapshot ZDMAEWK7 relabelled, 2020 item untouched) matches the three new rows and the rewritten JXYDYBQF `why`.
- `scripts/README.md` new lines say the same (17 peace; three habitat_modelling, two also in coho, one also in bull_trout_grayling).
- `data/peace_members.csv`: 17 changed rows; by script, each member's old attachment key equals its verdict row's and each "replaced by" key equals the store path in `added_dropped.txt` for that item (17 of 17).

## Findings

- **[severity: fragile]** planning/active/progress.md:8 — "Next: parked 2026-12-14; paste the block under ### Resume" now points at a block the round-1 fix deleted (line 10 says it was removed). It misreads: a resumer looks for a heading that no longer exists. Reword the line to say the block was consumed, as line 10 does.
  - **Rule:** code-check.md "Documentation Staleness"
- **[severity: fragile]** planning/active/findings.md (the Phase 6 entry that ends "Public sweep `tree` after the change: ... local_path 2, the Phase 1 counts") and planning/active/task_plan.md:50 ("local_path 2, both from the resume block in `progress.md`") — both were true before round 1 and are false now: the block is gone and the sweep measures 0 `local_path` hits on this tree. The tick on Phase 6's sweep line therefore records a measurement of a tree that no longer exists. Update the number (or say "before round 1") so the record is not re-derived wrongly; these files move to the archive as written.
  - **Rule:** code-check.md "Documentation Staleness"

## Not findings (checked and held)

- The earlier commits on the branch (the ones before the round-1 fix) still hold the per-user temporary paths and the resume block in their diffs, and a merge commit keeps them. The fix is a follow-up commit, as the archive convention allows ("left as they were" for earlier planning and logs), and the same home-relative checkout path already appears in tracked `planning/archive/` files, so nothing new is disclosed. Only a history rewrite would remove them; that is the owner's call and is not a defect in the fix.
- Verdict rows: no new-row `why` names a report repository; row ordering (relabel, patch, trash) re-runs as `done` per the no-op log (142 rows, 0 not done).
- `research/grayling_movements.md:141` and its `Verified` date: consistent with round 1's finding.
