## Checklist read
- index: in full (all five files' headings and first sentences)
- code-check.md: the 14 H3 sections under `## Mechanisms`, prose only (table rows skipped); under "Rules that stand alone", "Documentation Staleness" in full. The other 24 H3 headings not read in full
- code-check-shell.md: "`git diff a..b` compares TIPS", "Git plumbing calls whose default answers a different question" and "A verification command can be shadowed by a shell function or alias" in full; "A failed `git fetch` leaves the comparison you make next reading stale refs" bar the end of its evidence block. The other headings not read in full
- code-check-r.md, code-check-python.md, code-check-spatial.md: none in full (the resolution is Markdown only; it uses none of their tools)
- index, diff and changed files read from file

## What was checked
HEAD 446cc713, parents ae0a8224 (branch) and e4cc3227 (main at 0.20.2). Merge base 6bffe6fd.

1. **NEWS.md**
   - The saved resolution.diff is byte-identical to a fresh `git log -1 -p --first-parent --remerge-diff HEAD`. NEWS.md is the only file in it.
   - No conflict marker is left in NEWS.md.
   - Against main it adds 4 lines: the development heading, a blank, the #474 bullet, a blank. Nothing else differs.
   - The #474 bullet has the same SHA-1 at HEAD and at ae0a8224, and appears once.
   - Bullet lines: 119 at HEAD, 118 on each side, so none lost or doubled.
   - Headings run development, 0.20.2, 0.20.1, 0.20.0, 0.19.0. R's own NEWS parser reads 0.20.2 first, with no NA version.
2. **DESCRIPTION** equals e4cc3227's (0.20.2).
3. **Everything else**: each other file main changed has main's blob at HEAD, and each other file the branch changed has the branch's.
4. **Semantic conflicts**, per file main changed:

| file | bears on the branch? |
|---|---|
| DESCRIPTION | no: version only. No sentence the branch wrote names 0.20.2 or a release for #474 |
| NEWS.md | the hand resolution, above |
| inst/method/baselines.csv | no: `link_version` on three rows. The branch reads and cites none of them |
| planning/archive/2026-12-issue-462-*/ (13 files) | no: a dated record of #462. No mention of #474, the scorer or the alignment file |
| research/README.md | no: four rows changed (habitat_literature, grayling_rearing_tuned, grayling_habitat, baseline_anchoring). The bayesian_alignment row is untouched and still true |
| research/baseline_anchoring.md | no: link versions for two baselines |
| research/field_gradient.md | no: grayling's limit before link 0.107.0 |
| research/grayling_habitat.md | no: baseline wording |
| research/grayling_rearing_tuned.md | no: what `default` was when the run read it |
| research/habitat_literature.md | no: chinook's baseline wording |
| research/tuning/blocks/chinook_rearing.yml, research/tuning/chinook_rearing.md | no: the MAD floor's link version |

   - Main changed no file under R/, tests/, data-raw/, scripts/ or vignettes/.
   - Main's added lines hold no old form of the branch's claims: searched for the scorer's file and function, the fallback, log area or fished area, #203, #474 and 0.18.0. The only hits are quoted NEWS headings in #462's archive, and one README row on another subject.
   - All 20 distinct `file:line` anchors in research/bayesian_alignment.md were printed at HEAD, and each lands on the code its row describes, the four the branch moved in R/tune_score.R (452, 465, 498, 505) included. No tracked file outside that one, the planning archive and the run logs cites a line of R/tune_score.R.
   - The other way round: the alignment file and the article say nothing about the three baselines or link 0.107.0, so main's change leaves nothing the branch wrote stale.
5. **Private text**: no local path, host name, port, login, credential reference or private repository name in the resolution or the commit message. The repository's public sweep reports no hits in its tree and commits modes.

Note, not a finding: main has since moved one commit past the merged parent, to 4354c71d, an automatic CITATION.cff refresh. That is the only file it touches, the branch does not touch it, and a trial `git merge-tree` of HEAD with it is clean. I ran one `git fetch` of main while checking, so `origin/main` may read differently from when the merge was made; every comparison above holds against the merged parent e4cc3227.

The test suite was not run, as asked.

## Clean
No issues found.
