## Checklist read

From the index: "Code Check Conventions", Mechanisms: "A proxy is not the property", "A guard's scope, escape hatches, and remedies"; Rules that stand alone: "Documentation Staleness". "Writing for the Reader" (from CLAUDE.md's index): "State each claim by the code's definition" and "A number says what it is of, in the sentence that carries it". CLAUDE.md, "One discipline: everything here is public". Diff read from git (`git log -2 -p -- CLAUDE.md`; HEAD b4902221 against HEAD~1).

## Enumeration

The entry (CLAUDE.md:125-128), part by part:

1. "of the FISS workbook grayling sites `0250` keeps as a presence species": HOLDS. `scripts/0250-fiss-evidence.R:35-42,68` (`presence_species <- "GR"`). `data/fiss_evidence.csv` has 388 GR rows over 388 sites. The writer takes them through `knw_fiss_visits(ev, s2)` and checks that every GR fish is kept (`grayling_workbook_use.R`, the `stop("knw_fiss_visits() did not keep ...")`).
2. "those that fall in `gr_use.csv`'s population": FAILS, read by the code's definition. `gr_use.csv`'s population is `.tune_base()` plus `.tune_population()` (`R/tune_run.R:297-321`; `data-raw/grayling_use.R` header, POPULATION). It requires a fished area of 10 to 10,000 m2 (`!is.na(area_m2) & area_m2 >= area_range[1] ...`) and a status other than `blocked`. The writer's population (`pop`) applies neither rule. Its own header says "Not blocked" never applies to a presence, and that the area range "applies to the 'with electrofishing effort' column only". `data/gr_use_workbook.csv` has `workbook_sites_ef_effort` = 0 in every row, and the funnel in `scripts/logs/habitat/20261204_grayling_workbook.txt` ends with `sites_ef_effort` 0. So none of the 10 sites meets `gr_use.csv`'s area rule. What the 10 do meet is that population's placement rules: on a link segment, in GR's range by group, on a stream-branch edge type, not in a river polygon, wetland or lake, and no natural barrier to GR downstream. Round 7's suggested fix carried that parenthetical; the committed fix dropped it.
3. The count behind it is 10: HOLDS. `workbook_sites` sums to 10 for each variable (gradient 2+1+4+0+1+1+0+1+0; channel_width 2+0+1+1+4+0+0+2; mad 1+2+3+0+3+1+0+0). This matches the funnel's last row (10 sites, 28 fish).
4. "by its classes": HOLDS. Both scripts source `data-raw/grayling_classes.R` on `segment_gradient`, `cw_deploy` and `mad_pick`. The writer stops when a class is missing from `gr_use.csv` (`stop("a class is missing from data/gr_use.csv")`) and when a variable's classes do not sum to the population.
5. "and beside its FDIS visits": HOLDS. `fdis_visits` and `fdis_gr_caught` are `gr_use.csv`'s `n_visits` and `n_detect` on its `gr_caught` rows.
6. "raw counts and no model": HOLDS. Only counts and two shares are written, with no fit.
7. "since `0250`'s grayling rows are presences without absences": HOLDS. `0250:287-288` drops a species with 0 caught. All 388 GR rows have `n_caught` >= 1 (min 1, max 200).
8. "`data-raw/grayling_workbook_use.R`, which reads the published build's database": HOLDS. It stops unless `knw_build_record()`'s `run_uid` is the single `link_run_uid` in `data/thresholds.csv`, and unless `knw_discharge_load()` is the ledger's `wet_loaded_build`. It also holds the evidence md5s to `thresholds.csv`.
9. "and logs the rest of the sites": HOLDS. The log carries all 388 sites: by method, by group, the placement and population funnel, edge types, the sites with no link segment, and the in-range river-polygon sites by MAD class.
10. "#281": HOLDS (the writer's header and the commit subjects).
11. List syntax: HOLDS. The parentheses balance, the entry ends "#281)," like its siblings, and it sits between `gr_use.csv` and `ch_rule_*` in the `data/` root list.
12. Public discipline: HOLDS. The entry names no host, home path, client, project or private repo.

## Findings

- **[medium]** CLAUDE.md:125-126 — "those that fall in `gr_use.csv`'s population" claims more than the code does. `gr_use.csv`'s population (`.tune_base()`/`.tune_population()`, R/tune_run.R:297-321) requires a fished area of 10 to 10,000 m2 and a status other than `blocked`. `data-raw/grayling_workbook_use.R` applies neither rule to workbook sites, by design (its header, CLASSES). No site in the file has a fished area: `workbook_sites_ef_effort` is 0 in every row of `data/gr_use_workbook.csv`. So by the code's definition none of the 10 sites falls in `gr_use.csv`'s population. A reader would take the 10 to be electrofished sites that meet the tuning's area rule. They are presences that pass that population's placement rules only. A possible fix: "those that pass `gr_use.csv`'s population's placement rules (on the stream branch, in GR's range, no natural barrier downstream)". This is round 7's parenthetical, which the fix left out.
  **Rule:** Writing for the Reader, "State each claim by the code's definition"; Code Check Conventions, "A proxy is not the property".
