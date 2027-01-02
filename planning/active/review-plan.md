# Plan review for #574, 2027-01-02

Blockers raised: 3
Owner forks: 0
Second review blockers: 2
Second review owner forks: 0

One reviewer read the drafted plan against the issue, its comment and the code, with read-only bucket listings. Each
finding was probed before it was folded or declined. The review named three things as the owner's; none is a fork of
this plan, and the reasons are at the end.

## Blockers

- **B1, the token sentence is false.** Older builds were decided to stay filed by run id, with no tokens. Confirmed in
  the deciding issue's body. Folded: Phase 3 rewrites the sentence and the header; the code comments go in Phase 4's
  issue.
- **B2, "can it be made again" would come out wrong** if only the schemas were asked about: the candidate runs name a
  flow load the bucket no longer holds. Confirmed (records name the 2026-10-15 build; oldest version 2026-10-19).
  Folded: Phase 2's first box asks for schema, load, inputs and code.
- **B3, "could be archived" could overwrite a run.** `173002` would be accepted over run `20261104_0543`'s `BT_rear`;
  `173001` would be refused; `derived_window` has no route. Confirmed by reading `knw_archive_put()` and the records'
  tokens. Folded: Phase 2's second box, and the file and the list say it per folder.

## Gaps, ordering, assumptions, scope, acceptance

- G1 sections skipped, sizes stale: confirmed (0.24 to 2.26 GB, 10.1 GB a run). Folded: every section, more sources.
- G2 the review grades' receipt is private: confirmed by the bucket policy. Folded.
- G3 cost priced the wrong storage class: confirmed (104 of 143 objects `STANDARD_IA`). Folded.
- G4 the 180-day expiry's effect is unstated: folded.
- G5 the new section would read as complete: confirmed (`catch.rds`). Folded.
- O1 decide the list before writing the section: folded (Phase 2 before Phase 3).
- O2 raise `derived_window` early: folded into `findings.md` and the park report.
- A1 where a load is held takes a database query: folded.
- A2 three species files, not four: confirmed; `findings.md` corrected.
- A3 all seven keys restore the newest batch: confirmed; in `findings.md`.
- A4 five folders are seven directories: folded.
- A5 "Decided at the gate" reads as approval: **declined**, the heading is the planning frame's and its first line says
  nobody approved.
- S1 limit the receipts to knowledge's declarations: folded.
- AC1 no box put the list in the PR body: folded (`## For the PR body`, and a verification line).
- AC2 README row check was vague: folded. AC3 one claim row per sentence: folded. AC4 sweep the drafted issue and PR
  text: folded. AC5 compare index with bucket, not counts: folded.

## What the review called the owner's

- Keep, delete or archive each folder: the issue already leaves this to the owner, after the pull request, which lists
  it. The build deletes and uploads nothing whatever the answer.
- Whether to archive `173002` at all: the same, and the list states what it would displace.
- Whether to publish the grade set or only correct the text: outside this plan; Phase 4's issue asks it.

## Second review, over the amended plan

A fresh reviewer, not told what the first found. Every finding below was folded; none declined.

- **B1 (blocker), the file's overwrite guard sentence is false** and the plan would have passed it. Confirmed in
  `knw_archive_put()` and the index's events. Folded: Phase 1 names it, Phase 2 says run `20261104_0543` was published
  for nine days, the comments and the guard question go in the issue.
- **B2 (blocker), the builder could not find the folders, and a dry run of `0336` was one dropped flag from an
  upload.** Confirmed: the worktree holds none of them. Folded: `0336` is not run; the package calls are spelled out.
- G1 a word limit (3,000) the plan could pass: folded. G2 four more wrong or stale sentences: confirmed in the code,
  named in Phase 1. G3 the evidence folders have no route of their own: folded. G4 what "made again" takes for a
  candidate: confirmed (`3cfd8ce+dirty`), folded. G5 the section dropped "what reads it" and "can it be made again":
  folded. G6 the outside issue was incomplete: confirmed (`thresholds/v1` one version), folded.
- A1 "held nowhere" cannot be proved: folded. A2 `planning/` and the PR body are public: folded. A3 keep headings:
  folded. A4 the "15 rules" record, other prefixes' names, storage class by date, retrieval fee: folded.
- O1 a second claim pass after the revision: folded. C1 `Produced by` and the Issues list: folded. C2 list prices:
  decided, not re-read. C3 three-dot diff: folded. C4 an extra bucket version is not a failure: folded. C5 the sweep
  has no text mode: folded.
- `findings.md`: one paragraph named two keys where all seven apply, corrected; the review grades' receipt versions are
  different builds, noted in Phase 1.

It found no owner decision needed before the build. Those to list afterwards are in Phase 4's last box.

## Files the plan names

```
research/run_archive.md
research/README.md
research/habitat_thresholds_tuned.md
research/minimal_network_tuning.md
research/database_builds.md
R/archive.R
R/grade_receipt.R
R/evidence_receipt.R
R/grade_record.R
R/publish.R
man/knw_archive_setup.Rd
scripts/0299-fdis-publish.R
scripts/0310-evidence-build.R
scripts/0320-tune-run.R
scripts/0325-publish.R
scripts/0326-review-grade.R
scripts/0335-promote.R
scripts/0336-archive.R
scripts/0340-nuseds-build.R
inst/receipt/evidence.yaml
inst/receipt/fdis.yaml
inst/receipt/grade.yaml
inst/receipt/habitat_grade.yaml
inst/receipt/nuseds.yaml
inst/receipt/review_grade.yaml
inst/receipt/thresholds.yaml
data/archive_index.csv
data-raw/chinook_window_evidence.R
data-raw/chinook_window_tune.R
data-raw/minimal_network_check.R
data-raw/vignette_method.R
data-raw/vignette_chinook.R
data-raw/public_sweep.py
scripts/logs/habitat/receipt_165
scripts/logs/habitat/evidence_receipt_160
scripts/logs/habitat/database_second
scripts/logs/rag/20261215_374_archive_fraser_harvest.log
planning/backlog.md
```
