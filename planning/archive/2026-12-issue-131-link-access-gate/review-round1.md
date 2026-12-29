# Review round 1: code (#131)

## Checklist read

`pack1/` was incomplete when this review started, so I first worked from copies I generated from the same sources. After the
17:27 UTC rebuild I compared the two: `diff`, `index` and all five checklist files are byte-identical to what I had read, and
`changed` differs only by also holding `research/access_gate.md` (out of scope here). I then read the parts of the rebuilt
pack I had not yet opened. What I read, exactly:

- `code-check-python.md`: headings only (no Python in this diff).
- `code-check-r.md`: 36 of 142 sections (DBI types and `::text`, `match()` and NA, `paste()` and `data.frame()` at length zero, `$`
  partial matching, radix order, reader `identical()`, row order, CTEs, `information_schema`, `sprintf` into SQL, `system2`, `clusterApply`,
  `tryCatch`, `ifelse`, `aggregate`, dplyr masking and evaluation order, `on.exit`, `load_all`, tempfile, test skips and tolerance, and others);
  106 not read. Evidence blocks were left out and very long lines were cut.
- `code-check-shell.md`: 4 of 79 (tips against merge base, git plumbing defaults, a second trap, paths); 75 not read.
- `code-check-spatial.md`: the 5 FWA sections of 103 (segment ends, code relations, main flow, lookup area, main stem's end); 98 not read.
- `code-check.md`: the prose of all 14 mechanisms without their table rows (some very long lines cut), and 5 other sections
  (cold path, ordered dispatch, interpolated assertions, stale documentation, editing under a run); 20 not read.
- Index headings, the diff's code and tests, and the changed files read from file. Large CSVs were probed, not read line by line.

## What each token covers

| token | computed from | what the guarded code reads that it does not cover |
|---|---|---|
| score cache `gate` (`.tune_gate_id()`) | `site_visit` and `keep` of the species' rows, in radix order | Nothing `knw_tune_run()` reads of the gate. It does not say which evidence, lifts or settings (`independent`, `near_m`, `repeats`) made the gate. |
| score cache, other settings | fit, prior, seed, folds, floor, extras, evidence id, columns, `src`, nested method; the grid by comparison; the number of visits | Which visits: only their count is held. `gate` and `gate_same_groups` carry the same gate id and evidence id, and are told apart by directory and count. `n_boot`, `seeds_more`, `spawner`, `edge_stream` and `area_range` are not held either; that was so before this branch. |
| `evidence_md5` in `access_gate_build.R` | `visits_link`, `visits_species`, `walks` | `bcfishobs_fdis_match.csv`, which decides which records are deleted before the lifts are made (finding 2). `fish.rds` is held to the ledger, and `fdis_repeat_surveys.csv` is recorded. `fdis_species_codes.csv`, `bcfishobs.observations` (partly, through the match file; Dolly Varden not at all, as declared) and the database's `fwa_upstream()` are neither held nor recorded. |
| `evidence_md5` in `access_gate_tune.R` | the same three files | `wct_gate.csv` and `totals.csv`: that they were built from that evidence (finding 4). |
| `<reading>/WCT_rear_smoke.csv` | nothing: no gate, evidence or commit in it | everything the smoke run read (finding 3). |

## Findings

None of these changes a number committed on this branch. I checked each against this run, as stated.

- **[severity: fragile]** `R/access_gate.R:83-89` (`why`) — a visit at a barrier's foot can be `open`, and kept, because of its own record.
  `open` tests that no barrier lies below the visit's *point*, but `access_<sp>` is its *segment's*, and a visit at the foot of a barrier sits on
  the segment that starts above it. If only the visit's own survey lifts that barrier, a catch makes access 1 and the visit `open`, `keep = TRUE`;
  its empty twin has access 0 and is `blocked`. `n_lifted` is 0 in both, so the leave-one-out never runs. Reproduced on the function: same
  point, no lifted barrier below, `access_wct` 1 gives `open`/TRUE and 0 gives `blocked`/FALSE. A visit and its bcfishobs record are placed separately, so
  the record can lie above the barrier (beyond link's 20 m) while the visit lies below. On this build the case exists but does no harm: of the
  species I checked (BT, WCT, CO, CH, ST, GR), 23 visit and species pairs sit under a lifted barrier with open access, and none
  of those lifts has a record of the visit's own survey. The build script counts only the *shut* side (`shut_at_segment_start`), so a later build would not
  show it, and `test-access_gate.R`'s flip test derives access from the point, so it cannot reach it.
  - **Rule:** code-check.md "A proxy is not the property"
- **[severity: fragile]** `data-raw/access_gate_build.R:168` — `bcfishobs_fdis_match.csv` is neither checked nor recorded. The header (lines 28-29) calls it
  published evidence with its md5 in the summary, but `md5_ev` covers three other files and `build_run.csv` has no md5 for it. It decides which
  records are deleted before the lifts are made, so another build's copy in `EVIDENCE_DIR` would change how many records stand behind each lift, and so
  `lifted_own_only`. The script's own note (line 13) says the lifted-or-not check cannot see that. The copy I found beside the published
  evidence is `e39563a139d55a90fd8552bdcab9f387`; that this run read that copy cannot be shown from the record.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"
- **[severity: fragile]** `data-raw/access_gate_tune.R:122-127` — a stale smoke pass satisfies the "no reading is scored until every reading's gates have passed" guard.
  The smoke files are tracked and carry no gate, evidence or commit, and `STAGE=score` runs with `smoke = FALSE`. After a rebuilt `wct_gate.csv`
  or a changed scorer, the committed files still read as passed and scoring starts with no smoke run.
  - **Rule:** code-check.md "A guard that fails toward pass"
- **[severity: fragile]** `data-raw/access_gate_tune.R:62-71,89` — the gate is never held to the evidence it was built from. `build_run.csv` has `evidence_md5`, and this
  script does not read it; it checks only that `wct_gate.csv` is committed and that the visits match the published run. The population check
  (lines 161-168) compares with `totals.csv`, from the same old build, so it need not notice. Today the hard-coded `nested_published` (line 49) would stop
  a run on newly published evidence, but whoever updates those constants for a new run removes that stop, and the old gate is then scored on the new evidence.
  - **Rule:** code-check.md "Written data outlives the fix"
- **[severity: fragile]** `data-raw/access_gate_build.R:263-278` — the comparison with the published lifts can miss a difference both ways. A published lift is matched
  within 1 m, but `only_published` counts only `pub_off = 0`. So (a) a barrier published at 101, tested here at 100 and not lifted here is
  in no failing column, and (b) a barrier lifted here and not published, beside another published lift within 1 m, counts as `rounded_apart`.
  Reproduced with the script's expression on made-up rows holding one of each: `only_here` 0, `only_published` 0, so it would not stop,
  against the header's "or it stops". For (a), this run is clear: `lifted` equals `lifted_published` for every species. For (b), it has 5 `rounded_apart`
  rows (2 bull trout, 3 cutthroat), which `findings.md` says were looked at and are the same barriers; I did not recheck them.
  - **Rule:** code-check.md "A guard that fails toward pass"

## Checked and sound

- `gate = NULL`: `.tune_population()` from the merge base and from the branch return identical frames on the published evidence for WCT, BT, CH and KO rearing.
  By reading, an old cache with settings and no `gate` compares as before, and one with no settings follows the same branch as before. I did not run `test-tune_run.R`.
- Leave-one-out above a lifted barrier: thresholds, two rules, two lifted positions, habitat lifts, repeat surveys and empty inputs behave as documented; `test-access_gate.R`
  passes (577 expectations).
- Records the visit might own but the rule misses: for cutthroat's 1,585 visits let in above a lift, every same-date cutthroat record within 1 km not
  taken as the visit's own (296) carries another FDIS collection's id; none lacks an id.
- The published schema is only read. The scratch schema is refused if present and dropped on error; a killed run leaves it, and the next run refuses.
- The gate the tuning recorded (`gate_md5`, `gate_id`) is the committed `wct_gate.csv`, though the build log is stamped after the tuning log.
- Private text in the diff's added lines: searched for home paths, local addresses and ports, password-manager references and cloud keys; none found.
