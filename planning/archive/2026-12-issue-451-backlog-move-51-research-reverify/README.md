## Outcome

Backlog move 51 (#451): `research/chinook_stream_size.md` (#432) and `research/thermal_requirements.md` (#433) are
re-verified, both dated 2026-12-18. Three statements no longer held. link's `default` chinook rearing floor is 0.5 m³/s
since link 0.107.0, not 0.28; link's `default_tuned` has held the tuned chinook rearing rule since 0.106.0, so "nothing
applied in link" was wrong; and the Weigert Creek total of 693.5 °C-days is the report's growing-season figure for the
weeks its logger was in the stream, so it reads as a lower bound beside 800 rather than as something that cannot be
compared. The chinook figures are all of the frozen v2 build and are now labelled so; those with no tracked table
reproduced from the published v2 visit table.

## Measurement

- Thermal evidence rows: 296 of 1,304, one added since 2026-10-15 (data row 1151) and none dropped or changed in value.
- Quote gate on the thermal file: 7 passages, 6 verified in PDF text and 1 by OCR.
- Branch review: five rounds, 16 findings, all fixed; three rounds found a defect inside an earlier fix, so it ended on
  enumeration. The lesson for a prose re-verification: rewording advice that was already right is where the errors came
  from, and restoring the source sentence ended it.

## Owed

- [ ] Mark #432 and #433 done by hand once the pull request merges (the pull request body carries `Fixes` for both, so they close at the merge; check the closure).

Filed: #459 (the thermal file into the gate's `QUOTED_DEFAULT`), NewGraphEnvironment/link#641 (`default_tuned`'s
description of the flow its values were tuned on).

Closed by: the pull request for branch 451-backlog-move-51-research-chinook-stream
