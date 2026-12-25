## Checklist read

- `code-check-python.md`: in full (9 headings).
- `code-check.md`: the prose of all 14 headings under `## Mechanisms` (their `|` table rows skipped), and three standalone rules: "Documentation Staleness", "An ordered dispatch makes severity ordering load-bearing, and nothing enforces it", "A link to a repo-hosted artifact must be *tracked*, not merely present". The other 22 of 39 were read as headings only.
- `code-check-spatial.md`: "A relation between FWA watershed codes is not a place" and "A name is not a key: `GNIS_NAME` matches features all over BC". The other 101 of 103 were read as headings only.
- `code-check-shell.md`: "`git diff a..b` compares TIPS; a change on `a` shows up as the branch's", "A failed `git fetch` leaves the comparison you make next reading stale refs", "`gh api` prints an HTTP error's body on stdout and exits 1, ignoring `--jq`". The other 74 of 77 were read as headings only.
- `code-check-r.md`: none of its 138 in full; the diff holds no R.
- index, diff and changed files read from file

## Findings

- **[severity: bug]** research/coho_upper_fraser.md:215-216 (the clause "the six streams where DFO saw none") — two of the six records were not surveys that saw none. This is a round 3 fix. (It hits the NAZR bullet with 84 of 173,748, 12 and six.)
  - The six 1999 records marked none observed are Ross Creek, Noisy Creek, Mahood River, Taseko Lakes, Elkin Creek and Horsefly River.
  - Mahood River and Taseko Lakes carry no survey method, no dates and no inspection count, and their estimate class is unknown. Taseko Lakes is lakes, not a stream. Ross Creek has one inspection on 22 November, but its class reads "NO SURVEY THIS YEAR".
  - So the mark was read as a field visit that saw none. That is the mechanism the earlier rounds shared. The counts are right: 12 marked present with a 0, six marked none observed with a blank.
  - Fix: "while the six marked none observed have the count left blank". The same wording went to the owner in the second question, so the final report should say so.
  - **Rule:** code-check.md "A proxy is not the property"

- **[severity: fragile]** research/coho_upper_fraser.md:214-216, "The 0 is rare" to "left blank" — the evidence that the mark "reads as deliberate" is given from one side only. This is the same round 3 fix.
  - The file says the 0 is rare among records marked present. It does not say what a 0 usually goes with. Of the 3,059 NuSEDS records with a spawner count of 0, 2,972 are marked none observed, 84 present and 3 unknown. For interior Fraser coho it is 244, 18 and 2.
  - The 1999 contrast is true for that year. In most years from 2000 on, the same coho records marked none observed do carry a 0 (17 of 20 in 2000, 21 of 22 in 2006).
  - Four other interior Fraser coho records of 1999 are marked present with the count blank, so a blank was in use for "present, not counted" that year too.
  - The conclusion can stand: DFO classes the Nazko's 1999 entry as presence-absence, and none of the six none-observed records of that year has a 0. But NAZR, the only cell that changes, rests on this year, and a reader who opens the table finds the pairing pointing the other way 35 times to 1.
  - Fix: add one sentence with 2,972 against 84, and give the presence-absence class as the reason the mark decides. The owner's second question gave only the supporting side; tell the owner. This does not reopen the decision.
  - **Rule:** code-check.md "A proxy is not the property"

- **[severity: fragile]** research/coho_upper_fraser.md:219-225 — the two bullets treat the same doubt in two ways, and BLAR's claim rests on it. (It hits the round 3 bullet "Two rivers' counts cross groups".)
  - The Nechako's 2004 record "does not say either" where it was made, so it "is counted for none of them". The West Road's 1996 and 1999 counts "do not say where on the river they were made", yet the bullet above counts both for BLAR.
  - Those two years are BLAR's only survey years: its five other records are all compilations. Under the treatment given to the Nechako, BLAR has none, and "The four other groups in the range with records here have surveys in two or more years" is false for it.
  - DFO's own identifier for the river ends in EUCL (`waterbody_id` `00000EUCL`), not BLAR. The branch's planning findings say the counts "are read as BLAR's"; the research file never says so or why.
  - No cell changes: BLAR is already in. The risk is the next use of the rule. By the BLAR treatment, 2004 also counts for a Nechako group; by the Nechako treatment, BLAR does not pass.
  - Fix: state the reason. A coho anywhere in the West Road has swum up through BLAR, its lower 151 km, so the counts are read as BLAR's. By the same reasoning a coho in the Nechako passed through LCHL, so either count 2004 there (LCHL is in, nothing moves) or say why not. The groups above the lowest one stay uncounted.
  - **Rule:** code-check.md "One fact derived twice"

If any of these is fixed, link#669's research link (commit bba92933) must move to the fixed commit again.

