## Checklist read

- `code-check.md`: the prose of all 14 H3s under `## Mechanisms` (table rows skipped), "Written data outlives the fix" and "One fact derived twice" re-read against round 3's mechanism; the other H3s not read (the diff has no code, config or security surface).
- `code-check-shell.md`, `code-check-r.md`, `code-check-python.md`, `code-check-spatial.md`: not read beyond the index; the branch carries no code, and the only R is findings.md's `read.csv` expression, which I re-ran.

Index, diff and changed files read from file.

## Clean

No issues found.

Round 3's three fixes each hold against their sources:

- task_plan.md:3–9, the frame, now matches #301's live opening word for word (compared after joining lines: only the trailing newline differs). The species list includes steelhead.
- findings.md:48–50: "#301's body left it out at plan time, and counts it since the 2026-12-24 answer". This holds. #301's revision of 2026-12-23T17:23Z (the last before the branch) lists "sockeye and westslope cutthroat" and "5 of the 12" keys. The owner's subsection was added at 2026-12-24T23:45Z. The live body lists steelhead in its opening, its table and its count ("6 of the table's 14").
- task_plan.md:84: "its target-groups box and its 'waits only on' line". This holds. link#540's revision history shows exactly two lines changed between 2026-12-22T15:59Z and 2026-12-24T23:56Z: the second box ("For the target groups, MORR, BULK, PINE and SETN (chosen with knowledge on 2026-12-24)") and the waits line. It now agrees with progress.md:29 ("its groups box and its waits line").

## Enumeration

Size: 110 rows. Rows 1–106 are round 3's, re-verified. Rows 107–110 cover the sentences the round-3 fix commit added or changed, and the bodies' edit history.

Sources: `data/thresholds.csv` (22 keys, 11 species; `fitted` keys BT rear, BT spawn, CH rear, CO rear, GR rear, ST rear) and `data/thresholds_groups.csv` (140 groups, at most 4 rules a group). The comparison is `data/compare/*_compare.csv` (762 rows, all structure `door`). All were read at HEAD `f1483096`; `origin/main` is still `e2bcf154` after a fresh fetch, so no table moved. The live bodies of #301, #302 and link#540 were read with `gh api` on 2026-12-24, along with their `userContentEdits` history. #301 was last edited at 2026-12-25T00:07:44Z (round 1's fix), so the bodies have not moved since round 3 read them. The issue and PR states, also read with `gh api`: knowledge#219 closed 16:25:29Z, PR #514 merged 16:25:27Z, #302 and #303 open; link#540, link#490 and link#332 open; link#566 closed 2026-12-06, link#593 closed 2026-12-14, link#480 closed 2026-12-05, link#531 closed 2026-12-01, link#335 closed 2026-12-01. #301's `author_association` is OWNER.

