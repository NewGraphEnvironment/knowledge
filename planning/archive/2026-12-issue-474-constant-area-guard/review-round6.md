## Checklist read
- index: in full (the code-check files' headings and first sentences, as loaded with the project instructions)
- code-check.md: "One fact derived twice", "Verification that reads its own output" and "Documentation Staleness" by their index lines only; no H3 read in full this round
- code-check-shell.md: "`git diff a..b` compares TIPS", "Git plumbing calls whose default answers a different question", "A verification command can be shadowed by a shell function or alias" and "A failed `git fetch` leaves the comparison you make next reading stale refs" by their index lines (comparisons made with three-dot or merge-base, `command grep`, `command cmp`); none read in full
- code-check-r.md, code-check-python.md, code-check-spatial.md: none in full (the resolution is Markdown only)
- diff, NEWS files, anchors and changed files read from git objects, not the working tree

## What was checked
HEAD bac1390b, parents 3006c9f8 (branch, the reviewed head) and 12f0bc26 (main at 0.20.5). Merge base e4cc3227 (main at 0.20.2). `origin/main` still reads 12f0bc26; no fetch was run during the check.

1. **NEWS.md**
   - The saved remerge474.diff is byte-identical (`cmp`) to a fresh `git log -p --first-parent --remerge-diff 3006c9f8..HEAD`. NEWS.md is the only file in it.
   - No conflict marker (`<<<<<<<`, `=======`, `>>>>>>>` at line start) is left in NEWS.md at HEAD.
   - Against main's NEWS.md, HEAD adds 4 lines and changes nothing else: the development heading, a blank line, the #474 bullet and another blank line.
   - The #474 bullet has the same SHA-1 at HEAD as at 3006c9f8. It appears once, at line 3, under `# knowledge (development version)` and above `# knowledge 0.20.5` (line 5). Main's NEWS.md has no #474 bullet.
   - Bullet lines: 124 at HEAD, 123 on main and 1 added by the branch (119 at the branch against 118 at the base). No bullet is repeated.
   - Headings run development, 0.20.5, 0.20.4, 0.20.3, 0.20.2, 0.20.1, 0.20.0, 0.19.0.
   - `tools:::.build_news_db_from_package_NEWS_md()` reads HEAD's file as 100 entries with no NA version, versions starting 0.20.5. Its Text and Version columns are `identical()` to the same parse of main's file. The parser skips the version-less development heading, which is expected while the bullet is unreleased.
   - DESCRIPTION equals 12f0bc26's (Version 0.20.5).
2. **Every other file**
   - Main changed 99 files since the merge base and the branch changed 28. NEWS.md is the only file both changed.
   - Every other file main changed has main's blob at HEAD, and every other file the branch changed has the branch's.
   - `git diff --name-only 12f0bc26 HEAD` lists nothing outside the branch's files.
   - A trial `git merge-tree` of HEAD with origin/main is clean.
3. **Semantic conflicts**
   - Main changed none of the files the alignment file's anchors point into: R/tune_score.R, R/tune_run.R, R/tune_curve.R, R/tune_repick.R, R/grade.R, data-raw/bayesian_alignment_check.R and data-raw/exception_evidence_check.R are the same at the base and at main.
   - All 20 distinct `file:line` anchors in research/bayesian_alignment.md were printed at HEAD. Each lands on the code its row describes, including the four the branch moved in R/tune_score.R (452 the probability clamp, 465 the held-out intercept's `uniroot`, 498 the SE, 505 the pick nearest `default`). Outside the planning archive and the run logs, no tracked file at HEAD cites a line of R/tune_score.R except that one.
   - Main's R/, data-raw/, scripts/, tests/ and vignettes/ changes are R/tuning_report.R, data-raw/vignette_method.R, inst/vignette-data/method.rds, scripts/0220 and 0230, tests test-fiss_stamp, test-nuseds-psf and test-tuning-report, vignettes/tuning-outcomes.Rmd and the five article .bib files. None of them names `knw_tune_score`, `.tune_glm_fe` or tune_score. They cover the outcomes' `checks` column (#455), the GeoPackage date (#449), NuSEDS (#285) and the bibliographies.
   - The Bayesian-practice article reads `method.rds`, which main rebuilt. Its `meta$md5` pins 83 sources and none is under R/, so the branch's change to R/tune_score.R does not stale it. Its `scope` comes from `.tune_population()` in R/tune_run.R, which neither side changed.
   - The branch changed only prose in that article (the fallback sentence, now citing #203 and #474 through the article's own `issue()` helper, which is defined at line 45). Its guards and bundles are untouched.
   - Main's change to `vignettes/tuning-bayesian-practice.bib` sets `link` to 0.78.1. The branch's text cites no `link` version.
   - Main's added lines, outside the planning archive and the run logs, were searched for the scorer's file and functions, the fallback, log area and fished area, "constant within", #203, #474, 0.18.0 and bayesian_alignment. The only hit is the .bib file's diff header. Main's research/README.md changes are three rows on other subjects, and the bayesian_alignment row is untouched.
   - The other way round, the lines the branch added name no 0.19.x, 0.20.x or 0.21.x version, so none of main's three releases leaves a sentence the branch wrote stale.
4. **Private text**: the resolution diff and the merge commit message were searched for a home path (`/Users/`, `~/`), host names, localhost and loopback, a port-shaped `:NNNN`, pgpass, PGSERVICE and a local service name, private repository names and a password manager. Nothing was found. The commit message is git's default merge text with its conflict list.

The test suite was not run, as asked.

## Findings
none
