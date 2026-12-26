## Checklist read
- code-check.md: the prose of "A proxy is not the property", "One fact derived twice", "Documentation Staleness" and "A guard's scope, escape hatches, and remedies" (table rows skipped, lines cut at 500 characters, the last one's end not reached). The other headings were not read.
- code-check-shell.md, -r.md, -spatial.md, -python.md: 0 read (the fixes hold no code).
- The fixes and the posted bodies read from file; the branch diff read in full for its non-planning files and by search for its planning files. The index was not read through.

## Enumeration
Sources read for this list: the uploaded key table and manifest; link's export manifest (`species` and `parts`); link's installed presence table; the run's log; the code and pages named in the brief. The local copies of the three issue bodies are the posted ones.

### Fact A: cutthroat draws nothing, six keys draw `default`'s thresholds
Source reading: `default_tuned_parent` exports BT, CH, CM, CO, GR, KO, PK, RB, SK and ST, no WCT part. `default` holds WCT in 16 groups, none of the four. The presence table is blank for WCT in all four. `groups` is blank for `WCT_rear_v1` and `WCT_spawn_v1`, whose `drawn` reads `default`.
1. research/review_grades.md:107, the other eight have no tuned rule — key table `status` (6 `no response`, 1 `no stream rule`, 1 `underpowered`) — holds
2. :107-108, six draw `default`'s limits: chinook, coho, grayling, sockeye and steelhead spawning, sockeye rearing — key table `drawn` and `groups`; those five species are in the export — holds, member by member
3. :108-109, flow against width, so not quite `default`'s own lines — key table `difference`, the five spawning keys — holds
4. :109, but for sockeye rearing, in lakes alone — key table, `SK_rear_v1` — holds
5. :109-110, the other two are cutthroat's, modelled in none of the four — sources above — holds
6. :110-111, the key table gives them a status and no lines are drawn — key table; no WCT part — holds
7. :95-96 and the rule table, the six tuned keys — key table — holds
8. :60, graded only in the groups link models — `groups` against the log — holds
9. :36, five of the six tuned keys have grades — log — holds
10. :129-132, six files with a scored rule on this build, 14 keys, the only status for the other eight — manifest, key table (cutthroat rearing was scored, but not on this build's groups) — holds
11. NEWS.md and research/README.md row, "what `link` draws of each rule" — no set stated — holds
12. CLAUDE.md, the added sentence, and the one before it ("a key drawn with `default`'s thresholds there") — covers drawn keys only — holds
13. planning/backlog.md — says nothing of A — holds
14. progress.md:101-102, the other eight draw `default` — a reading of the key table's column, which says so — holds as that
15. progress.md:116-118, round 3's entry: 123, 116, 4, 3 and the two facts — review-round3b.md — holds
16. l332.md, `drawn`: the two cutthroat rows say `default` and nothing is drawn — key table — holds
17. l332.md, `groups`: blank for cutthroat, modelled in none of the four — key table, export manifest — holds
18. l332.md, `grades`: withheld for coho and cutthroat rearing — key table — holds
19. l332.md, eight keys have no grade rows; six files — manifest — holds
20. l332.md, one row per segment of the groups the build models the species in — manifest rows — holds
21. l332.md and i302.md, `status`: six `no response`, all spawning — key table — holds
22. i302.md, `drawn`: "nothing where `groups` is blank" — key table: the column reads `default` there — **false as a description of the column** (finding 2)
23. i302.md, one row per segment of the groups modelled, 14 keys — as 19 and 20 — holds
24. i301.md:52, copied in planning/active/findings.md:56: lines are drawn in these four groups for "every key with no tuned rule but sockeye rearing" — sources above — **false for the two cutthroat keys** (finding 1)
25. i301.md:84, copied in findings.md:88: the keys with no tuned rule show on the review map as link's `default` — sources above — **false for the two cutthroat keys on this map** (finding 1)
26. i301.md:99, cutthroat is scored in none of the four — about scoring, not modelling — holds
27. i301.md:23, the "What is published" row for cutthroat — the published status, not this build — holds

### Fact B: what a bull trout spawning grade is
Source reading: `knw_spawner_evidence()` gives `NA` where no bull trout was coded, `.tune_population()` drops those visits, and `knw_tune_curve()` is fitted on what is left. Evidence is a fish coded spawning or spent, or mature in August to October. research/tuning/bull_trout_spawning.md says the same of its 604 visits.
28. review_grades.md:14-15, a grade is use in one standard electrofishing visit — true of the four rearing keys, and :20 now takes spawning out — holds
29. :15-16, a curve fitted to electrofishing records across the province — both — holds
30. :16-17, a grade of 1 is the 95 % rate — both; spawning has its own reference, 0.2169 — holds
31. :18-19, expected use, not quality, not the rule — `R/grade.R` — holds
32. :20-21, fitted only on visits that caught bull trout and recorded the maturity of at least one — `.tune_population()`, `S` not `NA` — holds
33. :21, and says how likely such a visit is to find signs of spawning — said of the curve, whose rate is that share; the grade is that rate over the reference — holds
34. :21-22, so its grades do not compare with rearing's — follows from the two populations — holds
35. :24-25, a 0.5 here means what a 0.5 means in the published grades — key by key, each on its own published reference — holds
36. :32-33, nothing tuned again: five groups "with fish and without" — for spawning the outcome is spawner evidence, not fish; the five-group floor and the conclusion hold for both — holds
37. :39-40, bull trout spawning is tuned on channel width — key table `rule_published` — holds
38. :62-63, higher on the lines for the four rearing keys, spawning the other way round — each compared within its key — holds
39. The two grade tables, spawning rows beside rearing rows — :21-22 says not to compare them — holds
40. Limits, first bullet: higher off the lines in all four groups — 0.66 against 0.57, 0.61 against 0.57, 0.68 against 0.61, 0.67 against 0.58 — holds
41. Limits, first bullet: link stops at 5.49 %, the curve still expects use above it, different rules — key table (5.49 % against 25 %); a comparison within spawning, so true beside B. The means by slope are round 3's, not run again — holds
42. l332.md and i302.md, `grade`: per visit that caught bull trout and recorded their maturity, not comparable with rearing's — as 32 and 34 — holds
43. l332.md, `stream_branch` and the two limits — as 40 and 41 — holds
44. l332.md and i302.md, `status`: evidence of spawning read for bull trout only — `knw_spawner_evidence()` stops for any other species — holds
45. NEWS.md, the README row and the backlog — none says what a grade's visit is — holds

Count: 45 re-walked, 42 hold, 3 do not (22, 24 and 25; two findings, both on fact A). Fact B's fixes all hold.

## Findings
- **[severity: fragile]** the posted body of #301 (i301.md:52 and :84), copied at planning/active/findings.md:56 and :88 — the fix for fact A missed the third issue. :52 says of the four groups that "the lines drawn for a key on `default`'s thresholds (grayling rearing and every key with no tuned rule but sockeye rearing) are not exactly the lines `default` itself draws". :84 says "The keys with no tuned rule show on the review map as link's `default`". Both take in the two westslope cutthroat keys, for which link draws nothing in these groups.
  - #301 names cutthroat among the species the map draws, and its only sentence on cutthroat in the four groups says it is *scored* in none. Nothing in it says link *models* it in none.
  - Why it matters: #301 is the review map's own spec, and the tiles and the viewer are still to be built from it. Its reader expects two cutthroat layers labelled `default` and gets empty ones, the outcome round 3 fixed in the write-up and in link#332.
  - In #301's body: name the six keys, or except cutthroat, at :52; and at :84 or :99 say link models cutthroat in none of the four, so it has a status and no lines. findings.md is the record of the body as planned from and can stay.
  - **Rule:** code-check.md "Documentation Staleness"
- **[severity: fragile]** the posted body of #302 (i302.md:37), written by the round 3 fix — the `drawn` row says "...or link's `default` thresholds; nothing where `groups` is blank (westslope cutthroat...)". It sits in the table of what each column holds, so it reads as an empty `drawn` in those rows. The uploaded `keys.parquet` has `drawn` = `default` in both.
  - Why it matters: research/review_grades.md:132 sends the reader to #302 for the columns. A reader who tests for an empty `drawn` finds none, and labels cutthroat `default`.
  - link#332's row says it rightly: the two rows say `default`, and nothing is drawn. Use that wording.
  - **Rule:** none

Private text: searched the branch diff's added lines for home paths, private network addresses, email addresses, key forms and passwords, and read the fixes and the three issue bodies' relevant parts. One pattern hit, the name of a secret-scanner rule in a planning note, holding nothing private. Nothing found.
