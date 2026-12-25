## Checklist read

- `code-check-python.md`: in full (9 headings).
- `code-check.md`: the prose of all 14 headings under `## Mechanisms` (their `|` table rows skipped), and one standalone rule, "Documentation Staleness". The other 24 of 39 were read as headings only.
- `code-check-spatial.md`: "A name is not a key: `GNIS_NAME` matches features all over BC", "A relation between FWA watershed codes is not a place", "FWA `upstream_route_measure` misses the next segment's start" and "FWA main flow is not edge type 1000 alone". The other 99 of 103 were read as headings only.
- `code-check-shell.md`: "`git diff a..b` compares TIPS; a change on `a` shows up as the branch's", "A failed `git fetch` leaves the comparison you make next reading stale refs" and "`gh api` prints an HTTP error's body on stdout and exits 1, ignoring `--jq`". The other 74 of 77 were read as headings only.
- `code-check-r.md`: none of its 138 in full; the diff holds no R.
- index, diff and changed files read from file

## Findings

- **[severity: bug]** research/coho_upper_fraser.md:221-223 — "no answer turns on either" is false for the West Road River: EUCL's answer turns on where its counts were made. This is a round 4 fix.
  - DFO's West Road record (`nuseds:45985`) marks coho present in two years, 1996 and 1999. The river runs through BLAR to 151 km and EUCL above that. If both counts were made in EUCL, EUCL has surveys in two years, and by the rule at lines 190-194 it comes in. It is unmarked in `link` today, so that would be a second changed cell.
  - The bullet itself says DFO does not say where the counts were made. DFO's own identifier for the river ends in EUCL (`00000EUCL`). That codes the river, not the place of a count, but it does not favour BLAR either.
  - "Coho must pass its lower 151 km, in BLAR" supports counting both years for BLAR. It does not show that the fish were not counted in EUCL. "No record is placed in EUCL, so it stays out" is this file's own placement, not evidence.
  - Re-run: the West Road's two years and the Nechako's 2004, each placed in every group they could lie in, make 45 combinations. Five change an answer, always EUCL from out to in, and always with both West Road years in EUCL. The Nechako's 2004 record changes nothing wherever it is placed. BLAR never changes.
  - Fix: drop "and no answer turns on either" from the lead, and say it of the Nechako only. For EUCL write, for example: "EUCL stays out on that reading. If both counts were made above 151 km, it would have surveys in two years and come in."
  - link#669 says NAZR "is the only cell that changes". That is true on this reading, so give it the same sentence, and tell the owner in the final report: no question or issue body names EUCL. The decision on NAZR is not affected.
  - After the fix, link#669's research link must move to the fixed commit.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

Nothing else in the changed passages or the rule section is wrong.

## The rule re-run for eight groups

A group's own surveys leave out the West Road and Nechako NuSEDS records. "Could gain" is the years those records add if they were made there.

| group | in `link` now | own survey years | could gain | answer as published | can it change |
|---|---|---|---|---|---|
| BLAR | yes | none | 1996, 1999 | in | no, already in |
| EUCL | no | none | 1996, 1999 | out | **yes, to in**, if both are in EUCL |
| COTR | yes | 2001, 2014 | 1996, 1999 (its lowest 0.2 km of the West Road) | in | no |
| LCHL | yes | 1984, 1996 | 2004 | in | no |
| NECR | yes | 1978, 2010 | 2004 | in | no |
| CHES | no | none | 2004 | out | no, one year unconfirmed |
| LNRS | no | none | 2004 | out | no, one year unconfirmed |
| TABR | no | none | 2004 (its lowest 0.2 km of the Nechako) | out | no, one year unconfirmed |

## Claims in the passages changed since round 4

45 rows: 41 true, 1 false, 1 incomplete, 2 not checkable here.

