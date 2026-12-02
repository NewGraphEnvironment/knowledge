# Code-check round 2 (#219)

## Checklist read

- code-check-python.md: in full.
- code-check-r.md: 15 headings read in full ("Read-back shape must match write-back shape"; "Tests that silently do not
  run"; "A `skip_if_not()` skips only its own `test_that()` block"; "Base name shadowing in formal args"; "`$` on a list
  partial-matches, so a longer sibling key answers for a missing one"; "`nzchar(NA)` is TRUE — non-empty checks silently
  pass NA"; "`paste()` with a zero-length argument returns length ONE, not zero"; "`strsplit()` drops a trailing empty
  field, so a trailing separator vanishes"; "`identical()` on two reader results tests the reader, not the file";
  "Under `R CMD check`, tests run from a temp dir against the INSTALLED package"; "CSV whitespace: `trim_ws` and
  `strip.white` do not do what the name suggests"; "`vapply(..., USE.NAMES = FALSE)` strips ALL dimnames, row names
  included"; "`match()` treats NA as a matchable VALUE, so two unknowns join to each other"; "`[[` on a named ATOMIC
  vector with an absent key is an error, not `NULL`"; "`system2(stdout = TRUE)` warns on a non-zero exit instead of
  raising, so a `tryCatch(error =)` around it never fires"). 121 not read.
- code-check-shell.md: 0 headings read (the diff adds no shell; the one `system2("git", ...)` wrapper is unchanged and
  covered by the R heading above). 76 not read.
- code-check-spatial.md: 0 headings read (no spatial code in the diff). 99 not read.
- code-check.md: the prose of all 14 H3s under `## Mechanisms` (tables and evidence blocks skipped). The 25 headings
  after it not read in full.

## What each token or record stands for, against what the guarded code reads

| token / record | computed from | what the guarded code reads | covered? |
|---|---|---|---|
| `link_tokens` (records' `token_cut/acc/grad/flow`) | `knw_build_record()` at 0320's connect: link's `<schema>.log` token columns over the build's runs | the evidence 0310 built on that schema (the summaries' values were scored on it) | Yes: held to the ledger's `build_record` tokens, written by the same function at 0310's connect on the same schema (run uid held equal by 0320's connect check and by `mispick`'s `run_uid`). A setup run overrides `grad` in its records, which then mismatch the ledger and refuse; setups are never promoted. |
| `link_tokens` | as above | link's config bundle (`default_value`, the parameter file at the run's link commit) | No, by the tokens; the link commit is carried as the ledger's `run_link_sha`, and the records' `link_sha` is not compared with it (accepted in round 1; equal today, probed). |
| ledger `build_record` line | 0310: `knw_build_record()$line` | the tokens field | Yes: see the parser check below. |
| ledger `wet_loaded_build` | 0310: `knw_discharge_load()` | the records' `discharge_load` (receipt `flow` in ONLY=thresholds) | Yes, both modes; full mode also holds it to the live load. Probed equal on the tracked ledger. |
| grade records standing for grade tables (ONLY=thresholds) | 0320: the table's first-row constant columns | `rule`, `run_uid`, `evidence_md5`, `curve_grad`, `walk`, `walk_md5`, `ref_population`, `ref_edge`, `discharge_load`, `null_heldout_curve` | Yes, each checked as the table head was; not tied to a real table in this mode (accepted: promotion does that). |
| grade records' `tune_run` (published as `tune_run` in provenance, notes and receipt) | 0320's `RUN` | the summaries the thresholds values come from, which carry their own `tune_run` | No: nothing compares the records' `tune_run` with the summaries'. The `mispick` fields (rule, link run, evidence, gradient) would not separate two tuning runs on one evidence build that picked the same rule. Only promotion writes either file, and it moves a key's summary and record together; all 7 fitted keys agree today (`20261103_0838`, probed). Not filed as a finding: no tracked writer can make them differ. |
| records' `evidence_ledger` | 0320 | the ledger 0325 reads (`knw_run_ledger()`, from the summaries' `evidence_ledger`) | No (accepted in round 1); equal today. |

## The round-1 fix (8fa4b8f3)

`.knw_build_line_tokens()` takes the first `"; tokens "` field up to the next `;`. Against every line
`knw_build_record()` can write (`R/build_record.R`):

- tokens present, nothing after: captured whole.
- set-aside note after (`; log rows of run ... set aside`): cut at its `;`.
- fallback note after (`; tokens from log run ...`): a second `"; tokens "` occurrence, but `regexec` returns the first,
  which is always the tokens field, since it is written before both notes.
- all tokens NA: returns `"none (before link 0.70.0)"`, not NA; 0325 then refuses on the comparison (fail-closed, and
  `.knw_link_tokens()` has already refused records with no tokens). The test pins that value.
- some tokens NA: `paste()` writes `"NA"` into the field; it can never equal the records' tokens, whose NAs refuse first.
- earlier fields: `runs` is `;`-joined with no space and the flows comment carries no `"; tokens "`, so neither can
  shadow the field.

Against every tracked ledger under `scripts/logs/habitat/` (24 files, probed with `pkgload::load_all()`): the 11
ledgers without a `build_record` row are skipped by 0325's `length(led_line) == 1L`; `20261027` gives NA (refuses, as
accepted); the 12 with tokens give the dot-joined four tokens whole, including the 7 with a suffix after them. On the
ledger 0325 reads (`20261103_..._minimal`), the dot-joined comparison equals the records' tokens, and an in-memory
rebuild of `knw_thresholds_table()` with them reproduces `data/thresholds.csv` and `data/thresholds_groups.csv` byte for
byte. `test-build_record.R`, `test-grade_record.R`, `test-thresholds_table.R`, `test-vignette-data.R`,
`test-receipt.R` and `test-settings-register.R` pass (`NOT_CRAN=true`, 0 failed, 0 errors).

## Clean

No issues found.

index, diff and changed files read from file
