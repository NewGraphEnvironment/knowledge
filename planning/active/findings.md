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

- `research_check.sh`: `flow_requirements.md` 3,026 prose words (FLAG words); `fdis_export.md` 2,980 (OK).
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

- Before building: `members_check.sh` read `FREE #467`, `FREE #470`. Since the park only `research/README.md`'s
  `zotero_libraries.md` row moved among the plan's files.
- #470 re-read of `2020-11-16/visits.csv` (md5 matches the extract's `MANIFEST.md5`): 62,892 rows, no duplicate KEY,
  53,018 visits, 47,270 with one row, 5,748 with more, 53 with more than 8, maximum 24. The 24-row visit is one method
  over 24 hauls; 39 of the 53 visits above 8 rows are multi-method.
- Word count after #470's edit was 2,994; 14 words came out of sentence wording (the two "Of N values" bullets, "By
  species", "nearest such", "748 moved", "ledgers of"), giving 2,980.
- Enumeration for `fdis_export.md` (each changed sentence against the branch point): header date (pass range re-read
  today); the 2026-12-18 sentence dropped (named exception, #431 stays on `Issues:`); 2–24, 24× and the added sentence
  (measured today); "By species", the `GRADIENT11` and `CHANNELWIDTH1` bullets, "748 moved", "nearest such" and
  "ledgers of": same values, population and qualifier.

## Errors Encountered

| Error | Resolution |
|-------|------------|
| Recording decision 1 cut `task_plan.md` at the first mention of `## Open decisions`, which is inside a task | restored from the parent commit, cut at the heading line, amended before any push |
