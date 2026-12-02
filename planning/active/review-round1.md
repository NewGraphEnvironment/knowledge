# Code-check round 1 (#219, branch diff against origin/main)

## Checklist read

- code-check-python.md: in full.
- code-check-r.md: read by heading, 7 sections: "Inside a dplyr verb, a column named like a local variable wins";
  "CSV whitespace: `trim_ws` and `strip.white` do not do what the name suggests"; "`$` on a list partial-matches, so a
  longer sibling key answers for a missing one"; "`nzchar(NA)` is TRUE — non-empty checks silently pass NA";
  "`strsplit()` drops a trailing empty field, so a trailing separator vanishes"; "`paste()` with a zero-length argument
  returns length ONE, not zero"; "`tryCatch(warning = )` DISCARDS the value the expression produced". 129 not read.
- code-check-shell.md: no heading names a tool, shape or pattern this diff uses; 0 read, 76 not read.
- code-check-spatial.md: no heading names a tool, shape or pattern this diff uses; 0 read, 99 not read.
- code-check.md: the prose of all 14 H3s under `## Mechanisms` (table rows and evidence blocks skipped); 25 other
  headings not read.

Index, diff and changed files read from file.

## What each token or record is computed from, against what the guarded code reads

| token / record | computed from | what the guarded code reads | held to | not covered |
|---|---|---|---|---|
| `link_tokens` | the tracked grade records' `token_cut/acc/grad/flow` (0320 wrote them from `knw_build_record()` on the grading schema) | full mode: the grade tables (rows published with the column) and the summaries the thresholds rows come from; `ONLY=thresholds`: the summaries only | records to tables by size and md5 (full mode only, after the tokens are read but before any write); records to the ledger's `build_record` tokens (both modes); records to the thresholds rows by rule, `run_uid`, `evidence_md5`, `curve_grad` per key | the summaries of keys with no record (no_response, no_stream_rule, not_modelled) carry no build record; they reach the build only through the ledger their `evidence_ledger` names (`knw_run_ledger()`, which drops a summary with none). The records' own `evidence_ledger` and `link_sha` are compared with nothing (prov's `link_sha` is the ledger's). |
| grade records as stand-ins for the grade tables (`ONLY=thresholds`) | `data/tune/<key>_grades_record.csv` | the stale, mispick, no-grade, evidence, edge, load and token checks; `tune_run` for the receipt and text | every field those checks read is a record column (`.knw_cols_grade_record`), read as character | whether the table exists or matches (accepted by decision); records read by `read.csv` (no trim, `na.strings = ""`) where full mode reads heads by readr (trim, `""`/`"NA"`): differs only on whitespace or a literal `NA`, and fails toward refusal |
| receipt `flow` (`loads`) | records' `discharge_load` | the thresholds and grade sets' recipe | ledger `wet_loaded_build` (both modes); live table comment (full mode) | none found |
| ledger tokens (`led_tok`) | regex over the free-text `build_record` note | the token cross-check | — | the note's optional suffixes; see the finding |

## Findings

- **[severity: fragile]** scripts/0325-publish.R:153,158 — the ledger's tokens are cut out of `build_record`'s free-text
  line with `sub("^.*; tokens (\\S+)$", "\\1", ...)`, which matches only when the tokens end the line.
  `knw_build_record()` (R/build_record.R:78-84) appends `; log rows of run <id> set aside (not in log_recompute)`
  whenever link's `log` keeps an earlier run's rows (what a provincial run leaves, link#458), and
  `; tokens from log run ...` on its fallback path. On such a line the regex does not match, `sub()` returns the
  whole note, and the check stops both modes with "the grade records' link build ... is not the one ... records",
  blaming records that are right. This is not hypothetical: 6 of the 10 tracked evidence ledgers carry the suffix,
  among them #145's full-network build (`20261103_evidence_build_ledger-derived_default_20261103.csv`); probed with
  the script's own expression, it parses to the whole note and fails against `cut-full-top acc-v5 grad-seg q-fwapg`,
  while the minimal ledger the branch was tested on has no suffix and passes. So the next province-wide build that
  logs over an earlier run (the `default_parent` build the grade set waits for) cannot be published by either mode
  without editing the script. The same line then turns the ledger's `.`-joined tokens back into a list with
  `gsub(".", " ")`, which also reads a token holding a `.` as two. Read the tokens with a pattern that stops at the
  next `;` (or compare the records' tokens joined with `.` against that field), and test it on a suffixed line.
  - **Rule:** code-check.md "Serialization loses meaning silently" ; code-check.md "A fixture that cannot reach the failure mode"
