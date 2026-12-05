# Review round 3 (#331)

## Checklist read

- code-check-python.md: read in full. Nothing in the diff is Python. The round reran the #56 sweep, which is Python, from a scratch worktree.
- code-check-r.md, read by heading: "Tests that silently do not run", "testthat counts an uncaught error under `error`, not `failed`", "A `skip_if_not()` skips only its own `test_that()` block", "`expect_gt()` and friends take no `info` argument", "Under `R CMD check`, tests run from a temp dir against the INSTALLED package", "`$` on a list partial-matches, so a longer sibling key answers for a missing one", "Read-back shape must match write-back shape", "CSV whitespace: `trim_ws` and `strip.white` do not do what the name suggests", "`nzchar(NA)` is TRUE — non-empty checks silently pass NA". 9 headings read; the other 133 are not used by this diff.
- code-check-shell.md, read by heading: "`git diff a..b` compares TIPS; a change on `a` shows up as the branch's", "Paths". 2 read, 76 not.
- code-check-spatial.md: no heading applies (the diff has no spatial code). 0 read, 101 not.
- code-check.md: the prose of all 14 H3s under `## Mechanisms`, plus "Documentation Staleness" and "An assertion that matches an interpolated value cannot see the claim around it". 16 read, the rest not.
- Index, diff and changed files read from file. The literature and registry CSVs were read in the repo.

## What was checked

- **Tests.** `tests/testthat/test-baselines-register.R` was run in a detached scratch worktree, with `LINK_REPO` pointing at a link checkout that holds v0.104.0 to v0.106.0. Result: 9 blocks, 0 failed, 0 errors, 0 skipped.
- **The register against link.** link's `default` CH row is identical at v0.104.0, v0.105.0, v0.106.0 and 193cb8aa (the commit the DEV run read). `configs/bcfishpass` holds the same six values.
- **Every number the branch states in more than one place, against the data now.** The places: `habitat_literature.md`, `baseline_anchoring.md`, the register notes, NEWS, CLAUDE.md, link#588, and the #331 and #139 bodies. All agree with the data:
  - 25.7/27.4, 7.6/17.7, 24.8/26.9 and 6.5/17.5: `20261205_baseline_repick-CH_rear.csv`.
  - 238.3/95.0, 199/85 and 213.4/84.2: `data/tune/CH_rear_tune.csv`.
  - The 1.96 SE picks.
  - 102 region rules, MAD 0.1 to 1 with 16 at 0.5, gradient 0.07 to 0.30, all with an exception.
  - 0.935, 0.184 and 0.752 for `default`; 0.761 level with it; 0.775 better; level up to 11 %: `ch_spawn_scores.csv`, common stream lines.
  - 0.14 to 0.61: `data/ch_mad_use.csv`.
  - 42 rows cited or named. A count from the register gives 42, which happens to equal the 42 corrected rows.
  - 42 evidence and 12 registry rows changed (diff numstat).
  - Both 0280 runs give the same status counts (1,304 rows; 117 registry quotes).
- **Rows cited in the register against their quotes.** Checked: 12, 23, 28, 42, 46, 47, 52, 53 and 58. Checked against the PDF text: Woll 2015 p. 35 (stream-type), Partridge & Platts pp. 4 and 6, Montgomery Table 2, Gregersen pp. 25 and A-3, and Porter's ecoregion. Every Woll 2015 chinook row (40, 41, 412-419, 436) is now `stream_type`. No Woll row still says Appendix A, except row 412's note, which explains the mislabel.
- **Copies of corrected facts elsewhere.** Grepped `research/`, `vignettes/`, `R/`, `data-raw/`, `inst/method/` and README for Porter/Thompson, Appendix A, Tabor, SONCC and the Partridge widths. What remains restates the corrected fact truly:
  - `rainbow_rearing_tuned.md` calls Porter's model "for the Thompson EDU", which is where it is applied.
  - `bull_trout_tuned.md` calls it "the Thompson HSI".
- **Public-repo sweep.** Ran the #56 `public_sweep.py tree` on HEAD and on the merge-base, each in a scratch worktree (finding 2).

## Findings

- **[severity: bug]** research/habitat_literature.md:113-118 ("What it shows"). The first sentence of the paragraph after the table, and the conditional at the end of the next paragraph, state a reason the data contradicts.
  - The first says: "The published pick does not move: it is the best rule, so no start can move it."
  - The second says: "while the tuning's starts carry no exception and a gradient under 7 %, a baseline for size alone cannot steer the published rule".
  - The pick is the region rule with the fewest departures from the start (`R/tune_anchor.R`, `knw_tune_grid()` departures). Being the best rule does not protect a pick from a start that sits nearer another region rule. The same table shows this: the flow start carries no exception and a gradient under 7 %, yet a size-only change to it (0.28 to 0.5) moves its pick. Neither the old pick nor the new one is the best: `mad>=0.5|g<=0.09|Q3@D1000`, 7.6 behind.
  - The width start's pick is the best for a narrower reason. Every region rule is a MAD rule with an exception and a gradient of at least 7 %, so from a width rule at 5.49 % every region rule is three parts away, and the tie goes to the best score.
  - So the sentence is true of today's width start and false of starts in general. In particular it is false of a MAD `default`, which link#389 plans and which link#588 itself cites as why the floors matter. From a MAD start, the 0.5 floor would steer the published pick off the best, just as it does for the flow start here.
  - Two copies of the same causal reading, "does not move (it is the best-scoring rule)", sit in NEWS.md:5 and in the link#588 "The retune" paragraph. A fix that rewrites the reason should reach them too. Under the mechanism this branch names, a fix that reaches only the first copy is how rounds 1 and 2 recurred.
  - **Rule:** code-check.md "A proxy is not the property"

- **[severity: security]** planning/active/review-round2.md:30. Round 2's finding about the home-relative path in the resume prompt restates the pattern it flagged. It is the same kind of local-path fragment, quoted in backticks.
  - The #56 sweep (`public_sweep.py tree`) holds `planning/active/` to its `local_path` class. On HEAD this line is the sweep's only `local_path` hit. On the merge-base there are none (HEAD: host 33, local_path 1, private_repo 12, project_repo 5; base: the same without the local_path).
  - It is the mechanism this branch records: the fix reached progress.md, the copy it was found in, and not the finding file's copy. The file travels into `planning/archive/` at `/planning-archive`, where the sweep no longer looks, and the repo is public.
  - Fix: refer to the path by kind only ("a home-relative path to the checkout"), as the delivery rule for review files requires.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

## Mechanism

- **Finding 2** is the recorded mechanism once more: a fix lands in the copy where the defect was found, and misses a copy the fix process itself wrote (the review file).
- **Finding 1** is a different mechanism: a general causal reason is read from one case. The width start happens to be three parts from every region rule; the prose reads that as "being the best protects the pick".
- **Enumeration of the "best, so unmoved" reading:** habitat_literature.md:113 and :117-118 (stated as a general rule); NEWS.md:5 and link#588 (as a parenthetical cause). `baseline_anchoring.md` (new section) states it correctly ("so the width start chooses nothing"), as do the #331 Outcome and #139 row (no reason given).
- **Copies of the corrected literature facts:** none stale outside planning history (see "What was checked").

