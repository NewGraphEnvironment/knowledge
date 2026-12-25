## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all 14 headings under `## Mechanisms` (their `|` table rows skipped), and three standalone rules: "Documentation Staleness", "An ordered dispatch makes severity ordering load-bearing, and nothing enforces it", "A link to a repo-hosted artifact must be *tracked*, not merely present". The other standalone, Security and Spreadsheets and PDFs headings (22) were read as headings only.
- `code-check-spatial.md`: "A relation between FWA watershed codes is not a place" and "A name is not a key: `GNIS_NAME` matches features all over BC". The rest were read as headings only.
- `code-check-shell.md`: "`git diff a..b` compares TIPS; a change on `a` shows up as the branch's". The rest were read as headings only.
- `code-check-r.md`: headings only; the diff holds no R.
- index, diff and changed files read from file

## Findings

- **[severity: bug]** research/coho_upper_fraser.md:192-193, 207, 213 (and the older lines 102 and 140-141 they rest on); link#669, "NAZR passes on weak records" — the one group the rule brings in passes on a year whose own record carries a spawner figure of 0, and neither the file nor the issue says so.
  - From number to bytes: the log the file cites reads, for `nuseds:44756`, "1999: 0 spawners, present". DFO's row in the published NuSEDS table (`act_id` 30281657) has `natural_adult_spawners` 0 beside `adult_presence` PRESENT, one bank walk, presence-absence class, reliability LOW.
  - The file says "coho present with no count" (line 140). That is false: there is a figure, and it is 0. A real blank looks different in the same table (the Nechako's 2004 row).
  - It bears on the rule. Lines 192-193 count a year when the record "has coho present in it" and not "when none were seen". A reader who opens the log finds a 0 and can score 1999 either way. Without 1999 the Nazko has one survey year, unconfirmed, and stays out like FRAN, so link#669's only cell rests on this reading. The question put to the owner did not mention the 0 either.
  - The West Road's 1999 row (line 101, and BLAR's second year at line 216) has the same 0 beside PRESENT. BLAR is already in, so nothing moves there.
  - The reading itself is defensible: the class is presence-absence, and the published table's own `evidence_kind` reads the row as `presence_survey`. Fix: say in line 140 and the NAZR bullet that DFO marks adults present beside a spawner figure of 0, say in the definition that DFO's presence flag decides the year, put the same sentence in link#669, and tell the owner in the final report.
  - This hits earlier change 2 (the definition of a year). It is right in form but does not say which of the record's two fields decides.
  - **Rule:** code-check.md "A proxy is not the property"

- **[severity: fragile]** research/coho_upper_fraser.md:209, 214-218, 238 — DFO's 2004 Nechako River record (`nuseds:1812`, present, judged a survey at line 113) is placed in no group, and the section does not say so, though the river runs through CHES, which it calls "no survey".
  - The Freshwater Atlas has the Nechako River in LCHL (0.2 to 92 km), NECR (92 to 258 km), CHES (258 to 284 km) and LNRS above, with its lowest 0.2 km in TABR. NuSEDS' own `waterbody_id` for it is `00000CHES`.
  - The file handles this same doubt for the West Road and EUCL (lines 216-218) and leaves it out here. The branch's planning findings go the other way and count 2004 as a NECR year, against the file's 1978 and 2010.
  - One year alone does not bring CHES in, so no cell changes today. It matters at line 238: with one more CHES survey, a reader could not tell whether 2004 is already the first of two.
  - Line 214, "NuSEDS gives a river and not a watershed group", is also not true as written. The table's `waterbody_id` ends in a group code: `00000NAZR` for the Nazko, `00000EUCL` for the West Road, `00000CHES` for the Nechako, `00000COTR` for Ahbau Creek and the Swift. It codes the river, not where the fish were counted, so the conclusions stand.
  - Fix: one sentence saying the Nechako's 2004 record does not say where on the river it was made (DFO names the population for Prince George), so it is counted for no group; and reword line 214 to "does not say which group a count was made in".
  - **Rule:** code-check.md "One fact derived twice"

- **[severity: fragile]** knowledge#505 body, Plan, fourth task — "in a group with no survey (CHES, STUR)" names the wrong set for the samples it is about. The rule covers every group above the Quesnel's mouth. MORK, UFRA and TABR are in that area, are not marked for coho in `link`, have no coho record at all, and held 13 of the 21 samples of 2025. They are the likeliest place for a first detection above the Nechako, which is what #505 waits for. As written, the task sends only CHES and STUR to the owner. The file has it right at lines 239-240 ("a group with no survey"). Fix: drop the parenthesis, or write "such as MORK, UFRA, TABR, CHES or STUR".
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

## The mechanism

