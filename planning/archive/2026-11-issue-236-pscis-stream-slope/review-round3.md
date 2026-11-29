# Code-check round 3 (#235)

## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of all 14 H3s under `## Mechanisms` (table rows skipped).
- code-check-r.md, by heading (9 read): "Postgres row order is never fixed unless the query fixes it…", "`on.exit()`
  at a script's top level never fires", "`system2(stdout = TRUE)` warns on a non-zero exit…", "`match()` treats NA as
  a matchable VALUE…", "A database driver's value is not a base R type…", "Inside a dplyr verb, a column named like a
  local variable wins", "A `data-raw/` script must load the source tree…", "`sprintf(\"%g\", x)` writes `Inf`…",
  "Rscript reads a script as it runs…"; the rest (about 150) not read, no tool or shape of theirs in the diff.
- code-check-spatial.md, by heading (2 read): "FWA `upstream_route_measure` misses the next segment's start", "A
  relation between FWA watershed codes is not a place"; the rest (about 110) not read.
- code-check-shell.md, by heading: none read beyond the index (the diff's only shell is `system2("git", …)`, covered
  by the R heading above); about 120 not read.

Probes (read-only): the ignored per-crossing table `data/pscis_gradient/20261129_pscis_gradient.csv` this run wrote
was read with `readr` and stratified; `research/minimal_network_tuning.md`, `research/fdis_export.md`, `R/site_gradient.R`
and `data/tune/CH_rear_grades_record.csv` were read. The script was not run. The FDIS evidence the log names (md5
`c746c582`) is the published `visits_link.csv` (`evidence_md5` in the grade record): that holds.

## The mechanism

Rounds 1 and 2 and the enumeration name the shape as "a number read from one population written as another's". The
assumption underneath is narrower and reaches further: **a statistic is read as describing the label it is filed
under (a reading, a subset name, a stratum), when the label does not fix what was compared.** Four ways it shows:
(a) a figure is carried from another file under the name of this check's reading, when it was taken on another
reading or build; (b) a subset named for one property ("confirmed", a stream order, a distance class) is read as
that property's effect, when it differs from its complement in crossing type and in zero slopes; (c) a band or a
pull is quoted without saying whose value defines it; (d) a cause or a time ("because", "earlier", "not in the crew's
slope") is written beside a number that does not carry it. The enumeration checked each sentence's number against
the log, which catches a wrong value and cannot catch (a) to (d): the value is right and the label around it is not.
Its candidate set also left out the log's own prose (the flips header, the "by construction" line) and the script
comments the log repeats.

## Findings

- **[severity: bug]** research/field_gradient.md:40-41 — "Between the published reading and the full segment's own
  it does not choose: they rank crossings alike, as they did FDIS sites (0.678 against 0.690)." Neither FDIS figure
  is either of those readings. `minimal_network_tuning.md`:197-198 gives 0.678 for "the minimal segment's gradient"
  (the minimal network's own segment, the reading this script calls `minimal_direct`, not the full segment read
  through its parent), and 0.690 for "published full network", which line 233 there says is "on another link
  version": #92's link 0.66.0 build, whose full network was cut at every fish record (86 % of catches start a
  segment), not #145's link 0.78.2 `fresh_default` that this check's "full segment" reads. So "as they did FDIS sites"
  sets two readings of this check against two other readings on another build. The same parenthetical at :34
  correctly says "on the minimal network's own segments", so the two sentences in one paragraph give 0.678 two
  different names. NEWS.md:3 "the published gradient ranks the crews' slopes at 0.58 (FDIS sites 0.68)" makes 0.68
  the published gradient's at FDIS sites; it is the minimal own segment's (the like-for-like PSCIS figure is
  `minimal_direct` 0.580, so the gap stands, but under another name). The enumeration's rows 3, 8 and 36 read
  "holds".
  - **Rule:** code-check.md "One fact derived twice" ; code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: bug]** research/field_gradient.md:35-36, :72-73, NEWS.md:3, research/README.md (new row) — the
  "confirmed" subset is read as surer placement, and it is mostly a different kind of crossing. From the run's own
  per-crossing table (stream branch): confirmed crossings are 97.7 % at a link barrier row, 97.9 % PSCIS barriers or
  potential barriers, 98.8 % culverts and 2.6 % zero slopes; unconfirmed are 0 % at a barrier row, 3.4 % PSCIS
  barriers, 46 % culverts, and 39 % zeros (661 of the 1,365 unconfirmed are bridges, which carry no barrier row).
  The confirmed-within-25 m subset behind the headline 0.71 is 98.7 % culverts with 2.7 % zeros. On non-zero slopes
  alone every crossing ranks at 0.685, confirmed 0.693 against unconfirmed 0.584, and bridges at 0.683. So most of
  the move from 0.58 to 0.71 is leaving out zero slopes at bridges and other passable crossings, not placement. The
  write-up's caveat says "confirmed" is agreement with link rather than the right stream, but the answer ("Where a
  crossing is confirmed and snapped within 25 m the correlation is 0.71"), NEWS and the README row present 0.71 as
  the placement-sure figure, and the "Placement" bullet (:72-73) offers "Unconfirmed crossings barely rank (0.03 over
  1,365)" as placement evidence. The log carries the pieces (confirmed is mostly `at_link_barrier`; 9,920 of 10,000
  PSCIS barriers sit at a barrier row; the zero line) but no table holds crossing type or zero slopes fixed, so the
  attribution to placement has no source in the log. Snap distance is the control that does hold: on non-zero slopes
  it still falls 0.72, 0.69, 0.63, 0.53 across the bands, with a flat zero share (7 to 8 %).
  - **Rule:** code-check.md "A proxy is not the property"

