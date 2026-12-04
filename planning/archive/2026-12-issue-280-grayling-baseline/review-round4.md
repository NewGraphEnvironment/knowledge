# Code-check round 4 (#280), branch 280-grayling-propose-link-s-default-from-the at 7811b24b, against round 3 (20f5df5d)

## Checklist read

- code-check.md: "A guard that fails toward pass" (in full), plus the index lines for "Restore the bug and prove the
  guard fires", "Zero-length, empty, and unset are three different things" and "Written data outlives the fix" (their
  text as round 3 applied it).
- code-check-r.md: index lines for "A `skip_if_not()` skips only its own `test_that()` block", "testthat counts an
  uncaught error under `error`, not `failed`", "`system2(stdout = TRUE)` warns on a non-zero exit instead of raising"
  and "A `pkg::` call in a test passes `devtools::test()` and fails `R CMD check` if `pkg` is undeclared". The other
  headings were not read.
- code-check-shell.md, code-check-python.md, code-check-spatial.md: not read. The changes hold no shell, Python or
  spatial code.

## Round 3's fixes

Every probe ran in a detached worktree of HEAD under /tmp, with the link checkout given by an absolute `LINK_REPO`,
`NOT_CRAN=true`, and results read from `as.data.frame(testthat::test_file(...))` (`failed`, `skipped` and `error`
read separately).

1. **The test skipped every row's value check when any one tag was absent** — fixed by 59a48753
   (test-baselines-register.R:36-40, R/baselines_register.R:23-24). Probes:
   - The register as committed: all 6 blocks pass (block 3: 1 passed, not skipped).
   - Round 3's mutation (`rear_mad_min` set to 0.5, `spawn_mad_min`'s version set to `0.10.4`): block 3 reports
     `failed 1, skipped TRUE`. The failure from the wrong value on a row whose tag resolves is recorded, and the
     `skip()` after it does not hide it. Before the fix this was `failed 0, skipped TRUE`.
   - `git rev-parse --verify --quiet` exit status: 1 for an absent tag in a real repository; 128 for a directory that
     is not a repository; 127 from `system2()` for a missing command. `.knw_link_default_at()` returns NULL only for 1
     and stops for the others.
   - A copy of link's `configs/default` with no `.git`, given as `LINK_REPO` (so `has_link` is TRUE): blocks 3 and 6
     now **error** where they used to skip.
   - The new `expect_error(.knw_link_default_at(withr::local_tempdir(), ...), "git could not read")` passes. `withr`
     is in Suggests, as other tests already use it.
   - No defect introduced. The unconditional sentences round 3 named (CLAUDE.md:64, NEWS, grayling_habitat.md:88-89:
     "holds each row with a version") are now true of every row whose tag the checkout holds. A row whose tag is
     absent is reported as a skip that names the tag, so it no longer passes silently.
2. **link#580's evidence links pin 45009ad3** — the planned edit fixes this: it re-points both links at the branch's
   final commit and adds a line saying they were re-pointed. The live body is still identical to the local copy
   (compared with `gh issue view`), so the edit is still owed. Order matters ("Written data outlives the fix"): make it
   after the last commit that touches `research/grayling_habitat.md` or `inst/method/baselines.csv`. At 7811b24b both
   files hold every round-3 fix.
3. **"No source gives a MAD" (rows 1278, 1279)** — fixed: "No source gives a MAD limit" in baselines.csv row 3 and in
   grayling_habitat.md:83. Holds over every GR `*_mad_min` row of `data/literature_evidence.csv`:
   - 1223-1228: spawning flows, each noted not MAD, or no value.
   - 1229, 1230: discharge through the sampled area at sampling.
   - 1276, 1277, 1280, 1281: noted not MAD.
   - 1278, 1279: a river's mean daily flow where fry were caught, not a limit.
   It now agrees with lines 35 and 282 and with link#580 line 22. The register's md5 moved to 14534ba3, and the
   regenerated logs name it (below).
4. **link#580 "the capture records find grayling to 5.49 %"** — the planned edit ("the grayling catch rate in the
   capture records holds to 5.49 %") holds (`gr_use` gr_caught by gradient; G7 and L7 of round 3). No new claim.
