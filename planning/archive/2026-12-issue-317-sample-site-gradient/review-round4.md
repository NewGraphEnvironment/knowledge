# Code-check round 4: #317 branch (verifying d6830503)

## Checklist read

- `code-check.md`: the prose of every H3 under `## Mechanisms`, with table rows skipped. I read "A proxy is not the property", "One fact derived twice" and "Verification that reads its own output" closely, and skimmed the rest.
- `code-check-r.md`: no heading read in full. d6830503 changes the script in comments only, which I checked: `git diff 54a9fde HEAD -- data-raw/ R/` is the eight comment lines at `data-raw/sample_site_gradient_check.R:27-30`.
- Round 3's findings and enumeration (`planning/active/review-round3.md`) and `git show d6830503`.
- The committed log, `scripts/logs/habitat/20261202_sample_site_gradient_check.txt`: lines 1-40 and 384-392.
- The script's lines 195-335 and 500-552: matching, repeats and the main population.
- Probes, read-only, in the session scratchpad (`rv4/probe.R`, and a rerun of `rv3/probe5.R`). They read only the ignored `data/sample_site_gradient/` files and `data/fdis/build/sites.rds`. They reproduce the log's 571 repeat pairs, 24,216 main rows, 17,064 matched pairs with an FDIS gradient and 12,860 within 0.5 points.
- Planning files: d6830503's changes to `task_plan.md` and `findings.md`, grepped for home paths, host names, ports and credential references. I found no private text.

index, diff and changed files read from file

## Findings

- **[severity: bug]** `research/field_gradient.md:214-217`, the rewritten Caveats bullet "Repeat readings are logged, not compared with the model". It says the repeat pairs are "(571 pairs, every kept site, not placed)" and that "their sites are not the main comparison's". Both population claims are wrong.
  - **Most of them are main sites.** Script lines 268-277 build the pairs from layer sites that are dated and not `in_fdis`. Line 510 defines main as `stream_branch`, layer, `!in_fdis` and `dated`. So every pair site placed on the stream branch is a main-comparison site. The log says as much: L8 keeps these sites ("the same place, kept"), and L384-389 stratifies main by `fdis_place_only` (1,823 main sites have an FDIS visit within 100 m on another date). The probe (`rv4/probe.R`) finds 489 of the 571 pair sites in main.
  - **Nearly all are placed.** The probe finds 556 of the 571 placed. The log's own wording is "every kept site (not only the stream branch)" (L21), which says the read is not restricted to placed sites, not that the sites are unplaced.

  This is round 3's mechanism one axis over. A group picked out by a proximity test is given a population claim that nobody measured, here "not the main comparison's". It also matters for the cut. The repeats' separate population was the reason given for not comparing them with the model, and in fact 489 of them sit inside main. A smaller point: the rewrite dropped the old bullet's qualifier ("two surveys within 100 m … may have read different stretches, and 100 m can reach a neighbouring stream"). Round 3 relied on that qualifier to pass the labels "the same place" (script 226-227, L8) and "how far a field reading repeats" (script 266, L21). The new heading calls the pairs "Repeat readings" with only "not on one card" to qualify it. Suggested wording: "(571 pairs, read on every kept site whether or not it is placed on the stream branch; 489 of them are main sites)". Restore the stretch and neighbouring-stream hedge, or name the pairs by their test.
  - **Rule:** code-check.md "One fact derived twice" (a population claim set down without counting it), and the round 3 mechanism

