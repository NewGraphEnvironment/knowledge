# Review round 1: branch diff for #547

## Checklist read

- `code-check-python.md`: in full (11 of 11 sections).
- `code-check.md`: the prose of all 14 H3s under "Mechanisms", table rows skipped; also "Percent-encode a URL at construction, not at consumption", "Bare `y`, `n`, `on`, `off`, `yes`, `no` are booleans in YAML 1.1", "Documentation Staleness", "Secrets in Committed Files", "Credentials", "Gitleaks pre-commit hook", "Extracted PDF text carries corrupted glyphs, and a tolerant parser turns them into wrong numbers". 18 of its 39 H3s not read.
- `code-check-r.md`: "Read-back shape must match write-back shape", "Tests that silently do not run", "`nzchar(NA)` is TRUE — non-empty checks silently pass NA", "Verify a float-formatting fix in its consumer, not through `as.numeric()`", and the CSV whitespace section. 137 of 142 not read (no R code in the diff).
- `code-check-shell.md`: index lines only, 79 sections not read (no shell in the diff).
- `code-check-spatial.md`: index lines only, 103 sections not read (no spatial code in the diff).

Index, diff and changed files read from file.

## Findings

- **[severity: bug]** `research/habitat_literature.md:202-203`, `research/tuning/blocks/bull_trout_rearing.yml:30-31` (and the generated `research/tuning/bull_trout_rearing.md`), `inst/method/baselines.csv` BT `rear_gradient_max` note ("the first read from map profiles of streams whose bull trout sections the study itself put at 2 to 5 % by eye"), `data/literature_evidence.csv` rows 98 and 1335: Ziller 1992 is used to discount the 22.5 % sighting ("softer than it looks"), and the parts of the same paper that support steep water are left out.
  - Page 18 (Study Area) says the headwaters of these streams "have relatively steep gradients (5-20%)". No row, note or sentence in the branch mentions it, and row 1335's note says only that "the paper does not reconcile the two".
  - Ziller's own Table 1 (p. 20) contradicts 2 to 5 %. Upper minus lower elevation limit over km of stream with bull trout is Boulder 125 m / 2.0 km = 6.3 %, Brownsworth 296 / 4.0 = 7.4 %, Deming 372 / 4.0 = 9.3 %, Leonard 360 / 4.0 = 9.0 %. The mean slope of the whole bull trout reach is above 5 % in all four streams, so the reaches cannot all lie at 2 to 5 %.
  - Table 4 is headed "Qualitative trout habitat data" and gives one entry per class of section, beside single values for elevation (1922, 1772, 1653 m) and temperature. "4-5%" and "2-3%" are the summary for a class, not the range over the sections where fish were caught. Row 1335 codes them as `bound = range`, 2 to 5, `kind = dist`, and the prose says the study "put the sections where it caught bull trout at 2 to 5 %".
  - Why it matters: a public page and the baselines register tell the reader that the original study undercuts the steep sighting, when its text, its Table 1 and its Figs. 2 and 3 all say the water is steeper than its by-eye classes. State the 5-20 % and the Table 1 slopes beside the field classes, and drop "softer than it looks" or say the by-eye figure is the doubtful one.
  - **Rule:** `code-check.md` "A proxy is not the property"

- **[severity: bug]** `inst/method/baselines.csv`, BT `rear_gradient_max` and `rear_channel_width_min` notes; `research/habitat_literature.md:189-190` and `:212-213`: the same studies are counted twice, as if the 2010 review were separate evidence.
  - Al-Chokhachy et al. 2010, Table 1 (p. 469, read from a render): the three gradient studies with fewer bull trout on steeper reaches are Watson and Hillman 1997, Rich et al. 2003 and **Ripley et al. 2005**; the two with none are Dunham and Rieman 1999 and Dunham et al. 2003. Ripley et al. is the Kakwa River study.
  - The register says steeper reaches held bull trout less often "in Alberta's Kakwa River (row 1345, from an abstract) **and** in three of the five reach studies a review lists (row 1343)". The Kakwa study is one of those three, so this reads as four studies and is three.
  - The width note does the same: "in Alberta's Kakwa River (row 1346) and in three of the six reach studies a review lists (row 1344)". Those three are Watson and Hillman, Dunham and Rieman, and Ripley (Kakwa) again. `habitat_literature.md:212-213` repeats it.
  - `habitat_literature.md:189-190` says the review "found the same split, fewer on steeper reaches in three of five studies" straight after citing Rich, Ripley and Dunham and Rieman. Three of the review's five studies are the ones just cited, so the split is partly the same evidence restated. Rows 1343 and 1344 name the studies in `cited_source`; the prose and register do not say they overlap.
  - Why it matters: it inflates the evidence against 15 % and for a size effect in the register that decides the baseline. Name what the review adds: for gradient, Watson and Hillman (fewer) and Dunham et al. 2003 (no relation).
  - **Rule:** `code-check.md` "A proxy is not the property"

