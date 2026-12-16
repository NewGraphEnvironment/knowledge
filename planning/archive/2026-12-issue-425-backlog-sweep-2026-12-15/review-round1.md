# Code check, round 1 (#425)

## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of every H3 under `## Mechanisms` (all fourteen, table rows and evidence blocks skipped). None of the 32 headings under `## Rules that stand alone`, `## Security` and `## Spreadsheets and PDFs` read: the diff is prose and tables, no code.
- code-check-r.md: no headings read (the diff adds no R); all skipped.
- code-check-shell.md: no headings read (the diff adds no shell); all skipped.
- code-check-spatial.md: no headings read (the diff adds no spatial code); all skipped.

## What was checked

- `backlog_moves.sh` (published tree) on `planning/backlog.md`: `list` reads move 50 as `open`, lane W, waits on 39, model sonnet, and move 36 as waits on `35, 40, 42, 45, 50`; `next` and `free` run without a refusal (`free` names #430 among six); `lanes` gives `CLASH 36 50` on the three scripts and no `UNKNOWN` for 50; `unplaced` over the 80-issue frozen set in `findings.md` prints only #425 (exempt).
- Table widths: Moves rows 36, 49, 50 and Order rows 66 to 69 have as many cells as their headers (7 each).
- GitHub: #419, #420, #430 open; #430's body matches batch 69 (why here, Touches, gate, members #419 and #420). #318, #385, #395, #397, #417 closed by PR #424 (merged 2026-12-15), #407 by PR #423 (merged), PR #421 closes #394 and five members, as the Verified block and `## Closed and transferred` say. #426 to #429 open and unplaced by design. 87f38030 is on `origin/main`.
- The `changed` counts (111/209, 147/514, 13/55, 4/115) match the four `scripts/logs/rag/20261215_0150_395_check_*.log` files; the twelve `.log` files of that run each carry the duckdb notice and none carries a home path.
- The three scripts write no log of their own (no `sink()` or log path in any of them). `.knw_path_rel()` is in `R/run_ledger.R` and `tests/testthat/test-run_ledger.R` exists.
- Added lines scanned for hosts, home paths, credential paths and private repo names: none.

## Findings

- **[severity: fragile]** planning/active/findings.md:23 (and planning/active/review-plan.md:18) — "carries duckdb's tempdir notice, 6 to 38 lines each" (review-plan: "6, 12 or 38 lines each") is a count of lines matching `duckdb`, which also counts the store file's own `data/rag/<store>.duckdb` lines. The notice itself is 8 lines a block, one block in each check log, two in each push log and seven in each update log, so 8, 16 or 56 lines. The committed record understates what #419's filter has to drop. It does not reach `planning/backlog.md` or #430, which give no line count, so the move is placed correctly; correct the two planning lines, or drop the count.
  - **Rule:** code-check.md "A proxy is not the property"

No other issue found: the backlog file's new rows, sections and closures parse, place every frozen issue, and agree with GitHub and the logs.

index, diff and changed files read from file
