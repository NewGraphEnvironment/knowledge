## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all 14 H3s under `## Mechanisms` (table rows and `<!-- evidence -->` blocks skipped); the 25 other H3s not read (this diff has no code, config or security surface).
- `code-check-shell.md`: 2 headings read ("`git diff a..b` compares TIPS; a change on `a` shows up as the branch's", "`gh api` prints an HTTP error's body on stdout and exits 1, ignoring `--jq`"), for the resume block's `git diff` and `gh api` lines; 75 not read.
- `code-check-r.md`: 0 read (the only R is findings.md's three-line `read.csv` expression, which I re-ran); 138 not read.
- `code-check-spatial.md`: 0 read; 103 not read.

Index, diff and changed files read from file.

## Findings

- **[severity: fragile]** planning/active/findings.md:57 (this hits round 1's change (3)) — "No group was scored on all six tuned rules; MORR carries four (all but grayling and steelhead), as do BABL, LFRA, LNAR, SETN, SQAM and UNTH." The count is right: seven groups carry four rules in `data/thresholds_groups.csv` (four is the most any group carries, with or without `WCT_rear_v1`). But "as do" can be read as taking the parenthetical with it, and the set is only half true. BABL, LNAR and UNTH carry MORR's four (BT rear, BT spawn, CH rear, CO rear). LFRA, SETN and SQAM carry a different four: BT rear, CH rear, CO rear and ST rear, so no BT spawning and no grayling. The round-1 fix added the member list to a sentence whose parenthetical had described MORR alone, so it now reads as a claim about all seven groups. This file goes into the archive as the measurement record. Keep the parenthetical on MORR and give the other set its own clause, for example "as do BABL, LNAR and UNTH; LFRA, SETN and SQAM carry BT rear, CH, CO and ST".
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

## Checked and holding (no finding)

- Branch state: HEAD `4ae1f10d`, and `origin/main` has nothing HEAD lacks (fetched). No table read here has moved since `e2bcf154`.
- `data/thresholds.csv`: 22 keys over eleven species (BT CH CM CO GR KO PK RB SK ST WCT). Six are `fitted`: BT rear, BT spawn, CH rear, CO rear, GR rear and ST rear. CM, KO, PK and RB have none, so "the other four species (chum, kokanee, pink and rainbow trout) carry none" holds, as does "6 of the table's 14", the body's seven species × two stages.
- Steelhead row: `ST_rear_v1` is `rear_mad_min` 0.5 m³/s, `rear_gradient_max` 0.0849, and an exception of 1 m³/s within 250 m. `ST_spawn_v1` is `no_response`. "Electrofishing does not sample spawning, so spawning is tuned for bull trout only" still holds.
- "From the promoted run (`20261103_0838`)": `ST_rear_summary.csv` names `tune_run` `20261103_0838`, like BT, CH and GR rearing.
- #301 "Decided (2026-12-24)", checked over the six `fitted` rules against `data/thresholds_groups.csv`:
  - MORR has BT rear, BT spawn, CH and CO.
  - BULK has BT rear and CO.
  - PINE has BT rear and GR.
  - SETN has BT rear, CH, CO and ST.
  - So BT rear is in all four, BT spawn in the Morice only, CH in the Morice and Seton, CO in the Morice, Bulkley and Seton, GR in the Pine, and ST in the Seton. Every tuned rule is covered.
  - WCT is scored on BULL, ELKR, KETL, KOTL, KOTR and SMAR, none of the four.
  - Each covering group also has a `door` comparison row for that species.
- findings.md's six-row table, re-run with its own expression: every km matches the `door` rows to the nearest km, and every "rules scored there" list matches (MORK has BT rear and CH; COTR has BT rear, BT spawn and CH). Also holding:
  - 140 groups.
  - Grayling scored on 27 groups, ATLL to USIK; PARS has a comparison row and was not scored.
  - Steelhead scored on the 11 groups the file lists.
  - The westslope cutthroat comparison covers 16 groups once the `ALL` row is dropped (round-1 change (2)), none of them a candidate.
  - PINE has no CH or CO comparison rows.
- The groups and the date read alike, parsed from the live bodies (`gh api …/issues/N --jq .body`) and the backlog: "MORR, BULK, PINE and SETN", chosen 2026-12-24.
  - #301: Roadmap, link's Members row and the Decided section.
  - #302: the Problem paragraph and the second box.
  - link#540: the box and the waits line.
  - `planning/backlog.md`.
  - The live bodies of #301 and link#540 match the after-copies under review, bar trailing whitespace and blank lines. #302's live body matches the reviewed diff.
- GitHub states:
  - #219 closed 2026-12-24T16:25:29Z. PR #514 merged 2026-12-24T16:25:27Z and closes #219.
  - #301, #302 and #303 are open.
  - link#540, link#490 and link#332 are open.
  - link#480 closed 2026-12-05 and link#531 on 2026-12-01.
  - link#335 closed 2026-12-01.
- Not this branch's edit, noted only: link#540's "#480 and #531 … are closed (2026-12-22)" carries a reading date, not their close dates. The edit only extended that sentence.
- Dated snapshots left as written, not findings, because their headings carry the date of the reading: findings.md "Member states, 2026-12-24" ("still says closes with PR #514") and task_plan.md "Where the umbrella stands (read 2026-12-24)".
- Private text: `data-raw/public_sweep.py tree` and `commits` both report no hits. I read the planning diff and the edited lines of the three bodies for home paths, host names, links to private repositories and client or project identifiers, and found none. progress.md's resume block names a private repository by its bare name, with no link. The tracked CLAUDE.md already carries that form throughout, and the sweep passes it.
- The resume block's `git diff --name-only e2bcf154… origin/main` is two-dot. Here that is the right question: the base is an ancestor of `origin/main`, so the tip difference is exactly what moved on main since the park.
