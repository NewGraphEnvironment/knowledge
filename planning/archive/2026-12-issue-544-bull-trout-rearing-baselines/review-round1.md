## Checklist read
- code-check-python.md: in full
- code-check.md: every H3 under "Mechanisms" (14, prose, tables skipped), "An assertion that matches an interpolated value cannot see the claim around it", "Extracted PDF text carries corrupted glyphs, and a tolerant parser turns them into wrong numbers", "Documentation Staleness"; the other 22 H3 not read
- code-check-r.md: "CSV whitespace: `trim_ws` and `strip.white` do not do what the name suggests", "`read.delim()` quotes by default, so a `"` in a field silently swallows rows"; the other 137 not read (this half is table text, no R)
- code-check-shell.md, code-check-spatial.md: none read (78 and 103 headings; no shell or spatial code in this half)
- index, diff and changed files read from file (the diff's evidence, baselines, research and planning parts; the logs were not read)

Scope: data rows 1311-1329, 95, 99, 105, 106, 122, 124, 482, 486, 487 of `data/literature_evidence.csv` (file line = row + 1), and the three BT rows of `inst/method/baselines.csv`.

## Findings

- **[severity: bug]** data/literature_evidence.csv:1322 (row 1321), and :1319 (row 1318) — "both report bull trout on steeper reaches" than 10 % is false for Rieman and McIntyre 1995 as its own data are plotted, and row 1318 codes 14 % as `max_obs`.
  - Evidence: Fig. 3 (p. 290), rendered at 400 dpi. The steepest solid (present) circle is at 10.0 %. All six reaches steeper than that (about 10.4, 10.8, 11.0, 13.5, 13.8 and 13.8 %) are open (absent). The text's "throughout the range of gradients" (p. 292) disagrees with the figure it cites, and the notes repeat the text and never mention the figure. `max_obs` is "the largest value observed"; 14 % is the steepest reach sampled, with no bull trout there in the figure.
  - Dunham and Rieman 1999 Fig. 8 does show bull trout above 10 % (about 11.5, 11.8, 12.8, 14.5, 14.5 and 16.4 %), so the claim holds for one of the two papers.
  - Second source missed: Rich et al. 2003, p. 1060, a paper this branch files and cites, says "Bull trout rarely occupied Idaho streams less than 2 m wide and with a gradient greater than 10% (Rieman and McIntyre 1995; Dunham and Rieman 1999)". No row or note records it. So the 10 % reading is not only Hagen's, and "a summary the two originals do not bear out" overstates.
  - Why it matters: this is the main evidence for a limit near link's 10.49 %, and it is dismissed on a wrong statement. The same claim is at research/habitat_literature.md:182-183 ("both report bull trout on steeper reaches"), and the gradient note at inst/method/baselines.csv:14 ("which the studies it cites do not state") is literally true but leaves out the figure and Rich's sentence.
  - Fix: row 1318's note gives the figure's reading (present to 10 %, six steeper reaches empty, text and figure disagree) and its value or kind follows; row 1321 says neither states a limit, that Dunham and Rieman plot fish to about 16 %, that Rieman and McIntyre's figure plots none above 10 %, and that Rich et al. p. 1060 reads the two papers as Hagen does. The owner's 0.15 need not move.
  - **Rule:** code-check.md "Verification that reads its own output"

- **[severity: bug]** data/literature_evidence.csv:1312 (row 1311) — "the text does not say whether narrower channels were sampled" is contradicted by the same report.
  - Evidence: Bustard and Schell p. 111 (PDF 134), on Dolly Varden: "they were sampled in channels ranging from 0.3 m to 95 m wide and up to just under 15% slope (Bustard 1997a and 1999a)". Those are the Thautil (1997a) and Gosnell (1999a) inventories (p. 111 gives each its drainage; footnote 72, p. 105, gives 1997a for the Thautil bull trout densities), the two streams row 1311 is about. P. 48 also has coho in Gosnell Creek channels "just over 1 m" wide, from 302 locations examined.
  - Why it matters: channels narrower than 1.5 m were fished in those drainages and the bull trout sites started at 1.5 m. That is the only BC evidence on the width floor. inst/method/baselines.csv:15 rests on the wrong reading ("sightings at that width, not tests of a narrower one"). It is still not a stated limit.
  - Caveat: the report does not cite a source for the 33 locations, so "the same inventories" is an inference from the drainages.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: bug]** data/literature_evidence.csv:1326 (row 1325) — "its scale is not stated" is false.
  - Evidence: D'Angelo and Muhlfeld p. 11 (PDF 22): "Log10 transformations were performed on several independent variables (LWD density, stream width, gradient) and fish densities". So -4.602 is per log10 unit of gradient (a tenfold change), not per percentage point. The same holds for width's 3.006 in row 1326 (line 1327), whose note gives no scale.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: bug]** data/literature_evidence.csv:1322 (row 1321) — "Used to judge which inundated reaches in the upper Columbia could have been rearing habitat" describes the wrong criterion.
  - Evidence: Hagen 2008 introduces the Idaho 2 m / 10 % sentence with "for example". The criteria applied are the next sentence's, 7 % or less and stream order 4-6 (row 1323): p. 17 "inundated stream habitats of 7% gradient or less", p. 23 "tributary reaches of 4th to 6th order and of 7% gradient or less", p. 25 "stream order (4-6) and gradient (7% or less) criteria", and p. 38 likewise. No loss estimate uses 10 %.
  - Fix: move the sentence to row 1323's note.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: bug]** data/literature_evidence.csv:1321 (row 1320) — region, width type, count and life stage of the 1.5 m record do not match the source.
  - Region: "Boise River basin, Idaho" is not what the paper says. The record comes from the Fig. 2 data, "unpublished records for streams within 100 km of the Boise River basin, Idaho" (p. 289; p. 288: 13 watersheds within 100 km of the basin).
  - Width type: `m wetted` is inferred, as the note admits, from the study's own 1993 measure, but these are other people's unpublished records (S. Adams, D. Corley) plus preliminary work, and no width method is given for them. Sibling rows 106, 1311 and 1322 use `m` where the type is not stated.
  - Count: "One earlier record" is the text's; Fig. 2, rendered at 500 dpi, shows two solid circles at about 1.5 and 1.6 m. inst/method/baselines.csv:15 repeats "one bull trout reach 1.5 m wide".
  - Life stage: Fig. 2 is bull trout under 150 mm, so this is the one Rieman and McIntyre row that is juvenile, which matters most to a rearing row, and the note does not say so.
  - **Rule:** none

- **[severity: bug]** data/literature_evidence.csv:487 (row 486) and :483 (row 482) — the lists of studies that fit reach gradient leave out the two that found no effect.
  - Evidence: row 486 says "two studies this search did not read fit presence and absence on reach gradient (data rows 1313 and 1325)", and row 482 says "Fitted effects of reach gradient on BT occurrence are data rows 1313 ... and 1325". Rieman and McIntyre 1995 (Table 1, p. 291: logistic regression of presence on reach gradient, P = 0.536 and 0.830 alone) and Dunham and Rieman 1999 (p. 648: logistic regression on 72 reaches, "not related to stream gradient") fit it too. Both are on this branch as rows 1318 and 1316, and neither is in row 486's list of texts searched (it names Rieman & McIntyre 1993, not 1995). So it is four studies, two with a negative effect and two with none.
  - Why it matters: a reader of either row takes the fitted evidence as all one way. The same count is at research/habitat_weights.md:87. research/habitat_literature.md:179-181 has it right.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: bug]** data/literature_evidence.csv:96 (row 95) and inst/method/baselines.csv:14 — the 15 % cut is attributed to pooled bull trout and cutthroat records, which the paper does not say.
  - Evidence: p. 2542 says "<1% of species occurrences in regional fish database; Appendix S1", with no species named and no pooling. Appendix S1 gives the basis as its Fig. 1, "a reach slope value for delimiting the upper extent of the stream network used by fish (Fig. 1)", which draws three separate curves: cutthroat < 125 mm, bull trout < 150 mm and brook trout, with "the great majority of fish locations" at or below 15 %.
  - Row 95's new wording, "from where BT and cutthroat trout were recorded together", also reads as co-occurrence. And the edit removed "from juvenile occurrence", although the figure the cut was read from does plot juvenile bull trout and small cutthroat.
  - Same claim: research/habitat_literature.md:176-177 and planning/active/link_proposal_draft.md:19 ("taken together").
  - Fix: "under 1 % of species occurrences in their fish database (species not named), read from Appendix S1 Fig. 1, which plots juvenile bull trout, small cutthroat and brook trout".
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** inst/method/baselines.csv:15 — the width note leaves out the strongest contrary evidence the branch added.
  - Evidence: it lists "very unlikely under 2 m wetted (rows 105, 1317, 1319)" and then calls the narrow sightings "not tests of a narrower one". Rich et al. sampled streams from about 0.9 m and found bull trout from 1.0 m wetted (row 1314), with many present points under 2 m in Fig. 3 and "less likely", not absent, below 2 m (row 1315). Neither row is named. research/habitat_literature.md:173 does name them, so the register and the write-up disagree on what is known.
  - **Rule:** code-check.md "A fix lands in one of two callers that share a harness"

- **[severity: fragile]** data/literature_evidence.csv:1314 (row 1313) — the note names the wrong model for the 0.20 odds ratio.
  - Evidence: it says "logistic regression with width, woody debris and brook trout". Table 2 (p. 1058) is the "model-averaged ... composite" of four models, which also carries basin area, tributary slope, elevation and main-stem abundance. Tributary slope is a second gradient measure (its own scaled odds ratio is 0.38), so it bears on how the reach-gradient effect reads. The same applies to the width odds ratio in row 1315.
  - **Rule:** none

## Checked and found right
- Quotes: rows 1311-1329, 95, 99, 105, 106, 122 and 487 are on the stated page. Each is the printed page, as in the sibling rows (Bustard 106 = PDF 129, Hagen 17 = PDF 22, D'Angelo 17 = PDF 28, Cope 34 and 43 = PDF 41 and 50, WDFW 10-7 = PDF 153; Rich, Dunham and Rieman and McIntyre use journal pages). The three OCR reasons hold in the text layers. Row 482's table cell is on p. 2545.
- "Wetted" is right for rows 1314, 1315 (Rich p. 1058), 1317 (Dunham p. 646) and 1319 (Rieman p. 290), and rightly unstated for 1311 and 1322.
- Row 1312: 67 of 112 streams, medians, and Fig. 3's four streams steeper than 15 % (one with bull trout, at 15.6 %). Row 1313's numbers and its reading of the 92 %. Row 1316: 72 reaches, present to about 16 %. Row 1317. Row 1319. Row 1322 (p. 8 says wetted). Row 1323. Row 1324, also on p. 2-7. Row 1326's plausible second model, 10 reaches and 19 fish. Row 1327: 98 of 411, 0.7 to 13.8 %, the 15 % cut, not in the top model, 3 to 7 % in chapter 2. Row 1328: Fig. 11, n = 13, r2 0.75, p 0.0001, axis to 2 %. Row 1329.
- Edits to rows 99, 105, 106, 122 and 487 match their sources (Appendix S1 Fig. 1 reads about 0.98 at 15 %).
- Baselines: rows 95 (bar the finding above), 98, 99, 107, 108, 190, 474, 487, 1156, 1312, 1323 and 1324 say what the notes claim of them; link v0.117.1 holds 0.1049, 1.5 and 0.021; link's research file gives the MAD conversion as described; no source read here gives a bull trout MAD limit.
- Private text: none found in these rows (looked for clients, projects, hosts, paths and credentials).

## Not verified
- Row 124's "173 PDFs" and "three passages", and its web searches: the library now lists 174 PDFs for the collection, and the searches themselves were not rerun.
