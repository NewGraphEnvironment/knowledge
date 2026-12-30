# Review round 2: branch diff for #547

## Checklist read

- `code-check-python.md`: in full (11 of 11 sections).
- `code-check.md`: the prose of all 14 H3s under "Mechanisms", table rows skipped; also "Percent-encode a URL at construction, not at consumption", "Bare `y`, `n`, `on`, `off`, `yes`, `no` are booleans in YAML 1.1", "Documentation Staleness", "A link to a repo-hosted artifact must be *tracked*, not merely present", "An assertion that matches an interpolated value cannot see the claim around it", "Secrets in Committed Files", "Firewall Defaults", "Credentials", "Gitleaks pre-commit hook", "Extracted PDF text carries corrupted glyphs, and a tolerant parser turns them into wrong numbers". 15 of its 39 H3s not read.
- `code-check-r.md`: "Read-back shape must match write-back shape", "`nzchar(NA)` is TRUE — non-empty checks silently pass NA" (its first bullets), "CSV whitespace: `trim_ws` and `strip.white` do not do what the name suggests". 139 of 142 not read (no R code in the diff).
- `code-check-shell.md`: index headings only, 79 sections not read (no shell in the diff).
- `code-check-spatial.md`: index headings only, 103 sections not read (no spatial code in the diff).

Index, diff and changed files read from file.

## Findings

- **[severity: bug]** `research/tuning/blocks/bull_trout_rearing.yml:30-31`, and the page made from it, `research/tuning/bull_trout_rearing.md:21`: the page gives Ziller's field classes to Trotter. Inside a round 1 fix (item 9).
  - The sentence reads: "Trotter (2000) read reach gradients up to 22.5 % for the last-fish reaches of four Oregon headwater streams ... (row 98), though **that study's own by-eye classes**, 2 to 5 % where it caught bull trout, are gentler than its map profiles and elevations (row 1335)".
  - Trotter (2000) is the only study named before "that study", and the name Ziller appears nowhere on the page or in the block (0 matches in each). So a reader takes Trotter to have caught the fish, classed the gradients by eye and drawn the profiles.
  - Trotter is a review. It says (p. 10) "Ziller published graphs of elevation vs. longitudinal distance from the source for each stream, from which I obtained reach gradient values". The classes are Ziller 1992's, Table 4, p. 26.
  - The register's note has the same shape ("sightings to 22.5, 23 and 30 % (rows 98, 99, 1156), the first read from map profiles, where the study's own by-eye classes ..."), but names no other study, so it misattributes nothing. `research/habitat_literature.md:203` says "the study that drew them", which is right.
  - Name the study on the page: Trotter read the gradients from Ziller's (1992) map profiles, and Ziller's own by-eye classes are 2 to 5 %.
  - **Rule:** `code-check.md` "A proxy is not the property"

