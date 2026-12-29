# Review round 1b: the claims

## Checklist read

- `code-check.md`: the prose of the Mechanisms headings through "Written data outlives the fix", and "Documentation Staleness"; the prose of "Serialization loses meaning silently" and "One fact derived twice" was not read past the index line, nor were the 24 other stand-alone, security and spreadsheet headings. Some long paragraphs were read cut short.
- `code-check-r.md`: "Postgres row order is never fixed...", "A database driver's value is not a base R type", "`sort()` and `order()` collate by `LC_COLLATE`...", "A test from n random resamples cannot report a p below 1/n...", each in its first 40 lines. The other headings (about 144) by index line only.
- `code-check-spatial.md`: "A name is not a key: `GNIS_NAME`...", "FWA main flow is not edge type 1000 alone", "A Freshwater Atlas main stem's downstream end...". The other 100 by index line only.
- `code-check-shell.md`: "A failed `git fetch` leaves the comparison...". The other 77 by index line only.
- `code-check-python.md`: not read, the diff changes no Python.

This half covers the claims, not the R code's own correctness. index, diff and changed files read from file (the changed files through the checkout at 6d59fe23, whose tree they copy).

## Findings

- **[severity: bug]** research/large_rivers.md:85 — "none of these fish was aged" does not hold for the catch. The script reads `age` from `fish.rds` only (the measured fish), and that is blank there. The same extract's counts table records an age code for many of the same visits. On the 61 chinook visits, `0+` is on 4 (41 fish) and `1+` on 11 (221 fish). On the 95 coho visits, `0+` is on 25 (786), `1+` on 13 (337) and `2+` on 4 (99). `data/fdis_age_codes.csv` reads all three as known ages. A reader takes the sentence as "no ages exist", when recorded ages are direct support for "the fish were young" and none is over 2. `planning/active/task_plan.md` ticks "lengths and age codes where recorded, and on how many visits they are" (Phase 2), which was done for lengths only. Fix: tabulate the count ages, or say only that the measured fish carry no age and that the counts do. (Read from the 2020-11-16 `counts.csv` by visit and species, before any hauls or repeat handling, so the final counts can differ a little.)
  - **Rule:** code-check.md "The probe is broken before the world is"

- **[severity: bug]** research/large_rivers.md:87-89 — "The rest are spread thinly, but they carry the result too: with the Lower Iskut left out, chinook were caught on 26 of 89 visits and coho on 67 of 141". "The rest" is the visits outside both groups, but the figures still hold the Kitlope's 50 and 51 visits. Without both groups, chinook were caught on 19 of 39 and coho on 44 of 90 (log's by-group tables; recounted from the evidence). The conclusion stands, but the numbers are not evidence for the sentence.
  - **Rule:** code-check.md "One fact derived twice"

- **[severity: bug]** research/large_rivers.md:93 — "How the counts would be read was set before any rate was compared." The counts that decide the rule were already known when it was written. The specification itself says so: visits, catches, streams and groups above each limit had been seen, and they are exactly what the 10 visits, 5 rivers and 3 groups test reads. That only the Lower Iskut could have shown steelhead was also known (plan, Phase 2, "review"), and it is what the "fewer than 3 groups" clause turns on. The exploration table had printed the share caught above each limit beside catches in the classes below. So the rule was fixed before any model, not before its own inputs, and the page presents it as pre-registered. Fix: say it was set after the counts above the limits were known and before any ratio was fitted.
  - **Rule:** code-check.md "Verification that reads its own output"

- **[severity: bug]** planning/active/findings.md, "Analysis specification", opening paragraph — "No ratio, no age and no class split on this population had been computed." The exploration table a few lines above holds a class split for all three species (chinook 10–30: 37 of 446 and 30–100: 15 of 144; coho 10–30: 135 of 432 and 30–40: 35 of 81; steelhead 10–30: 15 of 454 and 30–60: 17 of 122). It is on the same visits but for the edge-type and lake filters: the final chinook river-polygon 10–30 class is 37 of 440. "On this population" is only literally true. Fix it under "Results", since the specification is fixed: name the split that had been seen.
  - **Rule:** none

