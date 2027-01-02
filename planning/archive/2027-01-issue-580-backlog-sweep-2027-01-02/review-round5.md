# Code-check round 5, a closing read of the round 4 fix (#580)

## Checklist read

- `code-check.md`: the prose of "A proxy is not the property" in part, and the opening prose of "A guard's scope, escape hatches, and remedies".
  Table rows and evidence not read.
- The index: skimmed, its first part only.
- index, diff and changed files read from file

`data-raw/zotero_copy_check.R` was read, not run; what its live part logs was taken from the log of 2026-12-06. cred's functions were read as installed (0.17.0).

## Claims

| # | member | source opened | verdict |
|---|---|---|---|
| 1a | "What the check does not reach is read by hand" | the script's fixture, interference, stress and live parts | held |
| 1b | "Its log does not show the live file's header bytes" | the script: `mode_bytes` is printed for the fixtures only; the live part prints names, times, sizes, row counts and dates. `0270`'s `db()` compares bytes 18 and 19 and prints nothing of them. The log of 2026-12-06 agrees | held |
| 1c | "which say the file is in WAL mode" | `research/zotero_database.md` (`02 02`, against `01 01` for a rollback journal); `db()`'s docstring | held |
| 1d | "it does not open that file with a plain read-only connection" | the five reads: four open a copy, `immutable` opens the live file with `mode=ro&immutable=1`. `crd_zot_snapshot()` and `db()` connect to their copies. cred's read path opens the live file only when the `-wal` is empty, and then with `immutable=1` | held: no live open is a plain read-only one |
| 1e | the sentences around the pair still follow | batch 105 in full: "What the file says of an attachment ..." reads on from "read by hand", and "those scripts" still points to the five files listed above it | held |
| 2a | #575's body, third box | "the check's log does not show the first, and the check does not make the second": the first is the header bytes, the second the plain open | held, agrees with the file |
| 2b | `task_plan.md` | no copy of the two facts; it says one check rerun and a read against its log, with the same Zotero versions as batch 105 | held |
| 2c | the rest of `planning/backlog.md` | a search for the header, plain read-only, live file and WAL wordings, and the rows of move 86 and batch 105 | held: no second copy, nothing in conflict |
| 3a | `progress.md`: round 1 three, round 2 two, one inside round 1's fix | `review-round1.md` (3); `review-round2.md` (2, the second on a line round 1's fix changed, the first "not one of round 1's fixes") | held |
| 3b | round 3: 110 claims, two reviewers, three findings, two on sentences reworded once | `review-round3.md` (claims 1 to 63, 1 finding, on sentences reworded once); `review-round3b.md` (64 to 110, 2 findings, the first on a sentence reworded in round 2) | held |
| 3c | the two sentences found short twice were cut | round 3's fix commit: the count of script kinds and the list of published receipts are both gone | held |
| 3d | round 4: one, a wrong verb inside round 3's fix | `review-round4.md` (1 finding); round 3's fix commit wrote "never reads" | held |
| 4a | `backlog_edits.py` over the base's `planning/backlog.md` gives the branch's file | run on a scratch copy: 6 edits, exit 0, `cmp` finds no difference | held |
| 4b | a second run refuses | exit 1, "this pass's edits are already in", the copy's md5 unchanged | held |
| 5 | nothing outside `planning/` changed | `git diff --name-only a7c1f747...HEAD`: 11 files, all under `planning/` | held |

## Clean

No issues found.
