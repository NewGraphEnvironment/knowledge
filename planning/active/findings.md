# Findings — Triage public_sweep.py tree hits in tracked data/*_additions.csv and crate references (#411)

## Issue context

**If we do it:** the public sweep's tree scan reads clean again, so a new hit in a future branch stands out. **If we never do:** every run of the sweep reports the same old hits, and a real new identifier can hide among them.

While checking #232's branch with the #56 archive's `public_sweep.py tree`, the scan reported hits in files outside that branch's diff: matches on the host and project-repo patterns in some tracked `data/*_additions.csv` files, and matches on references to the `crate` package. None were in #232's files, and they were not investigated.

To do: run `public_sweep.py tree` on `main` and list each hit with its file and pattern; for each, a false positive (narrow the pattern, or note it as allowed) or a real identifier (remove it from the tracked file, and decide whether the history needs rewriting under the repo's public-repo rule).

The issue has no comments.

## Triage

Run 2026-12-14 on `origin/main` at 160d6046: `python3 -I planning/archive/2026-10-issue-56-public-flip/public_sweep.py tree`,
exit 1, `-- db 1, host 33, private_repo 12, project_repo 5` (51 hits in 17 files). Each hit read at its line, the matched text taken
with `finditer` over the script's own patterns.

| Pattern | File | Hits | Matched text | What it is | Verdict |
|---|---|---|---|---|---|
| host | `tests/testthat/test-tune_score.R` | 23 | `m1` | a fitted-model object (`m1$coefficients`, `function(m1, m2)`) | allow (file, `m1`) |
| host | `tests/testthat/test-parent_read.R` | 5 | `m1` | a run-id fixture string, `run_uid_minimal = "m1"` | allow (file, `m1`) |
| host | `data-raw/segment_flow_resolution_check.R` | 5 | `m1` | a column alias and a data-frame column for a segment's measure (`AS m1`, `v$m1`) | allow (file, `m1`) |
| private_repo | `DESCRIPTION`, `R/evidence_receipt.R`, `R/grade_receipt.R`, `R/receipt.R` (2), `data-raw/database_compare.R`, `data-raw/database_receipts.R` (2), `research/run_archive.md`, `scripts/0340-nuseds-build.R`, `tests/testthat/test-nuseds.R`, `tests/testthat/test-receipt.R` | 12 | `NewGraphEnvironment/crate`, `crate#47`, `#49`, `#60` and others | references to the `crate` package, which is public | drop `crate` from `PRIVATE_REPOS` |
| project_repo | `data/bull_trout_additions.csv` | 2 | `salmo_scoping_2015`, `kl_workshop_2018` | the `pdf` column: local file names for two third-party reports | allow (file, token) each |
| project_repo | `data/coho_additions.csv` | 1 | `interior-fraser-2026` | the `url` column: a canada.ca registry page slug | allow (file, token) |
| project_repo | `data/sturgeon_additions.csv` | 2 | `white-sturgeon-2024`, `white-sturgeon-2014` | the `url` column: canada.ca registry page slugs | allow (file, token) each |
| db | `data/fiss_bcfishobs_class.csv` | 1 | `63333` | a `fish_observation_point_id` value | allow (file, token) |

The ten other names on the sweep's private list were each read with `gh repo view --json visibility` on 2026-12-14: all private, so they stay.
`crate`: public, same read. No hit names the template repository, and its pattern is unchanged.

The generated conventions below `CLAUDE.md`'s marker: the sweep prints their count and does not fail on them; the backlog read nine at its
pass. They are the skills repository's to fix at their source.

The issue guessed the host hits sat in the `data/*_additions.csv` files. They do not: the `host` class is already exempt for every `.csv`, and
its 33 hits are all code identifiers in two tests and a check script. The additions tables carry only the project-repo hits.

## Why an allowance is a (file, whole token) pair

The existing exemptions are by pattern and file (`EXEMPT_PATTERN`'s `host` rule for every `.csv` and `scripts/0297-ch-rule-tune.R`; a
whole-file `EXEMPT_FILE`). A pattern-and-file exemption blinds that file to the whole class: the `host` rule skips every `.csv`. A (file, whole
delimited token) pair blinds one known token, so `m4` on the same line, or a client slug beside an allowed one, still reports. The token is the whole run
around the match, because the project-repo pattern matches only the last two words and the year: a `<client>-` prefix on an allowed slug leaves the
matched text equal to the allowed text, and a pair keyed on the matched text alone hides it (Plan review, reproduced with a prefix on the sturgeon slug).

## Errors Encountered

| Error | Resolution |
|-------|------------|
| `grep -oE` with `{0,60}` over a CSV line failed with "exceeds complexity limits" (the shell's `grep` is ugrep) | read the columns with Python's `csv` module instead |
