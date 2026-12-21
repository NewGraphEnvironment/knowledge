## Outcome

Move 60 (batch 75, #454 and #455). The outcomes article now says which half of a failing `fdis_inside` check failed:
bull trout rearing's catch rate is higher inside the tuned habitat than inside `link`'s but higher outside it too, and
grayling's and westslope cutthroat trout's lower outside but lower inside too. Each sentence is guarded on the values
`.knw_report_outcomes()` now carries in a `checks` list column (every check not `reported`, with value, limit and
direction; `NULL` for an untuned key), bundled in `method.rds`'s `outcomes`. Westslope cutthroat rearing gained its
first gradient evidence and a cited life-history sentence. The source is Cope 2007, a BC upper Kootenay monitoring
summary already in the group library, so decision 2's out-of-region fallback was not needed. Data rows 1305 and 1306
record the author's judgement ("appear to be") that 0 to 2 % reaches are the commonest stream type where young
westslope cutthroat and bull trout rear, and that 2 to 4 % reaches are ideal for their juveniles. Both rows are coded
`expert`, with the Rosgen-class and site-selection caveats in their notes. The Bayesian-practice bibliography now
gives `link` 0.78.1 (decision 1), and two runs of `vignette_bib.R` leave all five bibliographies byte-identical. The
owner answered both plan decisions (a) in the issue body. `research/westslope_cutthroat_rearing_tuned.md` now names
the two rows.

What was learned: the branch review's rounds kept finding copies of a fact fixed in one place and left stale in
another (an evidence note, NEWS, the bundle script's headers, a research file, the PWF findings). Only round 4's
enumeration, which found each copy by the fact rather than by the branch's wording, ended the review. It covered 78
claims and found one wrong, in a planning file.

## Measurement

- `fdis_inside` (inside, outside; tuned against default): BT rearing 0.214, 0.080 against 0.169, 0.063; GR rearing
  0.147, 0.038 against 0.154, 0.047; WCT rearing 0.308, 0.198 against 0.315, 0.241.
- Rebuilt `method.rds`: every slot but `outcomes` (the new column) and `meta` (`written`, `commit`) is `identical()`
  to the old bundle; 7 tuned keys carry 9 checks each, 15 untuned keys `NULL`.
- Regenerated `research/tuning/` pages: only their pin of `R/tuning_report.R` moved; the README did not change.
- `0280`: 1,306 rows, every gate passing; rows 1305 and 1306 `verified_text` on PDF pages 3 and 50 (printed ii, 43).
- Tests: 3,564 pass, 0 fail, 3 skips unrelated to the branch.
- Review: staged loop on the helper, three rounds clean; branch loop four rounds (3, 3, 4, 1 findings), ended by
  enumeration.

## Evidence

`scripts/logs/habitat/20261220_literature_verify*`

Closed by: the pull request for branch 466-backlog-move-60-the-articles-after-move
