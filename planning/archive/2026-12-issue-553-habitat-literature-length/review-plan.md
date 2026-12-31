# Plan review for #553, 2026-12-30

Blockers raised: 2
Owner forks: 0

A read-only Plan agent read the plan against the research file and the files it names. Each finding below was probed
before it was folded.

- **B1, blocker: the guard rule ("no number is new") contradicted the header edit.** Folded: Phase 4 lists what may
  be new, and Phase 3 gives the gate log's counts.
- **B2, blocker: the 2,600 ceiling and section budgets could not be met without cutting findings.** Folded: ceiling
  2,850, section figures marked as estimates that do not bind.
- **G1, gap: the retune prose is not in `research/baseline_anchoring.md`.** Confirmed by grep (102, 241, 199 absent).
  Folded: each item is listed as kept in Phase 2.
- **G2, gap: the rearing-gradient bullet is not repeated in the rearing section** (Morice minimum, mean and n; the
  Bitterroot lower end). Confirmed. Folded into Phase 3.
- **G3, gap: Isaak's trim at about 1 m wetted, and that the two Hagen reports are one line, would be lost.** Folded.
- **G4, gap: several paragraphs were on no keep list.** Folded: Phase 2 names them.
- **G5, gap: the quote-check rules are spread beyond the script's header, which is looser on table rows.** Confirmed.
  Folded into Phase 3.
- **G6, gap: the timing finding had no date and the timing table cannot test it.** Folded: dated to #19.
- **G7, gap: how to run the research-file check was not said, and `progress.md` named a resume block not yet there.**
  Folded in part: the plan gives the counting rule. The resume block is appended by the park itself.
- **O1, ordering: the guard compared against `HEAD`.** Folded: `1e257507`.
- **O2, ordering: the removal inventory covered only planned deletions.** Folded: a ledger filled while folding.
- **A1, assumption: the four page corrections did not meet the plan's own deletion rule.** Folded as a decided
  exception (the notes of rows 11 and 98 do not record the old pages).
- **S1, scope: there is no room for another species' review at any ceiling.** Folded: said plainly under the
  decisions.
- **C1, acceptance: number and quote checks do not catch a change of meaning; the abstract-only caveat on the Kakwa
  rows would be cut.** Folded: ledger, fresh reader, qualifier rule, and the caveat moved beside the claim.
- **C2, acceptance: the stop-and-ask fallback should be in plain words.** Folded.
- **Smaller: there are three other bull trout files, not four.** Folded.

## Files the plan names

```
research/habitat_literature.md
research/README.md
research/baseline_anchoring.md
research/access_gradients.md
research/bt_spawning.md
research/bull_trout_redds.md
research/bull_trout_forms.md
research/bull_trout_juveniles.md
research/bull_trout_migration.md
research/ip_models.md
research/tuning/blocks/bull_trout_rearing.yml
data/literature_evidence.csv
data/life_history_timing.csv
inst/method/baselines.csv
scripts/0280-literature-verify.R
scripts/logs/habitat/20261229_literature_verify.csv
data-raw/public_sweep.py
```
