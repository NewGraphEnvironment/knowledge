# NuSEDS beside the Pacific Salmon Foundation's version, and the crosswalk to designatable units

**Verified:** 2026-12-22 · **Issues:** #285 (this), #108 (our published set), #289 (the upper Fraser coho) · **Produced
by:** `data-raw/nuseds_psf_compare.R`, log `scripts/logs/nuseds/20261222_nuseds_psf_compare.txt` · **Tables:**
`data/nuseds_psf_changes.csv`, `data/cu_du_decoder.csv` · **Status:** complete for the two releases compared

NuSEDS is DFO's database of salmon spawner estimates, one record per population, stream and year. We publish it as DFO
wrote it (`knowledge/nuseds/v1`). The Pacific Salmon Foundation publishes a cleaned version. This sets the two side by
side, record by record.

## In brief

- **The Foundation changed no count in DFO's own fields.** Where it merged or summed two series, the result sits in a
  column of its own (`max_estimate`), on 56 records.
- **Most of what it leaves out never had a number.** Of the 420,021 records of the five species it covers, 104,529 are
  absent there, and 102,123 of those belong to a series that had no number in any year when the Foundation read it.
- **Of the records in a series with a number, we found 397 it removed.** Its code gives the reason for each. It moved
  4,245, mostly to fill in a conservation unit DFO left blank (3,820 records).
- **Fraser coho are nearly untouched:** 8,514 of 8,658 records are the same in both.
- **Absent there does not mean doubted.** 856 of the records it leaves out for having no number say fish were present,
  the Nechako River's coho in 2004 among them.

## What was compared