| # | where | claim | verdict |
|---|---|---|---|
| 1 | NAZR bullet | DFO's 1999 entry marks coho present | true (`nuseds:44756`) |
| 2 | NAZR bullet | beside a spawner count of 0 | true (`natural_adult_spawners` 0) |
| 3 | NAZR bullet | with low reliability | true (LOW) |
| 4 | NAZR bullet | no inspection record was found behind either year | not checkable: the search was not repeated; agrees with the record notes and Gaps |
| 5 | NAZR bullet | DFO classes the entry as presence-absence | true (PRESENCE-ABSENCE, TYPE-6) |
| 6 | NAZR bullet | so its presence mark decides | true to the rule at lines 192-193 |
| 7 | NAZR bullet | 3,059 NuSEDS records with a count of 0 | true, recounted over 421,001 rows |
| 8 | NAZR bullet | 2,972 of them marked none observed | true |
| 9 | NAZR bullet | 84 marked present | true; the other 3 are marked unknown |
| 10 | NAZR bullet | the 0 counts against the entry | true: that is the way 2,972 against 84 points |
| 11 | NAZR bullet | the owner kept NAZR in knowing of the 0, 2026-12-24 | true to #506's Decisions |
| 12 | NAZR bullet | NuSEDS does not say which group a count was made in | true: its `waterbody_id` codes the river |
| 13 | NAZR bullet | 370 of the Nazko's 371 named lines lie in NAZR | true; the other is in BLAR, at the mouth |
| 14 | two rivers | both rivers' counts cross groups | true |
| 15 | two rivers | no answer turns on the West Road's counts | **false**: EUCL's does (the finding) |
| 16 | two rivers | no answer turns on the Nechako's 2004 record | true for all five groups it could lie in |
| 17 | two rivers | DFO does not say where on the West Road its counts were made | true |
| 18 | two rivers | they are read as BLAR's | true: lines 218-219 count them there |
| 19 | two rivers | the river's lower 151 km are in BLAR | true: 0.22 to 151.24 km; the lowest 0.2 km is in COTR |
| 20 | two rivers | the rest is in EUCL | true: 151.24 to 275.41 km |
| 21 | two rivers | coho must pass BLAR to reach EUCL | true |
| 22 | two rivers | no record is placed in EUCL | true: none of the log's 52 records names it |
| 23 | two rivers | so EUCL stays out | incomplete: true only on the reading in row 18 (the finding) |
| 24 | two rivers | BLAR is already in the range | true: an overlay row, `co` = `t` |
| 25 | two rivers | BLAR would stay in without the counts | true: a group already in stays |
| 26 | two rivers | DFO recorded coho in the Nechako in 2004 | true (`nuseds:1812`, present) |
| 27 | two rivers | that record has the same gap | true |
| 28 | two rivers | on the same reading it is LCHL's | true: LCHL holds 0.24 to 91.99 km; the lowest 0.2 km is in TABR |
| 29 | two rivers | LCHL passes without it | true: 1984 and 1996 |
| 30 | two rivers | CHES lies above LCHL and NECR on the river | true: CHES starts at 258.09 km, NECR at 91.99 km |
| 31 | two rivers | so the record is not CHES's | true on that reading; CHES stays out either way |
| 32 | planning findings | 1999's contrast does not hold in general | true: 2,972 records marked none observed carry a 0 |
| 33 | planning findings | 3,059 and 2,972 | true |
| 34 | planning findings | DFO classes the Nazko's entry as presence-absence | true |
| 35 | planning findings | which is why the mark decides | true: agrees with the research file |
| 36 | planning progress | rounds 1 to 4 run, a file for each | true |
| 37 | planning progress | round 3 found a defect inside an earlier fix | true |
| 38 | planning progress | round 4 enumerated 60 claims | true |
| 39 | planning progress | and 14 survey years | true as its table's 14 rows |
| 40 | planning progress | and found 3 more | true |
| 41 | planning progress | the suite's 79 jobs, 3,796 expectations, 0 failed, 4 skipped | not checkable: the suite was not run |
| 42 | planning progress | the link moves to the pushed commit after each fix | true: done for 63d761cd |
| 43 | link#669 | the research link's commit is on origin | true: it is the branch's head there |
| 44 | link#669 | it holds the current text | true: the same bytes as the checkout's file |
| 45 | link#669 | its anchor matches the heading | true: read from the rendered page |

## Contradictions

The rule section was read once against the rest of the file, `research/README.md`'s row, `NEWS.md`'s top bullet and the live bodies of link#669, #520, #506 and #505. The live bodies match the copies reviewed. The only sentence that conflicts with another is the finding: its lead against the rule at lines 190-194. No copy of "no answer turns on either" exists outside the research file.

## Private text

The branch's added lines were searched for local paths, host names, database settings, ports, credentials, password-manager references, web addresses, client and project names, and cross-repository references. The repository's own sweep was run on the tree and on the commit messages. No hits. Every cross-repository issue reference is to this repository or `link`. `planning/active/progress.md`:31 names the organisation's conventions repository in passing; the default branch's `CLAUDE.md` already does the same, so it is not new.

## Not checked

The quotes against their PDFs, the 2026 eDNA site list, and the test suite.
