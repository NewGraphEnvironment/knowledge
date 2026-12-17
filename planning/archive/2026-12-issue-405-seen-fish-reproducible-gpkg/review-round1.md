# Code-check round 1, branch 405 (#402, #403), against fd3ece4f

## Checklist read

- code-check-python.md: in full (no Python in the diff).
- code-check.md: every H3 under `## Mechanisms` (prose, `|` rows skipped); of the rest, the index only.
- code-check-r.md: read "`sort()` and `order()` collate by `LC_COLLATE`, so a canonical form is locale-dependent",
  "`system2(stdout = TRUE)` warns on a non-zero exit instead of raising, so a `tryCatch(error =)` around it never
  fires", "`summarise()` and `mutate()` evaluate in order, so a later argument sees the summarised column", "A library
  call that dispatches on a global option is not a pure function", "Regenerated binaries churn git even when nothing
  changed"; the other headings (about 150) from the index only.
- code-check-shell.md: read "Git plumbing calls whose default answers a different question"; the rest (about 110)
  from the index only.
- code-check-spatial.md: read "A GeoPackage is a SQLite database, and that leaks in three ways" and "The same leak
  reaches R and OGR SQL, and a GeoPackage's bytes are not its content"; the rest (about 120) from the index only.

Probes ran in a detached worktree of HEAD, now removed. The two changed test files pass there (test-fiss_nfc.R 66,
test-fiss_seen.R 27, no failures or errors). No database was used.

## What the stamp covers, against what 0220 reads

The stamp is the last commit touching `stamp_paths`, and the dirty check runs `git status` on the same paths:
`scripts/0220-fiss-xls-parse-nfc.R`, `R/fiss_parse.R`, `R/fiss_nfc.R`, `R/fiss_visits.R`, `R/fiss_method.R`,
`data/fdis_species_codes.csv`, `data/fiss_seen_rows.csv`, and the group's `fiss_xls_fetch_log.csv`,
`fiss_xls_manifest.csv` and `fiss_xls_reports.csv` (all tracked, none ignored).

| What 0220 reads | Covered by the stamp | Can it change the GeoPackage? |
|---|---|---|
| The script | yes | — |
| The package functions it calls (`knw_fiss_columns`, `knw_fiss_parse_step` and its helpers, `knw_fiss_utm_zone`, `.knw_fiss_gradient_pct`, `knw_fiss_nfc`, `.knw_fiss_seen*`, `.knw_fiss_estimated`, `.knw_fiss_observation`, `knw_fiss_method`, `.knw_fiss_pass_effort`) | yes. Every definition, and everything those call, is in the four named R files (checked by grep) | — |
| Every other file under `R/`, tracked or untracked, which `pkgload::load_all()` sources, along with `DESCRIPTION` and `NAMESPACE` | **no** | **Yes, content.** A later-collating file can redefine any function. Probed: an untracked `R/zz_probe.R` redefining `knw_fiss_method` left the dirty check empty and changed its output. Finding 2 |
| The species codes, the seen list, and the group's fetch log, manifest and reports file | yes | — |
| The workbooks (`parse_path`, ignored) | no, by design | Content only. The date does not move, as the header says |
| The clip polygon and `current_database()` from the database | no, by design | Content (the clip) and the reconcile CSV |
| `LC_COLLATE` (`sort()` in `knw_fiss_nfc`'s `species_list`, `species_caught` and `methods_used`) | **no** | **Yes, content and bytes.** Under C collation 44 site rows' `species_list` and 43 rows' `species_caught` reorder. Finding 3 |
| The toolchain: GDAL, PROJ, sf, readxl, janitor, dplyr, readr | no | Bytes (the GPKG layout and header from GDAL, and coordinates through PROJ) and possibly content. By `provenance.md` the toolchain is context, not identity, and `fiss_seen_check.R` compares GeoPackages by content, so this is not a defect. The "same bytes" claim in NEWS and CLAUDE.md holds for one toolchain only |
| `WSG_TARGET`, or a `wsg_target` in the session, and `PG*` | no | They select the group and the database (see above) |

Note, not a finding: the stamp is derived from commits, so any commit touching a stamp path moves the date of all five
GeoPackages even when their content does not change. Lint fixes and comment edits count. The tracked GeoPackages at
HEAD already carry `last_change` 2026-12-15T14:30:55Z (commit 51279d27). HEAD's stamp is 072d87c4 (14:47:24Z), because
the lint commit touched a stamp path after the rerun. This is the known Phase 2 rerun. Any fix from this review that
touches a stamp path stales them again, so 0220's final rerun has to come after the last such commit.

## Findings

- **[severity: bug]** R/fiss_nfc.R:101 (`seen_any = sr$all_seen | ...`), with `.knw_fiss_seen()`'s
  `all_seen <- obs` (R/fiss_nfc.R:233) — `fish_seen` is TRUE at a site whose observation-method row records **no
  fish**. `.knw_fiss_seen()` sets `all_seen` TRUE for every row whose method is an observation, whatever the row says.
  `seen_any` then reads that flag as "fish were seen". The forms hold three such rows, each with species "No Fish
  Caught" or `NFC`, total 0 and method `visual observation above water` or `VO`: 52452:4 (COTR) and 29177:47 (LNTH and
  UNTH). All three site rows now read `fish_seen` TRUE, and 29177:47 is in `data/nfc.gpkg` with `fish_seen` 1. The
  function's documentation, NEWS and scripts/README.md tell a reader who takes `nfc` as absence to drop the rows with
  `fish_seen` TRUE, so these genuine no-fish observations would be dropped. This is wrong content in tracked tables:
  the five groups' `fiss_sites_*` tables (both CSVs and the GeoPackage) and `nfc.gpkg`. The same three rows are counted
  in 0250's `step2_seen_withheld` note as "Step 2 rows all seen". One fix: in `knw_fiss_nfc`, count an observation
  row as seen only when it names a species that is not a no-fish entry and its total is not 0 (for example
  `sr$all_seen & !is_no_fish & !(total %in% 0)`), with a test on an observation row whose species is "No Fish Caught".
  - **Rule:** code-check.md "A proxy is not the property"

