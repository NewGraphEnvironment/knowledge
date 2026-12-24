# Plan review for #465 (backlog move 55), 2026-12-20

Blockers raised: 1
Owner forks: 0

A Plan agent read `task_plan.md` against #465, #442, #444 (and #475) and the files the plan names. Each finding was
probed before it was folded (`grep` of `scripts/0280-literature-verify.R`, `scripts/0270-habitat-collection-build.py`,
`scripts/README.md`, `R/timing.R`, `research/thermal_requirements.md`, `research/coho_smolts.md`). Open decision 1
existed before the review; the review's Gap on it amended its text and added no fork.

## Findings and verdicts

- **Blocker: `ONLY=research` skipped code the research section needs.** `quote_row()` is defined in the registry
  block (0280:504) and called by the research section (691); `link::lnk_config()` runs at 93; the `out`/`reg_out`
  log writes (748-750) and the grid summary run unconditionally. Confirmed. Folded: the decision now moves
  `quote_row()` above the evidence loop and runs `lnk_config()`, those writes and the summary in the full mode only.
- **Gap: the mode's log path.** With `LOG` unset it writes the day's committed `_research` log. Folded: the mode
  refuses with no `LOG`, and with an empty `QUOTED`.
- **Acceptance: the proof was thin.** Folded: unknown `ONLY`, missing `LOG`, empty `QUOTED` each exit non-zero
  with no log; the mode writes only the research log; the full mode proved unchanged by diffing its logs against
  the 20261215 logs, not by a row count; `ONLY=` empty reads as unset; an uncached OCR PDF makes one run slow.
- **Gap: the degree-day row's fields.** Confirmed `fry_migration` is a stage (`R/timing.R:12`) and `meets()` takes
  only three windows. Folded: `life_stage` `fry_migration`, `bound` `range` as row 515, `unit` `degC-day`,
  `kind` read from p. 65, `region`, blank `cited_source`.
- **Assumption: 0270 writes the CSVs.** Confirmed false (0270:49, "Zotero writes only"). Folded: `coho_members.csv`
  is left as it is; a `--dry-run` precedes the live run (README:175).
- **Gap: abstract-only works cannot be quoted in a research file.** Accepted from the quote pattern's reading.
  Folded: Konecki and Pess, if abstract-only, are named in prose only.
- **Scope: Fraser is relayed in `coho_spawning.md` (35-38, 87-89) and `coho_smolts.md` (113).** Confirmed. Folded as
  a drafter's decision: each is read against Fraser; a relay Fraser does not bear out goes to a new issue naming
  move 55 (`coho_smolts.md` is outside the batch's Touches, and `coho_spawning.md` has 8 words to spare).
- **Gap: the word budget.** Folded: the measured counts are in the plan; cuts remove whole sentences re-read for
  meaning, and quotes are never reworded.
- **Gap: the thermal file header.** Confirmed (lines 8-12). Folded: the row list, counts and log named follow the
  full run.
- **Assumption: `Verified` dates.** Accepted. Folded: a date moves only for a file re-read whole;
  `thermal_requirements.md`'s stays.
- **Gap: open decision 1 omitted `habitat_modelling`.** Confirmed (README:196 lists `ZPUIT73I` in its build).
  Folded: the decision names both stores, both pushes, and that a cited key stays in use.
- **Minor:** both `0280` entries in `scripts/README.md` named; row 1027's note drops "about" and keeps
  "(Caissie et al. 2007)". Folded.

## Files the plan names

```
planning/backlog.md
CLAUDE.md
scripts/0280-literature-verify.R
scripts/0270-habitat-collection-build.py
scripts/README.md
scripts/logs/habitat/
R/literature.R
R/timing.R
data/literature_evidence.csv
data/coho_additions.csv
data/coho_members.csv
research/coho_incubation.md
research/coho_rearing.md
research/coho_spawning.md
research/coho_smolts.md
research/thermal_requirements.md
research/flow_requirements.md
tests/testthat/test-tuning-report.R
tests/testthat/test-baselines-register.R
data-raw/public_sweep.py
```
