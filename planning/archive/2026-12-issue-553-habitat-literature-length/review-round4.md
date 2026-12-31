# Code check, round 4 (enumeration of what the round 3 fixes changed)

## Checklist read

`code-check-python.md` in full; in `code-check.md` the prose of every H3 under `## Mechanisms` (table rows skipped);
set and diff read from file.

Also read: the new and old `research/habitat_literature.md`, `research/baseline_anchoring.md`,
`research/tuning/bull_trout_rearing.md` (through its provenance table), `research/ip_models.md`, evidence rows 98, 412,
417, 1316, 1318, 1333 and 1335, and the ledger in `planning/active/findings.md`.

## Verdicts

- A1: OK. `ip_models.md` covers the models behind sources this file cites; no scope change that matters.
- A2: ISSUE. The trim turned a caveat into what reads as a claim that the floor transfers (finding 1).
- A3: OK. "there" is the chinook section, whose standing and purpose definitions apply.
- A4: OK. Row 1335 supports 2 to 5 % (4 to 5 % bull trout only, 2 to 3 % with other trout), 5 to 20 % and 6 to 9 %;
  "implying" claims no more than "work out to" did.
- A5: OK. "gives no channel width" still says a wetted 2 m does not convert to a channel width.
- A6: OK. Holds for both sets of numbers on both networks (`baseline_anchoring.md`, bull trout section); the next
  sentence shows the two sets do not pick the same rule as each other.
- A7: OK. Both named rules size by width and every rule in the region reads MAD.
- B1: OK. `ip_models.md` names Rebellato, Cooney & Holzer, Busch, Agrawal and Woll and says how each sized streams.
- B2: OK. The width start's pick on both networks is in the chinook section's prose.
- B3: OK. The "before" column of that section's table.
- B4: OK. The "after" column of that section's table.
- B5: OK. `mad>=0.75|g<=0.09|Q3@D1000`, best, is there.
- B6: OK. 25.7 (SE 27.4) is there.
- B7: OK. 7.6 (SE 17.7) is there.
- B8: OK. `mad>=0.75|g<=0.11|Q3@D1000`, best, is there.
- B9: OK. 24.8 (SE 26.9) is there.
- B10: OK. 6.5 (SE 17.5) is there.
- B11: OK. Row 1333's `region` names the North Thompson, Mesilinka and Osilinka.
- B12: OK. The "pick before" column of the bull trout section's table.
- B13: OK. The "pick after" column.
- B14: OK. The "best a pick may be" column.
- B15: OK. 65.3 (SE 73.7) is there.
- B16: OK. 30.6 (SE 42.3) is there.
- B17: OK. 0.6 (SE 9.9) is there.
- B18: OK. 39.8 (SE 43.2) is there.
- B19: OK. The rule is in the table, and 0.6 behind sits beside the same rule in the "pick before" column.
- B20: OK. The paragraph says the proposed numbers move the pick from 10.49 %, so link's numbers had picked it.
- B21: OK. 224.9 (SE 77.4) and 236.9 (SE 81.9) are in the bull trout section.

## Findings

- **[severity: bug]** research/habitat_literature.md:80-81 (A2) — The old sentence was a caveat: the 0.5 m³/s floor
  was derived with one flow estimate (Woll's regression) and is applied to another (wet's), "a value carried from one
  flow model to another". The new "Woll's flows are a regional regression, not wet's model, so the floor carries across
  flow models (#137)" reads as the opposite, that the floor holds whichever flow model is used. Nothing cited shows
  that: #137 is about how finely flow is resolved along a segment, and `discharge_resolution.md` records that the two
  flow sources differ. The "not wet's model, so it carries across" step also no longer follows. Restore the passive,
  for example "so the floor is carried from one flow model to another (#137)" (the plan allows 3,000 words against its
  2,850 target if a word or two is the obstacle), and update the matching "reworded" quote in the ledger of
  `findings.md`.
  Rule: `code-check.md`, "A guard's scope, escape hatches, and remedies" (compression runs both ways).
