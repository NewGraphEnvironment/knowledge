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
