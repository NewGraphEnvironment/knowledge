## Checklist read

- `code-check.md`: the opening of "A guard's scope, escape hatches, and remedies", and "Documentation Staleness" in full. The rest was read as headings in the index only.
- `code-check-spatial.md`: "A relation between FWA watershed codes is not a place". The rest was read as headings in the index only.
- `code-check-python.md`, `code-check-r.md`, `code-check-shell.md`: headings in the index only; the diff holds no code.
- index, diff and changed files read from file

## Clean

No issues found.

## Claims in the three bullets

23 rows: 23 true.

| # | where | claim | verdict |
|---|---|---|---|
| 1 | research, EUCL | EUCL stays out | true: unmarked for coho in `link`'s presence table and its overlay, and it gains no year on the published reading |
| 2 | research, EUCL | that rests on how the West Road counts are read | true: the only placement that changes it is both years in EUCL (below) |
| 3 | research, EUCL | DFO does not say where on the river it made them | true: `nuseds:45985` names the river only. Its `waterbody_id` ends in EUCL, but that field gives one group per river (the Fraser's is LFRA), so it is not the place of a count |
| 4 | research, EUCL | they are read as BLAR's | true: the bullet above it counts 1996 and 1999 there |
| 5 | research, EUCL | the river's lower 151 km are in BLAR | true: 0.22 to 151.24 km; the lowest 0.22 km is in COTR, which the rounding covers |
| 6 | research, EUCL | the rest is in EUCL | true: 151.24 to 275.41 km |
| 7 | research, EUCL | coho must pass the BLAR part to reach EUCL's | true: one river line, BLAR below EUCL |
| 8 | research, EUCL | the counts are of 1996 and 1999 | true: both marked PRESENT (100 and 0 spawners); 2001 is NONE OBSERVED, 2000 and 2003 NOT INSPECTED |
| 9 | research, EUCL | if both were made in EUCL it would have two survey years and come in | true by the rule; one alone would not do it, as "both" says |
| 10 | research, Nechako | DFO has a 2004 count of coho in the Nechako | true as the file uses "count": `nuseds:1812`, PRESENT, no number, presence-absence |
| 11 | research, Nechako | it changes no answer | true for all five groups the river lies in |
| 12 | research, Nechako | DFO does not say where on the river it was made | true: the river only |
| 13 | research, Nechako | it is one year | true: the only coho row for that population |
| 14 | research, Nechako | no group on the river needs just one more | true for TABR, LCHL, NECR, CHES and LNRS: each has two years or none |
| 15 | research, Nechako | LCHL and NECR pass without it | true: 1984 and 1996; 1978 and 2010 |
| 16 | research, Nechako | CHES and LNRS have no other | true: CHES has one compilation, LNRS no record. TABR, unnamed, has none either and is covered by row 14 |
| 17 | link#669 | EUCL is unmarked now | true on `link`'s default branch |
| 18 | link#669 | it stays unmarked on a reading | true, as rows 1 and 2 |
| 19 | link#669 | the 1996 and 1999 counts do not say where on the river they were made | true, as row 3 |
| 20 | link#669 | they are read as BLAR's | true, as row 4 |
| 21 | link#669 | BLAR is the group coho pass first | true of the two groups in question; the 0.22 km in COTR below it holds no answer |
| 22 | link#669 | if both were made in EUCL, it would come in too | true, as row 9; "too" is beside NAZR |
| 23 | link#669 | the research link holds the text described | true (below) |

## The placements re-run

Each West Road year in COTR, BLAR or EUCL, and the Nechako's 2004 in TABR, LCHL, NECR, CHES or LNRS: 3 x 3 x 5 = 45 combinations.

| West Road 1996 and 1999 | combinations | answers that change |
|---|---|---|
| both in EUCL | 5 | EUCL, from out to in, wherever the Nechako's 2004 is placed |
| any other placement | 40 | none |

Without COTR's 0.22 km it is 20 combinations, and the same 5 change. The Nechako's 2004 changes no answer in any of the 45. BLAR, COTR, LCHL and NECR are marked now and stay in throughout. CHES, LNRS and TABR never reach two years. The bullets describe this result exactly: EUCL comes in only if both years were made there, and the Nechako's record moves nothing.

## Contradictions

None. Read once against the new bullets: the rule section, "What would change an answer", "Gaps", "In brief", `research/README.md`'s row, `NEWS.md`'s top bullet, and the live bodies of link#669, #506, #505 and #520. link#669's "It is the only cell that changes" holds on the published reading, which its EUCL bullet states. `planning/active/findings.md`:81-82 gives the same reading.

## link#669's link

The commit, `9483a5ed`, is the branch's head on origin. The file there is the same bytes as the checkout's. The rendered page carries the anchor `the-rule-for-links-coho-range`.

## Private text

HEAD's added lines and link#669's EUCL bullet were searched for local paths, host names, database settings, ports, credentials, password-manager references, web addresses, project names and cross-repository references. The repository's own sweep was run on the tree and on the commit messages. No hits. The cross-repository references are to `link`, which is public.

## Not checked

The survey years taken as given for COTR, LCHL and NECR were compared with the file's record table, not with their source reports. The sweep's GitHub mode and the test suite were not run.
