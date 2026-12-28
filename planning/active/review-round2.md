# Review round 2 (#544): the whole branch, most weight on `6d168eb6`

## Checklist read
- `code-check-python.md`: in full.
- `code-check.md`: the prose of the 14 H3s under "Mechanisms" (table rows skipped; a few very long paragraphs read to their first 900 characters), "Documentation Staleness", "An assertion that matches an interpolated value cannot see the claim around it", "Extracted PDF text carries corrupted glyphs, and a tolerant parser turns them into wrong numbers"; the other 22 H3 not read.
- `code-check-r.md`, `code-check-shell.md`, `code-check-spatial.md`: headings only (139, 78 and 103); no section read. The R in the diff is one test file, which round 1b ran; no shell or spatial code.
- index, diff and changed files read from file (of the logs, the repick, the proposed anchoring check and the rearing proposed-against-control compare).

## Findings

- **[severity: bug]** data/literature_evidence.csv:483 (row 482), :487 (row 486), :1328 (row 1327); research/habitat_literature.md:183-184; research/habitat_weights.md:87-91; inst/method/baselines.csv:14 — Mochnacz 2021 is reported as finding no effect of gradient. The same thesis's chapter 2 found the opposite, and it is the strongest evidence held for a limit near 10 %. Round 1 introduced this: it added the thesis to the "no effect" side from chapter 4 alone.
  - Evidence, chapter 2 (275 sites, juveniles, 2014-2015; printed page = PDF page):
    - p. 44: "Results from the top five single-season occupancy models indicated strong quadratic effects of stream gradient and elevation on occupancy".
    - p. 47: gradient and its square are in all top five models (cumulative weight 0.96).
    - p. 55: "stream gradient had the greatest influence on juvenile occupancy. The presence of juveniles across a narrow range of stream gradients ...".
    - Table 2.4, p. 67: Grad 1.04 (SE 0.46), Grad squared -1.73 (SE 0.57).
    - Fig. 2.3, p. 70, read from a render: fitted juvenile occupancy is about 0.9 at 5 %, about half that near 8.3 %, and near 0 at 10 %. The interval above 8 % is very wide (up to about 0.8), with few sites there.
  - Chapter 4 (411 sites, a GLM with temperature and thermal sensitivity added) is where gradient "was not in the top model" (p. 158). Row 1327's note gives that, and only "Chapter 2 gives 3 to 7 %" for the other.
  - Statements this makes false:
    - row 482: "1327 (Northwest Territories) tested it and found none".
    - row 486: "three found no effect (data rows 1316, 1318 and 1327)", and that what exists is no graded reach-scale curve apart from the studies it lists.
    - habitat_literature.md:183: "gradient made no difference in ... the Northwest Territories (row 1327)".
    - habitat_literature.md:184: "none of these papers draws a cut-off from its own data". Chapter 2 sets core habitat at over 3.0 and under 7.5 % from its own occupancy results (pp. 44-45).
    - habitat_weights.md:87: "None is a graded reach-scale occupancy curve", followed by a two-against-three split. Fig. 2.3 is a graded presence-and-absence curve of juvenile occupancy by site gradient.
  - Why it matters: the counterevidence is not stated fairly. The register's "Against it, toward a lower limit", the table and Gradient paragraph in habitat_literature.md, planning/active/link_proposal_draft.md:20 and open decision 1 in planning/active/task_plan.md all omit it, and the owner is being asked whether 15 % stands on that list. It does not by itself defeat 15 %: one northern watershed, few sites above 8 %, a wide interval, and a later model that dropped gradient.
  - Fix: append a row for chapter 2 (p. 44 or p. 55 quote, `qual`, the figure's reading and its interval in the note). Correct the five places above to say the thesis reads both ways. Name it on the "against, lower" side of the register, the write-up, the draft and the open decision. The register edit and any pinned row need the generated page rerun.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: bug]** data/literature_evidence.csv:1314 (row 1313) — "averaged over four models that also carry the tributary's slope (Table 2)" is false. Round 1 wrote this sentence, following its reviewer's wording.
  - Evidence: Rich et al. 2003 Table 1 (p. 1056). The composite averages the models whose weight is over one-eighth of the largest: "Width, gradient, LWD, brook trout" (0.49), the same with main-stem abundance (0.30), "Width, gradient, LWD, main-stem abundance" (0.12) and "Global" (0.09). Only the global model carries tributary slope. The four share width, gradient and woody debris.
  - Why it matters: the note tells a reader the gradient effect is adjusted for a second slope measure, when 91 % of the weight is on models without one.
  - Fix: "averaged over four models, all with width and woody debris; only the global one (weight 0.09) carries the tributary's slope". Row 1315's "averaged over four models" is right.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: bug]** research/tuning/blocks/bull_trout_rearing.yml:32-33 and the generated research/tuning/bull_trout_rearing.md:21 — "two papers read Idaho's bull trout as rare or absent on reaches only about as steep as link's limit" misstates the reading. Round 1 added it.
  - Evidence: Hagen 2008 p. 17 has rearing "generally limited to ... <10% gradient", and Rich et al. p. 1060 has bull trout rarely in streams "with a gradient greater than 10%". Both put the fish below about link's limit and rare or absent above it. The sentence says they are rare at the limit.
  - The same addition weakens yml:45 (page line 94), "the steepest gradient of each source cited above is above link's": the two papers now pointed to above set 10 %, under link's 10.49 %.
  - Fix: "rare or absent on reaches steeper than about link's limit", and in the second place "of each source that gives a gradient here" or name the three (rows 95, 98 and 190). Then rerun the page.
  - **Rule:** code-check.md "Documentation Staleness"

- **[severity: fragile]** planning/active/link_proposal_draft.md:24 — both "Evidence and rows" links are pinned to `d3ed7d61`, the commit before round 1's fixes, so the draft sends link's reader to the text round 1 found wrong.
  - Evidence: at that commit habitat_literature.md:182 says of the two Idaho studies "both report bull trout on steeper reaches", which Rieman and McIntyre's Fig. 3 contradicts. baselines.csv there says 10.49 % is a value "which no source gives" and that the 1 % is of "bull trout and cutthroat trout records, pooled". The draft's own bullets now say otherwise.
  - Fix: re-pin both links to the last commit that touches the two files, after it is pushed (`6d168eb6` was not on origin when read).
  - **Rule:** code-check.md "Documentation Staleness"

## Checked and right
- **Figures, rendered again.** Rieman and McIntyre Fig. 3: highest present point at 10.0 %, six empty reaches above it (about 10.4 to 13.8 %). Their Fig. 2: two present sites at about 1.5 m, fish under 150 mm. Dunham and Rieman Fig. 8: six present reaches from about 11.5 to 16.4 %. Rich Fig. 3: four streams over 15 %, one with bull trout (15.6 %). Isaak Appendix S1 Fig. 1: about 0.95 at 12 % and 0.98 at 15 %, where the axis ends.
- **Rows** 95, 98, 105, 106, 122, 190, 1311, 1312, 1314 to 1326 and 1328 to 1331 against their source text: quotes, values, units, bounds and notes hold. For 487 the figure was read, for 124 nothing was rerun, and 1327's quote and its chapter 4 facts hold.
- **Rows 1330 and 1331:** page 1060, the sentence and both cited sources are right.
- **Retune numbers** in habitat_literature.md, baseline_anchoring.md, NEWS.md and the draft match the repick log and csv: 65.3/73.7, 30.6/42.3, 0.7, 0.6/9.9, 39.8/43.2, 224.9/77.4, 236.9/81.9, 241 rules, and the 1.96 SE picks.
- **Counts:** 1,331 rows, 21 new, three new papers and six held sources, 17 codes, CH 297, BT 204, CO 174, WCT 66, flow 429, thermal 300.
- **Width and MAD notes** in the register, NEWS.md and the write-up agree with their rows.
- **Private text:** no home path, login, host or credential in the branch's added prose (those kinds searched).

## Not verified
- Row 124's searches; the in-flight test run and quote gate; the 2026-12-27 gate log, which was being rewritten.
