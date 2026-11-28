## Checklist read

I applied the mechanism "a trim kept a statement but dropped what made it true", not the soul code-check checklist. I checked the round-2 fixes (commits d7015197, 4aa14d9c) against `git show origin/main:` text, then swept the folded files' quantifier and caveat sentences against the originals.

## Clean

No genuine defect found.

- **Round-2 fixes verified against the originals (24 hunks):**
  - chinook_window_flow: the colon fix.
  - database_builds: the three-keys borrow clause, the fresh 0.44.0 versus 0.43.0 staging sentence, the catalog-order ledger clause.
  - minimal_network_tuning: "on the published evidence", 0.78.2 changed no code, the 172 visits, the another-link-version qualifier, the 52 % versus 86 % sentence, and the full-network segment scope.
  - rainbow_rearing_tuned: the Raleigh fair class, the base-flow definition, the no-barrier steelhead scope, the 4 m profile, the 1,127,940 and 1,592 segment split, the 5,429, 184 and 7 km breakdown, and `default` missing unmeasured-width streams.
  - Every number and attribution matches the original. None of the fixes contradicts a nearby sentence. The "five keys borrow" in database_builds's #87 projection and the "three keys" in the #92 estimate are different scopes, as in the original.
- **Quantifier sweep:** I enumerated the added lines that carry all, every, each, only, none, both, neither, the one, no, never or any. Set sizes: chinook_window_flow 100 lines, database_builds 27, minimal_network_tuning 133, rainbow_rearing_tuned 121 (grep-hit counts from the folded-versus-original diff), of which about 45 were checked against the original line by line. Those were the statements with a scope or exception: "all seven keys", "every species x group cell", "None is a MAD rule", "all five folds", "within 5 % on 75 %", "none over 21", "no visit caught both", "equals link's stored km in every group".
- **File-level checks:**
  - No heading carries an issue number in any of the four files.
  - Every "above" and "below" resolves. database_builds line 98 points to the "Reading `default`'s flags instead of making them" section, line 249's "recorded above" to the grade-table `different` entry at about line 215, and chinook_window_flow line 249 to #227, which is cited in the Issues header. In minimal_network_tuning, line 196's "The table above" points to the segment-gradient premise table, line 226 to the section "The full network on the same flows and range", and line 167's "1,042 km above" to line 157. The "52 %" at line 257 is defined in the table directly above it.
- **`research_check.sh`:** all four report OK. chinook_window_flow 2720 words, database_builds 2960, minimal_network_tuning 2997, rainbow_rearing_tuned 2277.

Cosmetic only: `research/minimal_network_tuning.md` ends line 133 with a trailing space. minimal_network_tuning is 3 words under the limit.
