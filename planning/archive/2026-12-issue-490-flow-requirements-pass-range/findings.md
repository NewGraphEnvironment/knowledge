# Findings — Backlog move 62: research/flow_requirements.md consolidated, research/fdis_export.md's pass range (#490)

## Issue context

**If we do it:** `research/flow_requirements.md` is back under the research-file length limit, and
`research/fdis_export.md` states the pass range the FDIS export holds. **If we never do:** the research-file check
flags the flow file at every pass, and a reader sizes a pass-level model for at most 8 passes when 53 visits have more.

Move 62 of `planning/backlog.md`. Start it with `/planning-init <this issue>`: one phase per batch, one pull request.
When the plan finds that a batch, or one of its members, is more than one pull request's work, it carries the first
piece and files each other piece as its own issue naming move 62, and places it nowhere in the backlog file.

## Batch 81: `research/flow_requirements.md` consolidated, `research/fdis_export.md`'s pass range

**Why here:** two research-file edits, one sonnet session and one pull request; no open move edits either file, though `research/segment_low_flow.md` (move 58's write-up, merged) cites the flow file's percent-of-MAD needs, so the consolidation keeps them or updates that citation. The
gradient track's #322 and the single #277 add to `research/fdis_export.md` after this, which stands at 2,980 of its
3,000 prose words, so #470's added sentence is paid for by a cut in the same file.

**Touches:** `research/flow_requirements.md`, `research/fdis_export.md`, and, in words, the flow file's row of the
research README.

**To decide at the plan gate:** nothing for the owner.

| issue | title |
|---|---|
| #467 | research/flow_requirements.md: consolidate under the length limit |
| #470 | research/fdis_export.md: the FDIS pass range is 2–24, not 2–8 |



## Exploration, 2026-12-21

- Research-file check: `flow_requirements.md` 3,026 prose words (FLAG words); `fdis_export.md` 2,980 (OK).
- `visits.csv` (2020-11-16 extract): 62,892 rows, no duplicate KEY, 53,018 visits, 47,270 with one row, 5,748 with
  more, 53 with more than 8, maximum 24. Multi-method visits: 2,569 (the #470 text says 2,539), all sharing one UTM,
  2,459 one `IN_DATE`. The range and the two headline counts match #470.
- The old range is in two places outside planning: the `fdis_export.md` bullet in "Contents and join structure"
  (`2–8`), and the header comment of `scripts/0230-fdis-load.R`, lines 8–9 (`2-8`, `8x`, plain hyphen).
- `segment_low_flow.md` cites the flow file's 20 % of MAD and 2022 classes; `modelled_discharge.md` cites how each kind
  of row compares with monthly flows. No live file cites a section of the flow file by name.
- `data/literature_evidence.csv`: 1,304 data rows, 429 of them `instream_flow`, `depth` or `velocity`, as the header
  says; last commit 2026-12-05.
- `modelled_discharge.md` says the published monthly flows are 30-year means with no single dry year in them, which
  supersedes the flow file's sentence about a month that clears a need "in a dry year".
- `data/life_history_timing.csv` (last commit 2026-11-24) still has no `rearing` rows and no GR and writes `CT`; it
  covers BULK, MORR, UFRA and COTR.
- The earlier consolidation of `fdis_export.md` (#431 archive) found that cutting to a word count moves qualifiers and
  populations while a set diff of numbers and references passes; it took an enumeration of changed sentences to end.

## Build, 2026-12-22

- Before building: the member-claim check read `FREE #467`, `FREE #470`. Since the park two rows of `research/README.md`
  moved among the plan's files (`zotero_libraries.md` and `thermal_requirements.md`), neither one a phase edits.
- #470 re-read of `2020-11-16/visits.csv` (md5 matches the extract's `MANIFEST.md5`): 62,892 rows, no duplicate KEY,
  53,018 visits, 47,270 with one row, 5,748 with more, 53 with more than 8, maximum 24. The 24-row visit is one method
  over 24 hauls; 39 of the 53 visits above 8 rows are multi-method.
- Word count after #470's edit was 2,994; 14 words came out of sentence wording (the two "Of N values" bullets, "By
  species", "nearest such", "748 moved", "ledgers of"), giving 2,980. The two "Of N values" bullets carried wrong
  medians, found in code-check round 4: "same values" below was checked against the old text only.
- Enumeration for `fdis_export.md` (each changed sentence against the branch point): header date (pass range re-read
  today); the 2026-12-18 sentence dropped (named exception, #431 stays on `Issues:`); 2–24, 24× and the added sentence
  (measured today); "By species", the `GRADIENT11` and `CHANNELWIDTH1` bullets, "748 moved", "nearest such" and
  "ledgers of": same values, population and qualifier.

## Errors Encountered

| Error | Resolution |
|-------|------------|
| Recording decision 1 cut `task_plan.md` at the first mention of `## Open decisions`, which is inside a task | restored from the parent commit, cut at the heading line, amended before any push |

## #467, built 2026-12-22

- Prose words: 3,026 at the branch point, 2,873 at 3cb92130; the research-file check reads OK. That is over the aim of
  2,750: what is left is claims, caveats and row accounting.
- Held where the reader is sent, checked before cutting: the audit counts by round, the causes and the 34 same-page
  groups (#44 archive README); the 40 edited rows, the respelled keys on 497, 498 and 876–880 and row 698 (#412
  archive). Outside `planning/`, none of the cut figures is quoted except in the flow file itself.
- A change from the plan's wording: a month that clears a need is not shown to clear it even in a normal year, since
  the model's error is in the mean (code-check round 1), and the file says so. The `segment_low_flow.md` pointer
  names its reach, the Bulkley mainstem above the Morice, not all of the upper Bulkley.

### Enumeration for `flow_requirements.md` (sentence diff against the branch point)

| change | verdict |
|---|---|
| Header: pointer date, `consolidated in #467`, the `segment_low_flow.md` pointer (#448) | added; the date covers only the two new passages |
| Header: "#44 recoded all but 407" cut | history, held in the #44 archive README; which rows are from earlier issues is unchanged |
| Status: the six late sources sentence reworded | same claim; "read after the first draft" stays on the header |
| "Of the 45 discharge rows before #44 … moved" cut; "they stay" to "those are" | history of row 121, which the metric bullet and the comparison still name |
| "`0280` no longer rescales" to "does not rescale" | same claim, checked against the script's scale table |
| "see the #42 join below" to "see the comparison below"; section retitled | same target |
| `segment_low_flow.md` sentence | new; checked against that file (1.60 and 5.11 times at 08EE003's segment) |
| "#42 found that the model overstates drought low flows …" replaced by the 30-year-means sentences | superseded per `modelled_discharge.md`, "These are normal-year flows" |
| "Read after the PR opened, with the same rules and two audit rounds" cut | history; "two" was wrong (three) |
| The two Scans bullets merged | same sentences |
| Audit rounds, causes and same-page groups cut to two sentences and a pointer | same scope: #44's new rows, and the 56 late rows with the review rows citing the same originals |
| Re-verification sentence | same population and result; row numbers of the respelled keys cut to the archive |

## Code-check round 3, 2026-12-22

- "weight depletion sites up to 24×" was carried over from the old 8× sentence with only the number re-measured; it now
  says "multi-pass visits". Visit `151746_1_1`, which sets the maximum, has 24 rows of one method with one species each
  and 11 distinct fishing times, so it reads as hauls entered once per species. Its rows sum to 21,491 s of fishing
  time against 10,919 s over the distinct times; the evidence build sums effort over rows. Measured from `visits.csv`
  and `counts.csv` (2020-11-16). How far the pattern goes is measured in knowledge#499, filed for it. No data or code
  is changed here.
- The header comment of `scripts/0230-fdis-load.R` still says "depletion passes": decision 1 limited that edit to the
  two numbers.

## Code-check round 4 (enumeration), 2026-12-22

- 30 changed units, 8 removed statements, 6 copy checks and the planning figures; three failed.
- `fdis_export.md`'s medians were wrong since the file's first version: `GRADIENT11` is 4 (not 3) and `CHANNELWIDTH1`
  2.6 (not 2.2) on `2020-11-16/habitat.csv`, md5 as the extract's manifest (25,692 and 25,835 values). Only the two
  medians were re-measured; the rest of that section was not.
- `data/literature_evidence.csv` moved on main after the park (62dda9aa, row 937's quote and note; no value, and no
  other row since 2026-12-05). The flow header now says so and cites the 2026-12-21 gate log, read 2026-12-22: 429 flow
  rows, 408 verified and 21 `none`. The park's file list did not include the data table.
- `research/README.md`'s flow row still promised what could not be obtained; the file holds what was left out.

## Code-check round 5, 2026-12-22

- Round 4's three fixes hold. One copy was stale again (the flow file's word count, moved by round 4's header fix), so
  it is now pinned to a commit.
