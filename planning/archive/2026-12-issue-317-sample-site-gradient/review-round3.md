# Code-check round 3: #317 branch (sample-site gradient check)

## Checklist read

- `code-check-python.md`: in full (no Python in the diff).
- `code-check.md`: the prose of every H3 under `## Mechanisms`, with the table rows skipped. I read "A guard that fails toward pass", "A fixture that cannot reach the failure mode", "A proxy is not the property" and "One fact derived twice" closely. The other ten I skimmed. I read no "Rules that stand alone" sections.
- `code-check-r.md`, by heading: "`on.exit()` at a script's top level never fires", "`system2(stdout = TRUE)` warns on a non-zero exit…", "`match()` treats NA as a matchable VALUE…" and "Postgres row order is never fixed…". I did not read the other headings, about 160 of them.
- `code-check-spatial.md`: no heading read in full this round. Round 1 read the bcdata, BC WFS cap and FWA headings, and nothing in the script changed after the log's commit.
- `code-check-shell.md`: index only (no shell in the diff).

Provenance: the log names `54a9fde` with no uncommitted changes. `git diff --stat 54a9fde HEAD` touches only `research/field_gradient.md`, `planning/active/findings.md` and the log, so the committed script wrote the committed log. I wrote the read-only probes to the scratchpad (`rv3/probe*.R`). They read only the ignored `data/sample_site_gradient/20261202_layer.rds`, the per-site CSV and `data/fdis/build/sites.rds`, and they reproduce the log exactly: 53,546 kept, 17,551 matched, 17,064 with an FDIS gradient, 12,860 within 0.5 points, 571 repeat pairs split 126/153/292 at rank 0.626/0.590/0.564/0.664, main 24,216, RAB 2,129, near 4,552. That gives the numbers below the same populations as the log. Planning files: no private text found. The probes printed consultant names from FDIS's `agency` field once, and none is reproduced here.

index, diff and changed files read from file

## Mechanism

All four earlier defects, and the two below, come from one assumption. **A population picked out by closeness in space or time is named by the provenance it is presumed to have, and nobody measured whether the test separates that provenance.** The tests are: same date within 100 m, 100 m to 1 km away on the same date, 1 to 3 km away, within 100 m on another date, and the gap in days. The names are "the same survey", "one value", "another survey", "two crews", "the same place" and "a field reading repeats". A corollary is that a statistic on one such population is set beside a statistic on a population defined another way, as if the two measured the same sites.

Where it reaches:
1. The 100 m same-date match, called "the same survey" (script 26-28, 289, 296-300, 311; research "How it was judged", "What this is not", Specification; README; `fdis_export.md`). Round 1 fixed the main population's name. The other side of the same test is that the matched pairs are said to "carry one value". That claim has not been checked (finding 1).
2. The pairs 100 m to 1 km apart on the same date (script 230-237, 296-300, 546-548; research caveat). Fixed in round 2. Probed again: supported.
3. The pairs 1 to 3 km apart, called "another survey" (script 233-234, 300; research caveat). It is a reference label, and its 17 % rate fits chance agreement. Supported as a label.
4. Within 100 m on another date, called "the same place" or "a repeat" (script 226-227, 265-267, 293, 317; research "The answer" and caveat 1). Round 2 fixed the crew wording and the gap split. The comparison with the model is still made across two populations (finding 2).
5. The gap classes, labelled "one crew on consecutive days" (script 266-267; research caveat 1). Probed: 116 of the 126 week pairs share the layer's `AGENCY_NAME` with the FDIS visit's `agency`, and 88 are one day apart. Supported.
6. An undated layer site within 100 m that carries the workbook's gradient, called "the same record" (script 249-250; research "What this is not"). 289 of the 295 workbook sites with any layer site within 100 m carry its gradient. Supported.

## Enumeration (table)

