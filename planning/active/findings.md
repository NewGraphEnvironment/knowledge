# Findings — Backlog move 54: upper Fraser coho records (#453)

Measured 2026-12-22 while planning. The probes were throwaway; each number is measured again by the phase that uses it.

## eDNA, 2025 lab results

- 101 coho wells, 45 samples; 25 on Fraser streams, 4 of them blanks, so 21. None detected coho.
- By group: TABR 6, WILL 3, MORK 4, UFRA 3, NECR 5. Two of TABR's (Tabor Creek) lie below the Nechako's mouth, so 14 are above.
- The control was reported, and passed, for 2 of the 21: the two samples at 199173 in NECR. One has a single droplet, under
  the lab's four.
- 21 samples are 19 places (203582 and 196076 were each sampled twice at one spot).
- Our published 2025 Fraser report holds an earlier copy with the same 50 coho wells. By lab id, four of its site ids differ from the
  newer table's: F61128 (199174 there, 199332 here), F60808 (196209, 196200), F60813 and the blank F60814 (23919, 24725763). The
  report's code also relabels the pair 196076 ds as 203581 us.
- Rainbow was run on 15 of the 21: 14 have 4 or more droplets, 199190 us has none. 12 of those 14 have no control reported.
- The lab's PDF calls a sample positive at 4 or more droplets summed over its wells, the retest included (read by the plan review).
- None sits on a Fraser-coded (`100`) segment.

## The records script

- It runs here in 4 s against the local database and the published evidence. Same 31 records as the 2026-11-27 log; 20 rows
  differ, only in `fish_observation_point_id`.
- Fraser-coded points with no local code: 0 of 45,529 FDIS visits, 0 bcfishobs records.

## FRAN

- The Province's live layer gives a report for each collection: EcoCat 57613 (233885) and 59215 (245547).
- Both submission workbooks, reference 24, local name 245 km: minnow trap, set 2018-07-26, 21.5 h; Coho Salmon, fry, 2 fish,
  55 to 60 mm, rearing; comment "6 fry scooped up in net/bucket ~25mm". Step 3 (individual fish) is empty in both.
- The extracts hold electrofishing only, which is why neither collection could be in them.

## NAZR, STUL, the Stuart system

- One web search each found no inspection record, no Ocock Lake report and no coho source for Kuzkwa or Kazchek.
- The Province's layer has 56 records on Ocock, Kuzkwa and Kazchek waters; the one coho is Ocock Lake's, with no report link.

## The Foundation's version of NuSEDS

- Code: `salmonwatersheds/population-indicators` (Apache 2.0). The commit that names this dataset's 315,501 rows and DFO's 2025-11-03
  file is `4d42d54497bedfc38212de77dd59b875301dad50` (2026-03-03); planning first read `64df13eb` (2026-11-13), which has corrections
  the dataset lacks. Result: Zenodo
  10.5281/zenodo.19959144, CC BY 4.0, one CSV of 300,313,230 bytes, md5 `039b398e580e52c4f0612a251edcbf6e`, 315,501 rows, `act_id`
  kept. Built from DFO's 2025-11-03 release, which the portal no longer lists; ours is 2026-06-01.
- On population, stream and year: 315,095 in both, 104,926 ours only, 406 theirs only.
- Ours only: 96,740 in series with no number in any year (the code removes those), 8,186 others.
- 285 series with adults recorded present in some year have no number at all, the Nechako's coho among them.
- The code's inputs and its list of hand corrections sit outside the repository, so a reason can be read only where the code
  or its comments give one. At the matching commit its collation script sets a reason in 17 places, most of them merges of
  duplicated series and one Transboundary correction. The Skeena sockeye corrections are not in it, and all three series
  (45452, 49354, 49404) are in the dataset.
- Five-species records DFO created after 2025-11-03: 1,442; only updated after it: 118.
- Another 980 of our 421,001 records are species the Foundation leaves out (steelhead 671, Atlantic 300, kokanee 9).
- Pink populations carry an even-year and an odd-year unit: 844 of the 1,214 with a unit have two.

## The crosswalk

- `salmonwatersheds/decoders` at `0aa68d83dbede5cceaf1bdf037223149fb7d9ab9` (Apache 2.0, last pushed 2023-01-25): 522 rows, 495 with a
  unit, 432 distinct units, 18 of them in more than one designatable unit (chum, pink, river sockeye).
- `CO-48` is COSEWIC's Middle Fraser unit, one to one. Four of the five upper Fraser populations carry it; the Swift's is blank.
- NuSEDS writes some units with a leading zero (`CO-09`). With zeros dropped every coho population that names a unit joins.

## Errors Encountered

| Error | Resolution |
|-------|------------|
| The Zenodo file stopped at 88 of 300 MB on a 100 s limit, and the comparison ran on the part | Fetch in ranges and hold the md5 before reading |

## Issue context

**If we do it:** the upper Fraser coho records hold our own eDNA results beside the other record sets, the records behind
NAZR, FRAN and STUL are checked against their sources, and the Pacific Salmon Foundation's NuSEDS corrections and
exclusions sit beside our published set with their CU-DU crosswalk. **If we never do:** `research/coho_upper_fraser.md`
keeps reading only other people's records at face value, and link's coho range stays as it is for want of a check.

Move 54 of `planning/backlog.md`. Start it with `/planning-init <this issue>`: one phase per batch, one pull request.
When the plan finds that a batch, or one of its members, is more than one pull request's work, it carries the first
piece and files each other piece as its own issue naming move 54, and places it nowhere in the backlog file.

## Batch 36: Upper Fraser coho records

**Why here:** both revise `research/coho_upper_fraser.md` and its records. Move 25 (#309) carried this batch until its
gate (2026-12-15) left it unplaced; it runs after moves 27 and 28, with which it shares the instructions file and
`scripts/README.md` (move 26, which shared `inst/NOTICE.md`, merged in PR #450). #289's rerun on the 2026 lab results
waits on the lab: split it when reached.

**Touches:** `data-raw/coho_upper_fraser_records.R`, `research/coho_upper_fraser.md`, `inst/NOTICE.md`, and on a v2 set
`R/nuseds_records.R`, `scripts/0340-nuseds-build.R`, `data/nuseds_README.md`, `data/nuseds_release.csv`,
`tests/testthat/test-nuseds.R`, `scripts/README.md`, `CLAUDE.md`; a new `data/cu_du_decoder.csv` if the decoder is tracked.

**To decide at the plan gate:** the Foundation's flags as a `v2` column, a separate table or `research/` only; whether
to track the CU-DU decoder with its NOTICE row; the eDNA verdict definitions.

| issue | title |
|---|---|
| #289 | Upper Fraser coho: add our eDNA to the records, and check the records behind NAZR, FRAN and STUL |
| #285 | NuSEDS beside the Pacific Salmon Foundation's corrections, and their CU-DU crosswalk |

