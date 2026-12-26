# Plan review for #301 (the run of #302), 2026-12-26

Blockers raised: 0
Owner forks: 0

A read-only reviewer read the plan against #302, #301, link's GeoParquet issue and the code. Each finding was checked before it
was folded or declined.

## Folded

- Gap: the grading script overwrites its `LOG` and the check script adds to its own, so one shared or exported `LOG` loses the
  checks' lines. True in both scripts. Every command now carries its own.
- Gap: the read-back had no log. It has one.
- Gap: a restart would mix two attempts in one log. A restart begins a new one.
- Gap: the plan dropped the database service, link's commit in `../link` and the bucket's credentials. Now a box.
- Gap: "a clean worktree" and "the spare worktree" could be two. It is the spare one, and the plan says how it gets to `main`.
- Gap: no rule for an upload refused on the set's bytes. The segment query has no row order, so equal bytes were seen and are
  not promised. One more check and one more upload, then a report.
- Gap: the reading before the upload was thinner than #302 asks. It now reads each key and group, against the rehearsal's
  figures, which are in `findings.md`.
- Gap: the hand-over did not say that only six keys have rows. It does, with where the other eight are described.
- Gap: link's issue would have contradicted itself. The lines that change are named.
- Gap: what the near-river limit means for the grades was left to the builder. It is written out.
- Ordering: two checks side by side can lose a recorded pass, since each reads the file and writes it whole. They run in turn.
- Ordering: the sweep reads committed text only, so it runs after the last commit; #301 and the backlog name the pull request.
- Assumption: the near-river km come from link's log, not from ours. The source is named.
- Assumption: bull trout spawning's higher grades off the drawn lines were known for the Bulkley. The rehearsal's log shows the
  same in all four groups; the note gives them per group.
- Assumption: the restore command is itself the check of the curves, so it is always run. Setting the old passes aside is dropped:
  they name another `DESCRIPTION` and cannot count.
- Acceptance: the key table has 14 rows and #301's table six. The check now says what each half is read against.
- Acceptance: the sweep already reports three hits in `.gitleaks.toml` on `main` (rerun here: those three and no other). They are
  named, and left alone.
- Acceptance: the sweep skips the logs and cannot see an issue edit. Both are read by eye.
- Acceptance: a failed read-back now stops the hand-over, and the manifest is compared on the machine that has it.

## Declined

- Scope: ask the owner once more before the upload. #302's steps list the upload, and the owner has answered where the uploaded
  grades sit. The path is private and empty. The plan now cites both, and says that the review proposed asking.
- Scope: rename "Decided at the gate". The heading is the one the plan's readers look for, and its first line says that no one
  approved it here.

## Files the plan names

```
scripts/0326-review-grade.R
scripts/0336-archive.R
data-raw/review_grade_check.R
data-raw/public_sweep.py
R/review_grade.R
R/publish.R
R/link_segments.R
R/grade_species.R
inst/receipt/review_grade.yaml
data/tune/grade_reference.csv
data/thresholds.csv
data/archive_index.csv
research/README.md
research/review_grades.md
NEWS.md
CLAUDE.md
planning/backlog.md
```
