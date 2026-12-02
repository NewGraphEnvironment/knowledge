# Task: 0325 names the minimal network and can publish the thresholds alone (#219)

## Problem

- The thresholds set's `note` reads "on link's province-wide default run (knowledge#57)"; the grade set's description says "One row per link default segment"; every row of both carries `config = "default"`. Since the promotion the segments and picks are the minimal network's (`fresh_default_minimal`, link run `20261102_203300-60ab009d`).
- `0325` uploads both sets in one run; there is no way to upload the thresholds alone.
- Nothing has been uploaded under `knowledge/thresholds/` or `knowledge/habitat_grade/` (checked 2026-11-15), so this is the first version either set publishes.


## Context

The published run (`20261103_0838`, promoted 2026-11-13 in #120) was tuned on link's minimal network
(`fresh_default_minimal`, link run `20261102_203300-60ab009d`; the grade records' tokens are
`cut-min acc-v5 grad-seg q-fwapg`). `0325` still says what it said before the promotion: the thresholds set's `note`
reads "on link's province-wide default run (knowledge#57)", the grade set's description says "One row per link default
segment", and every row of both carries `config = "default"`. `0325` also uploads both sets together or not at all,
but the grades now wait for a province-wide `default_parent` build (link#490) while link#346/link#480 need
`knowledge/thresholds/v1` now. Nothing has been uploaded under either prefix yet, so whatever v1 says is
what stays published. Member 1 of umbrella #301.

## Decided at the gate

- **What names the network on each row (Al, 2026-12-01, stored data):** keep `config = "default"`, defined in both
  sets' descriptions as the link bundle whose parameter names the values use, and add a `link_tokens` column: link's
  own build tokens as the tracked grade records carry them (`token_cut token_acc token_grad token_flow`, joined by
  spaces: `cut-min acc-v5 grad-seg q-fwapg`). This is link's own vocabulary (link#460), not a name we coin, and it
  stays true for any later build. The cost Al accepted: the tracked `data/thresholds.csv` gains a column, so the
  methodology (`method.rds`, which pins the whole file's md5) and chinook (`chinook_rearing.rds`, which pins the CH
  rearing rows' md5) bundles get rebuilt in this PR, on m4, the published build's database host.
- **Mechanism (mine): `ONLY=thresholds`**, the `ONLY=` spelling `0240` already uses. In that mode `0325` reads each
  key's tracked `<key>_grades_record.csv` where it would read the grade tables' first rows. The records carry the same
  constant columns plus `tune_run`, the evidence md5, the flow load and link's tokens, so every check that
  holds a thresholds row to its grades still runs, against the records. It needs no database and no ignored file: the
  receipt's flow input is the records' `discharge_load`, the load the run was graded on, which full mode already
  requires to equal the live one. So the thresholds upload runs from any clean checkout that has AWS credentials.
  Full mode is unchanged apart from the text and the column.
- **The text is generated, not literal:** each set's note and description name the network in words taken from
  `token_cut` (`cut-min` → "minimal network", `cut-full*` → "full network"; any other token stops the run), the link
  run and the tuning run. So they come out right for whatever build is published later.
- **Receipt yamls:** they declare no columns (the tables are fingerprinted whole), so a new column changes nothing in
  `inst/receipt/{thresholds,habitat_grade}.yaml` or `test-receipt.R`. Phase 1 checks this instead of assuming it.

## Phase 1: link's tokens on every row (tests first)
- [x] `R/grade_record.R`: internal `.knw_link_tokens(recs)`, which returns the one `"<cut> <acc> <grad> <flow>"`
      string a set of grade records shares. It refuses blank tokens (a record from before link 0.70.0) and records
      that disagree. Add `.knw_network_words(token_cut)` beside it for the prose. Tests in
      `tests/testthat/test-grade_record.R`: the same records, disagreeing records, a blank token, and an unknown cut.
- [x] `R/thresholds_table.R`: `knw_thresholds_table(..., config = "default", link_tokens = NA_character_)` writes a
      `link_tokens` column after `config`. Update roxygen (`@param`, and the example passes it). Add a test in
      `test-thresholds_table.R` that the column is there and holds the value; re-run `devtools::document()`.
      (Landed as the last formal, after `compare_dir`, so positional callers of `d_floor` and `compare_dir` are
      unchanged; the column still sits after `config`.)
- [x] Confirm the receipt yamls and `test-receipt.R` need no change (no column list); if a test pins the
      thresholds columns, update it. (Checked: no yaml or test names the thresholds columns.)

## Phase 2: `0325` text and `ONLY=thresholds`
- [x] Header (`scripts/0325-publish.R:1-29`): `ONLY=thresholds` added to RUN and OUTPUT. Provenance `config` stays,
      and `link_tokens` is added to `prov`.
- [x] Build `heads` from the tracked records in `ONLY=thresholds` mode (`knw_grade_record_read()`), and from the
      table heads in full mode, held to their records (`knw_grade_record_check()`) as today. The stale, mispick,
      no-grade, one-evidence, one-edge and one-load checks run on `heads` in both modes. Only full mode connects to
      the database and compares the live load.
- [x] Notes and descriptions are generated from the tokens, the run and the tuning run(s). Thresholds: "on link's
      minimal network (link run …, tuning run …)". Grades: "One row per segment of link's <network> build (link_tokens)
      × species × stage". Both say what `config` and `link_tokens` mean.
- [x] The grade rows carry `link_tokens` too. `ONLY=thresholds` stops after the thresholds set: no grade set and no
      grade-table read.
- [x] `scripts/README.md` 0325 entry; CLAUDE.md's `thresholds.csv` line (the `link_tokens` column, `ONLY=thresholds`).
- [x] Run `Rscript scripts/0325-publish.R` with `ONLY=thresholds` here (m1, no database). Expected:
      `git diff data/thresholds.csv` shows only the new last column (`link_tokens` = `cut-min acc-v5 grad-seg
      q-fwapg` on every row), `data/thresholds_groups.csv` is unchanged, and the local manifest, note and receipt
      read right. Commit the rewritten CSV.

## Phase 3: rebuild the two article bundles on m4
- [x] Push the branch. On m4, in a worktree of it pointed at the main checkout's ignored `data/` (the evidence,
      grade tables and compare caches the scripts read), run `data-raw/vignette_method.R`, then
      `SCHEMA=fresh_default_minimal PGSERVICE=fresh_local Rscript data-raw/vignette_chinook.R`. Read
      `pg_stat_activity` first. Gate on printed output, since ssh to m4 exits 0 whatever happens.
- [x] Compare old and new bundles element by element. Only `meta` (commit, date, md5/md5_rows) and the thresholds
      slots (the new column) may differ; anything else is a finding and stops the phase. Bring the bundles back with `scp`.
- [x] Also run full `0325` (no PUBLISH) on m4, to show full mode still passes on the published grade tables and
      writes the same `data/thresholds*.csv` as phase 2.
- [x] `devtools::test()` (with `test-vignette-data.R` green), `lintr` per file against `origin/main`, render the
      chinook and methodology articles, and diff the text before and after (nothing should change but the build
      line).

## Phase 4: close out
- [x] NEWS bullet; PR body carries `Bump: minor` (a published table gains a column).

## Owed at the end (reported, done after merge; each on Al's word)

- [ ] Mark the first three Proposed boxes in #219's body done by hand once this PR lands; the umbrella row (#301)
      needs no change.

- [ ] `PUBLISH=TRUE 0299` → `knowledge/fdis/v3`, on the database host, by the recipe in #219's body (`0336
      PULL=TRUE`, `PLACE=FALSE 0230`, `ONLY=passes 0240`), then tell the private detection package's issue.
- [ ] `PUBLISH=TRUE ONLY=thresholds Rscript scripts/0325-publish.R` → `knowledge/thresholds/v1`, checked against its
      manifest once it lands (any clean checkout with AWS credentials).

## Validation
- [x] Tests pass
- [ ] `/code-check` clean (once over the branch with `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

How each change is shown to work: the unit tests above for the helpers and the column; `ONLY=thresholds` run with no
database reproduces `data/thresholds.csv` apart from the new column; full mode on m4 writes the same CSVs; the
rebuilt bundles differ from the old ones only in `meta` and the thresholds slot; the articles' rendered text is
unchanged apart from the build line.

