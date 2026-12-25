## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all 14 H3s under `## Mechanisms` (table rows skipped); the 25 other H3s not read (no code, config or security surface in this diff).
- `code-check-shell.md`: 3 headings read ("`git diff a..b` compares TIPS; a change on `a` shows up as the branch's", "`gh` CLI", "`gh api` prints an HTTP error's body on stdout and exits 1, ignoring `--jq`"), for the resume block's `git diff` and `gh api` lines; 74 not read.
- `code-check-r.md`: 0 read (the only R is findings.md's three-line `read.csv` expression, which I ran); 138 not read.
- `code-check-spatial.md`: 0 read; 103 not read.

Index, diff and changed files read from file.

## Findings

- **[severity: fragile]** knowledge#301 body, "What is published": "The seven species, … as `data/thresholds.csv` holds them" and "So 6 of the 14 species × stage keys carry a tuned rule" (progress.md:197 records "6 of 14 keys"). The tracked table holds 22 keys, not 14: `data/thresholds.csv` has eleven species (BT CH CM CO GR KO PK RB SK ST WCT) × rear/spawn, six of them `fitted`. link's `default` (and so `default_tuned`, which extends it) models the same eleven (`species_modelled.csv` at link's origin/main), and #301's habitat GeoParquet is "one row per segment × species × stage", so the review map draws all 22. 14 is the row count of the body's own seven-species table, which leaves out CM, KO, PK and RB. The old "5 of the 12" had the same frame, but this edit worked the number out again and published it, so it now reads as a count of the keys the table holds, which the table contradicts. Count the keys the table holds ("6 of the 22 species × stage keys `data/thresholds.csv` holds"), or say the table lists a subset and which one. A note on the same population: KO spawning and both RB keys are `not_modelled` in `data/thresholds.csv`, a status the Decided (2026-11-29) bullet's label list (underpowered, no response, no stream rule) does not name. That text predates this edit; the edit's own fix (it dropped "seven") was right.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** planning/active/findings.md:63: "No group was scored on all six tuned rules; MORR carries four (all but grayling)". MORR's four are BT rear, BT spawn, CH rear and CO rear, so it lacks grayling **and** steelhead. Six other groups also carry four (BABL, LFRA, LNAR, SETN, SQAM, UNTH), and four is the maximum in `data/thresholds_groups.csv`. This file goes into the archive as the measurement record, so the wrong member list would go with it.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** planning/active/findings.md:57-58 and planning/active/review-plan.md:20 (diff line 302): "The westslope cutthroat comparison covers 17 groups (ALL BULL …)". `ALL` is the comparison's total row, not a watershed group. The comparison covers 16 groups. The conclusion still holds: none of the candidates is among them, and WCT is scored on six groups (BULL ELKR KETL KOTL KOTR SMAR), none of the four.
  - **Rule:** code-check.md "A proxy is not the property"

## Checked and holding (no finding)

- `findings.md`'s expression rerun at HEAD (no table moved since `e2bcf154`; `git log HEAD..origin/main` is empty). Every km in the six-row table matches the `door` rows to the nearest km. Each group's "rules scored there" list matches `data/thresholds_groups.csv`. 140 groups, at most four rules a group. ST scored on the 11 listed groups. GR scored on 27 groups, PINE among them and none of BULK, SETN, MORK or COTR. PINE has no CH or CO comparison rows.
- #301's new "Decided (2026-12-24)" bullet, checked member by member over the six `fitted` rules: BT rear in all four groups. BT spawn in MORR only (not BULK, PINE or SETN). CH in MORR and SETN (not BULK or PINE). CO in MORR, BULK and SETN. GR in PINE. ST in SETN. "Every tuned rule on the map": all six are covered. WCT is scored in none of the four.
- Steelhead row: `ST_rear_v1` `fitted`, MAD 0.5 m³/s, gradient 0.0849, exception 1 m³/s within 250 m; `ST_spawn_v1` `no_response`. "link's tuned config draws it": link's `default_tuned` README and config.yaml fill ST rearing with those values from knowledge v0.7.0's table, whose md5 (`fe144782…`) equals HEAD's `data/thresholds.csv`.
- link's trial maps: link#566 (closed 2026-12-06, built from `fresh_default`) and link#593 (closed 2026-12-14, `cut-full` tokens), both BULK and MORR on the full network.
- GitHub states: #219 closed 2026-12-24T16:25:29Z, PR #514 merged 2026-12-24T16:25:27Z and closing #219. #301, #302 and #303 open. link#540 open; link#480 and link#531 closed; link#490 open. The live bodies of #301, #302 and link#540 match the reviewed after-copies.
- The groups (MORR, BULK, PINE and SETN) and the date (2026-12-24) read alike in #301 (Roadmap, Members row, Decided), #302 (Problem, second box), link#540 (box and waits line) and planning/backlog.md.
- The repaired 2026-12-22 record matches the previous move's archive: "link's PMTiles member … closed with what it delivered", option (a).
- Private text: `data-raw/public_sweep.py tree` and `commits` report no hits. A read of the planning diff and the edited lines of the three bodies found no home paths, host names, private repository links or client identifiers.
- A minor point, not a finding: task_plan.md:30 says the body ended with the record "after nine blank lines". The pre-edit body had eight (seven removed, one kept), which progress.md's "seven blank lines … gone" agrees with.
