# Claim enumeration for #235 (after code-check round 2)

Round 2 found a defect inside a round 1 fix (the 80-barrier sentence counted placed crossings and named all of
PSCIS's), so the loop ends only on an enumeration. Mechanism, from rounds 1 and 2: a number read from one population
(placed crossings, positive pairs, one reading's subset) and written as another's, or a comparison drawn from
statistics taken over different sets. The candidate set is every sentence the branch wrote or changed in public prose
that carries a number or a comparison: `research/field_gradient.md` (all of it), the `NEWS.md` bullet, the
`research/README.md` row, the `research/fdis_export.md` pointer, the `inst/NOTICE.md` line, and the script's log
lines. Each is read against the committed log (`scripts/logs/habitat/20261129_pscis_gradient_check.txt`) or the file
it cites, with the population named.

| # | claim (file, where) | source | population | verdict |
|---|---|---|---|---|
| 1 | header: runs, newest assessment 2025-11-12 | log lines 3-6 | the database | holds |
| 2 | answer: 10,583 stream-branch crossings, rank r 0.58 | log "On the stream branch", table parent_up 0.581 | stream branch | holds |
| 3 | answer: FDIS 0.68 on the minimal network's segments | `minimal_network_tuning.md` "Measured gradient" 0.678 | 16,279 FDIS visits | holds |
| 4 | answer: "the gap lies in the reading" | FDIS context: FDIS vs parent 0.732, PSCIS vs parent 0.482, PSCIS vs FDIS 0.363 | 378 crossings | holds as an inference from that table |
| 5 | answer: confirmed within 25 m 0.71; culverts 0.65 | log blocks "confirmed crossings snapped within 25 m" (0.711, 7,331), "crossing type" CBS 0.645 (9,739) | stream branch subsets | holds |
| 6 | answer: FDIS follows the model 0.73, the slope 0.36 | FDIS context block | 378 | holds |
| 7 | answer: segment gradients beat the Atlas line | stream-branch table: rank 0.581/0.582/0.568/0.581 vs 0.547; abs p90 13.4/13.3/13.1/12.2 vs 18.0 (all pairs) | stream branch | holds |
| 8 | answer: published and full rank alike, as at FDIS (0.678 against 0.690) | table; `minimal_network_tuning.md` | stream branch; FDIS | holds |
| 9 | table values | log stream-branch block | stream branch | holds (log r and ratio columns are positive-pair statistics: the text below the table says so and draws no comparison from them, round 2 fix) |
| 10 | draw: full below 0.581, median diff 2.6 vs 2.8, p90 12.2 vs 13.4; confirmed 0.711 vs 0.696 | table; confirmed block full_dn 0.696 | stream branch, all pairs | holds |
| 11 | 908 and 1,094 left out | table zero_pairs parent_up 908, full_dn 1,094 | stream branch | holds |
| 12 | 99.5 % at a break; 99.7 % where no Atlas line starts | log "At or just below a break" (10,533 of 10,583; 10,502 of 10,533) | stream branch | holds (break classes in the log: only "at a break" and "inside") |
| 13 | above and below agree almost identically, 0.581 and 0.582 | table | stream branch | holds |
| 14 | pull: 96 %, 72 %, 15 % | measured-class block, parent_up model_higher 95.5, 71.7, 15.3 | stream branch | holds |
| 15 | order: 0.58 (1, 2), 0.41 (4), 0.31 (5) | order block 0.578/0.576, 0.414, 0.306 | stream branch | holds |
| 16 | distance: 0.48 within 250 m, 0.63 beyond 2 km of a 1 m³/s river | q1 block 0.478, 0.627 | stream branch | holds |
| 17 | OBS 0.07 on 747, half at 0; CBS 0.65 on 9,739 | type block; zero line OBS 366 of 747 | stream branch | holds |
| 18 | 772 zeros, 537 unconfirmed of 1,365, 235 of 9,218, 366 at bridges | log "Zero slopes on the stream branch" | stream branch | holds |
| 19 | snap: 0.62 within 10 m, 0.46 at 50-150 m | snap block 0.616, 0.457 | stream branch | holds |
| 20 | unconfirmed 0.03 over 1,365; 537 at 0 | confirmed block 0.031; zero line | stream branch | fixed after round 2: "most of them because of their zeros" was a cause the log does not carry (537 of 1,365 is not most) |
| 21 | flips: CH 9.1 % of 1,936; BT 16.7 % of 4,886; ST 17.3 % of 498; CO 28.1 % of 1,976; GR 27.0 % of 148; BT spawn 1.7 %; WCT 0.8 % | flips block, dn_parent rows | stream branch, key's groups, accessible below | holds; the sentence now names the reading (below the crossing) |
| 22 | band 34-47 %, BT spawn 18 % of 39 | flips block band_flips_pct dn_parent (34.2-46.9; 17.9 of 39) | as 21 | holds |
| 23 | Atlas line flips more for every key but grayling; CH 17.5 % | flips block fwa_gradient rows | as 21 | holds (GR 27.0 both) |
| 24 | 378 crossings for the FDIS stand-in | FDIS context line | stream branch | holds |
| 25 | caveat: both sides agree almost equally | table parent 0.581/0.582, full 0.568/0.581 | stream branch | holds |
| 26 | caveat: crew measures upstream only at a lake, wetland or river confluence | field guide p. 12 (findings.md) | | holds |
| 27 | 10,121 of 10,121 barrier rows; 11,492 working picks | log placement lines | link's tables | holds |
| 28 | 80 of 10,000 at no barrier row | log "Placed crossings (with or without a slope)" | placed crossings, any slope | fixed in round 2 (population named) |
| 29 | confirmed 86.8 % of 10,919 | log "Confirmed" | placed with a kept slope | holds |
| 30 | names match 1,148 of 1,719 | log name-test line (over `pl_slope`) | placed with a kept slope | holds; population named in round 2 |
| 31 | link 0.92.0 changed its snap (link#478) | `git tag --contains 2b12adf0` in link: first v0.92.0 | | fixed after round 2 (was "0.79"; the script's refusal message too) |
| 32 | population: 13,097 of 19,905; 69 negatives; 936 zeros; 10,919 of 13,028; 10,911; 10,583 | log funnel, segment and stream-branch lines | the table, then placed | holds (round 1 fix) |
| 33 | spec: 3,657 rows, 2,974 by xref | log | all placed | holds |
| 34 | spec: all but 64 at a break; none below at 25; 70 differ | log break and minimal lines | placed on a segment | holds |
| 35 | spec: 908 of 10,583; every walk in the cache | table; walks line (10,911 read, 0 walked) | | holds |
| 36 | NEWS: 10,583; 0.58 (FDIS 0.68); 0.71; ahead of the Atlas line, level with the full segment | as 2, 3, 5, 7, 8 | | holds (round 1 fix) |
| 37 | README row: 10,583; 0.58; 0.71 | as 2, 5 | | holds |
| 38 | fdis_export pointer | as 7, 14 | | fixed after round 2: "confirms this one" read past what agrees |
| 39 | NOTICE line: aggregates only tracked | `.gitignore` entry; log holds aggregates | | holds |

Nothing in the set sits above its source after the fixes in rows 20, 28, 31 and 38.


## Second enumeration (after code-check round 3)

Round 3 named the mechanism: a statistic read as describing the label it is filed under (a reading, a subset, a
stratum), when the label does not fix what was compared; the first enumeration checked values against the log and
missed it, and left the log's own prose lines out of the set. Round 3's sharpest instance: the zeros (772 on the
stream branch) gather at bridges, unconfirmed crossings and larger streams, so "confirmed", "order" and "near a river"
strata carried the zeros' share, not placement or stream size. The script now reads every stratum again on slopes
above 0, and the prose was rewritten from that log (knowledge 84a19d8). The set is every sentence of
`research/field_gradient.md`'s answer, table and "What it shows" (rewritten), the caveats and specification sentences
changed since the first enumeration, the `NEWS.md` bullet, the `research/README.md` row, the `research/fdis_export.md`
pointer, and every prose line of the log. For each: the value, and what the label around it says was compared.

| # | claim | source in the log | what was compared, and does the label say so | verdict |
|---|---|---|---|---|
| A1 | 10,583 crossings, rank r 0.58 | stream-branch table parent_up 0.581 | published reading, all stream-branch crossings | holds |
| A2 | "set mostly by the 772 at 0"; 366 of 747 bridges; 4 % of culverts; 537 of 1,365 unconfirmed | zero line (CBS 383 of 9,739 = 3.9 %) and nz rank 0.685 vs 0.581 | stream branch; "mostly" rests on 0.581 → 0.685 when 772 of 10,583 are left out | holds |
| A3 | 9,811 above 0, rank 0.685 | nz block parent_up | published reading, slope above 0 | holds |
| A4 | FDIS 0.678 against the minimal network's own segments, keeping zeros | `minimal_network_tuning.md` line 198 ("the minimal segment's gradient"); #121's populations keep zeros (`fdis_export.md`: 487 zero pairs) | the label names the minimal segment, not the parent; the comparison partner in the sentence is the published reading at 0.685 and the table gives the direct minimal placement too (0.683) | holds |
| A5 | 347 crossings; FDIS vs model 0.71, slope vs model 0.64, slope vs FDIS 0.50 | "the same, the 347" block: 0.707, 0.644, 0.497 | model = parent above; slope above 0 | holds |
| A6 | agrees with #121: segment beats Atlas line, pulls toward the middle, near a limit little | table; measured-class block; flips band | as rows A9, A11, A15 | holds |
| A7 | table: all-pairs rank, nz rank, median and p90 abs difference, model higher | stream-branch block and nz block | headers say "all" or "above 0" per column | holds (log r and ratio columns dropped from the table; the note says why) |
| A8 | segments beat the Atlas line: 0.581 vs 0.547; 0.685 vs 0.646; p90 13.4 vs 18.0 | both blocks | published vs Atlas; populations named | holds |
| A9 | draw: full below 0.581 / 0.676; median 2.6 vs 2.8; p90 12.2 vs 13.4 | both blocks | full segment below vs published | holds |
| A10 | 99.5 % at a break; 99.7 % no Atlas start | break lines | stream branch | holds |
| A11 | pull: 96 %, 72 %, 15 % | measured-class block parent_up | strata of the crew's slope | holds |
| A12 | all-pairs strata: bridges 0.07, unconfirmed 0.03, orders 0.58 and 0.31, near a river 0.48 vs 0.63 | type, confirmed, order, q1 blocks | labelled "over all crossings" and "looks lower" | holds |
| A13 | zero shares: 3.9 % culverts, 49.0 % bridges; 5.9 % order 1, 19.4 % order 5 | zero-share block | stream branch | holds |
| A14 | above 0: bridges 0.68, culverts 0.69; unconfirmed 0.58 vs 0.69; orders 1-4 0.62-0.69, order 5 0.49 on 141; near a river 0.61 vs 0.69 | nz blocks (0.683, 0.688; 0.584, 0.693; 0.656/0.677/0.690/0.621, 0.488 on 141; 0.606, 0.692 beyond 2 km) | slope above 0, by stratum | holds |
| A15 | snap 0.72 → 0.53; confirmed within 25 m 0.72 | nz snap block 0.720, 0.527; nz confirmed-25 block 0.719 | slope above 0 | holds |
| A16 | flips: CH 9.1 % of 1,936 … WCT 0.8 % | flips block dn_parent | "from the published reading below the crossing" named | holds |
| A17 | leaving out zeros moves none by more than 1.4 points | nz flips block: GR 27.0 → 28.4 is the largest | dn_parent, all vs above 0 | holds |
| A18 | 34 to 47 % within one step; BT spawn 18 % of 39 | band_flips_pct dn_parent | now labelled "whose modelled gradient lies within one step" (round 3) | holds |
| A19 | Atlas line flips more for all but grayling; CH 17.5 % | flips block fwa rows | all crossings | holds |
| A20 | caveat: unrecorded link run's working tables | log "an unrecorded run" | | fixed in round 3 (was "earlier") |
| A21 | spec: segment start window −1 to 5 m; all but 64, every one within 1 m | break-class line ("at a break" 10,847; no 1-5 m class) | | fixed in round 3 |
| A22 | NEWS: 0.58; 0.685 on 9,811; zeros at bridges and unconfirmed; FDIS 0.678; ahead of Atlas, level with full | as A1-A4, A8, A9 | | holds |
| A23 | README row: 0.58; 0.685 above 0 | as A1, A3 | | holds |
| A24 | fdis_export pointer: above 0, about as well as a site's; segment ahead of Atlas; pulls to the middle | as A3, A4, A8, A11 | | holds |
| L1 | log: placement, barrier, working-table, funnel, confirmed, name-test lines | | each names its population ("placed", "with a kept slope", "with or without a slope") | holds |
| L2 | log: "differs from the parent read above the crossing at 70 (a full segment straddling two minimal ones, or the window taking another segment)" | | two possible causes, not measured; offered as "or" | holds as a hedge; the write-up quotes only the count |
| L3 | log: flips header on the road fill | | rewritten in round 3: the fill can sit in either reading | holds |
| L4 | log: "At or just below a break … link's cut … an upper bound" | break lines | the 1-5 m class is empty on this run | holds |

Nothing in the second set sits above its source.


## Third enumeration (after code-check round 4)

Round 4 found four labels wrong inside round 3's rewrite: "bridges" for PSCIS type `OBS` (open-bottom structures,
which include open-bottom culverts and arches); a rank correlation within a stream order read as that order's
agreement (a large stream's modelled gradients span a narrow range, and by median difference the orders run the other
way); "set mostly by the zeros" for a drop of 0.10; and gaps in the second enumeration (A4's "the table gives the direct
minimal placement", which it does not; the "Zeros … move most strata" heading, "on its own", and "the minimal network
is cut only at barriers and access gradients" not listed). The order clause was found short in rounds 3 and 4, so it
was cut, not reworded a third time; the others were rewritten. This set is taken by construction: the rewritten
sections split into sentences by script (14 sentences, S1-S14, the table rows apart), plus the three one-line
summaries. Each sentence is read against the log (knowledge 84a19d8) for its value and for what its label says was
compared.

| # | sentence (short) | value in the log | label matches what was compared | verdict |
|---|---|---|---|---|
| S1 | 10,583, rank r 0.58 | parent_up 0.581, stream branch | published reading, all | holds |
| S2 | zeros lower it by about 0.10; OBS 366 of 747; 4 % of closed-bottom; 537 of 1,365 unconfirmed | 0.685 − 0.581; zero line | `OBS`/`CBS` named as PSCIS types | holds |
| S3 | 9,811 above 0, 0.685; FDIS 0.678 on the minimal network's own segments, keeping zeros | nz block; `minimal_network_tuning.md` line 198; `fdis_export.md` zero pairs | the FDIS figure is labelled as the minimal segment's | holds |
| S4 | 347; FDIS vs model 0.71, slope vs model 0.64, slope vs FDIS 0.50 | non-zero FDIS block 0.707, 0.644, 0.497 | "the model" is the parent above (block title) | holds |
| S5 | agrees with #121 on three points | table; measured-class block; flips band | | holds |
| S6 | log r and ratio not compared; Atlas comparison 0.581/0.547, 0.685/0.646, p90 13.4/18.0 | both blocks | all-pairs statistics | holds |
| S7 | draw: 0.581, 0.676; 2.6 vs 2.8; 12.2 vs 13.4 | both blocks | full segment below vs published | holds |
| S8 | 99.5 %, 99.7 %; minimal network cut only at barriers and access gradients; above and below alike; pull 96/72/15 %; OBS 0.07, unconfirmed 0.03; 49.0 % vs 3.9 % | break lines; `minimal_network_tuning.md` (its description, `research/README.md`); table; measured-class, type, confirmed and zero blocks | stream branch, all | holds |
| S9 | above 0: OBS 0.68, CBS 0.69; unconfirmed 0.58 vs 0.69 | nz type and confirmed blocks | slope above 0 | holds |
| S10 | near a river: 0.48 vs 0.63 all; 0.61 vs 0.69 above 0 | q1 blocks | the median difference runs the same way (3.9 against 2.3 points), so the rank's direction is not an artefact of range | holds |
| S11 | the log cannot say why; snap 0.72 → 0.53 above 0; confirmed within 25 m 0.72 | nz snap and confirmed-25 blocks | heading now "falls with snap distance, above 0 too" (was "on its own", which rested on a figure the log lacks) | fixed |
| S11b | flips: CH 9.1 % of 1,936 … WCT 0.8 % | flips block dn_parent | reading below named | holds |
| S12 | zeros move none by more than 1.4 points | nz flips: GR 27.0 → 28.4 | | holds |
| S13 | 34 to 47 %; BT spawn 18 % of 39 | band_flips_pct dn_parent | band by modelled gradient, named | holds |
| S14 | Atlas line flips more for all but grayling; CH 17.5 % | fwa rows | | holds |
| N | NEWS: 0.58; 0.685 on 9,811; zeros at open-bottom structures and unconfirmed crossings; FDIS 0.678; ahead of Atlas, level with full | as S1-S3, S6, S7 | | holds |
| R | README row: 0.58; 0.685 above 0; zeros at open-bottom structures and unconfirmed | as S1-S3 | | holds |
| P | fdis_export pointer: above 0 about as well as a site's (0.685 against that section's 0.69); ahead of Atlas; toward the middle | S3, S6, S8 | | holds |

The caveats and specification are unchanged since the second enumeration (rows A20, A21) and the first (rows 25-35).
Nothing in this set sits above its source.
