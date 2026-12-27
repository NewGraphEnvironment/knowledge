## Checklist read

- code-check-python.md: in full (11 headings).
- code-check.md: the prose of all 14 H3 under "## Mechanisms" (table rows skipped), "Documentation Staleness", "Secrets in
  Committed Files", "Gitleaks pre-commit hook". 22 of the 39 H3 not read.
- code-check-r.md: "`load_all()` refuses an installed dependency below the `Imports:` floor…", "A `pkg::` call in a test passes
  `devtools::test()`…", "A `data-raw/` script must load the source tree…", "Two repos pinning the same remote…" (in part),
  "Reproducibility". 134 of 139 not read.
- code-check-shell.md: "`gh` CLI" (in part), "A failed `git fetch` leaves the comparison…". 76 of 78 not read.
- code-check-spatial.md: none of its 103; the diff uses no spatial tool.

index, diff and changed files read from file

## Findings

- **[severity: fragile]** planning/backlog.md:2227 (batch 94's proof, its source in planning/active/backlog_edits.py, and the second
  checkbox of #537's body) — "a made-up reference added to another line of a copy of the file still shows" cannot test the
  allowance if the copy sits beside the original. `ALLOWED` is keyed on the file's path, so a copy under any other name has no
  allowance and every match in it is reported, however wide the text allowed for `.gitleaks.toml` is. Run in a scratch clone: a
  tracked copy under another name reports its lines with no reference added, and an untracked one is not read at all
  (`tree` reads `git ls-files`), so it reports nothing. The mistake this batch warns of, allowing the matched scheme alone, would
  pass this proof. The made-up reference has to go in `.gitleaks.toml` itself, at that path, in a scratch clone or worktree. Say
  so in the batch, the edit script and #537.
  - **Rule:** code-check.md "A fixture that cannot reach the failure mode"
- **[severity: fragile]** planning/backlog.md:2243 and 2254 (batch 95, and its source in planning/active/backlog_edits.py; this batch
  was changed once before, though not in these two sentences) — it has the builder change `research/database_builds.md` where it
  names the internal, with the "sentence … swapped, not added to". That sentence (line 170) reads "fresh 0.42.0's
  `frs_near_river()`, `frs_habitat_overlay()` and `.frs_run_connectivity()`". `frs_habitat_connect()` was first exported in fresh
  0.59.0 (absent from `NAMESPACE` at 0.42.0, 0.54.0 and 0.58.0), so swapping the name alone states that fresh 0.42.0 has a function
  it does not have. The version in the sentence has to go or change with the name (the floor becomes 0.62.0). Say so in the batch.
  - **Rule:** code-check.md "Documentation Staleness"

## Checked and holding

- Batch 95's sentences added since round 1, read at ten or more of fresh's tags from 0.60.0 to 0.67.0: `frs_near_river_specs()`
  is exported from 0.62.0; `.frs_habitat_models()` is present up to 0.66.0 and gone at 0.67.0; `.frs_run_connectivity()` only passes its
  seven arguments on. link takes `.frs_habitat_models()` by name from 0.56.0 to 0.115.0 and not from 0.115.1, whose own floor is fresh
  0.62.0. The other internals those releases take are in 0.62.0 and 0.66.0. `knw_compare_rules()` checks only that fresh is installed.
  #531's body says the same.
- Batch 95's Touches: the only calls to fresh's internals are the four named; no other file outside logs and archives names them in a
  way the change makes stale. No register or page pins `R/compare_rules.R` by md5. The 2026-12-20 log has 0.1 minutes on fresh 0.61.2.
- Batch 46: every paragraph and the Touches line are in #491's live body word for word; its members, the row's count (4), the
  `## Order` row and the members table agree. The eight added files are the ones its steps edit or that state the evidence version.
- Batch 94: the allowed run is the same in each checkout here whose `.gitleaks.toml` holds this pattern. `data-raw/README.md`, `CLAUDE.md` and
  the script's own help stay true with the new pair, and no test covers the script.
- Batch 96: the two headings are the only ones cited from other files, by the four files named; no other reader of the file
  depends on a heading. No open batch but 46 and 96 touches it.
- The rest of planning/backlog.md, searched for #520, #530, #531, #537, #322, #431, moves 52 and 65: no sentence made false; the
  older ones are dated records. #322, #70, #303 and #530 agree with the file on the order.
- The plan, findings and progress against each other and the file: counts, the ten edits, the waits, the one clash.
- Private text: the diff, the commit messages and eight issue bodies searched for home paths, host names, database ports,
  credential references, private repository links and client slugs, and nothing found.
- Not checked: `data-raw/compare_fresh_check.R` was not run on fresh 0.62.0 or later.
