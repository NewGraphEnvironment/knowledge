# Plan review for #430 (backlog move 50), Plan agent, 2026-12-15

Blockers raised: 3
Owner forks: 1

Findings and verdicts (each probed against the tree before it was folded; "folded" means `task_plan.md` changed):

| # | Finding | Verdict |
|---|---|---|
| 1 | Blocker: the guard test would start red; four of move 36's logs hold a per-user temp path, not "sanitized by hand" | Reproduced (3, 7, 2, 1 lines). Folded: the PR sanitizes them in the commit that lands the guard |
| 2 | Blocker: `sink()` and a message handler miss child-process output (`Downloading cryptography`, `Installed 48 packages`) | Reproduced in the move 39 update logs. Folded: `LOG=` relaunches the script and sanitizes the merged output |
| 3 | Blocker: no mechanism for writing the log on an error exit (top-level `on.exit` does nothing) | Folded with 2: the parent writes the log from the child's output and exits with its status |
| 4 | Gap: the notice is 8 lines and 7 copies in an update log, not 7 and 2 | Reproduced. Folded; a block is dropped only when all eight lines match in order |
| 5 | Gap: the public sweep flags a home-directory path in tracked tests | Reproduced (`local_path`). Folded: fixtures use `path.expand("~")` or a fake home |
| 6 | Gap: `store_key_map.R` refuses to run uncommitted and rewrites the tracked key map | Reproduced. Folded: commit first, `OUT=<scratch>` |
| 7 | Gap: the raw output a comparison needs has no home | Folded: the scratch directory, never the worktree |
| 8 | Gap: refusal behaviour, path boundary, `""`/`/` home | Folded |
| 9 | Gap: console progress lost under a file-only capture | Folded: the parent echoes the sanitized text |
| 10 | Gap: the helper's location (`pkgload::load_all()` pulls in the spatial packages) | Folded: the scripts `source()` `R/run_ledger.R`; Phase 1's probe checks it sources alone |
| 11 | Gap: dangling `review-plan.md`, `$T`, Resume block, issue quotes | Folded (this file; `$T` defined; findings quote #420's counts) |
| 12-14 | Ordering: probe before tests; guard with the sanitized logs; Zotero synced before a rebuild | Folded |
| 15-16 | Assumption: `.knw_path_rel` is not reusable; no deny rule names a cred push | Folded for 15; 16 kept as a one-line "if refused" |
| 17 | Verified correct: 0156 retired, no script log of its own, build lists in `scripts/README.md`, #290 note | None needed |
| 18 | Scope: option c contradicts `Closes #420` | Folded: closes depend on the answer |
| 19 | Scope: the backlog lists the two routes as plan-gate decisions | Declined as owner forks: both are mechanism inside our repos (the issue itself says the notice is filtered here "either way"); named under "Decided at the gate" |
| 20 | Scope: the guard also covers other scripts' logs | Folded: stated as covering every script's logs from 20261016 |
| 21 | Scope: stale `0156` text in `planning/backlog.md` | Declined as stated: row 50 only |
| 22 | Scope: counts quoted after a rebuild | Folded; `NEWS.md` added |
| 23-26 | Acceptance: "every row ok or explained" cannot fail; manual guard proof; block-cut-short and whole-run tests; a real run must contain a home path | Folded |
| 27 | Public exposure: fixtures and the four logs; no real temp path in `findings.md` | Folded |

## Files the plan names
scripts/0150-store.R
data-raw/store_key_map.R
R/run_ledger.R
tests/testthat/test-run_ledger.R
scripts/README.md
CLAUDE.md
NEWS.md
planning/backlog.md
data-raw/public_sweep.py
scripts/logs/rag/20261215_0150_395_check_coho.log
scripts/logs/rag/20261215_0150_374_build_fraser.log
scripts/logs/rag/20261215_0150_374_update_fraser.log
scripts/logs/rag/20261215_0150_374_push_fraser.log
scripts/logs/rag/20261215_0154_374_corpus_tag.txt
