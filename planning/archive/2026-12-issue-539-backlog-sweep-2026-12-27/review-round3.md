## Checklist read

- code-check-python.md: in full (11 headings).
- code-check.md: the prose of all 14 H3 under "## Mechanisms" (table rows skipped), "Documentation Staleness", "Secrets in
  Committed Files", "Gitleaks pre-commit hook". 22 of the 39 H3 not read.
- code-check-r.md: "`load_all()` refuses an installed dependency below the `Imports:` floor…", "A `pkg::` call in a test passes
  `devtools::test()`…", "A `data-raw/` script must load the source tree…" (in part), "Tests that silently do not run",
  "`expect_false(identical(x, y))` cannot fail…", "Two repos pinning the same remote…" (in part). 133 of 139 not read.
- code-check-shell.md: "A failed `git fetch` leaves the comparison…". 77 of 78 not read.
- code-check-spatial.md: none of its 103; the diff uses no spatial tool.

index, diff and changed files read from file

## Findings

The mechanism behind the earlier rounds' findings: an instruction was checked against the tree as it stands today, and not
against the tree the instruction itself produces, nor by asking what result would make its proof fail. Each instruction in batches 94,
95, 96 and 46 and the seven issue bodies was walked with those two questions. It reaches two more places.

- **[severity: fragile]** planning/backlog.md:1200-1202 and batch 46's Touches line (source in planning/active/backlog_edits.py:88-90
  and the Touches edit; the same text in #491, and the last checkbox of #491's "The FDIS build it reads") — the batch says its Touches
  line gains the files the steps edit, among them "the lines that say the published one predates" the haul correction. The
  list was taken from the four files #491 names and not from the tree. Two more files say it, both in error messages that tell the user what to
  run, and neither is in #491's list or on the Touches line:
  - `scripts/0230-fdis-load.R:176` tells whoever has restored the published build to add `catch.rds` with `HAULS=recorded
    PLACE=FALSE`, with no condition. Line 631 says "A build from before #499, the published one among them, needs HAULS=recorded".
  - `data-raw/fdis_downstream_end_check.R:70` (and its run note, lines 20 to 23), a check run on the published build, gives the same
    command.

  Once the corrected build is the published one, following line 176 loads the hauls unjoined beside a `sites.rds` that holds them
  joined. The `PLACE=FALSE` check then refuses, and its message sends the user back to `HAULS=recorded`: the two messages
  loop, and neither names the setting that works (the default). `scripts/README.md:455` and `:488` say the same and are on the Touches line, but
  #491's checkbox does not name that file. Add the two scripts to batch 46's Touches line, here, in the edit script and in #491, and
  name them and `scripts/README.md` in the checkbox.
  - **Rule:** code-check.md "Documentation Staleness" ; code-check.md "A guard's scope, escape hatches, and remedies"
- **[severity: fragile]** planning/backlog.md:2245-2247 (batch 95's first proof, its source in planning/active/backlog_edits.py:136, and
  the second checkbox of #531; this batch was changed in rounds 1 and 2, though not in this sentence) — the proof that the near-river
  pairs "are `identical()` from the internal and the export, compared once and logged" cannot fail. In every fresh that has both (read at
  0.62.0, 0.66.0 and 0.67.0) the export checks `models` and then returns `.frs_near_river_specs(params, species, models)`, as findings.md
  itself says ("calls the internal"). For `"cw"` and `"mad"` the comparison is one function against itself, and it never runs
  `knw_compare_rules()`. The other proof does not cover what it leaves open: at the link commit `data-raw/compare_fresh_check.R` reads by default
  (the tracked table's `config_sha`), all 188 groups in `parameters_habitat_method.csv` are on `cw`, its default VICT and LKEL
  included, so its km never use the `"mad"` pair. A log of the comparison would read as evidence for `"mad"` that nobody has. Say that
  the two are equal by construction, drop the logged comparison, and let the pinned test carry it: the values for both models (they
  differ, channel width 15 against discharge 3, each within 1,000 m), so a wrong or swapped model fails.
  `compare_fresh_check.R` stays as the proof for the connectivity call and the `"cw"` pair.
  - **Rule:** code-check.md "Verification that reads its own output"

## Checked and holding

- Batch 94 and #537: a whole-run allowance hides the three lines and no shorter reference, and allowing the matched scheme alone would
  hide the made-up reference, so the proof as now written can fail. The script skips itself in the scan, and with the 137-character
  run added to it, gitleaks 8.30.1 on this repo's configuration finds nothing, so the pre-commit hook will not stop the commit.
- Batch 95, the rest: the seven arguments passed on at 0.67.0, the export's first release (0.59.0 by fresh's news), the breaking range of
  link releases, fresh's open issue and what it waits on. fresh's releases from 0.61.3 to 0.67.0 were read for a change that would stop the
  comparison's calls or move its km, and none was found: its habitat copy carries no route measures, so it is matched on `id_segment` as
  before, the overlay is given its `bridge`, and the near-river predicate keeps its text by default. Naming the
  export in `CLAUDE.md`'s stage list is true of link from 0.115.1, which calls it. `R_LIBS` puts a scratch library first when run
  from this repo.
- Batch 96 and #530: the two cited headings are the only ones other files name. Of the open issues that mention the file, only #322 and
  move 65 add to it (#51 cites it, #329 is another file, #70 is the umbrella). The sentence it keeps is at line 180.
- Batch 46: every paragraph and the Touches line are in #491's live body; the eight files are as counted. #322, #70 and #303 agree with
  the file on the order and on #520.
- The edit script, run on `main`'s file, gives the committed file byte for byte with 10 edits, and refuses a second run.
- The record of the pass: 55 open issues; the closing dates and reasons of #302, #482, #520, #521, #527 and #529 and their pull requests;
  #520 closed two minutes before the last pass merged; #531 edited at 03:06 UTC; round 1's one finding and round 2's two, each fixed in
  the file, the script and the issue body.
- `public_sweep.py tree` reports only the three known lines, and `commits` nothing. The diff and nine issue bodies were searched for home
  paths, host names, database settings, credential references, private repository names and client slugs, and nothing was found.
- Not checked: `data-raw/compare_fresh_check.R` was not run on fresh 0.62.0 or later, since it writes scratch schemas to the database.
