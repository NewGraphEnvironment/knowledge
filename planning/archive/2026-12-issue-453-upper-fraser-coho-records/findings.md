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

## FRAN (read 2026-12-22)

- EcoCat 57613 (collection 233885, permit SM18-329475) and 59215 (245547, SM18-345256), both Marlim Ecological Consulting,
  hold the same 30 Step 2 rows. One event filed twice.
- At 245 km three minnow traps (references 22 to 24) were set 2018-07-26 and lifted the next day, about 21.5 to 21.9 h.
  Two caught nothing. Reference 24: Coho Salmon, fry, 2 fish, 55 to 60 mm, rearing, 10.5 °C; comment "6 fry scooped up in
  net/bucket ~25mm". Step 3 (individual fish) and Step 4 are empty in both. No identification method, photo or genetic sample.
- Elsewhere the crew recorded rainbow parr at 261, 268 and 268.5 km, so the form does separate species. 25 of the 29 trap rows
  caught nothing.
- The PDF filed with 59215 is the culvert memo of 2018-06-13, before the trapping: it cannot describe the catch. For 245 km it
  records "several fish observations both upstream and downstream of the culvert" (p. 20) with no species, and assumes RB, SO,
  BB and WG present. WG is not in the Province's species codes we hold, so its species is not named.
- The extracts hold electrofishing only, which is why neither collection could be in them.

## NAZR (read 2026-12-22)

- NuSEDS, Nazko coho: 1999, one bank walk, 27 Aug to 22 Oct; present, natural adults 0; presence-absence, reliability low;
  `act_id` 30281657. 2001, one inspection, 1 Nov; 6 by "Peak Live * Expansion"; type 4; `act_id` 1737038781. 2000, 2003 and 2004
  not inspected.
- Beside it: West Road 1996, 100, method unknown, reliability low, no inspection dates; 1999, boat, present; Nechako 2004, one
  inspection 16 Nov, present; Ahbau 2001, 8 Nov, 6 by the same method as the Nazko.
- No inspection record found. Looked on 2026-12-22: two web searches; DFO research documents 2000/125, 2000/127, 2000/158,
  2000/160, 2001/083, 2001/088, 2001/107 and 2001/134; stock status report D6-08; the Federal Science Library ("nazko coho", no
  entries); EcoCat ("Nazko coho", one lake survey; "Nazko River", 17 reports, three of them read). DFO's Fraser stock
  assessment office would hold the inspection logs.
- Found beside it: the 1995 Nazko inventory (EcoCat 7459) reprints DFO's stream summary for the West Road River, whose
  escapement data include the Nazko's (App. 3-3). Coho read 0 in 1960, 1961, 1964 to 1985 and 1987, and not inspected or no
  estimate in the other years from 1953 to 1986 (App. 3-4). It does not say when in the year the stream was inspected.
- The published electrofishing and the Province's layer hold no Nazko River coho; the layer holds chinook there.

## STUL and the Stuart system (read 2026-12-22)

- **The Ocock Lake report is found, and it records no coho.** EcoCat 21147, "A Reconnaissance Survey of Ocock Lake", Burns and
  Stratis, 16 and 17 June 1976. Three gillnets and one minnow trap. Its printed species checklist leaves coho blank (PDF p. 6), and the
  catch sheet (PDF p. 14) lists mountain whitefish, rainbow, two suckers, squawfish, redside shiner, peamouth and one ling.
- The Province's layer lists 11 species for that survey. Eight are in the sheets; coho, cutthroat and Dolly Varden are not. So the
  record has no support in its own source. Why the layer lists them is not known.
- Kuzkwa and Kazchek: no coho source found behind DFO's 2020 note. The Fraser salmon profiles for the Stuart/Takla area (EcoCat
  15926, 1997) list sockeye and chinook only for each (pp. 40, 59); the Fort St. James salmon analysis (EcoCat 51881, 1995) names
  no coho; the 1974, 1977 and 1995 to 2007 stream inventories read (EcoCat 55408, 15043, 15042, 211, 195, 194, 183, 3144, 3152,
  14732, 243) name coho nowhere but on a blank printed checklist. The Province's layer holds no coho on either stream.
- Many of those reports are scans read by OCR, so a missed handwritten word is possible.
- EcoCat's own catalogue entry for the Ocock report lists seven species, coho not among them. EcoCat 51881 (p. 17) says salmon
  use of Kuzkwa and Kazchek is "limited to the downstream-most portions"; EcoCat 15926 records small chinook populations in both.
- The UNBC archive's catalogue refuses automated requests; its record of the 1984 sampling was not read again.
- The Interior Fraser Coho Recovery Team's strategy (2006, p. 24): "Anecdotal information suggests the occasional presence of coho
  salmon in the Stuart River and coho salmon are known to be present in the Bowron River drainage." DFO's 2013 and 2020
  documents call the Bowron unconfirmed. The research file did not cite it.

## eDNA facts for the write-up

- The lab's report prints 0.00 coho copies for F61126 (199173 ds), where our table has one positive droplet.
- The lab's report describes ePlant as an assay of plant chloroplast DNA present in most water samples, a check on degradation, and
  lambda as the DNA added. The published report calls both spike-ins; the write-up follows the lab.
