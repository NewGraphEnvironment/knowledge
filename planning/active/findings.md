# Findings — Backlog move 51: research/chinook_stream_size.md and research/thermal_requirements.md re-verified (#451)

## Issue context

Move 51 of `planning/backlog.md`, batch 70 (#432, #433): re-read each file against its sources and give it a current
`**Verified:**` date; their `research/README.md` rows say what each covers today. Both carry `**Verified:** 2026-10-15`
and are flagged for age by the research-file check (2026-12-15).

## Measured at the plan (2026-12-18, `origin/main` 786f5290)

- `research/chinook_stream_size.md`: 2,157 words by `wc -w` (1,877 prose words by the check); `scripts/0294-ch-mad-build.R` now selects chinook's rows from the evidence build (`scripts/0310`, #57) and names `SCHEMA` and the access check; `scripts/0295-ch-mad-use.R` and `data/ch_mad_use.csv` are frozen on the v2 visit table. The logs the header names exist: `scripts/logs/habitat/20261015_ch_mad_build_ledger.csv`, `20261017_ch_mad_build_ledger.csv`, `20261017_ch_mad_use.txt`, `20261017_fdis_repeat_filter.txt`. Evidence rows 118 (`rear_mad_min` 0.28), 119 (`rear_mad_max` 100) and 412 (Woll 2015, `rear_mad_min` 0.5) still hold those values.
- `research/thermal_requirements.md`: 3,151 words by `wc -w`. `data/literature_evidence.csv` has 1,304 rows, of which 296 are `temperature` (217), `air_temperature` (14), `degree_days` (39) or `fish_length` (26); at the 2026-10-15 revision (`fda8d704d`) it had 1,145 rows and 295 of these. The last such row is data row 1151. `data/temperature_members.csv` and `data/temperature_additions.csv` were changed by `5871082a0` (#273, 2026-11-28). The latest `0280` log is `20261215_literature_verify.csv`; the file names `20261015_`.
- Open pull request #457 (move 27) edits `research/README.md`, `research/tuning/*.md` and the articles; neither of the two files here.

## Errors Encountered

| Error | Resolution |
|-------|------------|
| `research_check.sh` not at `soul/scripts/` | find it in soul's published tree (`soul_published_tree`) when Phase 1c runs |
