## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of every H3 under `## Mechanisms` (table rows skipped); also "Documentation Staleness", "A link to a repo-hosted artifact must be *tracked*, not merely present" and "\"Public bucket\" ≠ listable: GetObject vs ListBucket". The other headings under "Rules that stand alone", "Security" and "Spreadsheets and PDFs" were not read.
- code-check-shell.md: "`git diff a..b` compares TIPS; a change on `a` shows up as the branch's", "`gh` CLI", "A failed `git fetch` leaves the comparison you make next reading stale refs" and "`gh api` prints an HTTP error's body on stdout and exits 1, ignoring `--jq`". The rest were not read.
- code-check-r.md: no headings read (the diff holds no R code).
- code-check-spatial.md: no headings read (the diff holds no spatial code).
- index, diff and changed files read from file.

## Findings

- **[severity: bug]** research/fdis_export.md:244-245 — "So the yardstick is two readings at one site, on the tuning's stream branch (16,279 visits with a measured gradient)". The yardstick (the 0.90 row) was not measured on the stream branch. `scripts/logs/habitat/20261030_site_gradient_check.txt` computes it over "every visit with both" readings (9,389 pairs, all waterbody types). Only the link-segment and Atlas-line rows are the stream-branch 16,279. The original kept these as two sentences ("The yardstick is therefore two readings at one site. On the tuning's stream branch (...):"). Its table lead-in already blurred the first row's population, but the merged sentence now states the wrong scope outright, and a reader will take 0.90 and its ratio and difference figures to be stream-branch values.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** research/fdis_export.md:305-306 — This is a sentence an earlier round already changed. "A blank `n_caught` is no count or every fish seen: `n_seen` tells, bar one observation row with no total (its method)." The tracked `data/fiss_site_species.csv` has 233 units with blank `n_caught`: 88 with every fish seen (`n_seen` filled), 1 observation row with no total, and 144 with `n_seen` blank and `n_estimated` filled. Those 144 are Report 17042's withheld estimates (#391), and no blank-`n_caught` unit is outside these three groups. A reader following the sentence takes those 144 (`n_seen` blank) as presences with no count, when the form gave a total that sits in `n_estimated`. The third case is missing from the original sentence too, so the compression did not introduce it.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** planning/active/findings.md:20 and planning/active/progress.md:86-87 — Both record 2,959 prose words, and progress.md says the 2,900 target "is missed by 59". `research_check.sh` on the file at HEAD reads `words=2984`, because the round 1 fixes added words after the numbers were written. The miss is 84. These planning files are committed as the measurement record.
  - **Rule:** code-check.md "The probe is broken before the world is"