The earlier rounds' errors and the first two findings share one assumption: **a record's summary field is read as the field event it stands for.** A report's date was read as a survey's year (COTR 1996), one record as one survey (the first definition), a presence flag as the whole of DFO's entry (the Nazko's 1999), and a river's name as a place (the Nechako's 2004). A second assumption gives the third finding and two earlier errors: **the seven groups in the table are taken as the whole set** a sentence speaks for.

Every survey year the rule counts, or could count, read back to its bytes:

| group | year | record | what the bytes say | verdict |
|---|---|---|---|---|
| NAZR | 1999 | `nuseds:44756` | present, spawners 0, one bank walk, 27 Aug to 22 Oct | counted on the presence flag; the 0 is not told (finding 1) |
| NAZR | 2001 | `nuseds:44756` | present, 6 spawners, inspected 1 Nov | true |
| BLAR | 1996 | `nuseds:45985` | present, 100 spawners, method unknown, no inspection date | true |
| BLAR | 1999 | `nuseds:45985` | present, spawners 0, by boat, 10 Aug to 19 Oct | as NAZR 1999; no outcome rests on it |
| BLAR | 2001 | `nuseds:45985` | none observed | true, not counted |
| COTR | 2001 | `nuseds:287` | present, 6 spawners, inspected 8 Nov | true |
| COTR | 2014 | `obs:94e4f8d30d`, `fdis:172649_1_1` | sampled 16 Sep 2014, one coho measured | true |
| COTR | 1996 | `obs:c1262aeb8a` | the report's date only | true, not counted |
| LCHL | 1984 | `obs:c3caf22396` | the year is in the report's title; the record is dated 1986 and also cites an officer's communication; report not held | not checkable that the 1984 sampling is what caught coho; LCHL is already in |
| LCHL | 1996 | `obs:2cd410cabc`, `obs:75afbf2f4b` | record dated 1998; the file gives the inventory's sampling year | not re-read here (the PDF) |
| NECR | 1978 | `obs:bb1787d1bf` | database survey dated 25 Aug 1978 | true |
| NECR | 2010 | `obs:02652e805d` | field record dated 15 Jul 2010 | true |
| FRAN | 2018 | `obs:026afad5a5`, `obs:785aff6b11` | one site and date, two collection ids | true, one survey |
| none given | 2004 | `nuseds:1812` | present, one inspection 16 Nov | not placed, and not said (finding 2) |

## Claims checked

67 claims: every sentence this branch wrote or changed in the three files, the claims in the four issue bodies that bear on the rule, and each copy found elsewhere. 52 true, 4 true with a caveat (3, 16, 37, 58), 6 false or incomplete (9, 14, 21, 44, 62, 67), 5 not re-checked here (6, 52, 53, 56, 57).

