# Findings — Backlog move 69: FDIS hauls entered once per species, and unidentified-fish codes (#512)

## Issue context

**If we do it:** a site visit's fishing effort counts each haul once, and a catch of unidentified fish no longer counts
as an absence of brook trout or mountain whitefish. **If we never do:** up to 67 visits may carry too much effort, and
anyone reading those two species from the code table counts absences nobody recorded.

Move 69 of `planning/backlog.md`, open since #219's `knowledge/fdis/v3` upload of 2026-12-23. That upload went first, from
the published build (decided 2026-12-22), because a change to the load merged before it would have published old effort
beside new passes. Move 65
(#491), the retune, waits on this move, since its evidence build carries both changes. Start it with
`/planning-init <this issue>`: one phase per batch, one pull request. When the plan finds that a
batch, or one of its members, is more than one pull request's work, it carries the first piece and files each other
piece as its own issue naming move 69, and places it nowhere in the backlog file.

## Batch 88: FDIS hauls entered once per species, and unidentified-fish codes

**Why here:** both change what the evidence build reads, and both are stated in `research/fdis_export.md`. The tuning
reads fished area, which repeats on the same rows in 59 of the 67 visits (about 0.1 % of all area fished). A visit's
effort and the species it blocks sit in the placed site table, which a full rerun of the load does not reproduce (#246),
so the plan says how a change reaches that table without moving a placement, and where the corrected table is kept for
move 65. The methodology bundle pins the species-code table's md5, and its script refuses any
site table but the published build's, so the bundle is rebuilt with the published site table in place, before a corrected one takes
that path. The gradient track's #322 and PR #514 (the upload's own) edit that research file too: whichever merges second brings `main` in.

**Touches:** `scripts/0230-fdis-load.R`, `R/fdis_passes.R`, `tests/testthat/test-fdis_passes.R`,
`data/fdis_species_codes.csv`, `R/fdis_species.R`, `tests/testthat/test-fdis_species.R`, `research/fdis_export.md`,
`inst/vignette-data/method.rds`, and, if brook trout joins `char`, `data/fdis_evidence.csv`, `data/fdis_maturity_check.csv`, `data/fdis_summary_ch_bt.csv` and
`data/fiss_evidence.csv`.

**To decide at the plan gate:** whether a haul entered once per species has its effort counted once, after the 67 visits
are read, and whether its rows become one pass; whether "could be anything" blocks every fish species or a list; whether brook trout joins group `char`, which
would hide bull trout absences and count brook trout as char in the evidence tables; whether the bull trout rule holds
for Dolly Varden too.

| issue | title |
|---|---|
| #499 | FDIS: some visits' rows look like one haul entered once per species, so their summed effort may be too high |
| #277 | Code table: let an unidentified-fish code block brook trout and mountain whitefish absences |





## Measured while planning (2026-12-24)

Read from the 2020-11-16 export (`visits.csv`, `counts.csv`) and the published build's `sites.rds` (md5 `39f751b1`),
`catch.rds`, `visits_link.csv` (`c746c582`) and `visits_species.csv` (`6a2e28f1`), by throwaway scripts; Phase 1's script
replaces them.

**#499's 67 visits reproduce:** 188 rows in 75 groups, 65,890 s if each time counts once, all 67 kept by the build. Length
and width repeat in 71 of the 75 groups; with both recorded, in 59 visits. Haul numbers are consecutive in all 75.

**Is it one haul?** Adjacent passes of one method in kept visits, one species on each: with unequal times 1,588 pairs, 92 %
share the species; with equal times 330 pairs, 47 %. So equal times mix real series with split hauls, and the 67, whose
rows share no species, are mostly split hauls. A few could be real passes.

**Groups with equal times and a fish on every row** (kept visits, 9999 excluded from the effort figures):

| shape | groups | visits | seconds counted extra (length and width agree) |
|---|---|---|---|
| one species a row, none repeated | 76 | 68 (#499 counts 67; Phase 1 settles it) | 64,336 |
| one species a row, one repeated | 26 | 24 | 82,187 |
| a row with several species, none repeated | 6 | 6 | 6,484 |
| a row with several species, one repeated | 44 | 44 | 36,905 |

All four come to 189,912 s, 0.6 % of 32,433,822 s; the first three, which the plan would join at most, to about 153,000 s. A
further 91 groups hold the same species on every row and read as a repeat series.

None of these visits is in `data/fdis_repeat_surveys.csv`, so joining rows cannot split a pair of repeat copies.
Frequency, voltage, pulse and clock times are equal in nearly every group of every kind, so they separate nothing.
62 visits pair a fish row with a no-fish row at the same time (20 of them have two or more rows with fish at that time, the
figure decision 3 was asked with).

**Reach into the tuning:** of the strict visits (68 here), 58 are on link segments and 42 on the stream branch within the
fished-area limits. In range with a known status: rainbow 39, chinook 34, bull trout 31, coho 29 (18 present).

**Codes** (51,587 visits; visits where the species' absence becomes unknown):

| species and rule | visits |
|---|---|
| brook trout: `SP`, `AF` | 503 |
| brook trout: `SP`, `AF`, `TR`, `SLV` | 1,016 |
| mountain whitefish: `SP`, `AF` | 434 |
| mountain whitefish: `SP`, `AF`, `WF` | 462 |
| Dolly Varden: today (`SP`, `AF`, `TR`) | 914 |
| Dolly Varden: with the bull trout rule | 987 |
| bull trout absences lost if brook trout were char | 633 (575 in range, of 32,943) |

## The groups read (Phase 1, 2026-12-24, `scripts/logs/fdis/20261224_fdis_split_hauls.{csv,txt}`)

- Every figure of the table above reproduces. A row's species are those counted on it (`counts.csv`); adding the measured
  fish moves 10 groups out of the first shape, because some visits file every measured fish under their first row.
- **68 against 67:** `101383_40_1` has a third row at the same time that caught nothing, and #499 asked for fish on every row.
  It is also no split haul: its series (collections 101349 to 101396) repeats one fishing time on every pass of all its
  visits, and bull trout were measured on both rows. Read `passes`.
- **One survey holds 41 of the candidate visits** (collections 153555 to 153615): 45 of its 59 visits have more than one row, all 45
  at one fishing time, and no single-row visit holds two species. So its two groups with a row of two species
  (`153567_3_1`, `153573_2_1`) are read `one_haul`, against their shapes' reading.
- **The plan's reason for `unsure` was applied to every pair it fits:** `150249_1_1` (a species alone at another time), and
  `180972_842_1` and `199439_6_1` (the visit's other rows hold several species) join the three it named.
- **Read `one_haul`: 95 groups, 287 rows, 147,341 s counted extra.** In 10 of them every measured fish, of two or more species,
  sits on the first row. `passes`: 37 groups. `unsure`, left as recorded: 20.
- 92 groups hold one species on every row (91 while planning, which left out one whose fish were measured and not counted).

## The load, run three ways (Phase 2, 2026-12-24)

- `HAULS=recorded PLACE=FALSE 0230` on the restored published build writes nothing: every kept table equals the rebuilt one.
- `PLACE=KEEP BUILD_DIR=data/fdis/build_hauls` joins 95 hauls from 287 rows: 61,196 passes against 61,388. `fish.rds`, `catch.rds` and
  `catch_age.rds` keep the published md5s.
- `PLACE=FALSE` with the hauls joined, beside the published `sites.rds`, is refused and writes nothing.
- v3 of the published set went up on 2026-12-23, so a table that gains a column (`fdis_passes`, `n_rows`) goes out as a v4: for
  #491's body, with the rest of its recipe (Phase 5).

## The codes (Phase 3, 2026-12-24)

- `knw_fdis_species()` on the published build's 51,587 visits, before and after the table change, with Dolly Varden pooled in
  half the groups: identical for the eleven tuned species. Absences fall for the others: brook trout 50,458 to 49,442,
  mountain whitefish 46,031 to 45,569, Dolly Varden 47,639 to 47,566, burbot (in no list) 50,587 to 50,086.
- `method.rds` rebuilt at 6918fbb8: every element but `meta` identical, and in `meta$md5` only the code table's entry moved.

## The corrected build against the published one (Phase 4, 2026-12-24, `scripts/logs/fdis/20261225_fdis_hauls_check.csv`)

- 95 hauls joined, 192 rows gone from the passes. `n_pass` and time moved on 82 visits, area on 78: 147,341 s and
  32,101.6 m2 taken away, equal to the sums over the list computed apart from the load. `151746_1_1` reads 10,919 s, from 21,491.
- No catch, measured fish, placement or other column moved. `blocks_absence_of` moved on 1,058 visits.
- On link's segments 68 of 45,529 visits changed; in the tuning's stream-branch population 56 of 29,334, none gained and one
  lost, to a corrected area below the least fished area. Of a species' rearing visits the most changed is 46 (RB, 23 of them
  with the species caught); BT 40, CH 43, CM 39, CO 40, GR 5, KO 0, PK 39, SK 43, ST 39, WCT 1.
- The check stops on each of four planted changes: a moved catch, a visit off the list with less time, a haul left unjoined,
  and a published file that is not the ledger's.

## Where each fact lives

- The two changes meet in `sites.rds`: `n_pass`, `fishing_time_s`, `area_m2` (#499) and `blocks_absence_of` (#277). All are
  computed in `0230` before placement.
- `fish.rds` carries `KEY` and a flag read from the passes' keys. `0320`, the archive and the methodology bundle pin its md5.
- `0310` read `data/fdis/build` by a fixed path until Phase 2 gave it `BUILD_DIR`; `0336` already took `BUILD_DIR` and `SITES_DIR`.
- `data-raw/vignette_method.R` refuses a `sites.rds` other than the published ledger's, and pins the code table's md5, so
  the code table's change alone stales `method.rds`.
- `fdis_sites.csv` was `2de46c60…` in every local copy while planning; the bundle pins `081ef5be…`, which Phase 1 restored here
  from the archive.

## Errors Encountered

| Error | Resolution |
|-------|------------|
| The build check read 875 changed areas where 66 were real | one side came from a CSV and the other from an `.rds`; both are now read from the builds |
