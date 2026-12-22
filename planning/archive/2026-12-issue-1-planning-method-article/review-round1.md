# Code-check round 1, branch review of #1 (2026-12-20)

## Checklist read

- code-check-python.md: in full.
- code-check-r.md, by heading (8 read): "CSV whitespace: `trim_ws` and `strip.white` do not do what the name
  suggests"; "Inside a dplyr verb, a column named like a local variable wins"; "`summarise()` and `mutate()` evaluate
  in order, so a later argument sees the summarised column"; "`system2(stdout = TRUE)` warns on a non-zero exit instead
  of raising, so a `tryCatch(error =)` around it never fires"; "`$` on a list partial-matches, so a longer sibling key
  answers for a missing one"; "A `data-raw/` script must load the source tree, not the installed package";
  "`vapply(..., USE.NAMES = FALSE)` strips ALL dimnames, row names included"; plus the index lines of the rest. The
  other headings (about 150) were not read in full.
- code-check-shell.md, by heading (1 read): "Git plumbing calls whose default answers a different question". The other
  headings (about 100) not read in full.
- code-check-spatial.md, by heading: none read in full beyond the index (the diff's spatial code is one
  `st_transform()` to UTM 10 and `st_coordinates()`; no heading's tool or shape beyond those applies). About 130 not read.
- code-check.md: the prose of every H3 under `## Mechanisms` (table rows skipped), and the index of the rest.

Method: the bundle script was rerun in a detached worktree (it reproduces the committed bundle, meta aside), both
changed test files run there (0 failed, 0 errors), the public sweep's `tree` mode run there, every cited passage read
in the extracted PDF text, and the article's method sentences read against `0161`, `0162`, `wf_farm_priority.js`,
`wf_report_harvest.js` and `scripts/README.md`'s "Report discovery". The worktree was removed.

## What each token covers

| guard | computed from | the guarded code also reads | not covered |
|---|---|---|---|
| `test-vignette-planning.R`'s `meta$md5` test | md5 of `data/priority_farmed_all.csv` and `data/rag_priorities.gpkg` | `scripts/0162-priority-spatialize.R` (its `parse_utm()`, `rank_priority()`, `is_crossing_domain()`, `%||%`, evaluated from its text); `data-raw/vignette_planning.R` itself (the `zone_printed`, `other_zone`, `utm_shaped`, `degrees` regexes, `near_km`, `worked_report`); 0161's habitat-inventory skip, copied as a literal at l. 63 of the script; the installed sf/PROJ (UTM 10 transform for the km check) | 0162's text (`meta$code_md5` is written and never compared); the script's own text (no hash at all); 0161's skip rule (neither read nor hashed); package versions (immaterial here) |
| "commit these first" refusal (`git status --porcelain -- <4 paths>`) | the script, both data files, 0162 | the same four, plus 0161's rule as a typed copy | nothing it reads is outside it (`meta$commit` names the whole tree); it does not see a file flagged skip-worktree/assume-unchanged (not a live risk) |
| the article's guards | the bundle only, plus its own literals (group names, 787, 15, page locators) | — | the literals are prose facts, checked below |

## Findings

- **[severity: bug]** vignettes/planning-method.Rmd:243-247 (rendered: "Of those 955, 29 state zone 9 in a form we do not
  read: 18 ... far east ..., and the other 11 fall outside"), data-raw/vignette_planning.R:85-86, NEWS.md:3 — the count
  is 40, not 29. `other_zone`'s regex `zone\s*(9|11)\b` has no word boundary between `9` and a following letter, so
  the 11 read rows of one report that print "UTM Zone 9N" are missed. Reproduced on the tracked CSV with 0162's own
  `parse_utm()`: all 11 are read, read as zone 10, unmatched and habitat-inventory; 4 of them are in `rag_sites_all`
  (so 22 placed far east, not 18) and 7 are clipped (18 outside, not 11). "None of them is a priority row" still holds.
  NEWS repeats "29 ... are placed as zone 10", which is wrong twice (40 rows, and only 22 are placed). The bundle
  stops on a zone-not-printed row read as other than 10, but nothing checks that its zone-9 net catches every
  zone-9 spelling; a regex over `zone\s*0?(9|11)(?![0-9])` or reading the digit after "zone" would.
  - **Rule:** code-check.md "A proxy is not the property"

- **[severity: bug]** vignettes/planning-method.Rmd:113 — `[@bcfisheriesinformationservicesbranch2001Reconnaissance1,
  sec. 4.2.1]` points at the wrong section. 4.2.1 is "Site Card" (pdf p. 85, printed 4:3), which says only to use the
  site card. The sentence it supports ("a unique three-digit number assigned to all sites within a project") is in
  4.2.2, "Site Referencing and Measurements in the Field" (pdf p. 86, printed 4:4), as findings.md's own evidence table
  has it. Should read `sec. 4.2.2`.
  - **Rule:** none

- **[severity: bug]** vignettes/planning-method.Rmd:111-114, 161 (table row "Not tried: reconnaissance inventory"),
  267 ("2,366 of its rows come from reconnaissance inventories") — the claim that the never-tried rows are
  1:20,000 reconnaissance inventories is stronger than the code. "Not tried" is `table_source == "habitat-inventory"`,
  a label the transcription prompt sets for the `recon` hint *and*, in its RULES, for any report with "NO
  crossing-priority table". The 112 reports carrying the label include 9 whose citation keys date them 1975-1989
  (69 rows), before the 2001 standard the article cites, and others whose keys read as angling results, a
  temperature-sensitivity assessment, fish-collection permits or a flow study; only 57 of the 112 keys (2,956 of the
  4,522 rows, fewer than half of the 6,257) name reconnaissance or 1:20,000. Keys are a rough proxy for titles, so the
  true share is unknown, which is the point: the guard (`oc[["not-tried"]] > r$rows / 2`) holds the label, not the
  document type. Word it as what the code knows ("tables the transcription marked as habitat or reach inventories,
  most of them reconnaissance inventories" only if counted), and the FRAN line likewise.
  - **Rule:** code-check.md "A proxy is not the property"

- **[severity: security]** planning/active/progress.md:13, 17 — the resume block carries a local checkout path of the
  kind the repo's public sweep forbids in `planning/active/` (CLAUDE.md: from 2026-10-16 `planning/` carries no home
  paths). `python3 -I data-raw/public_sweep.py tree` fails on exactly these two lines (`local_path 2`), so the plan's
  own validation step ("`data-raw/public_sweep.py tree`") will not pass, and the path would be published with the
  archive. Replace the path with a repo-relative form or drop the block.
  - **Rule:** none

- **[severity: fragile]** tests/testthat/test-vignette-planning.R:15-22 and data-raw/vignette_planning.R:9-11, 183-184 —
  the md5 test holds the bundle to its two data files only (table above). An edit to the bundle script's own
  definitions (a zone or degrees regex, `near_km`, `worked_report`) or to 0162's three functions leaves the test green
  on a bundle no rerun would reproduce; `meta$code_md5` is recorded for 0162 and never compared, and the script has no
  hash at all. Separately, the DESIGN NOTE says the habitat-inventory skip is taken "from 0161's recon_row(), so a count
  here is what that code does, not a copy of it", but l. 63 is a typed copy (`grepl("habitat-inventory", ...)`); its
  only guard (l. 68) fires if 0161 narrows the skip, not if 0161 widens it, in which case newly skipped rows would be
  counted as "tried, not matched". Holding `code_md5` and an md5 of the script in the test, and reading the pattern
  from 0161's parse tree as is done for 0162, closes both.
  - **Rule:** code-check.md "Written data outlives the fix" ; code-check.md "One fact derived twice"

- **[severity: fragile]** vignettes/planning-method.Rmd:243-244 with data-raw/vignette_planning.R:83-84, 88 — "We read
  every position ... in UTM zone 10: 164 state that zone" is guarded only for the 955 rows with no printed zone (l. 88).
  `zone_printed` is "a zone was printed", not "zone 10 was printed": a read row printing "GIS UTM 9.…" or
  "… 11" after the northing would be read as 9 or 11, counted among the 164 that "state that zone", and the sentence
  would be false with no stop. True today (all 1,119 read rows parse as zone 10, measured); the bundle should stop on
  `any(u[read, 3] != 10)`, as l. 119 already does for the compared subset.
  - **Rule:** code-check.md "A proxy is not the property"

- **[severity: fragile]** vignettes/planning-method.Rmd:238-240, data-raw/vignette_planning.R:20-21 — "a number of four
  or more digits" stands for a printed UTM position, and the DESIGN NOTE says a degrees-and-minutes position "has none,
  and is counted apart". Measured: 13 of the 1,251 "not read" rows print packed degrees-minutes-seconds
  (`####N## #####W##`), plus a few with a lat/long beside a UTM, and 2 rows print no position at all (the four-digit
  number is a watershed code and a road km, the row saying no UTM or lat-lon was printed). So the 47 rows "in degrees
  and minutes" undercounts them, and "the other 1,251 print it in a form we do not read" includes rows that print no
  position. Small, but every number in that paragraph is presented as exact.
  - **Rule:** code-check.md "A proxy is not the property"

- **[severity: fragile]** vignettes/planning-method.Rmd:185 ("A point that falls outside the nine groups is
  dropped") and 243 ("the rest fall outside the nine groups") — 0162 clips to `st_buffer(poly, 0.012)` in degrees
  (about 0.8 by 1.3 km at these latitudes), so a point up to roughly a kilometre outside the union is kept, and what
  is dropped is outside the buffered union. Say "well outside" or name the margin.
  - **Rule:** none

- **[severity: fragile]** vignettes/planning-method.Rmd:128 — "We match every row against the crossings of all nine
  groups" contradicts l. 113-114 ("we never try to match those rows"): habitat-inventory rows (4,522) are never
  matched against anything. "Every row we try" is what `recon_row()` does.
  - **Rule:** none

Checked and supported, for the record: the four ways in and the title screen (README "Report discovery",
`wf_report_harvest.js`), one PDF per report as the first the page lists (all three harvest workflows' `head -1`),
the transcription fields, "copy, not infer" and the priority wording (`wf_farm_priority.js`), the match ladder, tie
rules and first-listed crossing (`choose()`, `norm_key()`), the placement order, halfway along the first part, the
parent stream (`0162`), every count against a rerun of the bundle, the MoE score and its three results (printed pp.
15-16), the 2014 protocol's recommended sites and high/moderate/low/nil (pp. 13-14), PSCIS's system id and "My
Crossing Reference" (pdf pp. 19, 32), the worked case's 787 culverts, 15 sites, five each and Table 4 (printed pp. 1,
7), and the bundle's privacy test (no id, stream or coordinate leaf). The navbar test change and `_pkgdown.yml` pass
their tests.

index, diff and changed files read from file
