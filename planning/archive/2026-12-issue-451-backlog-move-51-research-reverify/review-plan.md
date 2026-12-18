Plan review for #451 (Plan agent, read-only, 2026-12-18; each finding probed before it was folded or declined)

Blockers raised: 1
Owner forks: 0

## Findings

1. **Blocker, confirmed and folded.** `QUOTED=research/thermal_requirements.md` cannot return a verdict: `0280` takes quotes only as `"<passage>" (<citekey>, p. N)`, the file's quotes are bare, the file is not in `QUOTED_DEFAULT` and the `_research` log of 2026-12-15 has no row for it (probe: `grep -c thermal_requirements` on the log reads 0; the form grep finds 0). Phase 1b now rewrites the bare quotes into the checked form inside `research/`, runs the check through a scratch `LOG=`, and the `QUOTED_DEFAULT` change is its own owed issue. A fork the review wrote as an owner question; decided as mechanism (it stays in `research/`, touches no stored data), so no entry under open decisions.
2. **Gap, confirmed, folded.** Four chinook ledgers exist (`20261015_`, `20261017_`, `20261022_`, `20261205_`), the last from the rewritten script. Phase 1a lists them before naming any.
3. **Gap, folded.** The stale "a rebuild ... is part of #57" sentence and the "In and dropped" figures are named in Phase 1a.
4. **Gap, folded.** "all 188 size streams by channel width" has no source; the probe is stated (thresholds' link version, `lnk_config`, and `default` against `default_tuned`).
5. **Gap, confirmed (the link and wet issues the file names are closed), folded.** The consumers section is revised to what was delivered.
6. **Gap, folded.** Row compare is by key, not count; rows 118, 119, 412 and the last row (1151) agree with the plan.
7. **Gap, folded.** Members 48 data rows, additions 15; stated as data rows.
8. **Ordering, folded.** The Verified date is set last, then `research_check.sh` runs (60-day age, 3,000-word limits).
9. **Ordering, folded.** Another open pull request edits `research/README.md`: edit only the two rows, merge `main` in before the pull request.
10. **Scope, folded.** A `git diff --stat` scope guard and "do not run 0294, 0295, 0299" were added.
11. **Scope, folded.** The two issue-body edits are named as outside "Touches".
12. **Acceptance, folded.** A claim-by-source table and a `git grep` for existing paths make "re-verified" checkable.
13. **Acceptance, folded.** The `0280` verdict rests on finding 1's resolution.
14. **Acceptance, folded.** The test-suite step is dropped; only the research-file checks run.

## Files the plan names

research/chinook_stream_size.md
research/thermal_requirements.md
research/README.md
research/chinook_window_flow.md
research/minimal_network_tuning.md
research/modelled_discharge.md
research/tuning/chinook_rearing.md
scripts/0294-ch-mad-build.R
scripts/0295-ch-mad-use.R
scripts/0280-literature-verify.R
data/ch_mad_use.csv
data/literature_evidence.csv
data/thresholds.csv
data/temperature_members.csv
data/temperature_additions.csv