- **[severity: fragile]** `research/field_gradient.md:206-207`, "not a different kind of measurement from #121's: the same card". d6830503 left this unchanged (round 3 row 37, rated O). The new sentence after it says the matched pairs "agree closely but not always exactly", but not why. Round 3's probe, rerun here (`rv3/probe5.R`), reproduces the cause. Of the 7,823 matched pairs whose card holds two differing rows, the layer's `GRADIENT` equals the two-row mean exactly at 2,886 and the first row at only 29. #121 compared the first row, `gradient_pct` (`data-raw/site_gradient_check.R:7`; `fdis_export.md:318`). So where a card has two rows, the layer often stores a different summary from the one #121 compared. That bears lightly on row 21's "That is the level #121 found" (0.668 against 0.678). The sentence does not say so, and the share of main sites (FHIIP and RAB included) that carry a two-row mean was not measured. The card is the same, so this is minor. But the claim of like-for-like is still unqualified after a fix that touched the sentence beside it.
  - **Rule:** code-check.md "A proxy is not the property"

Nothing else in the three research files relies on what was cut. `grep -i "repeat|one value|0.664|0.626|571|292|level with"` over `field_gradient.md`, `fdis_export.md` and `README.md` finds no remaining reference to the repeat-against-model comparison. The README row never carried it.

## Closing table (rows d6830503 touched, and round 3 rows whose verdict depended on changed text)

| round 3 row | file:line | new text (abridged) | verdict | rests on |
|---|---|---|---|---|
| 23 | field_gradient.md:166-169 | repeat-against-model sentence cut; paragraph ends "but they come from 23 reports." | S | L90 (298 sites, 23 reports); nothing else refers to the cut sentence (grep) |
| 37 | field_gradient.md:206-207 | unchanged: "not a different kind of measurement from #121's: the same card" | O (fragile, finding 2) | `rv3/probe5.R`: layer = two-row mean at 2,886, = first row at 29, of 7,823 |
| 38 | field_gradient.md:207-209 | "agree closely but not always exactly (rank 0.977, median difference 0, 90 % within 1.7 points)" on 16,223 FDIS visits | S | L13-17: 16,223 pairs, spearman 0.977, absdiff_p50 0, absdiff_p90 0.0167 (1.67 points, so within 1.7) |
| 39 | field_gradient.md:209 | "so that pair shows the two hold the same surveys, not that two readings agree" | S | L9: 75 % within 0.5 at 100 m against 17 % at 1-3 km; rank 0.977 against 0.564-0.664 for other-date pairs (L30-32). Round 3 found the class slightly impure (layer sites sharing one visit), and "hold the same surveys" stands for the class |
| 41 | field_gradient.md:216-217 | "They are not on one card, as #121's two rows (rank 0.90) were" | S | `fdis_export.md:323` |
| 42 (dropped hedge) | field_gradient.md:214 | heading "Repeat readings are logged, not compared with the model." | S for "not compared"; the label lost the qualifier rows 84, 95 and 99 relied on (finding 1, last point) | no model figure beside the repeats anywhere in the file (grep) |
| 43 | field_gradient.md:215-216 | "571 pairs … 0.590 within a week, 0.564 a week to a year apart and 0.664 over a year" | S | L22, L30-32 |
| new | field_gradient.md:215 | "(571 pairs, every kept site, not placed)" | **N** for "not placed" | probe: 556 of 571 placed; L21 says "not only the stream branch" |
| new | field_gradient.md:217 | "and their sites are not the main comparison's" | **N** | script 268-277 and 510; L8, L384-389; probe: 489 of 571 in main |
| 65 | fdis_export.md:377 | "where the layer and the export hold one survey they agree closely (rank 0.977)" | S | L14 |
| 71 | sample_site_gradient_check.R:27 | "the matched ones show how closely the two cuts agree on one survey" | S | L13-17 |
| 72 (rewrapped) | sample_site_gradient_check.R:27-30 | the workbook and undated sentences, rewrapped with unchanged wording | S | L10 |
| 84, 95, 99 | script 226-227, 266; log L8, L21 | labels "the same place", "how far a field reading repeats" (unchanged) | S as labels in the script and log; the research qualifier was dropped (finding 1) | round 3's own basis was "research caveat 1 qualifies" |
| 21 | field_gradient.md:167-168 | unchanged: "That is the level #121 found at FDIS sites" | S (with finding 2's note) | 0.668 (L54) against 0.678 |
