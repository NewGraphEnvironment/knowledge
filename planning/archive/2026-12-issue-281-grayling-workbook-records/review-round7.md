## Checklist read

From the index: "Code Check Conventions" (Mechanisms: "A proxy is not the property", "A guard's scope, escape hatches, and remedies"; "Documentation Staleness"); "Writing for the Reader" ("A number says what it is of, in the sentence that carries it", "State each claim by the code's definition"); CLAUDE.md "One discipline: everything here is public"; agent-operations §3 "Documents that share an ancestor corroborate nothing" (the `every`/`each`/`all` quantifier check). Diff read from git (`git show HEAD -- CLAUDE.md`).

## Findings

- **[medium]** CLAUDE.md:125-127 — The entry says `gr_use_workbook.csv` holds "the FISS workbook grayling sites `0250` keeps as a presence species, by the same classes". The file holds only the sites in `gr_use.csv`'s population. `data-raw/grayling_workbook_use.R` classes `pop`, the end of its funnel: placed on a link segment, in GR's range, on a stream-branch edge type, not in a river polygon, wetland or lake, and no natural barrier downstream. Each variable's `workbook_sites` in `data/gr_use_workbook.csv` sums to 10. `0250` keeps 388 workbook grayling sites (`data/fiss_evidence.csv`, `species_group` GR; the funnel in `scripts/logs/habitat/20261204_grayling_workbook.txt`, line 56; research/grayling_habitat.md's funnel table). A reader of the entry would take the table to cover all 388 sites, or the 315 on a segment, when it covers the 10 stream-branch sites. Every other claim in the entry checks out:
  - GR is kept as a presence species: `0250`'s `presence_species <- "GR"`.
  - The classes are the same: both scripts source `data-raw/grayling_classes.R`, and the writer stops on a class missing from `gr_use.csv`.
  - The FDIS counts sit beside the workbook counts: `fdis_visits` and `fdis_gr_caught` come from `gr_use.csv`'s `gr_caught` rows.
  - The counts are raw, with no model: only counts and shares are written.
  - The script needs the published build's database: it refuses a schema from another run, or another flow load.
  - "Presences without absences" is said of the sites `0250` keeps, not of the workbooks. All 388 GR rows have `n_caught` > 0, which is consistent with that.
  - The entry fits the list's syntax.
  - It names no host, path, client or private repo.

  A possible fix: "(the FISS workbook grayling sites `0250` keeps as a presence species that fall in `gr_use.csv`'s population (stream branch, in range, no barrier downstream), by the same classes, …".
  **Rule:** Writing for the Reader, "State each claim by the code's definition" (also "A number says what it is of, in the sentence that carries it").
