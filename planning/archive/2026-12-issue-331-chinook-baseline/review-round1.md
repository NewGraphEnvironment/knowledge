# Code-check round 1 (#331, branch diff against 2dfe4d75)

## Checklist read

- code-check-python.md: read in full.
- code-check-r.md, by heading: "Tests that silently do not run", "testthat counts an uncaught error under `error`, not `failed`", "A `skip_if_not()` skips only its own `test_that()` block", "Under `R CMD check`, tests run from a temp dir against the INSTALLED package", "`expect_message(expr, regexp)` checks only the FIRST condition…", "Inside a dplyr verb, a column named like a local variable wins", "`strsplit()` drops a trailing empty field…", "`nzchar(NA)` is TRUE…", "CSV whitespace…", "Read-back shape must match write-back shape" (10 read; the other ~150 headings not read: no tool or shape they name is in this diff).
- code-check-shell.md, code-check-spatial.md: no heading names a tool or shape this diff uses (testthat, CSV rows, Markdown prose); 0 read.
- code-check.md: the prose of every H3 under `## Mechanisms` (table rows skipped), and "Documentation Staleness" from the rules that stand alone.
- Index, diff and changed files read from file.

## Verified and found to hold (no finding)

- The 38 changed rows of `data/literature_evidence.csv` (12, 23, 28, 40-44, 46, 47, 52, 53, 57, 58, 117, 120, 237, 239, 412-419, 436, 468-478) and the 3 changed rows of `data/ip_model_registry.csv` match the NEWS count. Both files still parse through `knw_literature_read()` and `knw_ip_read()`. `test-literature.R`, `test-settings-register.R` and `test-baselines-register.R` pass in a scratch worktree, the last with `LINK_REPO` set to a link checkout. `0280`'s model-link check (model_id x species x stage x form) has no unregistered or unread key after the Woll `stream_type` recoding. The 2026-12-05 verify logs show 1,237 PDF rows, 7 abstract rows and 60 `none` rows, all verified.
- Each of the 42 rows the six CH register rows cite or name exists and says what the register note and the `habitat_literature.md` table claim (species, stage, parameter, value, region).
- link `default` and `bcfishpass` at v0.106.0 (and at 193cb8aa, which the tune ran on) hold CH 0.0449 / 4 / 0.46 / 0.0549 / 1.5 / 0.28, with near-river 3 m³/s within 1000 m.
- Every retune number in both research sections matches the committed logs and `data/tune/CH_rear_tune.csv`. That covers 25.7 (SE 27.4) and 24.8 (26.9) before, 7.6 (17.7) and 6.5 (17.5) after; 238.3 (95.0), 199 (85) and 213.4 (84.2); the 1.96-SE picks; the 102 region rules, all MAD, floors 0.1-1 with 16 at 0.5, gradients 7-30 %, all with an exception; and control and proposed scores identical.
- Spawning numbers (0.935, 0.184, 0.752, 0.761, 0.775, "level up to 11 %") match `ch_spawn_scores.csv` (common, stream, lines_all). The 0.14-0.61 figure matches `data/ch_mad_use.csv`.
- Montgomery row 28's note (14 of the 15 %, 100 % under 3 %), Gregersen rows 46-47 (3.54 %, Tabor and Moore 2018), Porter's Interior Freshwater Ecoregion fit (pp. 15-16) and its "equal or higher" reading, Cooney and Holzer's 3.6 m wetted / 3.8 m bankfull (steelhead), and Woll 2015's stream-type statement were checked against the extracted PDF texts.
- No host, home path, port, login or private repo name in the added lines or the new logs.

## Findings

- **[severity: bug]** data/literature_evidence.csv data row 52 (file line 53), `note`: the corrected note says chinook were in 12 of 23 tributaries, "in most only the lowest 400 m (p. 4)". The source does not support "most". Page 4 says 58 % of the juveniles were within 400 m, and it names five creeks (Tyndall, Trail, Dollar, Blackmare, Fitsum) where chinook were found only in the first 400 m. Table 2 (p. 5) confirms 100 % in the first quarter mile for those five only. Bear, Cabin, Curtis, Lodgepole, Buckhorn and Lick have fish beyond it, and three streams have fish past 1.6 km. That is 5 of the 11 tabled streams (12 with chinook), not most. This is the error of meaning around a true quote that CLAUDE.md's drafting section warns of: the gate checks words, not meaning. Fix: "in five of them only the lowest 400 m, and 58 % of all juveniles within it (p. 4)".
  - **Rule:** code-check.md "A proxy is not the property"

