## Checklist read

- code-check-python.md: in full (11 headings).
- code-check.md: the prose of all 14 H3 under "## Mechanisms" (table rows and evidence blocks skipped), "Documentation Staleness",
  "Gitleaks pre-commit hook", "An assertion that matches an interpolated value cannot see the claim around it". 22 of the 39 H3 not read.
- code-check-r.md: "Tests that silently do not run", "A `pkg::` call in a test passes `devtools::test()`…", "`load_all()` refuses an
  installed dependency below the `Imports:` floor…". 136 of 139 not read.
- code-check-shell.md and code-check-spatial.md: their headings in the index only; no section names a shape this diff uses.

index, diff and changed files read from file

## Clean

No issues found. Nothing is wrong inside an earlier round's fix.

What was run, and not only read:

- **The set.** Every row is in its source today. Compared by script with the added lines of `planning/backlog.md` and the seven live bodies, five
  sentences the pass wrote, or left under a changed neighbour, are missing from it. All five hold:
  - "The move is its own umbrella: one issue, no umbrella filed." (batches 94, 95 and 96; one issue in each, and #537, #531 and #530 say the same);
  - batch 94's Touches line, `data-raw/public_sweep.py` (the only file its fix changes);
  - #531's "Nothing planned in fresh removes either.", kept from the older body while the sentence before it went from three calls to two: no
    open issue of fresh names `.frs_run_connectivity` or `.frs_near_river_walk_sql`.

  The other uncovered text of the seven bodies is a heading, a table frame or older than this pass (compared with each body's last
  revision before it).
- **Batch 94, on the tree it produces.** In a scratch clone, with the 137-character run allowed for `.gitleaks.toml`, `tree` exits 0. A made-up
  reference on a new line of that file makes it exit 1 on that line alone.
- **Batch 95, on the tree it produces.** fresh 0.67.0 was installed in a scratch library and picked up through `R_LIBS`. Chinook's rules and its
  one row of `parameters_habitat_thresholds.csv` give channel width 15 under `"cw"` and discharge 3 under `"mad"`, each within
  1,000 m, at the link commit the check reads and at link's current `main`. The published build's LKEL group was then taken through the
  predicate, the overlay and `frs_habitat_connect()` in session-only temporary tables: `default` comes to 200.2542 km, the tracked
  value. With the walk's rows removed it is 199.4828 km, so the check's km do depend on the `"cw"` pair and that proof can fail. LKEL
  alone carries this: VICT's km, before the overlay and connectivity, are the same without the walk. Both are in the check's default groups.
- **Not run:** `data-raw/compare_fresh_check.R` itself, which writes scratch schemas, and any test of the helper, which does not exist yet.

## Verdicts

`B` is `planning/backlog.md`. "Older text" was confirmed on `origin/main` at 6eabbd30.

| rows | verdict | source read |
|---|---|---|
| 1 | held | 55 open issues listed from GitHub; #530, #531 and #537 have 0 comments; `origin/main` is 6eabbd30 |
| 2 | held | ran `python3 -I data-raw/public_sweep.py tree`: exit 1, `.gitleaks.toml` lines 28, 46 and 64 |
| 3 | held | `R/compare_rules.R:162` and `:587`; fresh v0.67.0 `NAMESPACE` exports both functions; the research-file check: 3,472 words, limit 3,000 |
| 4 | held | #520 closed 2026-12-26 00:10 UTC as not planned, its comment says on the owner's word; PR #532 merged 00:12 UTC |
| 5 | held | #429 and #162 open; link's backlog move 17 waits on the operator's word; B's move 11 row; the database holding run `20261102_203300-60ab009d` returns no `discharge.wet_load`; no pull request open; the search returns fresh's one issue |
| 6 | held | the research-file check run: six FLAG lines, the files named; #426 to #429, #329 and #530 open |
| 7 | held | #539; B's three new rows; no closure in the diff |
| 8 | held | B's batch 46 members line: four issues; #162 open; link's builds not run |
| 9 | held | #537; one member; `lanes` prints no clash for it |
| 10 | held | #531; one member; no clash (it and move 65 both edit `CLAUDE.md`, which the check passes as an index file) |
| 11-12 | held | #530; one member; its clash with move 65 is a clash and not a wait |
| 13 | held | no Touches line of an open move names the two #320 files; PR #364 (#266) and PR #460 (#431) merged; #530 open |
| 14 | held | four members named, count 4; the gate is the older cell's text |
| 15-16 | held | #537; the hits are on `main` since PR #536, so on every branch cut since |
| 17-18 | held | #531; fresh v0.67.0's news keeps the internal, and fresh's open issue waits on #531 |
| 19-20 | held | #266 and #431 are the two earlier folds, both closed as completed |
| 21, 123 | held | link v0.116.0 `wsg_species_presence_overlay.csv` has the Nazko coho row, v0.115.3 has not; `0310` reads the installed link; the two texts agree |
| 22-23, 127-128 | held | #491's body, "The FDIS build it reads", three open checkboxes; the two texts agree |
| 24, 129 | held | `scripts/0325-publish.R:53`; the texts agree |
| 25, 130 | held | `scripts/0230-fdis-load.R:176` and `:631`, `data-raw/fdis_downstream_end_check.R:70`; `scripts/0240-fdis-evidence.R`'s four messages are conditional and stay true. Inside round 3's fix, and right |
| 26, 131 | held | ran the search: the five files, and `R/archive.R`, `scripts/0336-archive.R`, `NEWS.md` and `CLAUDE.md:93`, which stay true |
| 27, 132 | held | move 65's row waits on neither move; the texts agree |
| 28, 133 | held | the two lists agree; eleven files added; each file named in rows 22 to 26 is on it |
| 29 | held | #520 closed the day after the 2026-12-25 pass; not on batch 46's members line |
| 30-32 | no claim | heading and carrier line |
| 33-34 | held | #537 created 2026-12-26 19:52 UTC, PR #535 merged 19:30; PR #536 added the file; the mode run |
| 35-36 | held | `.gitleaks.toml:28`, `:46` and `:64`: one allow pattern, no value |
| 37 | held | `ALLOWED` in `data-raw/public_sweep.py` maps a file to its texts; done in a clone, exit 0 |
| 38 | held | ran `token()`: one distinct run, 137 characters; `allowed()` accepts the matched text alone, so the scheme would pass every reference in the file |
| 39 | held | done in a clone: exit 0, then exit 1 with the reference added. Inside round 2's fix, and right |
| 40 | held | the file is copied out of a sibling repository by a script; the source copy there holds the same run today |
| 41-44 | no claim | member, heading and carrier line |
| 45-47 | held | #531 created 2026-12-25; `R/compare_rules.R:162`; fresh v0.67.0's news and its open issue |
| 48 | held | fresh v0.61.3 has no such export, v0.62.0 has; arguments `params, species, models`; `DESCRIPTION` says 0.54.0 now |
| 49 | held | #531's body before the pass |
| 50 | held | the internal's body at v0.60.0, v0.61.2, v0.62.0, v0.66.0 and v0.67.0; the call's names are all formals of the export; `R/compare_rules.R:11`, `CLAUDE.md:721` and `research/database_builds.md:170` name the internal, and no other live file but the frozen script does |
| 51 | held | `scripts/0298-ch-rule-compare.R:215`; `data-raw/walk_bank_check.R:88`; no such export at v0.67.0 |
| 52 | no claim | "Proof:" |
| 53 | held | `scripts/logs/habitat/20261220_compare_fresh_check.txt` (0.1 min, fresh 0.61.2, all differences 0); the `"cw"` pair measured above |
| 54 | held | `parameters_habitat_method.csv` at the check's link commit: 188 groups, all `cw`; the fixture run above gives 15 and 3, so a swapped model fails. Inside round 3's fix, and right |
| 55 | held | link's `rules.yaml` carries only `near_river: false` lines for chinook; the pair is in its thresholds row. Inside round 4's fix, and right |
| 56 | held | fresh v0.67.0 `.frs_rule_near_river()`: a rule's own mapping wins, whatever the model |
| 57 | held | the export's body at v0.62.0, v0.66.0 and v0.67.0 |
| 58 | held | fresh's open issue: the wait ends when this repo's default branch calls the export |
| 59 | held | fresh v0.67.0's news; link v0.55.0, v0.56.0, v0.115.0 and v0.115.1 read; link 0.78.1 is installed here; `R_LIBS` used |
| 60 | held | `DESCRIPTION` Suggests; `R/compare_rules.R:127` tests only that fresh is installed |
| 61 | held | the internals link takes at v0.114.0 and v0.115.0 are present in fresh v0.62.0 and v0.66.0; link v0.115.1 calls the exports. Inside round 1's fix, and right |
| 62 | held | the check reads `research/database_builds.md` at 2,960 words; line 170 names 0.42.0; `NAMESPACE` has the export at v0.59.0 and not at v0.58.0. Inside round 2's fix, and right |
| 63 | held | #101 open, its Status says parked; it adds to what `knw_compare_rules()` regenerates |
| 64 | held | move 65's row does not wait on 76 |
| 65 | no claim | member |
| 66 | held | the files rows 48 to 62 name, and the log `data-raw/compare_fresh_check.R` writes; its name takes the UTC day of the run, so the date is the planned one |
| 67-69 | no claim | heading and carrier line |
| 70-71 | held | #530 created 2026-12-25; the check; #266 and #431 (closed 2026-12-18) |
| 72 | held | an instruction; #530's body says the same |
| 73 | held | words by section: 532, 495, 435 and 403, the next 292 |
| 74-75 | held | #322 and #320 open, no branch or pull request; move 65 waiting. The open issues naming the file were listed: these two are the ones that add to it |
| 76-77 | held | an instruction; the check after the fold is what can fail |
| 78 | held | `CLAUDE.md:551`, `scripts/0230-fdis-load.R:59`, `research/discharge_resolution.md:54`, `research/habitat_thresholds_tuned.md:171`; no other live file cites a heading |
| 79 | held | `research/fdis_export.md:180` |
| 80 | no claim | member |
| 81 | held | the last fold, PR #460, changed these two |
| 82 | no claim | heading |
| 83 | held | the diff adds no single and no track member |
| 84 | held | B's gradient-track paragraph; #70's row |
| 85 | held | #520's state, reason and closing comment; #491's body has each retune issue report its picks |
| 86 | held | #302 closed 2026-12-27 00:42 UTC with PR #538 |
| 87-88 | held | #482, #521 and #529 closed 2026-12-26 19:30 UTC with PR #535 |
| 89 | held | #527 closed 2026-12-26 18:53 UTC with PR #534 |
| 90 | held | B's move 65 row |
| 91 | held | B's rows for moves 68 and 69, both ticked; PR #518 and PR #525 |
| 92 | held | matches how B says it is used |
| 93 | held | same waits as B's move 65 row; 68 and 69 ticked, the rest unmet |
| 94 | held | B's batch 46 row, last cell, same words |
| 95-122 | older text, not this pass's | each row found on `origin/main` in batch 46 and in B today; row 122 is the four members left. None is made false by this pass: rows 103 to 105 and 120 name orders already met, and row 117's installed versions of link and fresh agree with move 76's floor |
| 124-126 | older text, not this pass's | on `origin/main` in batch 46's paragraph on #520; `.tune_modelled()` is at `R/tune_score.R:222` |
| 134-136 | held | the words were in the body before the pass; `CLAUDE.md:281` gives the same upload date |
| 137-139 | held | the words were in the body before the pass, now under a heading; `scripts/README.md` lines 451 to 465 |
| 140 | held | as rows 25 and 26; `CLAUDE.md` is named in the sentence before it. Inside round 3's fix, and right |
| 141-142 | held | B's move 75 row |
| 143-145 | held | as rows 37 and 38; `CLAUDE.md` asks for a (file, text) pair |
| 146-148 | held | as row 39 |
| 149 | held | as row 40 |
| 150-152 | held | B's move 76 row and row 64 |
| 153 | held | as rows 45 to 48; `getFromNamespace()` is on line 162 |
| 154-157 | held | as rows 54 to 56 |
| 158 | held | as rows 57 and 58 |
| 159-161 | held | `R/compare_rules.R:587`; as rows 50 and 62 |
| 162-163 | held | as rows 53 and 54 |
| 164 | held | as row 59 |
| 165-166 | held | as rows 60 and 61 |
| 167-168 | held | as row 51, both line numbers read; a search of the tree finds no fifth call |
| 169 | held | as row 58 |
| 170 | held | as row 63 |
| 171-172 | held | B's move 77 row |
| 173 | held | as row 78 |
| 174 | held | as rows 74 to 77 |
| 175 | held | as row 79 |
| 176-177 | held | #322's second task adds a block to the file; move 65's Touches line names it |
| 178 | held | #322's title and tasks; the track reader takes "#530 merged" and answers that it waits |
| 179-180 | held | as rows 21, 85 and 124 |
| 181 | no claim | heading |
| 182 | held | the first build commit is 03:10 UTC; `origin/main` has not moved since the park; the clock time itself has no other record |
| 183-184 | held | 55 open; #531's revision of 03:06:53 UTC adds fresh's open issue |
| 185 | held | rows 3, 5 and 6 read again |
| 186 | held | 10 edits; run on `main`'s file the script gives the committed file byte for byte and refuses a second run |
| 187 | held | the lane check on both files: one clash `main` lacks, 65 and 77, and no `UNKNOWN`; the coverage check leaves only #539, this pass's own issue, which the plan counts as the 55th |
| 188-189 | held | seven bodies carry a revision from 03:10 UTC on 2026-12-27 |
| 190 | held | as row 178 |
| 191-192 | held | `review-round1.md`: one finding, that one |
| 193-194 | held | `review-round2.md`: two findings, those two |
| 195-197 | held | `review-round3.md`: two findings, those two; three files added, eleven in all |
| 198-199 | held | `review-round4.md`: one finding; the fixture text now in B and #531 |
| 200 | held | this round |

Rows covered: 200 of 200 (counted by script).

Private text: the diff, the seven bodies and this branch's commit messages were searched for home paths, host names, database settings, credential
references, private repository names and client slugs. Nothing was found.
