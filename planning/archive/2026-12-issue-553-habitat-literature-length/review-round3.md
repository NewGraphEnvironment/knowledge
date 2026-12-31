# Code-check round 3 (enumeration), #553, 2026-12-30

## Checklist read

- `code-check-python.md`: read in full.
- `code-check.md`: the prose of every H3 under `## Mechanisms` (table rows skipped), and "Documentation Staleness".
- `code-check-r.md`, `code-check-shell.md`, `code-check-spatial.md`: index headings only, no section read. The diff has no R,
  shell or spatial code outside the parking block in `planning/active/progress.md`, which is outside the population and
  was not reviewed.
- Repository `CLAUDE.md`: "Drafting evidence or registry rows: the gate checks words, not meaning" and "One discipline:
  everything here is public".

index, diff and changed files read from file

## Verdicts

A1 ok, A2 ok, A3 ok, A4 ok, A5 ok, A6 ok, A7 ok, A8 ok, A9 ok, A10 ok
A11 ok, A12 ok, A13 ok, A14 ok, A15 ok, A16 ok, A17 ok, A18 ok, A19 ok, A20 ok
A21 ok, A22 ok, A23 ok, A24 ok, A25 ok, A26 ok, A27 ok, A28 ok, A29 ok, A30 ok
A31 ok, A32 ok, A33 ok, A34 ok, A35 ok, A36 ok, A37 ok, A38 ok, A39 ok, A40 ok
A41 ok, A42 ok, A43 F3, A44 ok, A45 ok, A46 ok, A47 ok, A48 ok, A49 ok, A50 ok
A51 ok, A52 ok, A53 ok, A54 ok, A55 ok, A56 ok, A57 ok, A58 ok, A59 ok, A60 ok
A61 ok, A62 ok, A63 ok, A64 ok, A65 ok, A66 ok, A67 F2, A68 ok, A69 ok, A70 ok
A71 F1, A72 ok, A73 ok, A74 ok, A75 ok, A76 ok, A77 ok, A78 ok, A79 ok, A80 ok
A81 ok, A82 ok, A83 ok, A84 ok, A85 ok

B1 ok, B2 ok, B3 ok, B4 ok, B5 ok, B6 ok, B7 ok, B8 ok, B9 ok, B10 ok
B11 ok, B12 F4, B13 ok, B14 ok, B15 F4, B16 ok, B17 ok, B18 F4, B19 ok, B20 ok
B21 ok, B22 ok, B23 ok, B24 ok, B25 ok, B26 ok, B27 ok, B28 F4, B29 ok, B30 ok
B31 ok, B32 ok, B33 ok, B34 ok, B35 ok, B36 ok, B37 ok, B38 ok, B39 ok, B40 ok
B41 F4, B42 ok, B43 ok, B44 ok, B45 ok, B46 ok, B47 ok, B48 ok, B49 ok, B50 ok
B51 ok, B52 ok, B53 ok, B54 ok, B55 ok, B56 ok, B57 ok, B58 ok, B59 ok, B60 ok
B61 ok, B62 ok, B63 ok, B64 ok
B-also ok

## Findings

- **[severity: bug]** research/habitat_literature.md:187-188 — F1 (A71). "On the published network neither link's width
  rule nor the proposed one is accepted, since every accepted rule reads flow." The old sentence said "neither start is
  among the rules the records accept". "By the records" is gone, and "accepted" appears nowhere else in the file, so no
  earlier sentence says who accepts. In a section headed "what we propose", "the proposed one is [not] accepted" reads as
  the proposal having been turned down, two sentences before the file says the owner's case for 15 % stands. Saying "is
  among the rules the records accept" restores it.
  - **Rule:** `code-check.md`, "A guard's scope, escape hatches, and remedies" (compression that drops a condition)

- **[severity: fragile]** research/habitat_literature.md:183 — F2 (A67). "The width and flow starts pick the same rule
  each time". "Each time" pointed at the removed table: the pick from link's numbers and the pick from the proposed ones,
  on both networks. Nothing before it in this section names more than one run (the section so far has one start, "The
  tuning starts there"), and the two numbers sets appear only in the sentence after. "From link's numbers and from the
  proposed ones alike" would carry it.
  - **Rule:** `code-check.md`, "A guard's scope, escape hatches, and remedies" (compression that drops a condition)

- **[severity: fragile]** research/habitat_literature.md:129 — F3 (A43). "The chinook questions, with the same standing
  and purpose." This says the bull trout numbers carry the same standing and purpose as chinook's. The old sentence said
  the two words **mean** what they do for chinook. The standings differ (chinook's rearing MAD is grounded, bull trout's
  is a placeholder), and the bull trout table has no purpose column, so a reader would take each number's purpose from
  chinook's. "Standing and purpose mean what they do there" keeps the old claim.
  - **Rule:** `code-check.md`, "A guard's scope, escape hatches, and remedies" (a compression that adds a claim)

- **[severity: fragile]** planning/active/findings.md — F4 (B12, B15, B18, B28, B41). Ledger entries that name the wrong
  place. Nothing is lost from the record in any of them; the entry itself is inaccurate.
  - Lines 157-158, 163-164, 169-170 (B12, B15, B18): "`research/baseline_anchoring.md`, the section's table". That
    table holds the flow start's picks only. The width start's pick and the two best rules are in the prose above it
    ("On both readings the pick from `default` is the best rule ...").
  - Line 246 (B28): "which rivers removed (b): row 1333's note". The note of data row 1333 names no river. Its `region`
    field does (the North Thompson, Mesilinka and Osilinka).
  - Line 314 (B41): the 10.49 % is said to be in "the next sentence but one". In the new file the sentence that moves
    from 10.49 % comes before the place the removed sentence stood, not after it.
  - **Rule:** none