| | ours | the Foundation's |
|---|---|---|
| set | `knowledge/nuseds/v1` | Cleaned spawner survey data, [10.5281/zenodo.19959144](https://doi.org/10.5281/zenodo.19959144) |
| DFO's release | 2026-06-01 | 2025-11-03 |
| records | 421,001 | 315,501, to 2024 |

The two come from different DFO releases, and DFO's portal no longer lists the older one. So a difference can be the
Foundation's or DFO's own. DFO dates each record's creation and last update, which settles it for a record created or
updated after 2025-11-03, and for no other.

Records are matched by DFO's record number, `act_id`, which both keep. Only the eight count fields, the population, the
place and the conservation unit are compared.

## What happened to each record

| class | records | meaning |
|---|---|---|
| same | 310,511 | same population, place, unit and counts |
| removed | 397 | absent, for a reason the Foundation's code states |
| moved | 4,245 | under another population, place or unit, for a reason its code states |
| changed | 56 | same place, with an estimate that takes in another series |
| absent, no reason | 567 | absent, and most likely never in the older release (below) |
| another unit, no reason | 656 | same population and place, under another unit, and probably DFO's change (below) |
| updated by DFO since | 24 | a count differs, and DFO updated the record after the older release |
| never had a number | 102,123 | absent; no count in any year of its series in the older release |
| created by DFO since | 1,442 | absent; not yet in the older release |
| other species | 980 | steelhead, Atlantic salmon and kokanee, which the Foundation leaves out |

A series is one population at one place. The Foundation splits a pink population into its even and its odd years, so
"never had a number" is judged on each half. Nine records are only in the Foundation's set, all from Lang Creek.

By species, the records that differ:

| species | removed | moved | changed | absent, no reason | another unit, no reason |
|---|---|---|---|---|---|
| chinook | 72 | 469 | 14 | 40 | 42 |
| chum | 140 | 815 | 26 | 236 | 138 |
| coho | 152 | 1,063 | 13 | 200 | 359 |
| pink | 0 | 824 | 0 | 62 | 98 |
| sockeye | 33 | 1,074 | 3 | 29 | 19 |

The log gives the same split by DFO area.

## Why, where the code says

`data/nuseds_psf_changes.csv` holds those 5,921 records, one row each, with the reason in our
words and the line of the Foundation's
[collation script](https://github.com/salmonwatersheds/population-indicators/blob/4d42d54497bedfc38212de77dd59b875301dad50/spawner-surveys/code/1_nuseds_collation.rmd)
it comes from. Three reasons cover most of them:

- **No unit in DFO's record** (3,820 moved). The Foundation filled it in. Its sources include DFO's list of census sites
  and the mapped areas of the units.
- **Two series of one unit at one place** (351 removed, 231 moved, 56 changed, and 36 more for one chinook population
  the script names). The rule is one series per unit at a place: one is merged or summed into the other, or dropped as a
  repeat or a conflict. Apart from that chinook population the script does not list the records, so we gave them this
  reason from what the two sets show.
- **A population recorded at two places** (127 moved, 7 removed). The script corrects these one population at a
  time, by name, and leaves others at two places or more.

**The Foundation's own row counts agree.** The script's comments give 315,898 rows left once the series with no number are
out, then the rows left after each of three later steps, ending at the 315,501 it published. Those steps dropped 368, 20
and 9 rows. The removals we found a reason for in each step are the same 368, 20 and 9. Before the first count the
script also drops duplicate rows, and one of two entries for a year in two chinook series. Our release holds one entry for
each, so this comparison cannot see those.

**Some removals drop a different number.** 30 removed records hold an estimate that differs from the one kept for that
unit, place and year, in a series the Foundation did not sum. The largest is Kingcome River coho in 1998: 12,850 dropped,
3,150 kept.

**The reason is "unknown" for 1,223 records**, because the code states none:

- 656 records carry a different unit in each set, with no change of population or place. They come from 15 creeks,
  rivers and lakes, which the log names. The Foundation's code stops where DFO's own two files disagree on a unit, so
  these are probably DFO's own changes between the releases.
- 567 absent records: 339 dated 2025, a year the Foundation's set does not reach, and 228 earlier ones in 94 series. The
  row counts above leave no room for them among the Foundation's removals, so most likely the older release did not hold
  them. For two, pink in Colvin Creek, it may have held them with no number in their series: DFO has updated the one record
  there that has a number since.

## Fraser coho

Of 8,658 coho records on streams of the Fraser drainage, 8,514 are the same in both, 123 moved, 1 changed, 6 removed,
4 carry another unit for no stated reason and 10 never had a number. More than half the moves (69) fill in a blank unit.

The five upper Fraser populations of `research/coho_upper_fraser.md`:

| population | in the Foundation's set | its quality rating |
|---|---|---|
| Ahbau Creek (287) | both records, unchanged | medium-low for 2001's 6 spawners |
| Nazko River (44756) | all five, unchanged | low for 1999, medium-low for 2001's 6 spawners |
| West Road River (45985) | all five, unchanged | unknown for 1996's 100 spawners, low for 1999 and 2001 |
| Nechako River (1812) | absent: one record, present in 2004, with no number | none |
| Swift River (2487) | absent: one record, not inspected | none |

## From a conservation unit to a designatable unit

DFO manages salmon by conservation unit, and COSEWIC assesses them by designatable unit. `data/cu_du_decoder.csv` is the
Foundation's crosswalk between them, unaltered, from its
[decoders](https://github.com/salmonwatersheds/decoders/tree/0aa68d83dbede5cceaf1bdf037223149fb7d9ab9) repository (last
changed in January 2023). It joins to NuSEDS by `full_cu_in`, once leading zeros are dropped: `CO-09` and `CO-9` are one
unit.

Records, by what the join finds:

| species | one designatable unit | several | none | unit not in the crosswalk | no unit in NuSEDS |
|---|---|---|---|---|---|
| chinook | 30,693 | 0 | 0 | 469 | 26,092 |
| chum | 73,768 | 12,541 | 0 | 672 | 13,990 |
| coho | 98,501 | 0 | 0 | 0 | 10,604 |
| pink | 32,840 | 28,063 | 253 | 5 | 23,540 |
| sockeye | 33,453 | 5,980 | 0 | 3,450 | 25,107 |

- **Every coho record that names a unit joins to exactly one in the crosswalk.** 294 of the 2,082 coho populations name none.
- **18 units span more than one designatable unit**, all chum, pink or river-type sockeye. The log lists them; the unit
  alone cannot say which applies.
- **Join by record, not by population,** because a pink population carries an even-year and an odd-year unit.
- The crosswalk gives a COSEWIC status for 65 of its 431 units, as of early 2023. A blank there is not a finding, so read
  a unit's status from COSEWIC.
- `CO-48`, the unit of the four upper Fraser populations that name one, joins to a unit the crosswalk calls Middle
  Fraser (`CO05`). COSEWIC did not assess that unit on its own: in 2016 it kept interior Fraser coho as one designatable
  unit, Threatened (`research/coho_interior_fraser.md`). So for these fish the crosswalk's units are finer than COSEWIC's.
  The Swift River's record names no unit.

## Limits

- The Foundation's inputs, and its own list of hand corrections, are not in its repository. A reason is given only where
  the code or its comments state one.
- Whether the moves would shift a spawning window (`research/nuseds_timing.md`) was not measured.
- A newer DFO release or a newer Foundation dataset needs the script's pins moved and a rerun.