- In our table a control passes only when lambda and ePlant both reach their floors, and reads untested when both are absent.
- The published 2025 Fraser report says the same as our word: where controls are absent, "Not detected" "should be read as untested
  rather than negative".
- The two samples with a passed control lie 88.8 m and 44.1 m from their nearest Atlas stream, the farthest of the 21.
- The form's "Creek Creek" at 199190 is Clear Creek in the Atlas.

## The Foundation's version of NuSEDS

- Code: `salmonwatersheds/population-indicators` (Apache 2.0). The commit that names this dataset's 315,501 rows and DFO's 2025-11-03
  file is `4d42d54497bedfc38212de77dd59b875301dad50` (2026-03-03); planning first read `64df13eb` (2026-11-13), which has corrections
  the dataset lacks. Result: Zenodo
  10.5281/zenodo.19959144, CC BY 4.0, one CSV of 300,313,230 bytes, md5 `039b398e580e52c4f0612a251edcbf6e`, 315,501 rows, `act_id`
  kept. Built from DFO's 2025-11-03 release, which the portal no longer lists; ours is 2026-06-01.
- On population, stream and year: 315,095 in both, 104,926 ours only, 406 theirs only.
- By `act_id`, which the script uses: 315,492 in both, 104,529 ours only, 9 theirs only (all Lang Creek). Ours only is 102,123 in
  series with no number in the older release, 1,442 DFO created after it, 397 the Foundation removed and 567 absent for no stated
  reason, 339 of them dated 2025 where the dataset ends at 2024.
- **The Foundation's own row counts close the removals.** 315,898 rows are left once the series with no number are out, and 315,501
  are published: 397. The first build counted 1,130 as removed, 750 unknown. Review round 1 found that it counted numbers DFO added
  after that release, and missed 17 removals the code does explain; with both fixed the stated removals are exactly 397.
  Round 2 tied them to the script's steps: 368, 20 and 9 rows dropped, and the same removals found in each.
  Round 3 set apart 656 records first counted as moved, whose unit alone differs for no stated reason: 4,245 are moved.
- Planning counted 96,740 with no number because it took a pink population as one series. The Foundation splits even and odd
  years, so the count is per half.
- 856 of the no-number records say fish were present, in 314 populations at a place, the Nechako's coho among them.
- **The Foundation changed no count in DFO's own fields.** The 24 records whose counts differ were all updated by DFO after that
  release. A merged or summed count sits only in its `max_estimate`, on 56 records; on 51 of them it is the record's own largest
  count plus the other populations' at that place and year, and the other 5 are one chinook series (51518 at 1194).
- The unit differs on 4,530 records: blank in ours and filled in theirs on 3,853, named differently on 677. The code stops where
  DFO's two files disagree on a unit, so a different name with no move was probably DFO's own in that release; the table says
  "unknown".
- A quoted blank in the dataset reads as an empty string, not as missing: read plainly it added 220 false unit changes.
- The lines behind each reason are in `data-raw/nuseds_psf_compare.R` (`named`, `rule`), which checks each against the file.
- The Zenodo record names Bruno Carturan and Stephanie Peacock (Pacific Salmon Foundation) as creators, and Open Data Canada, read
  2026-01-01, as the source.
- The code's inputs and its list of hand corrections sit outside the repository, so a reason can be read only where the code
  or its comments give one. At the matching commit its collation script sets a reason in 17 places, most of them merges of
  duplicated series and one Transboundary correction. The Skeena sockeye corrections are not in it, and all three series
  (45452, 49354, 49404) are in the dataset.
- Five-species records DFO created after 2025-11-03: 1,442; only updated after it: 118.
- Another 980 of our 421,001 records are species the Foundation leaves out (steelhead 671, Atlantic 300, kokanee 9).
- Pink populations carry an even-year and an odd-year unit: 844 of the 1,214 with a unit have two.

## The crosswalk

- `salmonwatersheds/decoders` at `0aa68d83dbede5cceaf1bdf037223149fb7d9ab9` (Apache 2.0, last pushed 2023-01-25): 522 rows, 495 with a
  unit, 431 distinct units with leading zeros dropped, 18 of them in more than one designatable unit (chum, pink, river sockeye).
- The file is `tables/all_regions_cu_du_smu_decoder.csv` (97,512 bytes, md5 `ac3f8ae8fb0509efd9e227689361bca8`), its columns
  defined in `tables/all_regions_cu_du_smu_decoder_definitions.csv`.
- `CO-48` joins to the crosswalk's Middle Fraser unit, one to one; COSEWIC itself keeps interior Fraser coho as one unit (2016). Four of the five upper Fraser populations carry it; the Swift's is blank.
- NuSEDS writes some units with a leading zero (`CO-09`). With zeros dropped every coho population that names a unit joins.

## Errors Encountered

| Error | Resolution |
|-------|------------|
| The Zenodo file stopped at 88 of 300 MB on a 100 s limit, and the comparison ran on the part | Fetch in ranges and hold the md5 before reading |
| The `coho` and `fraser` store copies in the main checkout were older than the bucket's | Pull a copy into a scratch directory with `crd_store_connect(dir =)` |

## For the closing report

- #289 says the lab has been asked for its control on every well. The plan review read otherwise in a note that was not found.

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
