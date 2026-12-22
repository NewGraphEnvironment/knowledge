# Task: Backlog move 54: upper Fraser coho records (#453)

The upper Fraser coho records hold our own eDNA results beside the other record sets, the records behind NAZR, FRAN and
STUL are checked against their sources, and the Pacific Salmon Foundation's NuSEDS corrections and exclusions sit beside
our published set with their CU-DU crosswalk. Batch 36: #289 and #285. One pull request.

## Decided at the gate

No plan gate ran in this pane. These are mechanism, decided while planning (2026-12-22):

- **Two pieces are split off, each its own issue** (the move's own text says to), filed in Phase 4, naming move 54 and placed
  nowhere in the backlog file: the 2026 eDNA rerun, which waits on the lab; and the rule for link's coho range, which does not,
  with the tuning run after a range change under its "To file when reached". Closing #289 then loses neither.
- **One eDNA row per filtered sample.** The "21 sites" of #289 are 21 samples at 19 places; the file says so.
- **What an eDNA row publishes:** site id, watershed group, stream, date, droplet counts, the lab's call, the control and
  the rainbow result. No coordinates, crew names, field comments or source paths.
- **The eDNA input is a path given on the command line** (`EDNA=`), required. The header says it is our newer copy of the lab
  table; our published 2025 Fraser report holds an earlier copy of the same 50 coho wells and the lab's PDF. Leaving the
  coordinates out is tidiness, not protection. Only the input's base name is ever printed.
- **The lab's own id identifies a sample** (`F60813` and so on). Five samples carry another site id in the published report, one of
  them a relabelled crossing, so the row gives the lab id in `source_ref` and the report's site id where it differs.
- **A Fraser-coded point with no local code stops the script** instead of being dropped silently. #289 asks for it to be
  placed by position and counted: today the count is 0 of 45,529 FDIS visits, 0 bcfishobs records and 0 eDNA samples, so
  there is nothing to place, and a stop shows the first one that arrives.
- **The Foundation's changes are read from its published result, not re-derived from its code.** Its cleaned dataset is on
  Zenodo (10.5281/zenodo.19959144, CC BY 4.0, built from the 2025-11-03 release); its code supplies
  the reasons, pinned at the commit that names this dataset's 315,501 rows (`4d42d54497bedfc38212de77dd59b875301dad50`,
  2026-03-03). Corrections it added later (Skeena sockeye among them) are not in the dataset. The comparison is on `act_id`, then on population, stream and year.
- **`knowledge/nuseds/v1` is not rebuilt or republished** unless open decision 1 is answered (c).

## Open decisions

1. **Where should the Pacific Salmon Foundation's changes to DFO's salmon counts be kept?** They removed or moved some
   records; ours stay exactly as DFO wrote them whichever you choose.
   - (a) Recommended: a small separate table in this repo, one row per record they removed, moved or changed for a reason
     other than "never had a number". It gives the reason where their code states one and says "unknown" for the rest, which
     will be most. Anyone can join it to our published counts; nothing published changes, and it can be deleted later.
   - (b) only a write-up with totals. Nothing to maintain, but nobody can look up a single record. The table can still be added later.
   - (c) a new column in a new published version (v2). Users see the flag without a join, but we upload a new public
     dataset beside v1 and must refresh it each time the Foundation or DFO updates. An upload can be deleted later, though
     copies people took cannot be recalled.
   If not answered: the build makes the separate table, as (a).
2. **Should we keep our own copy of the Foundation's table linking DFO's conservation units to COSEWIC's designatable units?**
   It is openly licensed (Apache 2.0) and was last updated in January 2023.
   - (a) Recommended: yes, an exact copy with its source and licence noted. The link keeps working if they move or change
     the file; ours goes out of date until someone refreshes it. It can be
     refreshed or removed at any time.
   - (b) no, read it from their site each time. Always their latest, but it breaks if they move it. We can take a copy later.
   If not answered: the build keeps a copy, as (a).
3. **How should an eDNA result with no coho be read when the lab did not report its control?** The control shows that the
   test could have worked. It was reported for 2 of our 21 Fraser samples, both in the Nechako. Rainbow trout DNA was found in
   12 of the other 19, so those samples held readable DNA, though that does not show the coho test itself worked. Our published
   report calls all of these "not detected", with a caution. Whichever you choose can be changed later.
   - (a) Recommended: call it "untested", as #289 is written, and show the rainbow result beside it. The file then says our 2025
     eDNA gives no evidence either way above the Nechako, and 2 real negatives in the Nechako. It explains why its word differs
     from the report's.
   - (b) call it "not detected, control not reported", close to the report's wording. The file can then say 19 samples found no
     coho, with the caution beside it, but not that coho are absent.
   - (c) count the 12 with rainbow trout as weak negatives and the other 7 as untested. The file then has some evidence of
     absence above the Nechako, resting on a different test from the coho one.
   If not answered: the build calls it untested, as (a).