- **[severity: bug]** `inst/method/baselines.csv`, BT `rear_channel_width_min` note ("none of these gives a limit") and `research/habitat_literature.md:213` ("none of them gives a limit"): false for one member of the set the sentence names. The set includes the review's three studies with more bull trout in larger streams, and one of them, Dunham and Rieman 1999, is the source of the 2 m wetted figure ("Bull trout were found only in streams >2 m in width", p. 651, row 1317, coded `bound = min`), which the same note cites two sentences earlier. What holds is that the review's table and the Ripley abstract print no limit.
  - **Rule:** `code-check.md` "A guard's scope, escape hatches, and remedies"

- **[severity: bug]** `data/literature_evidence.csv` row 1342, note: "width was not among the tree's variables (p. 466)" is not what p. 466 shows. The page says the analyses "included the following attributes (Figure 2) measured at each of the PIBO reaches" and lists depth, pool habitat, cover and complexity, and substrate. **Gradient is missing from that list too, yet the fitted tree splits on gradient** (Fig. 3, p. 473, and row 1341). So the list is not the full set of variables, and Fig. 2, which the sentence points to, plots stream width beside gradient. The paper leaves open whether width was offered to the tree and not selected, which would be a weak null on width, or never offered. Say that width does not appear in the fitted tree and that the page does not list it, or gradient, among the variables.
  - **Rule:** `code-check.md` "A proxy is not the property"

- **[severity: fragile]** Statements of absence that cover papers nobody read.
  - `data/literature_evidence.csv` row 124: "sought seven more sources: four read whole, two from abstracts alone, one not had. None gives a limit in mean annual discharge". That is unknown for Ripley 2005 and Rodtka 2015 (abstracts only) and Watson and Hillman 1997 (not had at all).
  - Row 486: "Since #547, two more ... Neither gives a curve." One of the two is Ripley et al. 2005, read only as an abstract that reports logistic regression models, so whether the paper plots or prints a fitted curve is not known. Row 486 is a search record that later readers rely on.
  - `NEWS.md:3`: "No source gives a limit on channel width or mean annual discharge" follows "read against five more sources" without saying one of the five was read from its abstract.
  - Limit each to what was read ("none of the four read whole, nor the two abstracts").
  - **Rule:** `code-check.md` "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** `research/habitat_literature.md:244-245`: Watson and Hillman 1997 "is known only through Trotter (row 99) and the 2010 review". Row 106 also rests on it: Dunham and Chandler 2001 (p. 3) list it among the sources for "it is often believed that bull trout select larger habitats (e.g., > 2 m in width)", and `planning/active/findings.md` names rows 99 and 106 together. Row 106 is a width statement, one of the three variables this passage is about, so "only" is wrong.
  - **Rule:** `code-check.md` "A guard's scope, escape hatches, and remedies"

## Checked and found right

- Parkinson and Haas 1996 (rows 1333, 1334, the note of 547): 56 sites, 13 + 13 with bull trout, pages 2-3, 4, 7 and 10, the abstract's catch-rate statement, and the site-selection caution.
- Isaak et al. 2022 (rows 1336 to 1340): the three cuts and their reasons (p. 5), Table 1, the minus signs in Table 3 and the curves in Fig. 2e from renders, the 10 % slope as the 90th percentile, p. 17 on resident fish, Appendix S3.
- Al-Chokhachy et al. 2010 (rows 1341, 1343, 1344, the rest of 1342): 660, 310, 350 and 124 reaches, 54 % in the text against 59 % in Fig. 3, 60 % classed correctly, the 2 m and 3 % screens, and Table 1 study by study.
- Ripley et al. 2005 (rows 1345, 1346) against CrossRef's abstract, and Rodtka et al. 2015's abstract.
- Ziller 1992: 33 sections, 218 mm, about 100 m sampled above each limit, and the profile slopes at the uppermost catches.
- Counts: 1,346 rows, 219 bull trout rows, 17 species codes, six papers in `research/habitat_weights.md`.
- `inst/method/baselines.csv`: only the three notes changed; no value, source list or standing moved. `data/habitat_modelling_additions.csv`: the 18 old rows are unchanged in every old column.
- The gate logs hold no failing status. `test-tuning-report.R`, `test-baselines-register.R` and `test-literature.R` pass, with no failure, error or skip.
- Private text: the added lines were searched for home and temporary paths, credentials, host names, ports and links to other repositories, and the repository's own sweep was run on the tree and the commits. Nothing found.
- Not reviewed: the store update and push logs under `scripts/logs/rag/`, written during the review and not in the diff.
