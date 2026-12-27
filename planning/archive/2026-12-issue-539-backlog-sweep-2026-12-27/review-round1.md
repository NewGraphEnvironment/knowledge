## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of all 14 H3 under "## Mechanisms" (rows skipped), "Do not edit files a long test run is reading",
  "Documentation Staleness", "Secrets in Committed Files", "Gitleaks pre-commit hook"; "An assertion that matches an interpolated
  value cannot see the claim around it" in part. 20 of the 39 H3 not read.
- code-check-r.md: "`load_all()` refuses an installed dependency below the `Imports:` floor…", "A `pkg::` call in a test passes
  `devtools::test()`…", "A `data-raw/` script must load the source tree…", "`lintr` also resolves against the installed package…",
  "Tests that silently do not run", "A `function(...)` mock hides arguments…". 133 of 139 not read.
- code-check-shell.md: "`gh` CLI", "A list read page by page repeats an item…", "A failed `git fetch` leaves the comparison…". 75 of 78 not read.
- code-check-spatial.md: none of its 103; the diff uses no spatial tool.

index, diff and changed files read from file

## Findings

- **[severity: fragile]** planning/backlog.md:2249 (batch 95, and the same in #531's body, "Install fresh 0.62.0 or later in a library
  of the move's own (`R_LIBS`), never the shared one") — the instruction covers the move's own proofs and says nothing of what the
  merge does. The shared library this pass measured holds fresh 0.61.2 (findings.md), which does not export
  `frs_near_river_specs()`: `fresh::frs_near_river_specs` there stops with "not an exported object from 'namespace:fresh'". So once
  move 76 lands, `knw_compare_rules()` stops at that line for every caller using that library (`scripts/0330-compare.R`,
  `scripts/0322-tune-grad-extend.R`, the `data-raw/compare_*_check.R` scripts), where today it runs. fresh is in `Suggests`, and the
  only check in the function is `requireNamespace("fresh")`, which passes on 0.61.2, so the raised floor does not explain the
  stop. The text also gives fresh 0.67.0's break with older link as the reason to leave the shared library alone, which reads as if no
  version suits both. Several do: `.frs_habitat_models()`, the internal those link releases take, is present at fresh 0.62.0 and
  0.66.0 (read at both tags) and gone only at 0.67.0. State in both places that after the merge the shared library needs fresh 0.62.0 to
  0.66.0, or 0.67.0 with link 0.115.1 or later, and who does that (the move reports it, since it changes a machine).
  - **Rule:** none

## Checked and holding

- #537: in a scratch clone, the whole `token()` run is one 137-character string on lines 28, 46 and 64; with it in `ALLOWED`, `tree`
  exits 0, and a made-up reference on another line is reported and exits 1. PR #536 added the file.
- #531: `frs_near_river_specs()` is exported at 0.62.0 and 0.67.0 and not at 0.61.2, with the internal's arguments;
  `.frs_run_connectivity()` only passes its seven arguments on at 0.60.0 and 0.67.0. Run on fresh 0.67.0 in a scratch library, the
  internal and the export are `identical()` for every species under `"cw"` and `"mad"`, on link's `default` rules at the comparison's
  commit and at link 0.117.0; only chinook has a pair, as findings.md says. Lines 162, 587, 215 and 88 are as named. The
  range of link releases that break is as fresh's news and link's tags have it. `compare_fresh_check.R` itself was not rerun.
- #530: 3,472 words, and `research/database_builds.md` 2,960 (40 under), by the research-file check; the same six files flagged. The four
  longest sections and the four files citing the two headings are as listed.
- Batch 46: `scripts/0325-publish.R` line 53 and its use on every threshold and grade row; `0299` takes only v2 and v3 and reads one
  folder; the Touches lines in the file and in #491 agree. The rest of #491's earlier body is kept, moved or restated.
- The edit script, run on `main`'s file, gives the committed file byte for byte.
- Issue and PR states, dates and closing references; 55 open issues against the frozen set; #70's row for #322 parses and
  reads as waiting on #530, with #320 next.
- Private text: the six changed files and eight issue bodies searched for home paths, host names, private repository names,
  credential references and client slugs, and nothing found.