## Phase 1: Our eDNA as a fourth record set (#289)

- [ ] Before building: the backlog's members re-check for batch 36, as /planning-init step 4 gives it
- [ ] `data-raw/coho_upper_fraser_records.R`: read `EDNA=`, keep `target` COHO, drop field and office blanks (print how many),
      place each sample on its nearest Atlas stream (ties broken on the lowest id) and its watershed group, and keep those
      `upstream()` of the Quesnel's mouth. Refuse a file lacking a needed column
- [ ] One row per sample, `edna:<lab id>`, `record_set` `edna`. `detail` carries the coho droplets summed over the sample's wells and
      the most in one well, the call by the lab's rule (4 or more summed, retest included, as its PDF states; the table's own
      call column is blank for these wells, so ours is computed and says so), the control's status, and rainbow as detected, not
      detected or not tested (six were never tested). Name the stream from the Atlas, with the form's name beside it where they
      differ, and print each sample's distance to that stream (the two with a passed control are the farthest, 89 and 44 m)
- [ ] Say beside 199173 ds that the lab's PDF prints no coho copies where our table has one droplet
- [ ] A new column `edna_call` (`detection`, `negative`, `untested`, by decision 3; blank for the other sets). A detection stands
      whatever the control says; a negative needs the control passed. The header's "judges nothing" is narrowed to match
- [ ] Stop unless the set holds 21 samples, 0 detections, 14 above the Nechako's mouth, 5 in NECR and 2 below it, and the
      control passed on 2. The three existing sets' stops (25, 1 and 5) stay as they are
- [ ] The no-local-code stop, for all three placed sets, with a `stopifnot()` case that a bare `100` with no local code is
      caught and one that a coded one is not