5. **baseline_anchoring.md:116 "retuned ... from each saved table"** — fixed: "Retuned from it on the published run's
   evidence (…DEV), and picked again from each saved table (…)". The repick log covers both saved tables (`minimal`
   and `published_92`). "Every row of the table above stands" holds against the repick CSV:
   - #92's: `width>=2|g<=0.0549|none` 5.66/10.38; flow `mad>=0.021|g<=0.0549|none` 11.61/13.90; size+exception
     both times.
   - minimal: `width>=1.5|g<=0.0549|none` 9.34/10.94; flow `width>=2|g<=0.0549|none` 3.92/5.25; size+exception,
     then exception.
6. **(nit) "These are `default`'s width-based floors"** — the planned edit ("These are `default`'s thresholds") holds:
   the table above it is `default`'s six GR values at v0.104.0, and the next sentence sets `default_tuned`'s MAD minima
   apart (link#343).

**`tune_table_compare.R`'s new refusals** (probed on two 2-rule tables):
- A column NA in every row of both tables gives `DIFFERENT: se_diff is empty in both tables`.
- A pick column with no TRUE in either table gives `recommended names no rule in either table`.
- The script stops after writing its log in both cases.
- `PICKS=` blank still compares no picks and logs "none" (`strsplit("", ",")[[1]]` is `character(0)`).

The two committed compare logs carry a populated column and a named pick on every check, so the new refusals do not
change their verdict. The run after 59a48753 rewrote both files with identical content (their mtimes moved, git shows
no diff), and they still read "the same".

## Clean

No finding. Round 3's six findings are fixed, four by 59a48753 and two by the planned link#580 edits, which are still
to be made after the last edit to the two linked files. The probes found no defect in any fix.

## Enumeration

### Every sentence changed in 59a48753 and in the planned link#580 edits

| # | where | sentence | verdict | source |
|---|---|---|---|---|
| 1 | R/baselines_register.R:17-18 | "NULL where the tag is absent (`rev-parse --verify --quiet` exits 1), and an error for any other failure (no repository, no git), which is not an absent tag" | holds | exit 1, 128 and 127 probed; code lines 23-24 |
| 2 | test-baselines-register.R:35 | "every row whose tag the checkout holds is checked; only the rows of a missing tag are skipped" | holds | mutation probe: failed 1 with skipped TRUE |
| 3 | test-baselines-register.R:38 | skip "the link checkout lacks tag(s) …" (no row checkable) | holds | `held` is empty only when every version lacks a tag |
| 4 | test-baselines-register.R:40 | skip "rows of tag(s) … not checked: not in the checkout" | holds | runs only after the expectation over `held` |
| 5 | inst/method/baselines.csv row 3 note | "No source gives a MAD limit." | holds | literature rows 1223-1230, 1276-1281 |
| 6 | research/grayling_habitat.md:83 | "no source gives a MAD limit; the low catch rate under 0.021 m³/s goes with few visits catching any fish" | holds | as 5. Second clause unchanged from round 3 (G29) |
| 7 | research/baseline_anchoring.md:116-118 | "Retuned from it on the published run's evidence (…DEV), and picked again from each saved table (…), every row of the table above stands: the same picks, the same distances and the same parts from the best." | holds | repick log and CSV (both readings), both anchor logs, compare logs |
| 8 | data-raw/tune_table_compare.R:63 | problem "%s is empty in both tables" | holds | probe |
| 9 | data-raw/tune_table_compare.R:70 | problem "%s names no rule in either table" | holds | probe |
| 10 | commit 59a48753 message | "The link test checks every row whose tag the checkout holds, and a git failure other than a missing tag stops; no source gives a MAD limit; #92's reading repicked in the anchoring note too; the table comparison refuses an empty column or pick." | holds | rows 1-9 |
| 11 | link#580 line 1 (planned) | "with rearing limited to 3.49 % where the grayling catch rate in the capture records holds to 5.49 %" | holds | `data/gr_use.csv` gr_caught by gradient; link v0.104.0 GR `rear_gradient_max` 0.0349 |
| 12 | link#580 line 24 (planned) | both links at the branch's final commit, with a line saying they were re-pointed | holds once made after the last edit to the two files | at 7811b24b both files carry every round-3 fix |
| 13 | link#580 line 28 (planned) | "These are `default`'s thresholds." | holds | table lines 11-18 = link v0.104.0 GR row |

Two observations, not findings:
- When a column is empty in both tables, `tune_table_compare.R`'s verdict says "DIFFERENT" and its `stop()` says "the
  tables differ". The tables do not differ there, but the log names the real reason.
- The DEV logs' "(same at )" with nothing after it comes from 0320:354 on main (one link SHA), not from this branch.

### Every NULL, skip or absent path in the changed code

| # | file:line | path | can it pass a check that should fail? |
|---|---|---|---|
| 1 | R/baselines_register.R:23 | NULL on `rev-parse` exit 1 only | No. In `.knw_baselines_check()` it reports "link has no tag", a failure. In the test it skips only that tag's rows, and names them |
| 2 | R/baselines_register.R:24 | stops on any other exit status (128, 127, …) | No. It fails toward fail (probed: blocks 3 and 6 error on a non-repository copy) |
| 3 | R/baselines_register.R:29-31 | `git show` failure or an empty file stops | No (unchanged) |
| 4 | R/baselines_register.R:111-113 | a NULL tag is reported per row | No |
| 5 | test-baselines-register.R:31 | `has_link` FALSE skips (CI, no checkout) | By design. Blocks 1 and 4 always run |
| 6 | test-baselines-register.R:34 | no versioned row skips | Only when the register has no versioned row, and then there is nothing to check |
| 7 | test-baselines-register.R:38 | every version lacks its tag, so skip | No row is held to a value. The skip names the tags |
| 8 | test-baselines-register.R:40 | some versions lack their tags: skip after the expectation | No. A failure on `held` is still counted (probed: failed 1) |
| 9 | test-baselines-register.R:85 | the first versioned row's tag is absent, so block 6 skips | No. Block 6 tests mutations only, never the committed register |
| 10 | test-baselines-register.R:91 | `local_tempdir()` used as a directory that is not a repository | Would fail (not pass) only if the temp directory sat inside a git work tree. Not the case on the machines probed, and CI skips the block (no link checkout) |
| 11 | tune_table_compare.R:63 | a column NA in every joined row of both tables | No. It is now a problem (probed). A 0-row join also trips "rules in A only" |
| 12 | tune_table_compare.R:70 | a pick with no TRUE in either table | No. It is now a problem (probed) |
| 13 | tune_table_compare.R:25 | `PICKS=` blank gives `character(0)`, so no picks are compared | Visible: the log says "picks compared: none" |
| 14 | tune_table_compare.R:24 | `COLS=` blank gives no column compared | Visible: the log's "Columns compared:" line is empty. Only rules and picks are compared |

### The regenerated logs

- `md5 inst/method/baselines.csv` at HEAD is `14534ba308cdbed819509b472312a8dd`.
- `20261204_baseline_repick-GR_rear.txt` line 1 and `20261204_tune_run-gr-dev-proposed.txt` line 9 name it, at
  knowledge 59a48753.
- `_tune_anchor_check-gr-proposed.txt` names 59a48753.
- Between 59a48753 and HEAD only these logs changed (7811b24b).
- File mtimes show the DEV run, repick, compare and anchor check were all rerun at 23:16 (the DEV table's mtime is
  23:16:35). They were not hand-edited.
- The proposed DEV table's md5 (06d0f4e9) is the one `_tune_table_compare-gr-proposed-vs-control.txt` names. That log
  reads "the same", with picks `width>=1.5|g<=0.0549|none` and `width>=2|g<=0.0549|none`.
- The numbers the prose cites are in the repick CSV: 14.4/11.8, 9.3/10.9 (in region), 19.3/6.7, 10.0/5.5, 5.7/10.4,
  11.6/13.9 and 3.9/5.3, with the parts (size+exception; exception on the minimal flow pick, size+exception on #92's)
  and `best_n` 2.

Side effect to note: the probe ran `git fetch --tags` in the local link checkout (refs only, no working-tree change).