- **[severity: fragile]** `inst/method/baselines.csv:15` (BT `rear_channel_width_min` note) and `research/habitat_literature.md:214-215`: "Wider streams also held bull trout more often in Alberta's Kakwa River (row 1346 ...) and in a three-state survey known through a review (row 1344)" says more than either row. Inside round 1 fixes (items 7 and 8).
  - Kakwa: the same abstract says bull trout **abundance** was "negatively related to stream width". Row 1346's own note says "size reads both ways here". Both passages give only the half where wider is better. This is a register note weighing a minimum width, so the half left out is evidence on the question.
  - Three-state survey: the review's Table 1 (p. 469) codes Watson and Hillman 1997 as "+" under "Size", headed "stream size", and never says it is width. Row 1344's own note says "How each study measured size is not said". So "wider" cannot be cited to row 1344. A held paper does support it: Rich et al. 2003 (Discussion, "Local-scale habitat features") lists Watson and Hillman 1997 among the papers that identified "larger stream size (wetted width)" as an important predictor.
  - Say "larger streams" for the survey, or cite Rich et al. for width, and add that abundance in the Kakwa fell with width.
  - **Rule:** `code-check.md` "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** `data/literature_evidence.csv` row 486 (file line 487), row 482 (file line 483) and `research/habitat_weights.md:90`: three lists of who tested bull trout presence against reach gradient leave out one of the papers this branch read whole. Row 486's sentence is inside a round 1 fix (item 3).
  - Row 486: "five papers this search did not read tested presence and absence against reach gradient ... Since #547, **two more**", naming Ripley (row 1345) and Parkinson and Haas (row 1333). `habitat_weights.md`: "**Six more papers, two of them read for #547, tested reach gradient** and split". Row 482 lists the "fitted effects of reach gradient on BT occurrence" the same way.
  - Al-Chokhachy et al. 2010 is a third. It fitted a tree with "the presence or absence of bull trout as a class variable" (p. 467) on 660 reaches, and the tree splits on gradient: absent from 66 % of reaches steeper than 1.5 % and present in 54 % of the gentler ones (p. 473). That is this branch's own row 1341.
  - No file under `research/` or `inst/` cites row 1341 or 1342, so the result is not reported as left out either. There are good reasons to weigh it lightly (occupied means inside the mapped range; most reaches were under 3 %), but the counts read as complete, and row 486 is a search record later readers rely on.
  - Count it, with its limits, or say the lists leave it out and why.
  - **Rule:** `code-check.md` "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** `NEWS.md:3`: "None gives a limit on channel width or mean annual discharge" does not hold for width as written. Inside a round 1 fix (item 10).
  - The five sources include Isaak et al. 2022, which leaves out streams under 0.0057 m³/s, "roughly equivalent to a low-flow wetted width of 1 m" (p. 5). This branch files that as row 1340: `variable = channel_width`, `parameter = rear_channel_width_min`, `bound = min`, 1 m wetted.
  - The register words it so that it holds: "No source gives a limit **as link measures width**". The NEWS bullet drops that condition, so the release note and the evidence table say opposite things. Use the register's condition, or say the only width given is a wetted one.
  - The discharge half holds: the one flow cut is a summer flow (row 1339).
  - **Rule:** `code-check.md` "A guard's scope, escape hatches, and remedies"

## Checked and found right

- Parkinson and Haas 1996 (rows 1333, 1334, note of 547): 26 + 30 sites, 13 + 13 with bull trout (Table 1, p. 4), 38 of 39 and 55 of 65 under 20 cm, gradient and both widths measured (p. 2), the discriminant test (p. 7), the abstract's catch-rate statement, the site-selection caution (p. 10), and about a week of logging in each area.
- Ziller 1992 (rows 98, 116, 1335): 33 sections of about 30 m in five streams, Table 4's three classes, 218 mm (p. 23), 5-20 % headwaters (p. 18), about 100 m sampled above each limit (p. 20). Table 1 works out to 6.3, 7.4, 9.3 and 9.0 %. Figs. 2 and 3, from renders, give about 21 % at the uppermost catch in Deming and Leonard creeks.
- Isaak et al. 2022 (rows 1336 to 1340): the three cuts and their reasons (p. 5), Table 1's slope row, Table 3's slope row and its rank, Fig. 2e from a render (about 0.2 to over 0.9 at 10 %, the 90th percentile), and p. 17 on resident fish.
- Al-Chokhachy et al. 2010 (rows 1341 to 1344): 660, 310 and 350 reaches, 124 at the gradient split, 54 % in the text against 59 % in Fig. 3, 60 % classed correctly, about 6.3 and 4.8 m and about 2 % in Fig. 2, the 2 m and 3 % screens. Table 1 study by study, from a render: gradient three of five, size three of six, in the order the notes give.
- Ripley et al. 2005 (rows 1345, 1346) and Rodtka et al. 2015, against CrossRef's abstracts.
- The other round 1 fixes hold: the notes of rows 98, 124, 1335 and 1342; the gradient note's four places with fewer bull trout on steeper reaches, now each counted once; the literature file's "three of them among those above" (Rich, Ripley, Dunham and Rieman) and the two the review adds; and its list of where Watson and Hillman 1997 is known from, which no longer says "only".
- Counts: 1,346 rows, 219 bull trout rows, 17 species codes; four sources read whole, two from abstracts, one not had.
- `inst/method/baselines.csv`: only the three notes changed. No value, source list or standing moved.
- The gate logs: 1,346, 117 and 710 lines, no failing status. The filing log shows five created, and the store log four added and none dropped.
- `test-tuning-report.R`, `test-baselines-register.R` and `test-literature.R`: no failure, error or skip. `test-vignette-data.R`: no failure or error, 3 skipped.
- Private text: the added lines were searched for home and temporary paths, user names, credentials, password-manager references, host names, ports, email addresses and other repositories' issue references, and the repository's own sweep was run on the tree and the commits. Nothing found.
