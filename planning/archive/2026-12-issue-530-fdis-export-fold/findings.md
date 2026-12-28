# Findings — Consolidate research/fdis_export.md under the length limit (#530)

## Issue context

**If we do it:** `research/fdis_export.md` is back under the research-file length limit, so a reader finds what the
export holds without reading a log of every move that touched it. **If we never do:** the research-file check flags it
at every pass, and each move that adds a finding makes it longer.

Move 77 of `planning/backlog.md` (batch 96), its own umbrella. Start it with `/planning-init <this issue>`.

It holds 3,472 prose words against a limit of 3,000 (the research-file check, 2026-12-25). #431 cut it under the limit
on 2026-12-18; since then the published FDIS tables (#219), the hauls entered once per species (#499) and the
unidentified-fish codes (#277) added to it.

Consolidate it: revise each statement in place, delete what a later finding superseded, and keep each measurement's date
and the issues it came from. Headings other files cite ("Placement", "The site span") stay.
It is folded before the two open issues that still add to it, the sample-site gradient follow-ups (#322) and the retune
(move 65, #491), so leave room under the limit for both. The sentence that says the published build predates the haul and code
corrections stays until the retune publishes the new one.


## Exploration, 2026-12-27

- The length check reads 3,472 prose words, sections=0, verified 2026-12-24. It counts lines outside code fences
  that do not open with `|`, so tables are free and headings count.
- The last fold (#431, `planning/archive/2026-12-issue-431-fdis-export-consolidated/`) took 3,713 to 2,980, 20 under
  the limit. #470, #219, #277 and #499 then added about 490 words.
- The two issues still to add: #322 adds a block sorting FDIS sites by the model's gradient to "Measured against
  modelled width and gradient"; #491 removes the "published build predates" sentence once its corrected build is
  the published one, and publishes the tables as a new version.
- `research/field_gradient.md` restates part of the gradient comparison and `research/minimal_network_tuning.md`
  holds the rerun on the minimal network (rank r 0.678). The 2026-10-30 log
  (`scripts/logs/habitat/20261030_site_gradient_check.txt`) holds the breakdown by segment length and stream order.
- `research/README.md`'s row for the file does not mention the hauls entered once per species or the
  unidentified-fish codes.

## Build, 2026-12-27

- The plan's named deletions do not reach its word budgets: after them the file read 3,274 words, and 3,202 after one
  wording pass, against a ceiling of 2,950 and a limit of 3,000. The gradient section grew before it was tightened,
  because the plan's own lead and minimal-network sentences add words.
- "The effort sentinel reads 88 sites in every load log" holds for every log after repeat surveys were dropped (#35).
  `20260926_fdis_load.log` and `20261017_01_fdis_load.log` read 91, being loads before that.
- The medians (`GRADIENT11` 4, `CHANNELWIDTH1` 2.6) were re-measured 2026-12-22 in #490's code-check round 4
  (commit 3cb921305), which is the date the old header gave them.
- origin/main moved after the resume merge (615bfd1a): PR #543 (#301) landed, touching neither
  `research/fdis_export.md`, `research/README.md` nor `CLAUDE.md`. Merge it before the PR.

- The plan's gradient lead sentence dated the limits "until 2026-11-13". They left `data/thresholds.csv` on
  2026-11-04, with #145's promotion (91ae2f5db); 2026-11-13 replaced #145's limits, not these. The file says 11-04.
- The plan's "so the cut at a catch does not produce it" overstated the two logs: on the minimal network the gap
  narrows (CH 2.4 to 1.8 points, CO 9.3 to 7.8, GR 12.8 to 12.5). The file says "most of it".
- The plan asked to keep "whose snap also excluded 1425". With the 6010 sentence gone, "also" had nothing to add to
  and read as if the placement excluded 1425 too, so the file says "whose snap excluded 1425" (round 2).
- `research/field_gradient.md`'s summary row sets the minimal network's rank r beside the full network's median
  difference (2.2 points; the 2026-11-03 log gives 2.3). It predates this branch and is noted in #329's body.
- Round 3's mechanism: each deletion was checked for whether the deleted sentence's content had a home, never for
  what the surviving sentences took from it (a referent, a definition, a contrast, a qualifier). The plan's guard
  compares numbers, paths, issue numbers and headings, which a dependent shares none of with its antecedent. Folding
  a record needs both passes.
- Older than this branch, not changed here (round 5): "`FIELD_MEASURMENT` widths are FDIS sites" (the file, `CLAUDE.md`,
  `R/link_width.R`) is wider than fwapg's build script, which takes measured widths from FISS stream sample sites and
  PSCIS crossing assessments; `scripts/0240`'s header says "FISS sites". The split was not measured.
- Also round 5: fwapg's `channel_width_measured.sql` filters the sample site widths to one local watershed code, filed
  as a draft on our fork (NewGraphEnvironment/fwapg#69).
