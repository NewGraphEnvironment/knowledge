# Code review, round 4 (#219): terminal enumeration of scripts/0325-publish.R

## Checklist read

- code-check-python.md: in full.
- code-check-r.md, by heading (9): "`on.exit()` at a script's top level never fires"; "`$` on a list partial-matches, so a
  longer sibling key answers for a missing one"; "`nzchar(NA)` is TRUE — non-empty checks silently pass NA"; "`paste()`
  with a zero-length argument returns length ONE, not zero"; "`identical()` on two reader results tests the reader, not
  the file"; "CSV whitespace: `trim_ws` and `strip.white` do not do what the name suggests"; "`sort()` and `order()`
  collate by `LC_COLLATE`, so a canonical form is locale-dependent"; "`match()` treats NA as a matchable VALUE, so two
  unknowns join to each other"; "`system2(stdout = TRUE)` warns on a non-zero exit instead of raising, so a
  `tryCatch(error =)` around it never fires". The rest (about 160) not read: no tool, shape or pattern they name is in
  the diff.
- code-check-shell.md: no heading read; the diff has no shell code (git is reached through `system2()`, covered above).
- code-check-spatial.md: no heading read; nothing spatial in the diff.
- code-check.md: the prose of every H3 under `## Mechanisms` (all 14), table rows skipped; no standalone rule applies.

## Enumeration

Every value 0325 writes into a published row, a note, a description, a provenance field or a receipt field. "recs(all)"
is the records of every grade table (full) or every record file (ONLY=thresholds), which is the fitted and underpowered
keys (`no_grade` gives at least those; `run_off` refuses a record whose key's summary has no matching tune_run, and only
fitted and underpowered summaries carry one, `R/tune_run.R`). "recs(pub)" is recs(all) less the withheld keys.