| # | sentence (abbreviated) | measured | verdict |
|---|---|---|---|
| 1 | #301 opening lists BT, CH, CO, GR, SK, ST, WCT | live opening has steelhead; `ST_rear_v1` fitted | holds |
| 2 | #301 Roadmap 1: MORR, BULK, PINE, SETN, chosen 2026-12-24 | live Roadmap; owner subsection 2026-12-24 | holds |
| 3 | #301 "The seven species, from the promoted run (`20261103_0838`)" | 7 table rows | holds |
| 4 | #301 ST row: MAD ≥ 0.5, gradient ≤ 8.49 %, 1 m³/s within 250 m; spawning no response | thresholds.csv ST: 0.5, 0.0849, 1, 250; spawn `no_response` | holds |
| 5 | #301 "6 of the table's 14 species × stage keys" | 7 × 2 = 14; 6 of them `fitted` | holds |
| 6 | #301 "22 keys over eleven species" | 22 keys, 11 species | holds |
| 7 | #301 "other four species (chum, kokanee, pink, rainbow trout) carry none" | CM, KO, PK, RB: no `fitted` row | holds |
| 8 | #301 "spawning is tuned for bull trout only" | only `BT_spawn` fitted | holds |
| 9 | #301 WCT "underpowered (6 groups)" | `underpowered`, `n_wsg` 6 | holds |
| 10 | #301 Members #219 "closed 2026-12-24 by PR #514" | closed 16:25:29Z; PR merged 16:25:27Z | holds |
| 11 | #301 Members link#540: groups chosen 2026-12-24 | live row | holds |
| 12 | #301 Decided 2026-11-29 "The keys with no tuned rule …" | count dropped (accepted) | holds (accepted) |
| 13 | #301 Decided 2026-11-29 "chosen when the tuned build is reached" | dated decision, carried out by 2026-12-24's | holds as dated |
| 14 | #301 Decided 2026-12-24: map draws MORR, BULK, PINE, SETN | live | holds |
| 15 | every tuned rule on the map in ≥ 1 group where scored | each of 6 fitted rules in ≥ 1 of the four | holds |
| 16 | BT rear in all four | MORR, BULK, PINE, SETN all carry `BT_rear_v1` | holds |
| 17 | BT spawn in the Morice | `BT_spawn_v1` ∩ four = MORR | holds |
| 18 | chinook in Morice and Seton | `CH_rear_v1`: MORR, SETN | holds |
| 19 | coho in Morice, Bulkley, Seton | `CO_rear_v1`: MORR, BULK, SETN | holds |
| 20 | grayling in the Pine | `GR_rear_v1`: PINE | holds |
| 21 | steelhead in the Seton | `ST_rear_v1`: SETN | holds |
| 22 | link's trial maps drew Morice and Bulkley on its full network | link#566, link#593 (closed) | holds |
| 23 | read from thresholds_groups.csv and compare at `e2bcf154` | tables unchanged on main | holds |
| 24 | WCT scored in none of the four | `WCT_rear_v1`: BULL ELKR KETL KOTL KOTR SMAR | holds |
| 25 | each added group costs link a build of it and downstream groups | link#540 box 2 | holds |
| 26 | steelhead counts; six tuned keys; nothing published changes | thresholds.csv; no data in diff | holds |
| 27 | 2026-12-22 record "1. link's PMTiles member closed on what it delivered: (a)" | live; pre-edit read `- 1 link?s PMTiles member closed on: a` | holds |
| 28 | blank lines before `## Decisions` removed | revision 23:45Z: 8; live: 1 | holds |
| 29 | #302 Problem names the groups, chosen 2026-12-24 in #301 | #302 revision diff | holds |
| 30 | #302 box 2 names the groups | same | holds |
| 31 | link#540 box 2: groups, "chosen with knowledge on 2026-12-24" | link#540 revision diff | holds |
| 32 | link#540 waits line: "it waits on nothing" | link#480, link#531 closed; groups chosen | holds |
| 33 | link#540 "#480 and #531 … are closed (2026-12-22)" | reading date, unchanged text | holds as dated |
| 34 | backlog "#219 closed 2026-12-24 with PR #514" | gh | holds |
| 35 | backlog groups, chosen 2026-12-24 (#301, "Decided (2026-12-24)") | #301 heading exists | holds |
| 36 | backlog "link's target-group tuned build is next, then #302" | link#540 waits on nothing; #302 waits on it | holds |
| 37 | backlog "#303 waits on link's province-wide build" | #301 Members: link#490 | holds |
| 38 | task_plan.md:3 frame species list | now BT, CH, CO, GR, SK, ST, WCT, matching #301's opening | holds (fixed) |
| 39 | "#219 closed today with PR #514 … both up" | gh; Members row | holds |
| 40 | "No knowledge member is free. #302 waits …, #303 waits …" | #301 Members | holds |
| 41 | link's build issue says it "waits only on the target groups being chosen" | link#540 revision of 2026-12-22; under "(read 2026-12-24)" | holds as pre-edit reading |
| 42 | link's backlog: free once knowledge names them; not a move row | link main backlog: "free once knowledge names the groups" | holds |
| 43 | Roadmap left it to "when that member is reached" | #301 revision 23:45Z | holds as pre-edit reading |
| 44 | thresholds.csv marks six rules fitted (list) | 6 fitted, as listed | holds |
| 45 | #301 lists six species without ST, counts "5 of the 12 keys" | #301 revision 23:45Z | holds as pre-edit reading |
| 46 | trial maps closed 2026-12-06 and 2026-12-14, full network, no grades | gh | holds |
| 47 | #301 ends with garbled record after eight blank lines | revision 23:45Z: 8 blank | holds as pre-edit reading |
| 48 | this move builds no code: three bodies and the backlog | diff: planning files only | holds |
| 49 | no measurement script; tracked tables at `e2bcf154`, `door`, minimal network | tables; compare structure | holds |
| 50 | generated branch name was the previous #301 move's merged branch | round 3 read archive README:32 | holds |
| 51 | Answer 1 (c) coverage list | thresholds_groups.csv (BULK coho unlisted; "at least one" holds) | holds |
| 52 | Answer 2 (a): ST row, six tuned keys | #301 table | holds |
| 53 | Phase 1 #301 box | #301 revision diff 23:45Z → 23:55Z | holds |
| 54 | Phase 1 backlog box | backlog diff | holds |
| 55 | Phase 2 lead: subsection dated 2026-12-24 or later | #301 | holds |
| 56 | Phase 2 tables re-read, option (c) checked | rows 16–21, 24 | holds |
| 57 | Phase 2 #301 box | #301 diff | holds |
| 58 | Phase 2 link box: "its target-groups box and its 'waits only on' line" | link#540 diff: box 2 and waits line | holds (fixed) |
| 59 | Phase 2 #302 box | #302 diff: Problem and box 2 | holds |
| 60 | Phase 2 backlog box: merge `main` first | origin/main = `e2bcf154` | holds |
| 61 | `github` sweep "about nine minutes" | CLAUDE.md "over nine minutes" | holds |
| 62 | findings: read at plan time … 2026-12-22 answer | #301 pre-edit | holds |
| 63 | #219 closed by PR #514, merged the same minute | 16:25:27Z / 16:25:29Z | holds |
| 64 | "The Members row still says 'closes with PR #514'" | pre-edit; under "Member states, 2026-12-24" | holds as pre-edit reading |
| 65 | #302 open; waits on link's target-group build | gh; body | holds |
| 66 | #303 open; waits on link's province-wide build | gh; #301 Members | holds |
| 67 | link build issue open, no PR, waits only on groups | open; pre-edit text; dated heading | holds as pre-edit reading |
| 68 | its proposals: bundle choice, builds, habitat export | link#540's three boxes | holds |
| 69 | GeoParquet issue open, waits on #302; province-wide build open | link#332, link#490 open | holds |
| 70 | 140 groups, at most four rules a group | 140; max 4 | holds |
| 71 | `door` the only structure | 762 rows, all `door` | holds |
| 72 | MORR km row | 2170→1302, 960→1751, 1621→1410, 1818→1726, 1898→1422 | holds |
| 73 | BULK km row | 3160→1471, 1850→3126, 2205→1547, 2472→2163, 2756→1712 | holds |
| 74 | PINE km row | 2414→1091, 1638→2657, 1006→1172 | holds |
| 75 | SETN km row | 1721→1379, 852→1694, 1018→1004, 1064→1076, 1309→1184 | holds |
| 76 | MORK km row | 3079→1615, 2142→3693, 2528→2233 | holds |
| 77 | COTR km row | 2432→965, 1479→2051, 1419→797, 1676→1254 | holds |
| 78 | every comparison row each group has is listed | row counts match | holds |
| 79 | GR scored on 27 groups (ATLL to USIK), none of MORR, BULK or proof groups | 27, range ATLL–USIK | holds |
| 80 | PARS draws grayling, not scored | round 3 measure; not re-claimed as unique | holds |
| 81 | thresholds.csv six fitted | 6 | holds |
| 82 | ST scored on 11 groups (list) | identical list of 11 | holds |
| 83 | "#301's body left it out at plan time, and counts it since the 2026-12-24 answer" | revision 2026-12-23T17:23Z omits ST; live counts it | holds (fixed) |
| 84 | WCT comparison 16 groups, none a candidate | 16 bar `ALL` | holds |
| 85 | PINE has no CH or CO comparison rows | PINE: BT rear, BT spawn, GR rear | holds |
| 86 | trial maps closed 2026-12-06 and 2026-12-14 | gh | holds |
| 87 | proof builds at older access version; guard refuses every group | link#540 Problem "(#490, 'Before this build')" | holds |
| 88 | no group scored on all six; MORR four (all but GR and ST) | MORR: BT rear, BT spawn, CH, CO | holds |
| 89 | link proved `default_parent` on BULK, SETN, MORK, COTR | link#540 Problem | holds |
| 90 | Errors row: `structure == "default"` no rows | only `door` | holds |
| 91 | "Read #301 (author OWNER)" | OWNER | holds |
| 92 | subsection answers 1 with (c), 2 with (a) | live subsection lines `c`, `a` | holds |
| 93 | `## Open decisions` removed | task_plan.md has none | holds |
| 94 | no plan file or table moved on `main` since the park | origin/main = `e2bcf154` | holds |
| 95 | "#219 row …, the seven blank lines before `## Decisions` gone" | 8 → 1 | holds |
| 96 | backlog notes #219 closed | diff | holds |
| 97 | Phase 2: every claim of option (c) holds (list) | rows 16–21, 24 | holds |
| 98 | 6 of the table's 14; 22 keys over eleven species; CM, KO, PK, RB | rows 5–7 | holds |
| 99 | opening gains ST; 2026-11-29 decision drops "seven" (eight now) | pre-edit "The seven keys"; 14 − 6 = 8 | holds |
| 100 | link#540: groups box and waits line; nothing else moved | revision diff: two lines | holds |
| 101 | #302: Problem and box 2 | revision diff: two lines | holds |
| 102 | backlog names groups, link's build next, then #302 | diff | holds |
| 103 | review-plan 2: ST comparison rows in MORR and BULK | ST compare has MORR, BULK | holds |
| 104 | review-plan 3: 16 groups, none a candidate | row 84 | holds |
| 105 | review-plan 4: trial issues closed 2026-12-06, 2026-12-14 | gh | holds |
| 106 | review-plan "Files the plan names" | each path exists | holds |
| 107 | findings.md:49–50 (round-3 fix): "counts it since the 2026-12-24 answer" | owner subsection added 2026-12-24T23:45Z; ST in live opening, table, count | holds |
| 108 | task_plan.md:3–9 (round-3 fix): frame equals #301's opening | identical text bar trailing newline | holds |
| 109 | task_plan.md:84 (round-3 fix) agrees with progress.md:29 ("its groups box and its waits line") | both name box 2 and the waits line | holds |
| 110 | the four groups and the date 2026-12-24 read alike in #301 (Roadmap, Members, Decided), #302 (Problem, box 2), link#540 (box 2, waits line), backlog, task_plan.md, progress.md | each copy names MORR, BULK, PINE, SETN and 2026-12-24 | holds |

The "holds as pre-edit reading" rows (41, 43, 45, 47, 64, 67) each sit under a dated heading: task_plan.md "Where the umbrella stands (read 2026-12-24)" and findings.md "Member states, 2026-12-24". Row 45's sentence goes on to say that steelhead "is open decision 2", which marks it as plan-time text. None of them is now stated as current fact without a date. Rows 38 and 83, round 3's two failures, now hold, as does row 58.

## Checked and holding (no finding)

- Private text: `data-raw/public_sweep.py tree` and `commits` both printed `-- no hits` (exit 0). A grep of the planning files for home paths, machine names, service and credential names found nothing. A read of the edited lines of the three live bodies found no hosts, home paths, links to private repositories, or client or project identifiers.
