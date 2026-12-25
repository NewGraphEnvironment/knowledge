## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all 14 H3s under `## Mechanisms` (table rows and `<!-- evidence -->` blocks skipped); the 25 other H3s not read (this diff has no code, config or security surface).
- `code-check-shell.md`: 2 headings read ("`git diff a..b` compares TIPS; a change on `a` shows up as the branch's", "`gh api` prints an HTTP error's body on stdout and exits 1, ignoring `--jq`"), for the resume block's `git diff` and `gh api` lines; 75 not read.
- `code-check-r.md`: 0 read (the only R is findings.md's three-line `read.csv` expression, which I re-ran); 138 not read.
- `code-check-spatial.md`: 0 read; 103 not read.

Index, diff and changed files read from file.

## Mechanism

The three earlier defects share one assumption: a sentence states a count or member list from something other than the table and population it names. One case gave a table's row count as the count of keys the CSV holds. Another counted the `ALL` total row as a group. A third described one group's set and let it read as another's. This round's failures are the same assumption across time. A sentence restates a fact the branch then changed (#301's species list, the link issue's boxes), measured against the issue as it stood before the branch's own edit. So it now contradicts the issue it names.

## Findings

- **[severity: fragile]** planning/active/findings.md:49 (diff line 55) and planning/active/task_plan.md:3 (diff line 368). These are copies of #301's species list, which this branch changed. findings.md:49 says "Steelhead rearing was scored on 11 groups (…); #301's body leaves it out." It is present tense, under "Candidate groups", a heading that carries no reading date. #301's body now lists steelhead in its opening, in its "What is published" table and in its count ("6 of the table's 14"), and a "Decided (2026-12-24)" bullet says steelhead counts. So the sentence contradicts the issue it names. task_plan.md:3, the plan's frame (the goal a reader of the archive meets first), still lists the tuned definitions as "bull trout, chinook, coho, grayling, sockeye and westslope cutthroat". #301's opening now reads "…, sockeye, steelhead and westslope cutthroat", and the plan's own decision 2 is to count steelhead. By convention the frame is the issue's text at plan time. Even so, after this branch it describes a goal the issue no longer states. Neither line is one an earlier round changed. Both files go into the archive as the record. Date the findings.md clause ("at plan time, #301's body left it out") and bring the frame's species list into line with #301's opening.
  - **Rule:** code-check.md "Written data outlives the fix"

- **[severity: fragile]** planning/active/task_plan.md:84 (diff line 449), a ticked Phase 2 box: "link's target-group build issue: its gate item and its "waits only on" line name the groups". In that issue (NewGraphEnvironment/link#540) the gate item is its first box, "Decide at the gate how the tuned thresholds meet the parent gradient … A naming decision". That box names no groups and was rightly left alone. The edit changed its second box, the groups box ("For the target groups, MORR, BULK, PINE and SETN (chosen with knowledge on 2026-12-24) …"), as progress.md:201 says ("its groups box and its waits line"). The plan review found this shape for #302 (review-plan.md item 8: the first box is the member's own gate decision) and corrected the #302 box, but not the link box. Read against the issue, the ticked box records an edit to a box that was not edited, which the Validation item "PWF checkboxes match landed work" will meet. Name it the groups box.
  - **Rule:** none

## Enumeration

Size: 106 rows. The rows were taken from the branch's diff: the three issue-body diffs (#301, #302, NewGraphEnvironment/link#540), the changed backlog line and the added planning files. Each copy in those bodies and files of a fact the branch changed is included. Sources: `data/thresholds.csv`, `data/thresholds_groups.csv` and `data/compare/<key>_compare.csv` (`door` rows; `ALL` is the total row), read at HEAD `311d2227`. `origin/main` is still `e2bcf154`, and no table has moved. Issue and PR states and live bodies were read with `gh api` on 2026-12-24. The live bodies of #301, #302 and link#540 match the reviewed after-copies, bar trailing whitespace and blank lines.

| # | sentence (abbreviated) | source | verdict |
|---|---|---|---|
| 1 | #301 opening: definitions for BT, CH, CO, GR, SK, **ST**, WCT | thresholds.csv: `ST_rear_v1` fitted | holds |
| 2 | #301 Roadmap 1: MORR, BULK, PINE, SETN (Morice, Bulkley, Pine, Seton), chosen 2026-12-24 | #301's owner subsection 2026-12-24, answer `c` | holds |
| 3 | #301 "The seven species, from the promoted run (`20261103_0838`) …" | table has 7 rows; `ST_rear_summary.csv` tune_run `20261103_0838` | holds |
| 4 | #301 ST row: MAD ≥ 0.5, gradient ≤ 8.49 %, 1 m³/s within 250 m; spawning no response | thresholds.csv ST rows (0.5, 0.0849, 1, 250; spawn `no_response`) | holds |
| 5 | #301 "6 of the table's 14 species × stage keys" (r1 changed) | 7 × 2 = 14; 6 `fitted` | holds |
| 6 | #301 "thresholds.csv holds 22 keys over eleven species" | 22 keys, 11 species | holds |
| 7 | #301 "the other four species (chum, kokanee, pink, rainbow trout) carry none" | CM, KO, PK, RB: no `fitted` row | holds |
| 8 | #301 "spawning is tuned for bull trout only" | only `BT_spawn` fitted | holds |
| 9 | #301 WCT row "underpowered (6 groups)" (copy) | `WCT_rear_v1` 6 groups, `underpowered` | holds |
| 10 | #301 Members #219 "closed 2026-12-24 by PR #514" | gh: closed 16:25:29Z; PR #514 merged 16:25:27Z | holds |
| 11 | #301 Members link#540: groups, chosen 2026-12-24 | owner subsection | holds |
| 12 | #301 Decided 2026-11-29 "The keys with no tuned rule …" (count dropped) | accepted; `not_modelled` omission predates | holds (accepted) |
| 13 | #301 Decided 2026-11-29 "groups, chosen when the tuned build is reached" (copy) | dated decision, carried out by 2026-12-24's | holds as dated |
| 14 | #301 Decided 2026-12-24: map draws MORR, BULK, PINE, SETN | owner subsection | holds |
| 15 | "every tuned rule on the map in at least one group where it was scored" | 6 fitted rules, each in ≥ 1 of the four | holds |
| 16 | "bull trout rearing in all four" | `BT_rear_v1` has all four | holds |
| 17 | "bull trout spawning in the Morice" | `BT_spawn_v1`: MORR, none of the other three | holds |
| 18 | "chinook in the Morice and Seton" | `CH_rear_v1`: MORR, SETN | holds |
| 19 | "coho in the Morice, Bulkley and Seton" | `CO_rear_v1`: MORR, BULK, SETN | holds |
| 20 | "grayling in the Pine" | `GR_rear_v1`: PINE | holds |
| 21 | "steelhead in the Seton" | `ST_rear_v1`: SETN | holds |
| 22 | "link's trial maps drew the Morice and Bulkley on its full network" | link#566 (`fresh_default`), link#593 (`cut-full-top-5`), both BULK and MORR | holds |
| 23 | "Read from thresholds_groups.csv … and compare (km on minimal network) at `e2bcf154`" | tables unchanged since; compare is the minimal build | holds |
| 24 | "Westslope cutthroat is scored in none of the four" | `WCT_rear_v1`: BULL ELKR KETL KOTL KOTR SMAR | holds |
| 25 | "each added group costs link a build of it and of the groups downstream" | link#540 box 2 (downstream groups) | holds |
| 26 | "Steelhead counts … fitted … link's tuned config draws it … counts six … Nothing published changes" | thresholds.csv; r1's read of link's config; branch changes no data | holds |
| 27 | 2026-12-22 record "1. link's PMTiles member closed on what it delivered: (a)" | archive `2026-12-issue-301-fdis-v3-upload` task_plan.md:54, progress.md:90 | holds |
| 28 | blank lines before `## Decisions` removed | before-copy: 8 blank lines; now 1 | holds |
| 29 | #302 Problem: target groups MORR, BULK, PINE, SETN (chosen 2026-12-24 in #301) | owner subsection | holds |
| 30 | #302 box 2: groups named | same | holds |
| 31 | link#540 box 2: groups, "chosen with knowledge on 2026-12-24" | same | holds |
| 32 | link#540 waits line: groups chosen 2026-12-24 … "it waits on nothing" | link#480, link#531 closed; groups chosen | holds |
| 33 | link#540 "#480 and #531 … are closed (2026-12-22)" (copy) | closed 2026-12-05 and 2026-12-01; a reading date (r2) | holds as dated |
| 34 | backlog: "#219 closed 2026-12-24 with PR #514" | gh | holds |
| 35 | backlog: groups MORR, BULK, PINE, SETN, chosen 2026-12-24 (#301, "Decided (2026-12-24)") | #301 | holds |
| 36 | backlog: "link's target-group tuned build is next, then #302" | link#540 waits on nothing; #302 waits on link#540 | holds |
| 37 | backlog: "#303 waits on link's province-wide build" | #301 Members: #303 waits on link#490 | holds |
| 38 | task_plan.md:3 frame: BT, CH, CO, GR, SK and WCT (no steelhead) | #301 opening now lists steelhead | **fails** |
| 39 | "#219 closed today with PR #514 … stage 1's two public sets are both up" | gh; fdis/v3 and thresholds/v1 uploaded | holds |
| 40 | "No knowledge member is free. #302 waits on …, #303 waits on …" | #301 Members | holds |
| 41 | link's build issue says it "waits only on the target groups being chosen" | link#540 before the edit (now "waits on nothing"); section dated read 2026-12-24 | holds as pre-edit reading |
| 42 | "link's backlog calls it free once knowledge names them … not a move row" | link origin/main `planning/backlog.md`: "free once knowledge names the groups"; no move row | holds |
| 43 | "the Roadmap left to 'when that member is reached'" | #301 before the edit | holds as pre-edit reading |
| 44 | "thresholds.csv marks six rules fitted: …" | 6 fitted, as listed | holds |
| 45 | "#301's body lists six species without steelhead and counts '5 of the 12 keys'" | #301 before the edit; dated section | holds as pre-edit reading |
| 46 | trial maps closed 2026-12-06 and 2026-12-14, full network, no grades | gh link#566, link#593 | holds |
| 47 | "#301's body ends with a garbled record … after eight blank lines" | before-copy: 8 blank lines | holds as pre-edit reading |
| 48 | "This move builds no code … three bodies … and the backlog" | diff: planning files only | holds |
| 49 | "No measurement script … tracked tables at `e2bcf154` … `door` … minimal network" | tables; compare structures | holds |
| 50 | "generated name was the previous #301 move's merged branch, which that move's archive README names" | archive README.md:32 | holds |
| 51 | Answer 1: (c) … BT rear in all four, BT spawn, CH and CO in the Morice, GR in Pine, CH, CO, ST in Seton | thresholds_groups.csv (BULK's coho not listed; "at least one" holds) | holds |
| 52 | Answer 2: (a) … steelhead row (rearing tuned, spawning default), six tuned keys | #301 table | holds |
| 53 | Phase 1 box: #219 row, record, blank lines; "Nothing else in the body moves" | #301 diff (trailing blank lines accepted) | holds |
| 54 | Phase 1 backlog box | backlog diff | holds |
| 55 | Phase 2 lead: read only a subsection dated 2026-12-24 or later | #301 | holds |
| 56 | Phase 2 box: tables re-read, every claim of option (c) checked | rows 16–21, 24 | holds |
| 57 | Phase 2 #301 box: Decided bullet, Members row, Roadmap, What is published | #301 diff | holds |
| 58 | Phase 2 link box: "its gate item and its 'waits only on' line name the groups" | link#540: box 1 (gate) names none and was not edited; box 2 was | **fails** |
| 59 | Phase 2 #302 box: Problem paragraph and second box | #302 diff | holds |
| 60 | Phase 2 backlog box: "merge `main` in first" | origin/main = `e2bcf154`, nothing to merge | holds |
| 61 | Verification: `github` sweep "about nine minutes" | CLAUDE.md: over nine minutes, 2026-12-21 | holds |
| 62 | findings: read at plan time … 2026-12-22 answer (PMTiles member closed on what it delivered) | #301 before the edit | holds |
| 63 | "#219 closed 2026-12-24 by PR #514 (merged the same minute)" | 16:25:27Z / 16:25:29Z | holds |
| 64 | "The Members row still says 'closes with PR #514'" | #301 before Phase 1 (now "closed"); heading dated the same day as the edit | holds as pre-edit reading (r2 left it) |
| 65 | "#302 open; waits on link's target-group tuned build" | gh; #302 body | holds |
| 66 | "#303 open; waits on link's province-wide `default_parent` build" | gh; #301 Members | holds |
| 67 | link build issue "open, no PR; … waits only on the target groups being chosen" | link#540 open; pre-edit text | holds as pre-edit reading |
| 68 | its proposals: bundle choice, full and minimal builds …, habitat export | link#540's three boxes | holds |
| 69 | GeoParquet issue open, waits on #302; province-wide build open | link#332 open; #301 Members; link#490 open | holds |
| 70 | "140 groups, at most four rules a group" | 140; max 4 | holds |
| 71 | "`door` (the only structure in the published tables)" | all 7 compare files: `door` only | holds |
| 72 | MORR row (rules; km BT rear 2170→1302 … ST 1898→1422) | thresholds_groups; compare `door` | holds |
| 73 | BULK row | same | holds |
| 74 | PINE row | same | holds |
| 75 | SETN row | same | holds |
| 76 | MORK row | same | holds |
| 77 | COTR row | same | holds |
| 78 | "Every comparison row each group has is listed" | compare rows per group | holds |
| 79 | GR scored on 27 groups (ATLL to USIK), none MORR, BULK or the four proof groups | `GR_rear_v1` 27; none of BULK, MORR, SETN, MORK, COTR | holds |
| 80 | "PARS draws grayling in the comparison but was not scored for it" | PARS in GR compare, not scored (one of 55 such groups; the sentence does not say it is alone) | holds |
| 81 | "thresholds.csv marks six rules fitted: …" | 6 fitted | holds |
| 82 | ST scored on 11 groups (BABR … WORC) | `ST_rear_v1` 11, same list | holds |
| 83 | "#301's body leaves it out" | #301 now lists steelhead (opening, table, count, Decided) | **fails** |
| 84 | WCT comparison covers 16 groups (list), none a candidate (r1 changed) | 17 rows incl. `ALL` → 16 | holds |
| 85 | "PINE has no chinook or coho comparison rows" | PINE: BT rear, BT spawn, GR rear | holds |
| 86 | trial maps of BULK and MORR, closed 2026-12-06 and 2026-12-14, full network | gh link#566, link#593 | holds |
| 87 | proof builds at older access version; province-wide issue says guard refuses every group | link#490 "Before this build" | holds |
| 88 | "No group … all six; MORR carries four (all but grayling and steelhead)" (r1, r2 changed) | MORR: BT rear, BT spawn, CH, CO | holds |
| 89 | "link proved `default_parent` on BULK, SETN, MORK and COTR" | link#540 Problem | holds |
| 90 | Errors row: `structure == "default"` gives no rows | compare structures: `door` only | holds |
| 91 | progress: "Read #301 (author OWNER)" | gh `author_association` OWNER | holds |
| 92 | subsection answers decision 1 with (c), decision 2 with (a) | #301 body | holds |
| 93 | both moved to Decided at the gate; `## Open decisions` removed | task_plan.md has no such heading | holds |
| 94 | "No plan file or table moved on `main` since the park" | origin/main = `e2bcf154` | holds |
| 95 | #219 row, record repaired, "seven blank lines … gone" | before 8, 7 removed | holds |
| 96 | backlog notes #219 closed | backlog diff | holds |
| 97 | Phase 2: every claim of option (c) holds (list) | rows 16–21, 24 | holds |
| 98 | "… 6 of the table's 14 keys; … 22 keys over eleven species, CM, KO, PK, RB no tuned rule" (r1 changed) | rows 5–7 | holds |
| 99 | "opening gains steelhead; 2026-11-29 decision drops its count (eight now)" | 14 − 6 = 8 in the body's table (16 of thresholds.csv's 22) | holds (table frame) |
| 100 | link#540: "groups box and its waits line …; nothing else moved" | link#540 diff: those two lines, plus a trailing blank line | holds |
| 101 | #302: Problem paragraph and second box | #302 diff | holds |
| 102 | backlog names the groups, link's build next, then #302 | backlog diff | holds |
| 103 | review-plan 2: "ST comparison rows in MORR and BULK" | ST compare: MORR, BULK, SETN among candidates | holds |
| 104 | review-plan 3: "16 groups, none a candidate" (r1 changed) | row 84 | holds |
| 105 | review-plan 4: trial issues closed 2026-12-06 and 2026-12-14 | gh | holds |
| 106 | review-plan "Files the plan names" | each path exists at HEAD | holds |

Rows marked "holds as pre-edit reading" (41, 43, 45, 47, 64, 67) are true of the bodies before this branch edited them, and false of them now. task_plan.md's section carries "(read 2026-12-24)", and findings.md's heading carries "2026-12-24". Both are the date of the edits too. I leave them as the plan's starting state, as round 2 did. Rows 38 and 83 are different. Row 83's section has no date. Row 38 is the frame, which a reader takes as the goal.

## Checked and holding (no finding)

- Private text: `data-raw/public_sweep.py tree` and `commits` both report no hits. A read of the planning diff and of the edited lines of the three bodies found no home paths, host names, links to private repositories, or client or project identifiers. As round 2 noted, the resume block names a private repository by its bare name, with no link, in the form the tracked CLAUDE.md already uses.
- The resume block's two-dot `git diff --name-only e2bcf154… origin/main` asks the right question, since the base is an ancestor of `origin/main`. Its `gh api` lines read values only after a successful read; none is used as a guard here.