- **[severity: fragile]** scripts/0220-fiss-xls-parse-nfc.R:98-112 — the dirty check and the stamp cover four named
  files under `R/`, but `pkgload::load_all()` sources every file under `R/`, untracked ones included. An untracked or
  modified file elsewhere in `R/` can redefine a parser function and change the GeoPackage's content while the check
  passes and the date stays put. Probed: an untracked `R/zz_probe.R` redefining `knw_fiss_method` gave an empty dirty
  check, and `knw_fiss_method("Electrofishing")` returned `"ELECTROFISHING"`. The branch's own
  `data-raw/fiss_seen_check.R` and `data-raw/workbook_bcfishobs_class.R` run their dirty check on all of `R` for this
  reason, so 0220 is the narrower of the three. Running the dirty check on `R` (and `DESCRIPTION`) closes it; the
  stamp can keep its named files.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** R/fiss_nfc.R `knw_fiss_nfc()` summarise: `methods_used`, `species_list` and
  `species_caught` are built with `sort()` in the session's collation. These lines predate the branch, but #402 now
  rests on them: the GeoPackage's content, and its bytes, depend on `LC_COLLATE`, an input the stamp does not cover.
  Re-sorting the tracked `_all` tables with `method = "radix"` changes 44 rows' `species_list` and 43 rows'
  `species_caught`, so a run under C collation (`LC_ALL=C`, or a default Linux R) writes different content under the
  same date. `sort(..., method = "radix")` removes the dependence, but it reorders the tracked tables once.
  - **Rule:** code-check-r.md "`sort()` and `order()` collate by `LC_COLLATE`, so a canonical form is locale-dependent"

- **[severity: fragile]** R/fiss_nfc.R:236 (`read <- key_ln$report_id %in% key_s2$report_id`) with
  scripts/0250-fiss-evidence.R:545 (`seen_ln <- seen_rows |> filter(report_id %in% step2$report_id)`) — a line of
  `data/fiss_seen_rows.csv` whose `report_id` matches no parsed report is skipped in 0220 and in 0250 alike. Its seen
  fish then stay counted as caught, and nothing stops. 0250's `step2_seen_withheld` check builds its expected side
  through the same report filter, so it cannot see the dropped line. Today every one of the 98 lines names a parsed
  report, so no table is wrong now, but a mistyped id in a future line passes silently. 0250 reads every owned group,
  so it can refuse any line of a report not in `owner`. 0220 cannot, since it reads one group.
  - **Rule:** code-check.md "Verification that reads its own output"

- **[severity: bug]** scripts/0250-fiss-evidence.R:322-336 (site_species) — an observation-method Step 2 row with
  no total gets `n_seen` NA in `.knw_fiss_seen()`, because `n_seen <- ifelse(obs, tot, 0)` with `tot` NA. Its unit then
  has `n_caught` NA and `n_seen` NA. `data/fiss_site_species.csv` (and from it the class tables) reads that pair as a
  species present with no count, the same as a caught presence-only unit. Nothing marks it as seen. One unit is
  affected: 42639:283, "Unidentified Species", `visual observation above water`, comment "Fish visually observed",
  so its species code is NA. The owner decided that fish named with no number get no unit, and this row has the same
  shape. Either drop the unit or mark it seen (for example a seen flag, or keep `all_seen` for the unit), so no seen
  fish reads as caught.
  - **Rule:** code-check.md "Zero-length, empty, and unset are three different things"

- **[severity: fragile]** scripts/0250-fiss-evidence.R:547-549 (`seen_forms`) — the reader allows a blank
  `n_seen_in_total` (it treats it as 0 via `coalesce(in_total[j], 0)`, for example on a line that only names fish beyond
  the total), but `sum(num(seen_ln$n_seen_in_total) * num(seen_ln$n_rows))` has no `na.rm`. One such line turns the
  expected side into "NA", and `step2_seen_withheld` then fails on correct input. No line is blank today (98 of 98
  filled). This fails toward abort, loudly, but the two sides read one column under different rules.
  - **Rule:** code-check.md "One fact derived twice"

index, diff and changed files read from file
