# Review round 2 (#510)

## Checklist read
- code-check-python.md: in full.
- code-check.md: the prose of all 14 sections under "Mechanisms" (each to its first 1,500 characters, table rows
  skipped), plus "Documentation Staleness", "An ordered dispatch makes severity ordering load-bearing, and nothing
  enforces it" and "Extracted PDF text carries corrupted glyphs, and a tolerant parser turns them into wrong numbers"
  (each to its first 1,800 characters); the other headings by index line only.
- code-check-r.md: 6 headings read, each to its first 1,800 characters: "Tests that silently do not run", "testthat
  counts an uncaught error under `error`, not `failed`", "A `skip_if_not()` skips only its own `test_that()` block",
  "`nzchar(NA)` is TRUE", "`match()` treats NA as a matchable VALUE", "Copy a live SQLite database with its `-wal`";
  the others by index line only.
- code-check-shell.md: 1 heading read, "An Actions `run:` step with no `shell:` has no `pipefail`"; the others by index
  line only.
- code-check-spatial.md: none read; the diff uses no spatial tool.
- index, diff and changed files read from file

## Findings
- **[severity: fragile]** data-raw/public_sweep.py:13: the usage text says `history` is "as slow" as `all`, or as `github`,
  which it puts at minutes. It is not: run here on 2026-12-23, `history` finished in 46 s and printed its full report. The
  code says why: `history()` reads issues 20 and pull requests 10 to a GraphQL call, while `github()` makes one call per
  pull request and one per issue. No timing of `history` is recorded in `planning/active/`, and round 1 says it was not
  run. The lines exist to tell a reader what each mode costs (#487), and this one steers them off a check that takes under
  a minute. Say about 50 s, or drop the words.
  - **Rule:** code-check.md "Documentation Staleness"
- **[severity: fragile]** scripts/README.md:650: the new bullet says `data-raw/window_low_flow.R` reads "every window of the
  timing table". It reads only windows with both ends: the script drops a row with one end blank and prints it as
  "skipped (one end only)". `data/life_history_timing.csv` has 42 rows and one is dropped, BULK coho migration (start
  08-15, no end), so `data/window_low_flow_gauge_years.csv` holds 41 windows. A reader looking for low flow in that window
  will not find it. The bullet above it, for `segment_window_flow.R`, says "every complete window", which is right here too.
  Round 1's fix changed another clause of this bullet and left this one.
  - **Rule:** code-check.md "Documentation Staleness"

## Checked and held
- `resolve()` and `check_row()`: a scratch copy of the script forced the one PDF of `fraser_etal1983BigQualicum` to each
  state. It gave `pdf_out_of_date`, `pdf_not_downloaded`, `pdf_not_on_disk` and `no_pdf_in_group`, the first three naming
  the file; with an out-of-date second PDF beside the current one, the quote passed. Abstract rows return before the new code.
- The `pdf-tests` step: run as written with `pdftotext` off the path it stops with an error; the 12 tests pass with it on.
  The branch's run at 6c055470 passed both jobs. The pinned runner is the shared workflow's default.
- Rows 1308 to 1310: values, bounds, units, pages and quotes against page images of Brett 1952 pp. 305, 306 and 322; codes
  agree with row 634 (`lab`, `constant`, `laboratory`, `min` in `value_min`). The notes of rows 595, 603, 610, 630, 634 and
  646 agree with pp. 272, 304, 305, 316 and 322; row 599 by a search of the text layer.
- Fraser et al. 1983 pp. 60 and 63 (dates, 106 days) and Gottesfeld & Rabnett 2007 p. 7 (7 and 9 of 13 years), on page images.
- Counts: 1,310 rows, 300 thermal, 429 flow (21 of them `none`), 703 research quotes (31 by OCR); all statuses in the three
  committed logs pass; every species and stage has an upper and a lower temperature value; no quote with "zero" has a 0 value.
- Consumers of the evidence table: the baselines register and the generated tuning pages cite rows by number and pin only
  those rows; none is a changed row, and appending moves none.
- `ONLY=research` on `research/coho_spawning.md` and `research/thermal_requirements.md`: 44 quotes, all verified.
- Sweep: `tree` (17 s) and `commits`, no hits (searched: database settings, key paths, password-manager references, hosts,
  private repositories, project names, internal references, local paths).
- Not run: the whole gate, the whole suite, and the sweep's `github` mode. Not re-read: the pages behind the dropped-hyphen
  sentences in rows 194, 195, 199, 200 and 1274, and Konecki et al. 1995's abstract.
