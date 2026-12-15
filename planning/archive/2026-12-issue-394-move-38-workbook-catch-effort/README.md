## Outcome

Backlog move 38 (#394): the Fish Data Submission workbook catch and effort are read again, in one pull request
carrying #381, #386, #387, #391 and #384. `knw_fiss_visits()` and `knw_fiss_nfc()` now share one pass reader
(`.knw_fiss_pass_effort()`). It reads each pass once, sums seconds and area over the passes, and takes the longest
pass's length. A site whose pass rows disagree on seconds, length or area reads none of the three. The site tables
carry electrofishing and boat electrofishing effort apart; a blank method counts toward neither, and a site that
records no effort reads blank, not 0. Report 17042's subsample estimates are withheld from every count and kept as
`n_estimated`. `0250` reads Trout Perch, Peamouth and Lamprey as their codes. The workbook classes were read again
on a fresh bcfishobs load and hold for every unit. The plan gate settled decisions 1 to 4 in the issue body;
decision 5 and the blank-method case (2b) were asked during the run. Site 51767:8, whose fish were observed but not
caught, is #403. The research is `research/fdis_export.md` ("The submission workbooks") and
`research/grayling_habitat.md` (its workbook section).

Wrong turns kept: the first expected-moves list predicted `species_unmapped` would fall by 114; it fell by 95,
because 114 counted Trout Perch across groups. The overlap moved at three reports, not one, because three Lamprey
units had been counted twice. Two check-script traps reported false moves: `format()` padding a GeoPackage column,
and a raw sum of 24,109.4186 held to 24,109.42 exactly. A research count of 227 re-keyed records came from comparing
the two class tables row by row, and the branch review's join replaced it. Three of the four review rounds found
logs whose provenance stamp claimed more than the run held; the fourth ended the loop by enumeration.

## Measurement

- Baseline: `0220` (five groups, about 1 min) and `0250` (11 s) on the code before the fixes reproduce every tracked
  CSV byte for byte and every site GeoPackage by content. Two reconcile rows per group name the database.
- Site tables (distinct across groups): electrofishing seconds at 4,383 sites, length at 4,392. An ambiguous pass
  leaves 203 sites without effort. `total_ef_secs` moves at 2,453 sites (all fall), and 2,634 sites go from 0 to
  blank. Site 17042:72 reads 327 s, where it read 1,962. Every value equals a distinct-pass reading of the forms
  written without the package.
- Evidence (`knw_fiss_visits()`): 287 rows scored at BASE and 274 now; 6 rows leave the tuning's area range.
  `data/fiss_evidence.csv` and `data/gr_use_workbook.csv` are unchanged. The grayling backpack sites with an effort
  go from 24 to 20.
- Estimates: 144 totals at report 17042's 34 sites, 24,109.42 fish, kept as `n_estimated`.
- bcfishobs: upstream's weekly build of 2026-12-08 (the 2026-12-01 file was already gone) was loaded as
  `bcfishobs_20261208`. It holds 375,963 records against the snapshot's 375,959, with 1,799 keys added and 1,795
  dropped. Every unit takes the same class on both loads; 11.6 % of matchable units match no record. Of the 957
  FDIS-judged units that match nothing, 658 have no record of their report at the site that day, and 299 have
  records of other species there.

## Evidence

`scripts/logs/fdis/20261206_fiss_effort_area-baseline.txt` (its stamp names the commit before the check script
existed; the script that wrote it is 854c6483's), `scripts/logs/fdis/20261214_*`,
`scripts/logs/fdis/20261206_workbook_bcfishobs_class-2.txt`, `scripts/logs/habitat/20261207_grayling_workbook.txt`.

Closed by: the pull request for branch 394-backlog-move-38-workbook-catch-and-effor