## Enumeration A: every sentence about the rule

60 rows: 52 true, 3 true with a caveat, 3 false or incomplete, 2 not checkable here.

| # | where | claim | verdict |
|---|---|---|---|
| 1 | file, header | the rule and `link`'s range verified 2026-12-24 at 0.115.1 | true; `link`'s main is now 0.115.2, and the seven cells read the same there |
| 2 | file, In brief | the rule | true to the owner's answer 1 (a) |
| 3 | file, In brief | NAZR in on 1999 and 2001; FRAN out; BOWR and WILL in with no survey | true |
| 4 | file, record notes | Nazko 1999: one bank walk, 27 August to 22 October, present beside a 0, reliability low | true (one inspection, LOW). Round 3 fix holds |
| 5 | file, record notes | Nazko 2001: one inspection on 1 November, 6 spawners, peak live expanded | true |
| 6 | file, eDNA | no 2025 sample in BOWR, NAZR, FRAN, STUL, LTRE or MIDR | true: MORK 4, UFRA 3, WILL 3, TABR 6, NECR 5 |
| 7 | file, eDNA | no 2026 site in those six; WILL, CHES and STUR not recorded | not checkable here; agrees with #505 and #506 |
| 8 | rule | who comes in, who stays | true to answer 1 (a) |
| 9 | rule | the owner decided it on 2026-12-24 | true |
| 10 | rule | a year counts when a survey record marks coho present; for DFO, the presence mark | true to the owner's later answer |
| 11 | rule | one record can hold several years; none observed does not count | true (West Road: 1996, 1999, not 2001) |
| 12 | rule | upper Fraser coho only | true to answer 4 (a) |
| 13 | rule | two years guard against one misidentified or misplaced fish | true, as the reason given on 2026-11-01 |
| 14 | rule | keeping a group is a choice; DFO calls the Bowron unconfirmed | true (its 2013 and 2020 documents, quoted in the file) |
| 15 | table | BOWR | true |
| 16 | table | WILL | true |
| 17 | table | NAZR | true on the presence mark |
| 18 | table | FRAN | true |
| 19 | table | CHES: one compilation, no survey placed there | true. Round 3 fix holds |
| 20 | table | STUR | true |
| 21 | table | STUL | true: its 1976 report lists no coho |
| 22 | table | "in link's range now", all seven | true: `co` is marked in BOWR and WILL only, and none of the seven has a `co` overlay row |
| 23 | NAZR bullet | 0 beside present, low reliability, no inspection record found | true; the search was not repeated |
| 24 | NAZR bullet | 84 of 173,748 | true, recounted |
| 25 | NAZR bullet | "The mark still reads as deliberate" | incomplete: one-sided (finding 2) |
| 26 | NAZR bullet | 12 of the interior Fraser coho records of 1999 marked present have a 0 | true: 29F 2, 29G 3, 29H 2, 29J 1, 29K 4, of 79 marked present |
| 27 | NAZR bullet | six streams where DFO saw none, count blank | false as worded (finding 1) |
| 28 | NAZR bullet | the owner kept NAZR in knowing this | true; what the owner was told is findings 1 and 2 |
| 29 | NAZR bullet | NuSEDS does not say which group a count was made in | true; its `waterbody_id` codes the river, not the count |
| 30 | NAZR bullet | 370 of 371 named lines in NAZR | true; the other is the 16 m at the mouth, in BLAR |
| 31 | four groups | which four: BLAR, COTR, LCHL, NECR | true: these and BOWR and WILL are the marked groups with coho records; MORK, UFRA and TABR are unmarked |
| 32 | four groups | each has surveys in two or more years | incomplete for BLAR (finding 3); the others in table B |
| 33 | four groups | COTR's third survey is known by its report's date | true |
| 34 | four groups | the West Road's 1999 entry has the same 0 | true. Round 3 fix holds |
| 35 | two rivers | West Road: lower 151 km in BLAR, the rest in EUCL, no record placed in EUCL | true with a caveat: 151.24 km, and the lowest 0.2 km is in COTR |
| 36 | two rivers | Nechako through LCHL, NECR, CHES and LNRS | true with a caveat: the lowest 0.2 km is in TABR |
| 37 | rule | Kuzkwa in LTRE, Kazchek in MIDR, no source found | true for the places; the search was not repeated |
| 38 | rule | proposed as link#669, not made here | true |
| 39 | today | one record from 1950 on; releases and known errors out | true |
| 40 | today | flagged groups decided by sites, dates and barriers | true |
| 41 | today | why CHES, FRAN and STUR were kept out, and STUL | true, as `link`'s tracker gives it |
| 42 | today | FRAN's submissions read since; the call stands | true to answer 2 (a) |
| 43 | today | the test reads no NuSEDS and never flagged NAZR for coho | true: NAZR's only tracker row among CO and KO is KO |
| 44 | would change | what brings FRAN in | true to answer 2 (a) |
| 45 | would change | CHES, STUR and STUL have no survey placed in them | true with a caveat: the 1976 Ocock Lake survey is in STUL, but it found no coho |
| 46 | would change | a detection confirms a survey; with none, it goes to the owner; a negative removes nothing | true to the rule |
| 47 | `research/README.md`, 39 | the file's row | true |
| 48 | `NEWS.md` | the bullet, and its place after the merge | true: under the development heading, above 0.21.4 |
| 49 | link#669 | one cell, NAZR `co`; the rule; the Nazko's 1999 and 2001 | true. Round 3 fix holds: the 0 and the reliability are told |
| 50 | link#669 | BOWR and WILL on one record each, neither a survey; four `keep` calls of 2026-11-01 | true |
| 51 | link#669 | the check will flag `present_unsupported`, and counts no coho record in NAZR | true from the check's code |
| 52 | link#669 | two-record bar for lifting a barrier; #502 is the province-wide builds | true |
| 53 | link#669 | the research link | true: bba92933 is on origin and holds the reviewed file |
| 54 | link#669 | 826 km of chinook rearing | not checkable here; round 1 re-read it |
| 55 | knowledge#520 | what it waits on; #491 | true: link#669 and #491 are open. The visit counts were re-derived in round 1 |
| 56 | knowledge#506 | the table of seven, the ticked plan, #520 | true |
| 57 | knowledge#506 | Decisions: the rule, the presence mark, the owner asked again | true. Round 3 fix holds |
| 58 | knowledge#505 | 21 samples, 0 detections, 2 negatives, 19 untested | true |
| 59 | knowledge#505 | fourth task: groups with no survey, such as MORK, UFRA, TABR, CHES or STUR | true: none has a record judged a survey. Round 3 fix holds |
| 60 | planning findings | 84, 173,748, 12, 6 | true as counts; "read as deliberate" is finding 2 |

