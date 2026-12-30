# Review round 2b: the written claims (#131)

Read at commit 70fb84a3. Counts were recomputed from the tracked tables and from the published evidence tables (md5s equal to
`data/tune/WCT_rear_summary.csv`'s `evidence_md5`). No database, no `data-raw/` script, no test suite.

## Checklist read

- `code-check.md`: the prose under `## Mechanisms`, without table rows and with lines cut at 600 characters, from the start into
  "Restore the bug and prove the guard fires". The rest of that section and the mechanisms after it were read as headings only.
- `index`: the headings of the Python file, most of the R file and the last 48 (mostly `code-check.md`'s); the shell and spatial
  headings were not read. The diff under review is prose and comments.

## Findings

- **[severity: bug]** `research/westslope_cutthroat_rearing_tuned.md:12` — "The numbers below are the published ones and stay." They are not.
  The page was last rewritten on the 2026-10-24 run (#73, its own `Verified` line): 1,679 visits, 536 with cutthroat, 1,157 visits scored,
  225 close calls, and a pick of MAD ≥ 0.03 m³/s with gradient ≤ **30 %** (lines 38 to 76). The published run (`20261103_0838`, promoted
  2026-11-13) has 1,809 visits, 577 with cutthroat, 104 close calls and a limit of **25 %** (`data/tune/WCT_rear_summary.csv`,
  `data/thresholds.csv` row `WCT_rear_v1`), which are the figures `access_gate.md` calls published. A reader going from one page to the
  other meets two "published" cutthroat definitions. The paragraph's 589 is also counted on the published evidence, not on the run
  this page describes. Correction: "The numbers below are the 2026-10-24 run's. The published run has 1,809 visits, 577 with
  cutthroat, and picks MAD ≥ 0.03 m³/s, ≤ 25 %; the 589 is counted on its evidence." Not one of the sentences reworded in round 1;
  round 1b passed this paragraph with no finding.
  - **Rule:** One fact derived twice
- **[severity: fragile]** `data-raw/access_gate_tune.R:79` — "what a smoke pass stands for: the gate, the evidence (which fixes link's commit) and
  the scorer it was run on". The third part is the md5 of `R/tune_run.R` alone, which holds the population and the run. The scorer is
  `knw_tune_score()` in `R/tune_score.R`, and the smoke gates are `knw_tune_smoke()` in `R/tune_smoke.R`; neither is hashed. A changed
  scorer leaves the committed smoke files reading as passed, and the stop at line 136 says "on this gate, evidence and scorer".
  Correction: hash those two files as well (this makes the committed smoke files stale, so the smoke stage is rerun), or say
  "and `R/tune_run.R`" in both places. Written in the round 1 fixes.
  - **Rule:** A proxy is not the property
- **[severity: fragile]** `R/access_gate.R:26` (and `man/knw_access_gate.Rd`) — "judged at its own measure, no barrier would lie below it". Only the
  barrier at its foot would not; others can lie further down. Before the change, 27 cutthroat visits had no access and no barrier below
  their own measure (`checks.csv` at 4dc3853e), and 3 visits at a foot are let in now, against 79 cutthroat visits at a foot
  (`checks.csv`), so most of the 79 had another barrier below. Correction: "judged at its own measure, that barrier would not lie below
  it". This is text round 1 wrote for `access_measure`; if it is to be cut instead, end the sentence at "the ground's above it".
  - **Rule:** none
- **[severity: fragile]** `data-raw/access_gate_build.R:30-31` — "bcfishobs_fdis_match.csv, the published evidence (md5s in
  data/tune/WCT_rear_summary.csv)". The summary's `evidence_md5` holds three md5s, `visits_link`, `visits_species` and `walks`; the match
  table's is not among them. Since round 1 it is a constant in the script (line 95), equal to the run archive's
  (`data/archive_index.csv`). The list also leaves out `walks.csv`, which the script hashes and cannot run without (line 85). Correction:
  "EVIDENCE_DIR/{visits_link,visits_species,walks}.csv, the published evidence (md5s in data/tune/WCT_rear_summary.csv), and
  bcfishobs_fdis_match.csv (md5 below, the run archive's)".
  - **Rule:** One fact derived twice
- **[severity: fragile]** `data-raw/access_gate_tune.R:21-23` — the `INPUT` list names `wct_gate` and `totals` from the build and leaves out
  `build_run.csv`, which the script has read since round 1 and stops on (lines 64 and 74 to 78). Correction: `{wct_gate,totals,build_run}.csv`.
  - **Rule:** Documentation Staleness

## Checked and right, where a reader might doubt it

- The sentences round 1 reworded all hold, bar the `access_measure` one above:
  - The pick of 1.5 m and 30 %: out without the 16 visits, in today's six groups, and on splits 55 and 57. The flow floor with 30 %
    is a close call in all three gated readings.
  - 21 of 11,379 bull trout records. Access agreement: 1 of 8,962 for cutthroat, and at most 0.040 % for another species (pink).
  - 585 of 589, recounted from the record match table. 26 of the 589 are above barriers `link` keeps shut; of the 563 above opened
    ones, 562 have a record.
  - Which species it matters most for, the two limits, "toward", the probe's note, NEWS's gate sentence and the README row.
- The 16 visits left out: 13 with fish; KOTL 10, KETL 3, DUNC 2, ELKR 1. DUNC has two catches with them and none without.
- Seven definitions are close calls in all four readings, at 4, 13 and 25 %.
- "Better on none of the five splits": fold 4 picks `default` itself and ties, so none is better.
- The 11 cutthroat visits left out all sit 0 to 5 m below their segment's start. Of the other species' left-out rearing visits, 3 bull
  trout, 1 coho and 2 chinook do not sit at a segment's start, which the "8 or fewer" sentence covers.
- The day rule and the whole-survey rule give the same `keep` on all 8,962 cutthroat rows of `wct_gate.csv`.
- The six reading rules are word for word as committed before the tables (720f1774).

Not settled from tracked files:

- `CLAUDE.md`, "an exact join finds 1 cutthroat lift in 50": it rests on the planning probe's 100 of 5,316 in `findings.md`.
- `data-raw/access_gate_build.R:217`, "7 million barriers".
- The 589 as a count for the run `westslope_cutthroat_rearing_tuned.md` describes (first finding).

## How much was listed and judged

Every sentence, table row, heading and code comment was numbered by script (282). Short list items count as one with the text they open.

| text | listed and judged | right | wrong | not settled |
|---|---:|---:|---:|---:|
| `research/access_gate.md` | 154 | 154 | 0 | 0 |
| `NEWS.md`, development version | 7 | 7 | 0 | 0 |
| `research/README.md`, the row | 1 | 1 | 0 | 0 |
| `research/westslope_cutthroat_rearing_tuned.md`, the paragraph | 3 | 1 | 1 | 1 |
| `CLAUDE.md`, two passages | 6 | 5 | 0 | 1 |
| `R/access_gate.R`, roxygen and comments | 32 | 31 | 1 | 0 |
| `R/link_lifts.R`, roxygen | 16 | 16 | 0 | 0 |
| `data-raw/access_gate_build.R`, header and comments | 42 | 40 | 1 | 1 |
| `data-raw/access_gate_tune.R`, header and comments | 21 | 19 | 2 | 0 |
| **all** | **282** | **274** | **5** | **3** |