| # | Value (set, mode) | (a) read from | (b) the published values it describes come from | (c) what holds (a) to (b) |
|---|---|---|---|---|
| 1 | thresholds rows: values (both) | summaries, all keys | same | identical source |
| 2 | thresholds rows: `evidence_version` (both) | literal | v3 manifest | none; pre-existing, not filed |
| 3 | thresholds rows: `link_run_uid` (both) | ledger named by the summaries | summaries of fitted keys | `mispick` (record `run_uid` == ledger, per fitted key; record `evidence_md5` == row's) |
| 4 | thresholds rows: `link_sha` (both) | ledger | records' `link_sha` | none; pre-existing, known, not filed |
| 5 | thresholds rows: `config` (both) | literal | decided | n/a (owner's decision) |
| 6 | thresholds rows: `link_tokens` (both) | recs(all), one value enforced by `.knw_link_tokens` | fitted keys' summaries, scored on the ledger's build | l.168 (`led_tok`, the summaries' ledger) and `mispick` tying each fitted row to its record |
| 7 | thresholds_groups rows (both) | `<key>_groups.csv` | same | identical source; pre-existing |
| 8 | thresholds description: `tune_runs` (both) | recs(all) | fitted summaries | `run_off` per key, plus `no_grade`; the two key sets are equal (see header) |
| 9 | thresholds description: `link_tokens`, `network` (both) | recs(all) | as 6 | as 6; `network` is a function of `link_tokens` |
| 10 | `note_thr`: `network`, `run_uid`, `link_tokens`, `tune_runs` (both) | as 9, 3, 6, 8 | as 9, 3, 6, 8 | as 9, 3, 6, 8 |
| 11 | `prov` (thresholds manifest): `published_from_commit`, `repository`, `evidence_version`, `config` (both) | git, literals | n/a | pre-existing |
| 12 | `prov`: `link_run_uid`, `link_sha` (both) | ledger | as 3, 4 | as 3; 4 known |
| 13 | `prov`: `link_tokens`, `tune_run` (both) | recs(all) | as 6, 8 | as 6, 8 |
| 14 | `prov`: `tune_logs` (both) | every `_tune_run*.txt` | one run | none; pre-existing, known, not filed |
| 15 | thresholds receipt `settings.tune_run` (both) | `recipe_of(gnames)`: recs(all) | as 8 | same expression as `tune_runs` over the same names: equal by construction |
| 16 | thresholds receipt `inputs.link_build` (both) | ledger `run_uid` | records | `mispick` |
| 17 | thresholds receipt `inputs.flow` (both) | `loads`: records (thr) or table heads (full), one value enforced | records | l.163 (ledger `wet_loaded_build`); full mode also l.181 (live) |
| 18 | thresholds receipt `inputs.evidence` (both) | `evidence`: heads, one value enforced | rows' `evidence_md5` | `mispick` |
| 19 | thresholds receipt `code`, `config.files`, `summary.rows` (both) | git state, settings register, `nrow(tt$thresholds)` | n/a | pre-existing / identical source |
| 20 | grade rows: values, `stream_branch` (full) | grade tables of recs(pub) keys | same | identical source; `ref_edges` one value over all heads, so over the subset |
| 21 | grade rows: `link_tokens` (full) | recs(all) | tables of recs(pub) | unique over recs(all) (`.knw_link_tokens`) implies the subset's; each table held to its record by md5 (`off`, l.190) |
| 22 | grade rows: `link_run_uid`, `config`, `evidence_version` (full) | ledger, literals | tables | `mispick` (every head's `run_uid`); literals pre-existing |
| 23 | grade description: `network`, `link_tokens`, `edge_stream` (full) | recs(all), heads | tables of recs(pub) | as 21; `ref_edges` unique enforced |
| 24 | `note_grade`: `network`, `run_uid`, `link_tokens` (full) | as 23, 22 | as 23, 22 | as 23, 22 |
| 25 | `note_grade`: `tune_runs_grade` (full) | recs(pub) | tables of recs(pub) | identical key set (85e28af7) |
| 26 | `prov_grade`: `prov` fields but `tune_run` (full) | as 11-14 | | as 11-14 |
| 27 | `prov_grade$tune_run` (full) | `tune_runs_grade`, recs(pub) | tables of recs(pub) | identical key set (85e28af7) |
| 28 | `prov_grade`: `discharge_load_at_grade`, `evidence_md5` (full) | heads, one value enforced | subset of heads | uniqueness over the superset |
| 29 | `prov_grade`: `discharge_load_at_publish` (full) | live database | n/a | l.181 equal to `loads` |
| 30 | `prov_grade`: `walk`, `walk_md5` (full) | literal, this tree | every head | `stale` (l.113) |
| 31 | grade receipt `settings.tune_run` (full) | `recipe_of(gfiles)` after the filter: recs(pub) | tables of recs(pub) | same expression as `tune_runs_grade` over the same names: equal by construction |
| 32 | grade receipt `inputs` (full) | as 16-18 | subset of heads | uniqueness over the superset, `mispick` |
| 33 | grade receipt `summary` (full) | `grades` | same | identical source |

No row has (a) and (b) differing with nothing to hold them where the branch introduced or changed the value. The
unheld rows (2, 4, 14, and the literals) are pre-existing and listed only.

## The newest fix (85e28af7)

- `prov_grade` is defined only inside `if (!thr_only)` (l.185), and the ONLY=thresholds path leaves at
  `quit(save = "no")` (l.234) before l.250. In full mode l.185 runs unconditionally once the live-load check has passed
  (it stops otherwise). So every path reaching l.250 has `prov_grade`. `$<-` on a list assigns by exact name.
- `tune_runs_grade` (l.248) and `recipe_of(gfiles)`'s `settings.tune_run` (l.201) are the same expression,
  `paste(sort(unique(vapply(recs[basename(gfiles)], ...)), method = "radix"), collapse = ";")`, over the same filtered
  `gfiles`, so they agree by construction.

## Clean

No issues found.

index, diff and changed files read from file