- **[severity: bug]** research/field_gradient.md:65-67 — "Agreement falls with stream order (rank r 0.58 on orders 1
  and 2, 0.41 on order 4, 0.31 on order 5) and within 250 m above a river of 1 m³/s (0.48, against 0.63 farther than
  2 km)", filed under "It pulls toward the middle". The same composition shift: the zero share rises from 5.9 % (order
  1) to 13.7 % (order 4) and 19.4 % (order 5), and bridges from 5 % to 17 % and 23 %; on non-zero slopes orders 1 to 4
  rank at 0.66, 0.68, 0.69 and 0.62 (order 3 highest), and only order 5 falls (0.49). Within 250 m of a river the
  zero share is 14 % against 4.9 % beyond 2 km; on non-zero slopes the gap narrows from 0.48/0.63 to 0.61/0.69. The
  numbers are right; the sentence reads them as an effect of order and river distance, which the log cannot separate
  from zeros at bridges.
  - **Rule:** code-check.md "A proxy is not the property"

- **[severity: bug]** research/field_gradient.md:68-69 — "Open-bottom structures barely rank at all (rank r 0.07 on
  747), because half of them carry a slope of 0." A causal link the log does not carry, and round 2 removed the
  parallel claim for unconfirmed crossings (enumeration row 20, "a cause the log does not carry") while keeping this
  one (row 17, "holds"). The two have the same evidence in the log: Spearman over all pairs far below log r over
  positive pairs (OBS 0.068 against 0.546; unconfirmed 0.031 against 0.456), the comparison across different pair
  sets the write-up itself declines to draw (:57-59). The cause is in fact true (bridges with a non-zero slope rank at
  0.683 in the per-crossing table), so the fix is evidence in the log, or the same treatment as row 20; the two
  verdicts cannot both stand.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: bug]** scripts/logs/habitat/20261129_pscis_gradient_check.txt:474 (from data-raw/pscis_gradient_check.R:599-603)
  — the flips header says "the road fill is in the Atlas line's profile, not in the crew's slope". The field guide
  sends the crew beyond the right-of-way only at a lake, wetland or larger-river confluence; elsewhere the slope is
  taken "either upstream or downstream of the culvert" over an unrecorded length, so it can include the fill. The
  write-up's own caveat (field_gradient.md "The road") says the comparison "cannot separate fill from the stretch
  beyond it", which contradicts the log. The log's prose lines are in the enumeration's stated candidate set but this
  one has no row.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** research/field_gradient.md:78-79 — "Within one step of each key's ladder either side of its
  limit, 34 to 47 % flip (bull trout spawning, 18 % of 39)" does not say whose value defines the band. These are
  `band_flips_pct` (the band by the modelled parent gradient below the crossing); the band by the crew's slope
  (`meas_band_flips_pct`) gives 19 to 50 % and different keys at the ends (bull trout spawning 27 %, chinook 30 %,
  bull trout rearing 50 %). Round 2 named the reading for the flips sentence before it (row 21) and not this one (row
  22, "holds"); #121's write-up names it ("The band is the modelled", fdis_export.md:381).
  - **Rule:** code-check.md "One fact derived twice"

- **[severity: fragile]** research/field_gradient.md:95 "leftover working tables of an earlier link run", and the
  script comment at data-raw/pscis_gradient_check.R:346 "another, older reading of link's pick": the log says only
  "an unrecorded run". Nothing measured dates it relative to the published build; "earlier" is unmeasured (enumeration
  row 27 checks the counts only).
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** research/field_gradient.md:120-121 — the specification says "where a segment starts within
  1 m (all but 64 crossings) the segment ending there is the one below". The code reads the segment below wherever a
  segment starts from 1 m below to 5 m above the crossing (`abs(offset_m) <= 1` or `1 < offset_m <= 5`,
  pscis_gradient_check.R `break_class`), as its own header says ("within 5 m above it"). The count is the same on
  this run only because no crossing fell in the 1 to 5 m class; the stated rule is not the code's.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** research/field_gradient.md:70-71 — "most of the stream branch's 772 zeros (537) sit at the
  1,365 crossings that are not confirmed, against 235 at the 9,218 that are, and 366 of them at bridges." The 366 is
  of the 772 (log: CBS 383, OBS 366, OTHER 23); the sentence's nearest antecedent is the 537 unconfirmed zeros, a
  population the log does not split by type (in the per-crossing table it is 325 of 537).
  - **Rule:** code-check.md "One fact derived twice"

## The enumeration file

Rows misread: 3 and 36 (FDIS 0.68 named the published gradient's in NEWS), 8 (0.678/0.690 are neither reading, and
0.690 is another build), 17 (a "because" passed as a number), 22 (the band's reading unnamed), 27 ("earlier"
unmeasured), 34 (the 1 m rule is not the code's). Missing from the candidate set: the log's flips header (road fill),
the log's "by construction" and "link's cut" lines (those two hold), the order and river-distance sentences read as
effects (rows 15 and 16 check the values only), and the confirmed subset's composition behind rows 5, 20, 36 and 37.
The code itself: no defect found (placement equivalence is an accepted tradeoff; the top-level `on.exit()` never
fires, which costs nothing here because the process ends).

index, diff and changed files read from file
