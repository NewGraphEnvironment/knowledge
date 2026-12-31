# Code check, round 6 (closing the enumeration): the last paragraph of #491's cutthroat passage (#560)

Read at branch head fb116a0e, whose diff from d7ebec81 touches only `planning/active/review-round5.md`.

## Checklist read

- `code-check.md`: "The probe is broken before the world is" (prose, whole) and "A guard's scope, escape hatches, and remedies" (prose, its last lines cut
  short on screen).
- The index: the Python headings and about the first half of the R ones. The rest was not read, nor any other section.

## Clean

No issues found.

## Every sentence

| # | sentence | verdict | what decides it |
|---:|---|---|---|
| 1 | The methodology and Bayesian-practice articles also say the published tables predate knowledge 0.18.0, which stops being true at the promotion | held | `vignettes/tuning-method.Rmd:451`; `vignettes/tuning-bayesian-practice.Rmd` 153-156, 213, 220, 225, 227, 264-268, 312-313, 390-392 and 451-454. NEWS.md under 0.18.0 says its three fixes reach the published tables at the next retune and promotion |
| 2 | Start from `git grep -nE '0\.18\.0\|published tables predate\|next retune' -- vignettes`, and read around each hit | held | taken from the issue's text and run unchanged from the checkout: 13 lines, 11 in the Bayesian-practice article, 1 in the methodology article, 1 in the outcomes article. "Start from" claims no completeness |

In the table the command's bars are escaped for Markdown; the issue's own copy has none.

## What else was checked

- **Other wordings.** A search of the articles for predate, earlier, older, not yet, next run, published run, table or score, held or left out, reference or
  most common level, without the prior, and the #203 references gave no further statement of this kind. The lines the command does not print
  itself (Bayesian-practice 153, 265, 267, 312, 390 and 392) are in the same paragraph as a hit. The outcomes article's sentence (358-359) is
  named by its hit, the comment at 378, and by the passage's first bullet.
- **Outside `vignettes/`.** The same pattern finds nothing in `R/`, `inst/method/`, the bundles' CSV files, `_pkgdown.yml` or `README.md`.
- **Quoting.** The command is plain ASCII with straight quotes, and GitHub's rendered HTML shows it as the source has it, backslashes included.
- **The rest of the passage.** The body's edit history shows one edit since the version round 5 read, and it changes this paragraph only.

Count: 2 sentences, 2 held, 0 false, 0 short.
