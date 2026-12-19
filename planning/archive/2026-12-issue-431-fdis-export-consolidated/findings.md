# Findings — research/fdis_export.md: consolidate under the length limit (#431)

## Issue context

`research/fdis_export.md` holds 3,316 prose words, over the 3,000-word limit, and the research-file check flags it
for length (`research_check.sh`, 2026-12-15). It was folded under the limit by #266 (PR #364); move 38 (#394, PR
#421) added the workbook catch, effort and label findings and the classes on a fresh bcfishobs load (#384), which
took it over. Consolidate it: revise each statement in place, delete what a later finding superseded, and keep each
measurement's date and the issues it came from on its header line. The sentences that `CLAUDE.md`,
`scripts/0230-fdis-load.R` and other files cite by section ("Placement", "The site span") keep their headings, or the
citers move with them. Its `research/README.md` row says what it covers today. The next `/backlog-sweep` places it.

## Measured 2026-12-18

3,713 prose words by `research_check.sh` (sections=0, verified 2026-12-05); the 3,316 was the count of 2026-12-15,
before #405's seen-fish material landed. About 713 words must go to reach the limit.

## Measured after the consolidation, 2026-12-18

2,980 prose words after the review rounds (`research_check.sh`: OK). Largest sections: submission workbooks
769 -> 516, measured against modelled 519 -> 495, placement 532 -> 439, counts by age code 386 -> 294, repeated
surveys 279 -> 211.

Removed figures (none quoted elsewhere, by grep outside `planning/archive/` and `scripts/logs/`): 135-151 m, 186
checked, 92 % and 93 % (the `fwa_indexpoint()` probe prose, decision 1a), 74.9 % (complement of 25.1 %), and the
date 2026-12-01 (the bcfishobs build the fresh load replaced); `fresh#266` went with the probe prose.

Mechanism now pointed at rather than restated: how age codes read (`data-raw/fdis_age_codes.R`), why the age tables
hold counted fish (`knw_fdis_age_catch()`), how effort and seen fish read (`R/fiss_visits.R`, `R/fiss_nfc.R`, `scripts/0250` header), the repeat-survey
signature and match rule (`scripts/0230` header).

Headroom is 20 words, so the next finding added to this file (#322 and #277 are open and may add) will likely put it
over again. The 2,900 target was not reachable without cutting findings or pointing more mechanism away.

## Errors Encountered

| Error | Resolution |
|-------|------------|
| Compressing for the word count changed the meaning of several sentences | Read each against the original and restored; the guard's token diff cannot see it |
