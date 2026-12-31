## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all 14 H3s under `## Mechanisms` (table rows skipped) and "Documentation Staleness". 24 headings not read.
- `code-check-spatial.md`: "A name is not a key: `GNIS_NAME` matches features all over BC", "FWA `upstream_route_measure` misses the next segment's start", "FWA main flow is not edge type 1000 alone", "FWA lookup area follows watershed codes, so side channels get the river's", "A relation between FWA watershed codes is not a place". 98 not read.
- `code-check-shell.md`: "`git diff a..b` compares TIPS; a change on `a` shows up as the branch's", "A failed `git fetch` leaves the comparison you make next reading stale refs", "`curl -o` without `-L` saves the redirect page as the download". 76 not read.
- `code-check-r.md`: "`dbConnect(SQLite(), path)` CREATES the file, so a read has a write side effect", "Copy a live SQLite database with its `-wal`". 140 not read.
- index, diff and changed files read from file

## Findings

- **[severity: fragile]** research/modelled_discharge.md:42-44 (with 16 and 52-57) — the file drops the source's limit on side channels. It says only that a segment off its watershed's own line "keeps routed". wet's `discharge_publish.md` says side channels and connectors off their polygon's line are not adjusted: the balance there is another line's flow, and it is the default where routed PCIC has none. `segment_output_20260717.txt` says the routed rows on 72,242 off-line segments also use another line's area (their `runoff_mm` is NA for that reason). The file warns only about main-flow segments measured further down. A reader taking `pick` on a side channel would not know it can be the main river's flow, under either source.
  - **Rule:** code-check-spatial.md "FWA lookup area follows watershed codes, so side channels get the river's"

- **[severity: fragile]** research/modelled_discharge.md:82-83 — "It is an average year, so its lowest week is not a normal year's lowest week, and no dry year is in it." The last clause is false. A 1981-2010 day-of-year mean includes the dry years (1991 and 1992 among them, the ones this file cites at Houston). What is true is that no single dry year can be read from it. The previous version said "no single dry year is in them", and the rewrite dropped "single".
  - **Rule:** none

- **[severity: fragile]** research/modelled_discharge.md:142-143 — "A monthly version would change step 2 only ... carried through the same accumulation." Step 4 also turns annual millimetres into m³/s: `sql/discharge03_wsd.sql` at `88b5536` divides by 31536000000.0, the seconds in 365 days times 1000. Monthly millimetres carried through that unchanged give flows about 12 times too low. Step 4's conversion (and the table's `mad_*` columns) would have to change too. The sentence is carried over from the previous version.
  - **Rule:** none

- **[severity: fragile]** research/modelled_discharge.md:104 (with line 1, and the `modelled_discharge.md` row at research/README.md:27) — "Two older modelled-flow products sit under this", the title's "what it is built from", and the README's "what it is built from: fwapg's annual MAD from PCIC's gridded VIC-GL runoff (...), PCIC's Raven-routed hydromosaic flows" all present fwapg's annual table as an ingredient of wet's published flow. It is not one. The file's own "Two sources" list gives routed PCIC (hydromosaic) and wet's balance (climr precipitation less CGIAR evapotranspiration, gauge-fitted), neither of which uses fwapg's gridded accumulation. The README row also leaves out the balance from "what it is built from". A reader could conclude that wet's flow rests on fwapg's table, or that both sources are VIC-GL. The wording is carried over, but this revision re-verified the file and rewrote the row.
  - **Rule:** none

- **[severity: fragile]** research/modelled_discharge.md:93-95 (and 222-223) — "Who reads it" lists this repo as reading wet only, and the readers of fwapg's annual table as fresh and unset link bundles. This repo reads fwapg's table too: `scripts/0230-fdis-load.R:735` joins `mad_m3s` from `fwa_stream_networks_discharge`, and `scripts/0240-fdis-evidence.R:256` writes it into `fdis_sites`, which is published in `knowledge/fdis/v3`. Someone using that column would take it for the flow this section says the repo reads. The parameter-set scripts (`data-raw/parameter_sets_spawn_score.R:173`) read it as well.
  - **Rule:** none

Not checked: the local database count of `mad` lines in the fwapg section (no database used), and the values the header marks as not re-run (the PCIC API reads, the Houston model column, the February 2026 update quote). The robots.txt rules were compared with wet's record only. The Houston gauge column, month counts and September counts were recomputed from HYDAT and match. Searched the added lines for home paths, host names and private repository names: none found.
