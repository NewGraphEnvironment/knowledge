# Code-check round 3 (#219)

## Checklist read

- code-check-python.md: in full.
- code-check-r.md: 6 headings read in full ("CSV whitespace: `trim_ws` and `strip.white` do not do what the name
  suggests"; "`$` on a list partial-matches, so a longer sibling key answers for a missing one"; "`nzchar(NA)` is TRUE —
  non-empty checks silently pass NA"; "`paste()` with a zero-length argument returns length ONE, not zero"; "`identical()`
  on two reader results tests the reader, not the file"; "Read-back shape must match write-back shape"). 130 not read.
- code-check-shell.md: 0 read (the diff adds no shell). 76 not read.
- code-check-spatial.md: 0 read (no spatial code). 99 not read.
- code-check.md: the prose of all 14 H3s under `## Mechanisms` (table rows skipped). The 25 headings after it not read.

## The mechanism behind rounds 1 and 2

Both earlier findings are one shape, code-check.md "One fact derived twice": 0325 states a fact about the published
values (link's build, the tuning run) from a different artifact than the one those values are computed from, and
assumes the two agree. Round 1: the build was taken from the records and compared with the ledger's copy of the same
fact, through a serialized free-text form whose shape was assumed. Round 2: the tuning run was taken from the records
while the values come from the summaries, and nothing held the two together. The general rule: every value 0325 writes
into a published row, note, description, provenance or receipt must be read from the artifact the published values
come from, or held to it, over the same set of keys the published values cover. Round 3's one finding is the third
axis of that rule: the same set of keys.

## Every value 0325 writes, its source, and what holds it

| written value | where it goes | read from | held to the values' source? |
|---|---|---|---|
| `link_tokens` | every thresholds and grade row; both notes, both descriptions, `prov` | all grade records (`.knw_link_tokens`) | Yes: records agree with each other, and with the evidence ledger's `build_record` tokens (both modes); the ledger is the one the summaries name (`knw_run_ledger()`). Full mode: records held to the tables by md5. |
| network words | both notes and descriptions | `token_cut` of the above | Yes, through the tokens; any cut token other than `cut-min`/`cut-full*` stops. |
| `tune_runs` | `prov$tune_run` (both sets), thresholds note and description, grade note | **all** grade records, withheld keys included | Thresholds set: yes for fitted keys (`run_off`, records to summaries). Grade set: **no**, see the finding: published grades come from the non-withheld tables only. Unfitted keys: their summaries carry no `tune_run` at all, so nothing can hold them (pre-existing; by-key promotion of an unfitted key is allowed, `R/tune_promote.R:105`). |
| receipt `settings.tune_run` | each set's receipt | records of the set's own keys (`recipe_of`) | Yes: thresholds over every record (held by `run_off`), grades over the published tables only. |
| `link_run_uid` | every row, notes, `prov`, receipt `link_build` | ledger `link_run_uid` | Yes: `mispick` holds each head's `run_uid` (records in ONLY=thresholds, table heads in full mode) to it. Unfitted rows: no record (pre-existing). |
| `link_sha` | every row, `prov` | ledger `run_link_sha` | Not compared with the records' `link_sha` (accepted in rounds 1-2; equal today). |
| `evidence_version` | every row, `prov` | literal `knowledge/fdis/v3` | No: the script never reads `data/fdis/publish/manifest.json` despite listing it as an input; v3 is not yet uploaded. Pre-existing, outside this diff's change; the owed list orders 0299 first. |
| `config` | every row, descriptions | literal `default` | By decision. |
| receipt `flow` | both receipts | records'/heads' `discharge_load` | Yes: ledger `wet_loaded_build` (both modes), live comment (full mode). |
| receipt `evidence` / `prov_grade$evidence_md5` | receipts, grade provenance | heads' `evidence_md5` | Yes: one value, and each held to its thresholds row's `evidence_md5` (from the summary) by `mispick`. |
| `prov_grade` `walk`, `walk_md5`, loads | grade provenance | literal, `knw_walk_md5()`, heads | Yes (`stale`, live-load check). |
| `edge_stream` | grade description, `stream_branch` | heads' `ref_edge` | Yes (one value; full mode heads are the tables). |
| `tune_logs` | `prov` | every `_tune_run*.txt` in the log directory | Lists all runs' logs, not the run's; pre-existing, unchanged. |

## The newest fix (`run_off`, 601017c6)

Holds for every key with a record, in both modes. Full mode: `recs` is named by the grade tables present
(`gnames = basename(gfiles)`), read before the withheld filter, so CO and WCT (withheld) are checked. ONLY=thresholds:
`recs` is every `*_grades_record.csv` at the top of `data/tune`, mapped to `<key>_grades.csv`, and the summary path
`<key>_summary.csv` follows from it in both modes. Probed with the script's own expression over the tracked files
(`pkgload::load_all()`): all 7 records (CO and WCT among them, `grade_withheld = TRUE`) pass, and setting CO's record
`tune_run` to another value makes it refuse. Records are read `colClasses = "character"`, the summary with readr as
character, both tibbles (no `$` partial match); a missing summary or `tune_run` column fails toward refusal. It runs
before any write.

## Findings

- **[severity: fragile]** scripts/0325-publish.R:89,92,263-265,269 (`tune_runs`, `prov`, `note_grade`, the grade receipt) — the grade set's
  note ("from tuning run %s") and its provenance (`prov_grade` inherits `prov$tune_run`) name the tuning runs of
  **every** grade record, withheld keys included, while the grade rows come only from the non-withheld tables
  (`gfiles <- gfiles[!basename(gfiles) %in% withheld]`) and the grade receipt names only theirs (`recipe_of(gfiles)`
  after that filter). So the grade set's note and provenance disagree with its own receipt whenever a withheld key's
  record names another run than the published keys'. That is reachable through a tracked writer: `knw_tune_promote()`
  promotes keys alone onto the kept keys' build, so re-tuning a withheld key (CO or WCT today) and promoting it by
  key gives its record a later `tune_run`, and the grade v1 note would then name a run no published grade came from.
  Equal today (all seven records name `20261103_0838`), and the thresholds set is unaffected (its rows cover every
  record's key). A published version keeps its note, so compute the grade set's run string from the published tables'
  records (the same expression `recipe_of(gfiles)` uses), not from `tune_runs`.
  - **Rule:** code-check.md "One fact derived twice" ; code-check.md "A guard's scope, escape hatches, and remedies"

index, diff and changed files read from file
