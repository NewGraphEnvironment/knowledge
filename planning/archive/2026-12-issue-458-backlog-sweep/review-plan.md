# Plan review of #458's sweep plan (2026-12-18)
Blockers raised: 0
Owner forks: 2

One Plan review (read-only), run before the baseline was pushed, briefed with `/backlog-sweep` step 7's checks: each
batch's Touches against the files its members' bodies name, each closure against its issue's asks, the lanes and
waits, the public-repo text. Each finding below was probed against `origin/main` 786f5290 or PR #457's head before it
was folded or declined.

## Touches

- **Gap, batch 74: `research/coho_incubation.md` and `research/thermal_requirements.md`.** Confirmed: line 229 of the
  first and line 70 of the second say no coho degree-day total is held, which #444's row makes false. Folded: both
  added; the new 55/51 clash on the second named in the report.
- **Gap, batch 74: `scripts/README.md`'s lines on `0280`.** Folded, in words.
- **Gap, batch 75: `R/tuning_report.R`, `tests/testthat/test-tuning-report.R`.** Confirmed on PR #457's head:
  `.knw_report_outcomes()` (line 795) builds `checks_away` as names (line 840). Folded, with `research/tuning/README.md`,
  which the helper also writes; the new clashes with moves 44 and 49 named.
- **Gap, batch 75: `vignettes/tuning-outcomes.bib`.** Folded.
- **Gap, batch 79: `data-raw/README.md`, `tests/testthat/test-vignette-data.R`, the instructions file.** Folded (the
  last in words); the 59/49 clash named.
- **Assumption and gap, batch 46's narrowing.** Confirmed: `data-raw/vignette_context.R` writes `bulk_context.rds`,
  `data-raw/readme_figure.R` writes only `man/figures/readme-bulk.png`, and `scripts/0335-promote.R` reruns
  `data-raw/vignette_bib.R`. Folded: the writers corrected, the PNG and the five articles' bibliographies added, so
  move 8 now reads as clashing with move 60 on the Bayesian-practice bibliography (#454's defect), and move 60 is
  noted as best landed before the promotion (a preference, not a wait). The finding that a promotion never rebuilds
  `cut_points*` held.

## Premises

- **Assumption, #444's premise.** Confirmed: eight CO `degree_days` rows, none a numeric total. Folded into
  findings.md and batch 74, with the question of data row 665's "none" row left to the move's plan.
- **Assumption, Pess et al. 2002.** Confirmed: no research file names it. Folded: batch 74 names the works as #444 does
  and says which the coho files list.
- **Assumption, the `flow_requirements` search.** Confirmed (three open issues name the file, none on its length).
  Folded; the conclusion holds.
- The other premises held on re-probe.

## Closures

None due; the plan proposes none. Agreed.

## Grouping

- **Ordering and scope, #442/#444 sharing a move with #454/#455 (owner fork 1).** Confirmed: PR #457 touches none of
  batch 74's files. Folded: batch 74 is move 55, waiting on nothing; batch 75 is move 60, waiting on move 27; put to the
  owner under `## Open decisions` with the split recommended.
- #447 as its own move, #1 as its own move waiting on move 27, #454/#455 waiting on move 27: agreed.

## Gates

- **Gap, batch 75's second question.** Folded: reworded to what changes for the owner if no source is found.
- **Gap, batch 76's options in code terms; owner fork 2, the committed GeoPackages' rewrite.** Folded: the gate reads
  in owner terms and carries the rewrite question. That fork is the move's plan gate, not this sweep's: it stays in the
  batch, not under this plan's open decisions.
- **Gap, batch 77 in code terms.** Folded.

## Ranking

- **Assumption, #447's reason.** Confirmed: move 53 sets the variable by hand. Folded: the exposure named as a store
  update run without the documented command.
- **Ordering, #442 ranked third but unable to start.** Folded with the split: move 55 ranks second.

## Build phases

- **Ordering, `/code-check` after the commit.** Folded: Phase 4 runs it on the staged file before the commit.
- **Gap, the research issue's body is not scanned.** Folded: Phase 2 drafts it beside the umbrellas and scans it.
- **Gap, PR #457 merging before the build.** Folded: Phase 1 re-reads its final diff and #1's, #454's and #455's bodies.
- **Gap, a regrouping changes the umbrellas and counts.** Folded into Phase 1: shown again before step 7 files anything.
- **Gap, no `## Open decisions`.** Folded.

## Public-repo text

Clean, as the scan run before the review also read.

## Files the plan names

planning/backlog.md
planning/active/task_plan.md
planning/active/findings.md
planning/active/progress.md
