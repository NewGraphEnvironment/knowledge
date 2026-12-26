## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all 14 headings under Mechanisms (tables and evidence blocks skipped, lines cut at 600 characters), and 7 headings outside it (Do not edit files a long test run is reading; A preview flag; Documentation Staleness; An assertion that matches an interpolated value; Do not write to an artifact a human is testing on; "Public bucket" ≠ listable; An ordered dispatch). The other headings there not read.
- `code-check-r.md`: 26 of 138 headings, each to its first 30 lines with evidence blocks skipped and lines cut at 500 characters: `data-raw/` loads the source tree, database driver values, CSV whitespace, Rscript reads a script as it runs, `nzchar(NA)`, `match()`, `sprintf("%g")`, Postgres row order, read-back shape, `sort()`, `package_version()`, `tolerance`, `expect_false(identical())`, `function(...)` mocks, `system2()`, `c(name = x)`, `$` partial matching, `data.frame()` recycling, `unlist()` names, `on.exit()`, durable hashes, `identical(-0, 0)`, `ifelse()`, float formatting, `pkg::` in tests, `tryCatch(warning)`. 112 not read.
- `code-check-shell.md`: 6 of 77 headings, cut the same way (Git plumbing, `aws s3 cp`, a verification command, S3 multipart ETag, `git checkout <path>`, `git check-ignore -v`). 71 not read.
- `code-check-spatial.md`: 4 of 103 headings, cut the same way (FWA measures, FWA main flow, a coordinate stored as an attribute, FWA lookup area). 99 not read.
- index, diff and changed files read from file (the diff and changed files as the repo holds them at `8d81eb32`; the index in part, as printed headings).

## What each token covers (the ones round 1's fixes added)

| token, and where it is compared | computed from | what the guarded code reads that it does not cover |
|---|---|---|
| the curve file's md5, `.knw_review_curve()` | the whole file | nothing: the model, its reference values and levels are in it. All five files here pass |
| `code` on a `known` pass, `.knw_review_code()` | the git trees of `R/` and `inst/` at HEAD, when the check ends | untracked files in `R/`, which `load_all()` runs (finding 2); a commit made while the check runs (finding 1); the reference rates, the check script's own limits and the archive index (finding 3); installed packages |
| `set` on a `published` or `export` pass, `.knw_review_set()` | every Parquet part's sha256, from the manifest, after the files were held to it | the published grade tables and link's export the set was compared with. Neither stage reads `keys.parquet`, though it is in the token |
| `code` on a `published` or `export` pass | as above | recorded and never compared |
| `fresh_sha`, `fresh_dirty` | link's `log` and `log_recompute`, both of which have the columns at link `ec033c70` | nothing found |

## Findings

- **[severity: fragile]** data-raw/review_grade_check.R:211, scripts/0326-review-grade.R:240 — **a defect inside a round 1 fix.** `.knw_review_code()` reads HEAD when the check ends, not when it loaded the code. The clean-tree check at line 31 runs once, at the start. A commit to `R/` or `inst/` while `STAGE=known` is grading is therefore recorded as passed, though the old code is what ran, and `PUBLISH=TRUE` on the new commit is then accepted. Reproduced in a scratch worktree: after `load_all()`, a commit changing `R/grade.R` changes the token while the loaded code stays the same. `findings.md` records a file being replaced under a running check in this same work, so the case is not remote. Read the token once, right after `load_all()` and the clean-tree check, and use that value in both scripts.
  - **Rule:** code-check.md "A guard that fails toward pass"

- **[severity: fragile]** data-raw/review_grade_check.R:31, scripts/0326-review-grade.R:73 — **the first is a defect inside a round 1 fix; the second has the same gap.** The check says "a pass names the code it ran", but it runs `git status` with `--untracked-files=no`, and `load_all()` runs every `.R` file in `R/`, tracked or not. Reproduced: an untracked `R/zzz_probe.R` redefining `knw_grade()` gave no status line, replaced the function, and left the code token unchanged. A pass, or a published set, can then name a commit that does not hold the code that ran. Untracked files under `R/` and `inst/` need to count as changes; elsewhere (logs) they can stay ignored.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** R/review_grade.R:347 and :373 — **a defect inside a round 1 fix.** A `known` pass is held to `R/` and `inst/` only, so it outlives a change to the other things that stage tests: the rates in `data/tune/grade_reference.csv` and the limits in `data-raw/review_grade_check.R`. Reproduced: committing another bull trout rearing rate (0.24 for 0.2283) leaves the token unchanged, so the old pass still satisfies `.knw_review_passed()`. `STAGE=known` is the only stage that holds a rate to the published grades at five figures. `STAGE=published` lets a mean grade move by 0.1, which a rate 5 % off stays inside. The rate being a trusted tracked value is accepted; the point here is that the pass does not say which rates it was given. Adding the two files' git blobs to the token closes it.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** R/review_grade.R:336 (and :396) — **the first is a defect inside a round 1 fix; the second is older.** The message for a curve file with the wrong bytes says "restore it with PULL=TRUE scripts/0336-archive.R". That restore refuses any file already there with another md5 (`knw_archive_pull()`, `R/archive.R:713-721`: "move it aside to restore"), so the remedy fails for every file this message is about. Read from the code, not run, since a restore needs the bucket. The cost is one failed run, because the restore's own message gives the missing step. Say "move it aside, then restore it". Line 327, for a file that is not there, is right as it is.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

## Checked, with no finding

- Round 1's other fixes: the five real curve files pass `.knw_review_curve()` against the tracked archive index. The set token is the same built from the returned manifest and from its JSON, by reading. The two texts are right: `default` sizes all 188 listed groups by channel width at `ec033c70`, and the config the tuned build inherits its sizing from lists 246, all by flow. `progress.md`'s Phase 1 heading is back.
- An upload is not refused because the set was rebuilt: a subset of a data frame written by arrow in two R processes gave the same bytes, and the segments are returned in position order. This was made-up data, not the review set.
- `test-review_grade.R`, `test-grade_reference.R`, `test-grade_species.R`, `test-publish.R` and `test-receipt.R` ran at `8d81eb32`: 44 tests, none failed, errored or skipped.
- Not re-derived: the rehearsal's figures in `findings.md`, which need the database, and the count of 36 guards.
- Private text: `data-raw/public_sweep.py`'s `tree` and `commits` modes, no hits outside the generated conventions, which it lists and does not fail.
