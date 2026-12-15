# Plan review of #412 (research/flow_requirements.md re-verify)

Blockers raised: 2
Owner forks: 0

Reviewer: a Plan subagent, read-only, run synchronously before the baseline. Probes reproduced by the planning session
are marked.

## Blocker

- **B1. No phase checked rows edited in place after 2026-10-09.** Row 698 (CH spawning depth) changed from `min 30 cm`
  to a `qual` row, and 497, 498, 876–880 had their citation key respelled. The row-citation script would not reach 698,
  which no sentence cites. Verdict: right (row 698 reproduced). Folded: Phase 1 now diffs rows 1–1070 against `dbaceb05`
  and recounts every cell by a written counting rule.
- **B2. The `flow` store read was unnamed, and `crd_store_connect` can replace the local store.** Verdict: right.
  Folded: Phase 1 names `cred:::.crd_manifest_read("s3://fresh-bc/rag/")` and forbids `crd_store_connect()`.

## Gap

- **G1. 29 of the 38 new rows come from the grayling collection, not `Fisheries/flow`**, so the header's "sources are the
  flow collection and the `flow` store" is false for them. Verdict: plausible (immutable read); Phase 1 re-verifies with a
  snapshot and Phase 2 rewrites "Produced by".
- **G2. `flow_additions.csv` has 17 data rows, not 18.** Right (reproduced); fixed in the plan and findings.
- **G3. The 60-cell grid must be counted by the gate's predicate, by cell, valued against `none`, old against new.**
  Folded into the counting rule.
- **G4. Phase 4's quote check was vacuous**: the file is not in `QUOTED_DEFAULT` (reproduced) and `test-literature.R`
  never reads it. Folded: replaced by `research_check.sh` and a per-row meaning audit.
- **G5. One header date over the whole file overstates what was re-read.** Folded: read dates for live-source claims.
- **G6. Files that restate findings** (`grayling_rearing_tuned.md`, `westslope_cutthroat_rearing_tuned.md`,
  `rainbow_rearing_tuned.md`): read, not edited. Folded into Phase 3.
- **G7. The 38-row PDF audit had no stopping rule.** Folded: audit every row the revision cites or counts; report the
  rest as gate-verified.

## Ordering

Fine; the in-place diff and the recount come first in Phase 1 (folded). The README row follows Phase 2.

## Assumption

- **A1. The 2022 standard's rows already say what it is** (sensitivity classes, `FISH`, 20 and 10 percent MAD, no
  `bound`), so it is neither a second floor nor a restatement of Ptolemy's. Folded into Phase 1 and the gate decisions.
- **A2. The timing-table sentence is stale** (BULK, MORR, UFRA, COTR). Folded.
- **A3, A4.** The gate-log premise and the planning counts reproduce.

## Scope

Each statement should name its rows, including the unchanged CH, ST, CO and SK cells; folded. Keep the README edit to
one line.

## Acceptance

Checkable lines added to Validation (row 698 resolved, source split in the header, read dates). Check path of
`research_check.sh` named.

## Files the plan names

research/flow_requirements.md
research/README.md
research/modelled_discharge.md
research/habitat_literature.md
research/grayling_rearing_tuned.md
research/westslope_cutthroat_rearing_tuned.md
research/rainbow_rearing_tuned.md
CLAUDE.md
data/literature_evidence.csv
data/flow_members.csv
data/flow_additions.csv
data/grayling_members.csv
data/grayling_additions.csv
data/life_history_timing.csv
scripts/0280-literature-verify.R
scripts/logs/habitat/20261206_literature_verify.csv
tests/testthat/test-literature.R
planning/backlog.md
