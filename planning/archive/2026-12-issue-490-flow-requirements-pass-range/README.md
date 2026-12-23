## Outcome

`research/flow_requirements.md` was consolidated to its current statements, under the research-file length limit (#467),
and `research/fdis_export.md` now says a site visit holds 2 to 24 passes where it has more than one, not 2 to 8 (#470),
with the two numbers in the header comment of `scripts/0230-fdis-load.R` to match. The review also found that the export
file's median gradient and median channel width had been wrong since it was first written. Every consolidation since had
compared the sentences with the old text, not with the extract.

## Measurement

- Flow file: 3,026 prose words to 2,873; export file 2,980 before and after. The limit is 3,000; the plan's aim of
  2,750 was not reached, because what is left is claims, caveats and row accounting.
- FDIS `visits.csv` (2020-11-16): of 53,018 site visits, 47,270 have one pass and 5,748 have 2 to 24. 53 visits are
  above the old maximum of 8, 39 of them multi-method, where each method's sweeps count as passes.
- FDIS `habitat.csv`: median `GRADIENT11` is 4, not 3 (25,692 values); median `CHANNELWIDTH1` is 2.6 m, not 2.2
  (25,835 values).
- The one visit with 24 rows carries one species per row over 11 distinct fishing times, so it looks like hauls entered
  once per species. How far that goes is in #499, filed here.

The results are stated in `research/flow_requirements.md` and `research/fdis_export.md`.

## Wrong turns

- Recording the gate decision, the plan was cut at the first mention of the open-decisions heading, which sat inside a
  task's text, and was committed truncated. Restored from the parent commit and amended before any push.
- "Depletion sites" was carried over beside the re-measured 24×; the visit that sets it is not a depletion series.
- The flow file's word count went stale in `findings.md` twice, each time moved by a later review fix, until it was
  pinned to a commit.

Closed by: the pull request for branch 490-backlog-move-62-research-flow-requiremen