## Enumeration B: every survey year, back to its record

14 rows.

| group | year | record | what the record says | verdict |
|---|---|---|---|---|
| NAZR | 1999 | `nuseds:44756` | present, 0 spawners, one bank walk, presence-absence class, LOW | counts on the presence mark |
| NAZR | 2001 | `nuseds:44756` | present, 6 spawners, inspected 1 November | true |
| BLAR | 1996 | `nuseds:45985` | present, 100 spawners, method "Other", no survey dates | year true; placed in BLAR with no reason given (finding 3) |
| BLAR | 1999 | `nuseds:45985` | present, 0 spawners, by boat, 10 August to 19 October | as above |
| BLAR | 2001 | `nuseds:45985` | none observed | true, not counted |
| COTR | 1996 | `obs:c1262aeb8a` | the report's date only | true, not counted |
| COTR | 2001 | `nuseds:287` | present, 6 spawners, inspected 8 November; Ahbau Creek is all in COTR | true |
| COTR | 2014 | `obs:94e4f8d30d`, `fdis:172649_1_1` | 16 September, one coho measured | true |
| LCHL | 1984 | `obs:c3caf22396` | cites a 1984 sampling report and a 1986 officer's word; the record is dated 1986 | not checkable which of the two saw the coho; LCHL is already in |
| LCHL | 1996 | `obs:2cd410cabc`, `obs:75afbf2f4b` | dated by the report, December 1998; the file gives the sampling as 1996 | not re-read against the PDF |
| NECR | 1978 | `obs:bb1787d1bf` | 25 August 1978 | true |
| NECR | 2010 | `obs:02652e805d` | 15 July 2010 | true |
| FRAN | 2018 | `obs:026afad5a5`, `obs:785aff6b11` | one site and date under two collection ids | true, one survey |
| none given | 2004 | `nuseds:1812` | present, no count, one inspection on 16 November | counted for no group, and said; see finding 3 |

BOWR, WILL, CHES, STUR and STUL have no record judged a survey.

## Copies of a changed fact

- `research/nuseds_psf.md` holds the five populations' ratings and does not mention the 0; nothing there is false.
- `planning/backlog.md` still shows #506 as an open choice, which holds until the merge ticks it.
- `vignettes/`, `README.md`, `CLAUDE.md` and `inst/NOTICE.md` hold no copy of the rule or the range.

## Also checked

- The live bodies of link#669, #520, #506 and #505 match the copies reviewed.
- The added lines were searched for local paths, host names, database settings and credentials, and nothing was found. Every cross-repository reference is to this repository or `link`, which is public.
- Not checked: the quotes against their PDFs, the 2026 site list, the kilometre figures, and the test suite, which was running.