- **[severity: bug]** research/large_rivers.md:11-12, NEWS.md:3, research/README.md:29 — "no sign that they use those rivers less than smaller ones" is stronger than the table. The coho ratio on the comparison the page calls closest is 0.97, with a lower end of 0.58. The class ratios are 0.85 for coho over 80 m³/s and 0.74 for chinook at 100–200. Raw coho catch falls from 55 % to 38 % between the two classes above the limit. The page's own bullet has the supported form: no reading *shows clearly* less use, and a rate a quarter or a third lower cannot be ruled out. The answer paragraph, NEWS and the index drop that, and NEWS then draws "so the records support clearing" from it, although the specification says the ratio is never used to decide that point. Fix all three: "no clear sign", and rest the support on the repeated catches.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: bug]** research/large_rivers.md:128 — "The Province's fish observations agree where they name a life stage, which is seldom." Neither half holds. On the Bulkley above steelhead's limit, 83 of 103 steelhead records name a stage, and all 83 are adults, so there they name no young steelhead at all, which is what the reports say rears there. Over chinook, coho and steelhead above their limits, 102 of 244 records name a stage. What is seldom is a *young* stage: 18 of 244. Fix: "They seldom name a young stage; where they do ...", and say that no record names a young steelhead on the Bulkley above the limit.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: bug]** research/large_rivers.md:38-39 — "every visit above a limit is on one [a mapped river polygon]" is true only of unregulated visits. Of the regulated visits above the limits, 35 for coho and 35 for steelhead, on the Bridge River, are not on a polygon, and the tuning did score those (log: "35 on regulated (32 caught)" and "(34 caught)"). Regulated visits are not set apart until the next paragraph. Fix: "every unregulated visit", as line 141 has it.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: bug]** inst/NOTICE.md, "Quotes from published sources" — `research/large_rivers.md` quotes two reports seven times and joins `QUOTED_DEFAULT` in `scripts/0280-literature-verify.R`, but this section, which names every other file on that list, does not name it. The task plan ticks the notice as done.
  - **Rule:** code-check.md "Documentation Staleness"

- **[severity: bug]** planning/active/task_plan.md, Phase 4, second box — ticked, and says "The submission workbooks cover neither river (review), which the page says in one sentence". The page does not mention the workbooks. Add the sentence or correct the box.
  - **Rule:** code-check.md "Verification that reads its own output"

- **[severity: fragile]** planning/active/findings.md, "Results", "Beyond the plan" bullet, and research/large_rivers.md:108 — "two reports ... describe young steelhead, chinook and coho rearing on the Bulkley and Morice main stems". For coho the source does not. On the Bulkley it says only that fry "probably rear" there, and on the Morice it puts coho in side channels ("over 80% of the coho utilizing side channels compared to mainstem habitats", p. 47). The second report is cited here for steelhead alone. The page's bullet is honest about the Bulkley, but its bold lead, "Two reports describe rearing in both main stems", covers all three species. The coho quote on p. 49 is also followed by "these estimates are rough", and preceded on p. 48 by most coho rearing (two-thirds) being in tributaries; the page gives neither. Fix: limit the lead to chinook and steelhead, and add the caveat.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** research/large_rivers.md:7 — "(both at knowledge 15bd6731, on the published evidence build)". `data-raw/large_river_records.R` reads no evidence build: it reads the database's fish observations and its flow load of 2026-12-27, as the page's last bullet says. The clause is true of the first script only.
  - **Rule:** none

- **[severity: fragile]** research/large_rivers.md:4 — "`link`'s flow-limit issue ..., where the limits were cleared". The issue is open and `link`'s default branch still holds 100 for chinook and 40 for coho in `default_tuned` (read today). It was decided there, as line 10 says; "cleared" reads as done.
  - **Rule:** none

- **[severity: fragile]** CLAUDE.md:205-207 — "a promotion onto new evidence stales it, and the script then refuses until rerun on that build". The script refuses any evidence whose md5s are not those in `data/thresholds.csv`; rerunning is not what lifts the refusal, pointing `EVIDENCE_DIR` at the new build is. Nothing refuses or fails on the stale table itself, which the sentence can be read to promise. Fix: "the script then takes only that build; nothing flags the old table".
  - **Rule:** code-check.md "A guard that fails toward pass"

## Checked and holding

- Every number in the page's four tables, NEWS and the index rows matches `data/large_river_use.csv` or the logs, at the rounding shown. So do the lengths, regulated counts (673, 537, 486, 575, 185, 223, 105), no-area counts (24, 46, 40; 9, 18, 0), the rivers and groups with a catch, and the 13 and 20 rivers in the fits.
- Recounted from the evidence by a separate script: chinook 61 of 172, coho 95 of 224, steelhead 0 of 177; no unregulated visit above a limit off a river polygon; one Bulkley or Morice visit above 40 m³/s, with no area; 75 Lower Iskut visits from 2015 and 2016; no Kitlope visit at 10–30 m³/s.
- The eleven steelhead fry records sit on one segment about 190 m from the Morice's downstream end.
- The verdict per species follows from the specification: chinook and coho pass the first test (61 visits, 9 rivers, 8 groups; 95, 15, 13; mostly young by length). Steelhead fails it, and its 78 possible visits are in one group, under the three needed, so "do not say".
- The quotes' rivers, stretch, years and life stages are right for chinook and steelhead, read in their passages, including the Telkwa to Walcott footnote and the 1982 boat survey.
- Rows 119, 333 and 341 say what the page says of them. The regulated definition matches `R/link_regulated.R`. The rule grid has a lower size limit only.
- Private text: the added lines and the branch's commit messages were searched for home paths, machine names, hosts and ports, credentials, e-mail addresses and references to other repositories; none private found. The repository's sweep found nothing in its commits mode; its tree mode did not finish in 110 s on this loaded machine, so it is still to be run.
