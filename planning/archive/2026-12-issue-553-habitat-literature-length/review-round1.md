## Checklist read

- code-check-python.md: in full.
- code-check-r.md: index entries only; no full section read (142 `###` headings not read; the diff changes no R).
- code-check-shell.md: index entries only; no full section read (79 not read; no shell in the diff).
- code-check-spatial.md: index entries only; no full section read (103 not read; no spatial code in the diff).
- code-check.md: the prose of the 14 `###` headings under `## Mechanisms` (table rows skipped) and "Documentation Staleness"; the other 24 not read in full.
- index, diff and changed files read from file (the diff was compared through the old and new files and the ledger).

Also run: every sentence of the new file against the old; the cited evidence rows with a CSV parser; the gate log's counts and the note-only changes since it (both hold); the removed picks and distances against `research/baseline_anchoring.md`; the headings and quoted sentence each citer takes (present); tables (only the two pick tables removed and "almost all of" added); `public_sweep.py tree` and `commits` (no hits); added lines searched for home paths, host names and private repository names (none found).

## Findings

- **[severity: bug]** research/habitat_literature.md:91-92 — "(a development run; the same picks read on link's minimal network and #92's full network)" says the picks are the same on the two networks. They are not. The removed table and `research/baseline_anchoring.md` ("Chinook rearing: a baseline from the literature") give a gradient limit of 9 % on the minimal network and 11 % on #92's, for the width start and the flow start alike. The old sentence, "a development run, and the same picks read offline from the saved table on ... and on #92's full network", said that the development run's picks were also read from the saved tables. Dropping "and" and "offline from the saved table" changed the claim.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: bug]** research/habitat_literature.md:97 — "It steers the flow start's pick only" has lost its antecedent. In the old text "It" followed "So the literature's floor is one the records admit." Now the floor sentence is two sentences earlier, and a sentence about gradients, the near-river exception and "the flow start on link's MAD floor before 0.107.0, 199 behind" sits between. A reader takes "It" as that pre-0.107.0 flow start or the exception. The claim is about the literature's 0.5 m³/s floor, so it needs to name it.
  - **Rule:** none

- **[severity: bug]** research/habitat_literature.md:183-188 — "Both starts pick the same rule each time" replaced "The width start and the flow start pick the same rule each time". Line 186-187 then says "neither start is among the accepted rules, since both size streams by width".
  - There "neither start" means link's numbers and the proposed ones, both width rules (old: "link's is 224.9 behind ...; the proposed one 236.9").
  - With the names gone, and the pick table that separated "pick from link's numbers" from "pick from the proposed ones" removed, the two pairs read as one.
  - If they are the width and flow starts, as the chinook section defines "two starts", line 187 says the flow start sizes streams by width, which is false. If they are link's and the proposed numbers, line 183 says both pick the same rule, and the next sentence says the proposed start moves the pick.
  - In the same passage, "the proposed start moves the pick from ... nearer the best, and admits every stream the published rule does" (line 185) makes the start the subject of "admits". The old text said the new pick admits them.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** research/habitat_literature.md:56-58 — "link's `default` holds six limits on where chinook rear and spawn" lost the qualifier "Among its limits for chinook". The parenthesis names only the largest rearing MAD and the near-river exception as the others. `default` also limits rearing by the spawning-connectivity and cluster-bridge rules (`cluster_bridge_*`, 10 km and 5 %, in this file's own table), so "holds six" now reads as the full set bar two.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** planning/active/findings.md:185-186 — a false ledger entry. It maps the chinook sentence "So the literature's floor is one the records admit." to "So the case for 15 % is the literature's, not the tuning's.", which is the bull trout section's closing sentence about another species and number, present in both texts. The chinook sentence was in fact reworded to "so the records admit the literature's floor" (research/habitat_literature.md:95). The entry at line 219 also maps the bull trout "What we asked" question to the chinook sentence; what the new file holds there is "The chinook questions, with the same standing and purpose." A reader checking the fold by the ledger would be misled at both.
  - **Rule:** none