- [ ] Run it with `EVIDENCE_DIR` naming the published evidence (this checkout has no `data/fdis/`, the script's default), and
      commit the log and CSV under `scripts/logs/coho/`. The 31 earlier rows must equal the 2026-11-27 log on its 12 columns but for the observation point ids in `detail`, which the Province has since renumbered (20 rows)

## Phase 2: The records behind FRAN, NAZR, STUL and the Stuart system (#289)

- [ ] Before building: the backlog's members re-check for batch 36, as /planning-init step 4 gives it
- [ ] FRAN: read EcoCat 57613 and 59215, whose submission workbooks hold collections 233885 and 245547. Row 24 of each: two coho
      fry, 55 to 60 mm, one minnow trap, and six fry of about 25 mm scooped up; no identification method, photo or
      genetic sample. State what that supports: a consultant's field identification, one event filed twice. Correct the
      file's "why 233885 is missing is not known": the fish were trapped and the extracts hold electrofishing only
- [ ] Read the 59215 PDF for site 245 km (it is the culvert memo) and say whether it mentions the fish
- [ ] NAZR: look for DFO's inspection records behind 1999 and 2001: the inspection fields of those two NuSEDS records, DFO's
      library, the `coho` and `fraser` stores, and the Fraser coho escapement reports of those years
- [ ] STUL and the Stuart system: the same for the 1976 Ocock Lake survey (EcoCat, the Province's lake files, the UNBC
      archive's catalogue) and for DFO's 2020 note of coho in Kuzkwa River and Kazchek Creek. The Province's layer holds
      observations of other species on both streams and no coho on either
- [ ] For each not found, write where was looked and on what date, and who would hold it. Draft no request to anyone outside:
      name it in the report for the owner. Stop at those places; an open-ended search is not this phase
- [ ] File any document found in `species/coho` only if a sentence of the file cites it, by the store's own route

## Phase 3: NuSEDS beside the Foundation's version, and the crosswalk (#285)

- [ ] Before building: the backlog's members re-check for batch 36, as /planning-init step 4 gives it
- [ ] New `data-raw/nuseds_psf_compare.R`: fetch the Zenodo CSV (300 MB) into the ignored `data/nuseds/`, refuse it unless its md5 is
      `039b398e580e52c4f0612a251edcbf6e`, read `knowledge/nuseds/v1` over HTTPS, and class all 421,001 records of ours:
      a species they do not cover (980: steelhead, Atlantic salmon, kokanee), same, changed, moved, or absent. "Moved" is a
      change of `pop_id`, `gfe_id` or `full_cu_in`; "changed" is a change in a count field, the list of them named in the script
- [ ] First list the code's corrections from the pinned commit: each named one (17 places set a reason in its collation script)
      and each rule. Give the reasons in our words; the comments around them point to the Foundation's internal discussions
- [ ] Split the absent ones: series with no number in any year; records DFO created after the 2025-11-03 release (`created_dtt`;
      1,442 of the five species); the code's named corrections, each cited by file and line at the pinned commit; and the
      rest, counted as unattributed and never given a guessed reason. A changed record DFO
      updated after that release (`updated_dtt`) is DFO's change, not the Foundation's
- [ ] Hold the classes to add up to the set, with counts by species and area, and the Fraser coho records shown apart. Planning
      measured 420,021 records of the five species, 104,926 absent, 96,740 of them in series that never had a number
- [ ] Read the five upper Fraser populations: Ahbau, Nazko and West Road are kept unchanged; the Nechako (1812, present in 2004)
      and the Swift (2487, not inspected) are absent because neither has a number. Say plainly that absence there is not
      doubt about the sighting. Give the Foundation's survey quality for the kept years
- [ ] The flags, by decision 1. On (a): `data/nuseds_psf_changes.csv`, keyed on `act_id`, with the action, the reason and its
      source, and `tests/testthat/test-nuseds-psf.R` for its key and vocabulary, skipped where `data/` is absent. On (c) the published-set files listed in #453 change too, and the upload
      waits on the owner's word
- [ ] The crosswalk, by decision 2. On (a): `data/cu_du_decoder.csv`, the file's bytes at the pinned commit. Join it to NuSEDS by
      `full_cu_in`, which v1 already carries, after dropping leading zeros (`CO-09` and `CO-9` are one unit)
- [ ] Join per record, not per population: a pink population carries an even-year and an odd-year unit
- [ ] Report the join by species: matched, no unit in NuSEDS (294 of 2,082 coho populations), and unit not in the crosswalk. 18
      units span more than one designatable unit, none of them coho, so the join lists those rather than picking one
- [ ] Log under `scripts/logs/nuseds/`, written outside the repo and copied in after a run that succeeded

## Phase 4: Write-up, indexes and the split issue

- [ ] Before building: the backlog's members re-check for batch 36, as /planning-init step 4 gives it
- [ ] `research/coho_upper_fraser.md`: the eDNA rows and verdicts, the checked records, the Foundation's reading beside each
      population, what changes for each group in question, and the gaps that closed. Revise in place; date what was re-read
- [ ] Say what the eDNA does not show: with (a) of decision 3, nothing above the Nechako either way, and none of the samples
      lies in BOWR, NAZR, FRAN, STUL, LTRE or MIDR. Whether link's range should change stays undecided
- [ ] New `research/nuseds_psf.md`: the comparison and the crosswalk, answer first, with the limits (two releases, reasons only
      where the code gives them)
- [ ] `inst/NOTICE.md`: the Foundation's cleaned dataset (CC BY 4.0) and its crosswalk (Apache 2.0), each licence read from its
      own record; our eDNA rows; and the two EcoCat workbooks' facts under "Terms not yet settled" (#361), where such submissions sit
- [ ] `research/README.md`, `scripts/README.md`, `data-raw/README.md`, `CLAUDE.md`'s data list and a NEWS bullet; `data/nuseds_README.md`
      only on (c)
- [ ] File the two split issues (the 2026 rerun; the rule for link's coho range) and point #289's body at both
- [ ] Merge `main` in before the pull request: open pull requests touch `CLAUDE.md`, `research/README.md` and `scripts/README.md`

## Owed at the end (reported, done after merge)

- [ ] Rerun the records when the lab's 2026 results are in (carried by its own issue)

## Validation

- [ ] Tests pass
- [ ] `/code-check` clean (each commit, or once over the branch with `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion
- [ ] Every quote of `research/coho_upper_fraser.md` verbatim in its PDF: `scripts/0280-literature-verify.R` with the two tables cut to
      their header and first row
- [ ] Each number in the two research files read back from a committed log
- [ ] The public sweep (`data-raw/public_sweep.py`) clean on the tree and the branch's commit messages. It skips
      `scripts/logs/`, so search the new files there for home paths, host names and project names as well
- [ ] `lintr` adds nothing against `origin/main`; `R CMD build` ships none of the new `data/` files