| # | where | claim | verdict |
|---|---|---|---|
| 1 | file, 4 | `link`'s `main` at 0.115.1 | true |
| 2 | file, 26-27 | the rule in brief | true to the owner's answer 1 (a) |
| 3 | file, 27-28 | NAZR to come in on 1999 and 2001 | true on the presence flag; see finding 1 |
| 4 | file, 28-29 | FRAN out on one unconfirmed survey; BOWR and WILL in with no survey | true |
| 5 | file, 175 | no 2025 sample in the six groups | true: the 21 lie in MORK 4, UFRA 3, WILL 3, TABR 6, NECR 5 |
| 6 | file, 176-177 | no 2026 site in those six; WILL, CHES, STUR not recorded | agrees with #505 and #506; the site list not checked |
| 7 | file, 190-191 | the rule | true to answer 1 (a) |
| 8 | file, 191-192 | the owner decided it on 2026-12-24 | true (#506) |
| 9 | file, 192-193 | what makes a year count | incomplete: does not say which NuSEDS field decides (finding 1) |
| 10 | file, 193-195 | scope: upper Fraser coho only | true to answer 4 (a) |
| 11 | file, 197-199 | why two years; keeping a group is a choice; DFO calls the Bowron unconfirmed | true (its 2013 and 2020 documents, quoted in the file) |
| 12 | file, 205 | BOWR row | true |
| 13 | file, 206 | WILL row | true |
| 14 | file, 207 | NAZR row | the 0 is not told (finding 1) |
| 15 | file, 208 | FRAN row | true |
| 16 | file, 209 | CHES row: one compilation, no survey | true for records placed there; see finding 2 |
| 17 | file, 210 | STUR row | true |
| 18 | file, 211 | STUL row | true as the file defines a survey: the 1976 report lists no coho |
| 19 | file, 203-211 | "in link's range now", all seven | true: `co` marked in BOWR and WILL only, no overlay row for the seven |
| 20 | file, 213-214 | 1999's reliability is low; no inspection record found | true (LOW); the search not repeated |
| 21 | file, 214 | NuSEDS gives a river and not a group | false as written (finding 2) |
| 22 | file, 214 | 370 of 371 Nazko lines in NAZR | true, re-read from the Atlas |
| 23 | file, 215 | the four other groups in the range with records | true: BLAR (overlay), COTR, LCHL, NECR |
| 24 | file, 215-216 | each has surveys in two or more years | true by the file's verdicts; table above |
| 25 | file, 216-217 | COTR's third survey is known by its report's date | true |
| 26 | file, 217-218 | lower 151 km in BLAR, the rest in EUCL | true: 151.24 km, bar the lowest 0.2 km in COTR |
| 27 | file, 218 | no record is placed in EUCL | true |
| 28 | file, 219-220 | Kuzkwa in LTRE, Kazchek in MIDR | true, re-read from the Atlas |
| 29 | file, 222 | proposed as link#669, not made here | true |
| 30 | file, 226 | `link`'s test: one record from 1950 on, releases and errors out | true |
| 31 | file, 226-228 | flagged groups decided by sites, dates and barriers | true |
| 32 | file, 228-229 | why CHES, FRAN and STUR were kept out | true, as `link`'s tracker gives it |
| 33 | file, 229 | why STUL was kept out | true (a mapped falls) |
| 34 | file, 229-230 | FRAN's submissions read since; the call stands | true to answer 2 (a) |
| 35 | file, 230-232 | the test reads no NuSEDS and never flagged NAZR for coho | true: the tracker's only NAZR row is kokanee |
| 36 | file, 236-237 | what brings FRAN in | true to answer 2 (a) |
| 37 | file, 238 | CHES, STUR and STUL have no survey yet | true for records placed there; see finding 2 |
| 38 | file, 239-240 | a detection confirms a survey; with no survey it goes to the owner | consistent with the rule; the gap is stated |
| 39 | file, 241-242 | a negative takes no group out | true: nothing in the rule removes one |
| 40 | `research/README.md`, 39 | the file's row | true: 2 negatives, 19 untested, each group's outcome |
| 41 | `NEWS.md`, 3 | the bullet | true; under the development heading, above 0.21.2 |
| 42 | link#669 | one cell, NAZR `co` | true |
| 43 | link#669 | "nothing records why it is out while the Bowron and Willow are in" | true of `link`'s own files |
| 44 | link#669 | the NAZR bullet | the 0 is not told (finding 1) |
| 45 | link#669 | BOWR and WILL on one record each, neither a survey | true |
| 46 | link#669 | tracker calls `keep`, 2026-11-01, for the four | true |
| 47 | link#669 | the check will flag `present_unsupported` | true from the check's definition |
| 48 | link#669 | the check counts no coho record in NAZR | true |
| 49 | link#669 | a species cell is in the `acc` token's spec | true (`link`'s `research/species_presence.md`) |
| 50 | link#669 | #502 is the province-wide builds | true, open |
| 51 | link#669 | two records lift a barrier for coho | true (`observation_threshold` 2) |
| 52 | link#669 | no natural barrier below FRAN's record | the tracker names none; not measured here |
| 53 | link#669 | 826 km of chinook rearing | not re-read here (round 1 did) |
| 54 | link#669 | the research link | true: ad298fe6 is on origin, holds the current text, and the anchor matches; it must move again if findings 1 and 2 are fixed |
| 55 | #520 | what it waits on, and #491 | true: link#669 and #491 are open |
| 56 | #520 | the visits table, and 51 visits in NAZR | not re-derived here (round 1 did) |
| 57 | #520 | a group with no catch is dealt a fold | not re-derived here |
| 58 | #506 | the table of the seven groups | true, with finding 1's omission |
| 59 | #506 | 2025 eDNA: three in WILL, all 14 above the confluence untested | true |
| 60 | #506 | the rule and the four answers | true |
| 61 | #505 | 21 samples, 0 detections, 2 negatives, 19 untested | true |
| 62 | #505 | groups with no survey: CHES, STUR | false as a list (finding 3) |
| 63 | `research/nuseds_psf.md`, 109-116 | the five populations | true; leaves out the same 0 for 1999 but claims no count is missing |
| 64 | `inst/NOTICE.md`, `data-raw/README.md`, `scripts/README.md` | mentions of the file | true; none states the range or the rule |
| 65 | `CLAUDE.md`, `README.md`, `vignettes/` | copies of the rule or the range | none found |
| 66 | `planning/backlog.md`, 370 and 511 | #506 as an open choice | true until the merge ticks it |
| 67 | planning findings | NECR (1978, 2004, 2010) | disagrees with the file (finding 2) |

## Checked and found right

- **Earlier changes 1 to 7** hold, except that change 2 needs the field named (finding 1).
- **Record counts:** 14 surveys, 13 compilations, 3 doubtful and 1 with no observation, counted from the file's table.
- **Issue bodies:** the live bodies of link#669, #520, #506 and #505 match the copies reviewed.
- **Private text:** the added lines were searched for home paths, host names, database settings, addresses and credentials, and nothing was found. Every issue reference they add is to this repository or `link`.

Not checked: the quotes against their PDFs, the Foundation's quality ratings, and the test suite, which was running.