- **[severity: bug]** data/literature_evidence.csv data row 120 (file line 121), `note`: "Agrawal's chinook ESU is California Coastal, Cape Blanco, OR to Monterey Bay, CA" gives the ESU a range the source gives to the report's study area. Agrawal et al. (p. 1 and its footnote) say the report covers "coastal watersheds between Cape Blanco, Oregon, and Monterey Bay, California", and separately list California Coastal Chinook among the NCCC TRT's ESUs. The source states no bounds for the chinook ESU, and that ESU does not reach Oregon. Fix: "Agrawal's chinook ESU is California Coastal; the report covers Cape Blanco, OR to Monterey Bay, CA".
  - **Rule:** code-check.md "A proxy is not the property"

- **[severity: bug]** research/baseline_anchoring.md, new chinook section, sentence "Every start stays far outside the region (…), because every region rule carries a near-river exception and no start does". The causal claim is incomplete, and the tune table contradicts it as the only reason. No rule at gradient 0.0549 is in the region, even with the exception: the best, `mad>=1|g<=0.0549|Q3@D1000`, is 55.5 behind with SE 43.8. Every region rule's gradient is 7 % or more, against the starts' 5.49 %, so the starts are outside on gradient as well as on the exception (and, for the width start, the size variable). `habitat_literature.md`'s version names the 7-30 % gradients in the same sentence, so only this file's "because" is wrong. Fix: name both, e.g. "because every region rule carries a near-river exception and a gradient of 7 % or more, and no start does".
  - **Rule:** none

- **[severity: bug]** research/habitat_literature.md, "What this is not": "link decides the 0.5 m³/s floor (the proposal is filed in link)" states a filing that has not happened. `planning/active/task_plan.md` Phase 4's box "file the proposal in link as an issue" is unticked. A search of link's issues finds no chinook `rear_mad_min` or 0.5 proposal. Either file it before the PR merges and name it, or write it as planned ("the proposal goes to link").
  - **Rule:** none

- **[severity: fragile]** Untouched files still state facts this branch corrected, so the research tree now contradicts the evidence table.
  - research/chinook_rearing_tuned.md:25 and research/coho_rearing_tuned.md:22 say Porter et al. (2008) work "from FDIS catch in the Thompson". Rows 42-44 and 468-478 now say the CART was fitted on the Interior Freshwater Ecoregion's FDIS data, "not the Thompson's alone".
  - research/chinook_rearing_tuned.md:28-29 says "Gregersen (2019) finds it on non-natal streams under 2 %, to 3.5 % (rows 46–47)". Row 47 is now Tabor and Moore's central tendency in Lake Washington tributaries, and row 46 is the steepest reach sampled, not a limit.
  - The `porter2008` rows of `data/ip_model_registry.csv` keep region "Thompson EDU, BC interior" while their linked evidence rows now say "Interior Freshwater Ecoregion, BC". This is defensible if the registry's region is where the model applies, but nothing says so.
  - Row 412's note now says the flow regression is in "Appendix B p. 8". The three CH `woll2015` registry rows edited on this branch, and rows 419 and 436, still say "Appendix A" for the same appendix. The PDF labels the habitat-mapping appendix B, and the main text calls it A.

  The planning convention is to grep `research/` for the sentence when the source of a fact changes. Fix the prose, or say in each place which reading holds.
  - **Rule:** none

- **[severity: fragile]** scripts/logs/habitat/20261205_tune_anchor_check-ch-control.txt line 1 names the run's code as "knowledge 94986a94". That commit is not an ancestor of HEAD and no local or remote branch contains it: it is the pre-amend version of a1bc9016. The other 20261205 logs name 1ce28254, which is on the branch. A committed provenance stamp naming an unreachable commit cannot be resolved once git collects it. The code trees are the same (94986a94 and a1bc9016 differ only in logs and findings.md), so the measurement stands, but the stamp points nowhere. Fix: rerun the control anchor check at a branch commit, or name the branch commit and say the tree is identical.
  - **Rule:** code-check.md "Written data outlives the fix"
