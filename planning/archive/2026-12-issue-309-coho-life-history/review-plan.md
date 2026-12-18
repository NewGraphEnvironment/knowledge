# Plan review of #309 (move 25), 2026-12-15, before the baseline

Blockers raised: 2
Owner forks: 3

A Plan agent read `task_plan.md` against #309, #287, #289, #285 and the code they name. Each finding was probed
before it was folded or declined.

## Findings and verdicts

- **B1 (Blocker), the split recorded in the state cell.** Accepted, probed: `backlog_moves.sh tick` overwrites the
  state cell and ticks every batch the batches cell names, and the plan's two places disagreed. Folded: the batches
  cell and batch 36's carry line are edited as moves 4, 7, 10 and 23 were ("Decided at the gate", Phase 8).
- **B2 (Blocker), filing PDFs under decision 3 (b) breaks `0280`.** Accepted, probed: evidence rows 1137, 1138 and
  1141 quote Holtby 1988's and Brakensiek & Hankin 2007's abstracts. Folded into option 3 (b)'s text and Phase 1's
  filing steps (member and additions `pdf` cells, the re-quote and audit of those rows).
- **G1, the two abstract-only items left off decision 3's list.** Accepted: Peterson 1982 and Bradford & Irvine 2000
  added.
- **G2, a thin meaning audit.** Accepted: Phase 5 carries #198's checklist.
- **G3, Phase 3's missing steps.** Accepted: `writing.md` first, `0280` per file, threshold pointers.
- **G4, validation's missing checks.** Accepted: `public_sweep.py` and a log path scrub.
- **G5, Phase 6 (now 8) under (a).** Accepted: PR closes, bodies of #289, #285 and #287.
- **G6, other stores built from a filed item's collections.** Accepted into Phase 1.
- **G7, Phase 7 incomplete under batch 36.** Accepted: the v2 files under 4 (c), a named research file under 4 (a),
  "what changes for each group".
- **G8, the agent bound.** Accepted: stated in "Decided at the gate".
- **O1, filing after the queries.** Accepted: filing moved into Phase 1, queries into Phase 2.
- **O2, the backlog phase before the phases it depends on.** Accepted: moved last (Phase 8).
- **O3, `0280` only after drafting.** Accepted with G3.
- **A1, no conservation-unit column in NuSEDS v1.** Accepted as a probe at the head of Phase 6.
- **A2, #285's log path.** Accepted: the plan names `scripts/logs/coho/20261127_coho_upper_fraser_records.csv`.
- **S1 (owner fork), decision 1 already decided by the split rule.** Accepted: (a) is the rule's default, (b) an
  override, (c) dropped; decisions 4 to 6 marked "only if decision 1 is (b)".
- **S2 (owner fork), topic files against the issue's one file.** Accepted: decision 2's wording names the replacement.
- **S3 (owner fork), Phases 6 and 7 too thin for a cheaper model.** Accepted: they carry a re-review box before
  either is built.
- **C1 to C5, acceptance.** Accepted: the `cmp` test and row counts, the store's md5 and count, the research check's
  command, the query count and header totals, the expected `changed` reading.

## Files the plan names

planning/backlog.md
planning/active/task_plan.md
planning/active/findings.md
research/coho_upper_fraser.md
research/coho_rearing_tuned.md
research/bull_trout_redds.md
research/thermal_requirements.md
research/flow_requirements.md
research/README.md
scripts/0280-literature-verify.R
scripts/0270-habitat-collection-build.py
scripts/0150-store.R
scripts/0340-nuseds-build.R
scripts/README.md
scripts/logs/habitat/20261214_literature_verify.csv
scripts/logs/coho/20261127_coho_upper_fraser_records.csv
inst/NOTICE.md
data/coho_additions.csv
data/coho_members.csv
data/literature_evidence.csv
data/nuseds_release.csv
data/nuseds_README.md
data-raw/coho_upper_fraser_records.R
R/nuseds_records.R
tests/testthat/test-nuseds.R
CLAUDE.md