Verdict key: S = supported, O = overstated, N = not supported. The evidence column gives a log line (L#), a script line (R#) or a probe.

### research/field_gradient.md (the lines the diff writes or changes)

| # | sentence (abridged) | verdict | rests on |
|---|---|---|---|
| 1 | Header: Verified 2026-12-02, issues, both scripts and logs, the builds' runs, PSCIS read 2026-11-29, sample sites read 2026-12-02 | S | L1-2, L38-39 |
| 2 | Header: Status, PSCIS and sample-site checks done; #70's Members table holds what is next | S | (process claim) |
| 3 | "Three field checks exist: #121's…; this file's first, on assessed road crossings; and its second, on the … sample sites and the FISS submission workbooks" | S | the file's structure |
| 4 | What was asked: "How closely does the published gradient follow … at the sites that are not FDIS electrofishing visits?" | S | the question; qualified by caveat 2 |
| 5 | "#121 compared FDIS electrofishing sites." | S | `fdis_export.md` |
| 6 | "The … layer (read 2026-12-02) holds the site cards from three inventory databases (FDIS, FHIIP and RAB)" | S | L2-3 |
| 7 | "most of them surveyed between 1995 and 2005" | S | probe: 90 % of dated kept rows, 81 % of all kept |
| 8 | "two thirds of them are not FDIS electrofishing visits" | S (approx.) | 67.2 % unmatched (L7). About 1,700 of the 100 m-1 km sites are estimated to be the same survey. Only 12 of the 5,632 undated carry a nearby FDIS visit's gradient (probe). That leaves about 64 % |
| 9 | "What a sample site's gradient is. The same site card as FDIS's: [quote] … nearest 0.5 % (RISC 2008, pp. 13-14)" | S for the card | cited guide. The layer's stored value is not always the card's row (finding 1) |
| 10 | "The layer carries no method code." | S | probe: no method column |
| 11 | "coordinates are taken 'at the downstream end of the site' (p. 8) … at least 100 m on a stream under 10 m wide" | S | cited guide |
| 12 | "So each site is compared with the segment its downstream end starts in." | S | R405, `knw_link_place()` |
| 13 | "A site reading and a segment gradient are different quantities: the crew reads a stretch of a hundred metres or so…" | S | L253-262: 19,049 of 24,216 are 100 m or more |
| 14 | How it was judged: placed as FDIS's visits are (#91) | S | R362-382 |
| 15 | "set against link's published gradient …, the full segment's own and the whole Atlas line's, with #121's statistics" | S | R492-493 |
| 16 | "A rank correlation of 1 would mean … 0 that it orders them no better than chance." | S | definition |
| 17 | "A flip is a site on the other side of a published limit…" | S | `knw_gradient_flips()` |
| 18 | "The main comparison is the 24,216 dated sites … that are not FDIS visits (no FDIS visit on the same date within 100 m)." | S | L50, R511. The definition is given in the sentence and caveat 2 qualifies it |
| 19 | "Sites with no survey date (5,632) cannot be tested against FDIS, so they are left out of it." | S | L8 |
| 20 | "On those 24,216 sites, from 648 inventory projects, … 0.668, and 0.687 on the 23,790 above 0." | S | L54, L480, L484 |
| 21 | "That is the level #121 found at FDIS sites and #235 at road crossings with a slope above 0." | S | 0.678 and 0.685. The quantities differ slightly (finding 1, note) |
| 22 | "The 298 sites from the FISS submission workbooks (2001-2021) agree at 0.719, but they come from 23 reports." | S | L90; probe gives the date range |
| 23 | "A field reading repeats about as well as the model follows it: 292 sites … more than a year … rank-correlate with it at 0.664 (sites anywhere, not only on the stream branch)." | **N** | finding 2 |
| 24 | Table, row 1 (24,216, 0.668, 0.687, 2.5, 58 %) | S | L54-59 |
| 25 | Table, row 2 (full segment 0.672, 0.692, 2.5, 56 %) | S | L55, L60, L485 |
| 26 | Table, row 3 (Atlas 0.645, 0.666, 2.7, 60 %) | S | L57, L62, L487 |
| 27 | Table, row 4 (workbook 298, 0.719, 2.9, 49 %) | S | L90-95 |
| 28 | Table, row 5 (PSCIS) | S | the PSCIS log and section above |
| 29 | Table label "sample sites not FDIS electrofishing visits" | S | same definition as row 18; caveat 2 qualifies it |
| 30 | "FDIS sites against the minimal network's own segments rank at 0.678" | S | `minimal_network_tuning.md` |
| 31 | Shows 1: Atlas 0.668 against 0.645; p90 12.0 against 14.0; full segment 0.672, same median | S | L54-62 |
| 32 | Shows 2: 95 %, 73 %, 18 % | S | L197, L199, L221 |
| 33 | Shows 3: confirmed 0.695 against 0.598; 0.697 to 0.475 by snap band; names match 4,494 of 4,541 at 0.708; "Placement matters most" | S | L350-352, L422-430, L362-364. The snap band's range (0.22) is the widest of the strata |
| 34 | Shows 4: lengths 0.535, 0.662, 0.671, 1,162 at 0.655; past the top 0.651/0.676; starts a segment 0.608/0.675; near a river 0.657 against 0.600; orders 0.685, 0.630, 0.560 | S | L254-262, L278-280, L338-340, L290-291, L226-234 |
| 35 | Shows 5: 353 from 2005 on, 16 projects, 0.507; 0.648 to 0.694 | S | L462-468 |
| 36 | Shows 6: each flip share and n, band 28-41 % (BT spawning 20 % of 60), Atlas more often for every key (chinook 16.2 %) | S | L560-587 |
| 37 | Not: "No change to the gradient a rule reads, and not a different kind of measurement from #121's: the same card, at more sites, places and years." | O (minor) | finding 1, note |
| 38 | Not: "Where the layer and the FDIS export hold the same survey (16,223 FDIS visits), they carry one value (rank 0.977, median difference 0)" | **N** | finding 1 |
| 39 | Not: "so that pair shows the two share their records, not that two readings agree" | S | holds even with finding 1 (two derivations of one card) |
| 40 | Not: "The workbook sites are the same: the layer holds 289 of the 353 as sites with no survey date and the workbook's gradient." | S | L10, L15 (289 of the 295 within 100 m) |
| 41 | Caveat 1: "#121's yardstick was two rows on one card (rank 0.90)." | S | `fdis_export.md` line 323 |
| 42 | Caveat 1: "two surveys within 100 m … may have read different stretches, and 100 m can reach a neighbouring stream" | S | hedged |
| 43 | Caveat 1: "Pairs surveyed within a week …, often one crew on consecutive days, rank lower (0.590 on 126)." | S | L30; probe: 88 one day apart, 116 share the agency |
| 44 | Caveat 2 heading: "The FDIS match is by place within 100 m, and some of the same surveys lie further apart." | S | L9 rates |
| 45 | Caveat 2: "4,552 of the 24,216 main sites have an FDIS visit on the same date 100 m to 1 km away." | S | L400 |
| 46 | Caveat 2: "… the same gradient … at 36 %, against 75 % for the 100 m matches and 17 % …, so some are the same survey and more are the crew's other sites that day." | S | L9. The mix comes to about a third the same survey. Probe: the near set shares agencies at about the 100 m rate |
| 47 | Caveat 2: "Without the 4,552, … the other 19,664 at 0.672, so the answer does not rest on them." | S | L410 |
| 48 | Caveat 3: "298 sites from 23 reports, so its 0.719 rests on few crews." | S | L90 |
| 49 | Caveat 4: GIS coordinates every row carries; field coordinates not used | S | R142, L5. Probe: 20,841 field UTMs |
| 50 | Caveat 5: project count by `SOURCE_REF`; "the layer's 2,129 RAB sites in the main comparison carry none" | S | L450 |
| 51 | Spec: script, log, ignored directory | S | R81-83 |
| 52 | Spec, layer: 53,550 of 68,842; one below 0, three above 100; 1,196 zeros; 6 years read as undated | S | L2-5 |
| 53 | Spec, FDIS: "the same date and within 100 m, the nearest of the same-date visits (17,551 sites); the layer's survey ids do not join the export's keys" | S | L7, R206-215. Note: those 17,551 sites match 16,696 distinct visits (probe; finding 1) |
| 54 | Spec: "A same-date FDIS visit 100 m to 1 km away is logged beside it, and main is read without those sites too." | S | L9, L408 |
| 55 | Spec: workbook matched the same way, or undated by gradient within 0.5 | S | R248-259 |
| 56 | Spec, placement: 0230's snap; drops 278, 789, 1,036; workbook nearest only; 51,478 of 53,546 (35,141); 318 of 353; group from the snapped line | S | L41-42, R384 |
| 57 | Spec, segments: `knw_link_place()` window; parent refused unless published run; direct minimal differs at 51; 44,592 of 51,679 | S | L44-47, R421 |
| 58 | Spec, statistics: under 30 prints count only; walks on `pick` at 1 and 3; flips over groups and ladder, access on the site's segment | S | R495-498, R567-584 |
| 59 | Spec, builds: `knw_build_record()` both; flow load; link 0.78.1, fresh 0.56.0 | S | L1, L38-40 |

### research/README.md

| # | sentence | verdict | rests on |
|---|---|---|---|
| 60 | "#235 and #317, the gradient track's second and third field checks after #121's FDIS sites" | S | |
| 61 | "stream inventory sample sites placed as FDIS's visits are, 24,216 dated sites not matched to an FDIS visit against the published gradient (rank r 0.668; 0.672 without those with a same-date FDIS visit within 1 km)" | S | L54, L410 |
| 62 | "with the FISS workbook sites beside them (0.719 on 298) and the layer's undated copies of the workbook surveys" | S | L90, L10 |

### research/fdis_export.md

| # | sentence | verdict | rests on |
|---|---|---|---|
| 63 | "The same file's sample-site check (#317) reads the site cards that are not FDIS electrofishing visits, from the Province's stream inventory layer" | S (approx.) | as rows 8 and 18; this file carries no caveat, but the definition is the same |
| 64 | "the published gradient ranks them at 0.668" | S | L54 |
| 65 | "and where the layer and the export hold one survey they carry one value" | **N** | finding 1 |

### data-raw/sample_site_gradient_check.R: comments

| # | lines | claim | verdict | rests on |
|---|---|---|---|---|
| 66 | 4-9 | the question; #317 the third check; the published rules read the minimal parent's gradient since 2026-11-13 | S | CLAUDE.md, link#444 |
| 67 | 11-20 | layer, licence, three databases, the card quote, no method code, downstream end, compared with the segment it starts in; sentinel rule; zero kept | S | L3, R66, R405 |
| 68 | 21-23 | workbook slice "2001-2021, mostly 2006 on", five groups | S | probe: 311 of 318 placed from 2006 on; L4 |
| 69 | 25-26 | "the layer and the FDIS export are two cuts of the same database, and the export is electrofishing only, so a layer site that is an FDIS visit was compared by #121" | S | the layer's FDIS rows; loose, but harmless |
| 70 | 26-28 | "A site is the same survey as an FDIS visit when it has the same date and lies within 100 m" | S as the operational definition | R230-234 qualifies it |
| 71 | 28 | "the matched ones check that the two cuts carry one value" | **N** | finding 1 |
| 72 | 28-31 | undated layer site within 100 m with the workbook's gradient is the same record; undated out of main; the workbook slice adds no site twice | S | L10 (289 of 289 held are undated), R511 |
| 73 | 33-38 | placement as 0230; workbook nearest only; GIS UTM on every row; 20,841 field UTMs | S | R362-382, probe |
| 74 | 40-46 | method; floor of 30 set before the run; walks; flips over the key's groups, accessible segments | S | code |
| 75 | 48-55 | inputs, outputs (aggregates only), run line | S | code |
| 76 | 65-77 | constants' comments | S | 0230 / code |
| 77 | 127 | the BC WFS caps an un-paged read at 10,000 and still answers 200 | S | spatial rule; R128 |
| 78 | 137 | bcdata types an all-missing column as character | S | spatial rule |
| 79 | 145 | `SOURCE_REF` "clusters sites by crew and method; RAB rows carry none" | S | L450 shows RAB at 0 projects; "crew and method" is a description of a project |
| 80 | 149 | year before 1950 or after the read is a keying error | S | R150-152 |
| 81 | 165 | 0250's date parser | S | |
| 82 | 173 | a report parsed in several groups gives the same site | S | `distinct(site_key)` |
| 83 | 205 | same survey: the nearest point within same_m with the same date | S as definition | R206-215 |
| 84 | 226-227 | undated cannot be tested; within same_m on another date "is the same place, not the same survey" | S as a label | research caveat 1 qualifies "same place" |
| 85 | 230-234 | the 100 m test misses surveys further apart (GIS and field UTMs differ by up to hundreds of metres); some same survey, others the crew's other sites; rate logged against 100 m and 1-3 km; main read without them | S | L9, L408; findings p90 174 m |
| 86 | 249-250 | an undated layer site within same_m with the workbook's gradient is the same record | S | L10 |
| 87 | 265-267 | readings at one place on another date say how far a field reading repeats; those within a week often one crew on consecutive days; split by gap | S | probe (rows 43) |
| 88 | 351, 379, 381, 432, 462, 465 | 50k code shape; far-snap flag; ws50 mismatch drop; stream branch; site runs upstream; name test | S | code, 0230 |

### data-raw/sample_site_gradient_check.R: say() and block() titles

| # | line | string (abridged) | verdict | rests on |
|---|---|---|---|---|
| 89 | 102 | header with commit, link, fresh | S | L1 |
| 90 | 118 / 134 | layer as saved / read, with the WFS's own counts | S | L2 |
| 91 | 155 | layer rows, databases, dated, junk dates, projects, length, md5 | S | L3 |
| 92 | 178 | workbook sites with a gradient, groups, dates | S | L4 |
| 93 | 184 / 187 | funnels | S | L5-6; R189 asserts the partition |
| 94 | 289 | "Same survey (same date, within %g m) as an FDIS visit … %d of those carry an FDIS gradient" | S as a defined label | L7 |
| 95 | 293 | "%d undated (never matchable…); %d dated within %g m of an FDIS visit on another date (the same place, kept)" | S as a label | L8 |
| 96 | 296-300 | near counts, twins, the three rates labelled "(the same survey)" and "(another survey)" | S | L9; reference labels, and the mix is stated |
| 97 | 305 | workbook sites the layer holds | S | L10 |
| 98 | 311 | "the layer against FDIS at the same surveys …: shared records, not a second reading" | S | finding 1 does not contradict "shared records" |
| 99 | 317 | "the same place on another date …: how far a field reading repeats…" | S as a label | the prose qualifies it |
| 100 | 325 | by how far apart they were surveyed | S | L28-36 |
| 101 | 335, 341-342, 347 | latency, builds, flow load | S | L37-40 |
| 102 | 369 | snapping message | S | |
| 103 | 390 / 393 | placement drops; placed | S | L41-42 |
| 104 | 406 / 407 / 419 / 429 / 468 / 477 | groups not built; segments; parent table; direct minimal; stream branch; walks | S | L43-48 |
| 105 | 513 | populations: "the layer's sites not FDIS visits 24216 (the main comparison); the layer's FDIS visits 15422 …" | S as a label | L50, R511 |
| 106 | 520-552 | block titles for main and the strata, incl. 522 "#121's population, read from the layer", 546 "a survey the 100 m test may miss", 548 | S | code; 546 is hedged |
| 107 | 555-559 | above 0 | S | L480-556 |
| 108 | 585 / 589 | flips titles | S | R567-584 |
| 109 | 595 | per-site table (ignored) | S | `.gitignore` |

## Findings

- **[severity: bug]** `research/field_gradient.md`, "What this is not" ("Where the layer and the FDIS export hold the same survey (16,223 FDIS visits), they carry one value (rank 0.977, median difference 0)"), `research/fdis_export.md`, the new sentence ("where the layer and the export hold one survey they carry one value"), and the script's comment at `data-raw/sample_site_gradient_check.R:28` ("the matched ones check that the two cuts carry one value"). The matched pairs do not carry one value, and the log's own figures say so: only 75 % agree within 0.5 points (L9, 12,860 of 17,064), and the p90 absolute difference is 1.67 points (L17). A read-only probe on the same pairs finds a cause. `fdis_export.md` defines FDIS's `gradient_pct` as the card's first row's mean and `gradient2_pct` as the second's. The probe reproduces the log's 17,064 and 12,860. In it, 8,557 pairs (50 %) are exactly equal. Of the 7,823 matched pairs whose two card rows differ, the layer's `GRADIENT` equals the first row (the export's `gradient_pct`) at only 29, and equals the mean of both rows exactly at 2,886. Of the 4,204 pairs that differ by more than half a point, 2,353 are within half a point of that two-row mean. So where a card has two readings, the layer usually stores a value derived from both, and the export stores the first. The pairs share their records but not their value. The same probe finds the 17,551 "same survey" sites matched to only 16,696 distinct FDIS visits. 1,671 layer sites share a visit with another layer site, and in about 318 of those 816 groups the layer sites sit at different coordinates. So the 100 m class is not purely one survey either. Rank 0.977 and a median difference of 0 are true; "one value" is not. This also bears lightly on row 37 ("not a different kind of measurement from #121's: the same card") and on row 21's set-beside with #121. Where a card has two rows, the layer's value is a two-row mean and #121's is the first row's, which is a slightly smoother reading. Say what the matched pairs show (half identical, three quarters within the card's precision, the layer often holding the mean of the card's two rows), and drop "one value".
  - **Rule:** code-check.md "A proxy is not the property"

- **[severity: fragile]** `research/field_gradient.md`, "The answer": "A field reading repeats about as well as the model follows it: 292 sites within 100 m of an FDIS visit surveyed more than a year earlier or later rank-correlate with it at 0.664 (sites anywhere, not only on the stream branch)." This keeps the comparison round 2 flagged: the repeat's 0.664 (292 pairs, every kept site) is set beside the model's 0.668 (24,216 main sites, the stream branch). The parenthesis discloses the mismatch but does not remove it, and round 2's own "level with the model" made the same cross-population comparison. The probe takes the model's correlation on the same sites, joining the per-site CSV's `parent` to the reconstructed pairs:
  - **Over a year apart:** the repeat is 0.658 on the 283 placed sites, against 0.696 for the model. On the 258 of them on the stream branch, it is 0.627 against 0.671.
  - **All 571 pairs:** 0.630 against 0.671 on the 556 placed. On the 489 on the stream branch, 0.583 against 0.651.
  - **Within a week:** 0.612 against 0.715.
  - **A week to a year:** 0.569 against 0.526. This is the only class where the repeat leads.

  So on the same sites the model follows the crews' reading a little more closely than a second reading at the place does (by about 0.04 to 0.07), in every class but one. The sentence also rests on the gap class that suits it best. The 153 pairs a week to a year apart rank at 0.564, and they are named nowhere in the prose. Set the two statistics on one population (the placed pairs, or the stream-branch pairs) and report them as they come out. Or state the repeat figure without the comparison.
  - **Rule:** code-check.md "One fact derived twice" (compute a measurand and the figure it is set beside on one population)

No other row is unsupported. The script's code was checked for the four R traps read above. The top-level `on.exit()` never fires, but `Rscript`'s exit closes the connection, so nothing is lost. `match()` at R245 and R455 sees no `NA` key on the right-hand side. No Postgres pick depends on row order: `xref` is `DISTINCT` and joined, and the polygon lookup is deduplicated by key. If a key sat in two polygon tables, its kind would depend on row order. I did not check that, since I ran no database query. Either way the site would be off the stream branch, so the population does not change.
