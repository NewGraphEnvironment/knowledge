# Task: Stream inventory sample-site and FISS workbook gradients against link's segment gradient (#317)

Member 2 of the gradient track (#70). Started as `/planning-init 70`; the umbrella's next member was the FISS
workbooks, and exploring them turned the piece into this one (filed as #317 after the gate).

#70 is the `track:gradient` umbrella. Member 1 (#235, PSCIS crossings) is closed. Member 2 was "FISS workbook site
gradients against link's", unblocked since #34 closed on 2026-11-20. Exploring it showed the workbooks are thin:
5 harvested groups, 353 sites with a gradient, from 25 reports. The BC Data Catalogue's **Stream Inventory Sample
Sites** layer (`WHSE_FISH.FISS_STREAM_SAMPLE_SITES_SP`, Open Government Licence – BC; not loaded in either database)
is much bigger:

- 53,550 sites carry `GRADIENT` (−1 to 130). 43,955 also carry `SURVEYED_LENGTH`. They come from 811 reports, mostly
  surveyed 1995–2005.
- 17,385 are the same surveys as FDIS visits (same date, within 100 m), and their gradients match FDIS's (rank 0.97).
  #121 already covered them.
- **36,165 are not FDIS visits**, twice #121's population.
- FDIS's measured gradients stop around 2005. The 353 workbook sites (2006–2021) are the only recent slice, and FDIS
  holds no gradient even at the 165 of them that are FDIS surveys.

So this member compares the layer's sites with link's published gradient as #235 compared PSCIS crossings, and sets
the workbook sites beside them as the 2006–2021 slice.

## Decided at the gate

- **Source** (Al, 2026-12-01, after two rounds of options): the layer is the main population, with the workbook sites
  beside it, averages only (`0220` stays unchanged; its four separate readings are not read).
- **This member gets its own issue.** It is filed after approval, carrying this plan, and #70's Members row 2 points at
  it. The branch, the claim and the PWF are that issue's. #70's step 1 text is revised to name the layer.
- **A province-wide FISS workbook harvest** goes into #70's Members table as a row to file when reached. It is the
  only route to more post-2005 field gradients, and it waits on nothing.
- **Mechanism, decided here:**
  - Placement reuses FDIS's (#91) as `scripts/0230-fdis-load.R` runs it: `fresh::frs_point_snap()` nearest, then
    hinted by the layer's 1:50k `NEW_WATERSHED_CODE` through `fwa_streams_20k_50k`, then `knw_fdis_place()` at
    0230's limits (200 m, 500 m). The layer's sites are the same kind of site card as FDIS's, and they carry the
    same code. The snap block is copied into the script, citing 0230, not refactored out of 0230: a refactor would
    touch the published build's loader. Workbook sites carry no 1:50k code, so they are snapped nearest only and
    count as unconfirmed.
  - No new package function. The script calls `knw_link_place()`, `knw_parent_read()`, `knw_link_walks()`,
    `knw_gradient_agree()`, `knw_gradient_flips()`, `knw_build_record()` and `knw_db_latency_check()`, with
    #235's both-sides reading at a segment break.
  - The database steps run on the database's host, which holds the published builds; probed 2026-12-01:
    `fwa_streams_20k_50k` and `fresh_default.streams_parent` present, fresh 0.57.0, link 0.78.1 and bcdata installed.
- **Rules set before the run:**
  - Values: drop `GRADIENT` < 0 or > 100 (FDIS's sentinel rule); keep 0 as a zero pair.
  - One row per `STREAM_SAMPLE_SITE_ID`.
  - Same survey as an FDIS visit means the same date and within 100 m. Workbook against layer uses the same test.
  - A stratum under 30 pairs prints its count only.
  - Main comparison: the not-in-FDIS sites on the tuning's stream branch (`knw_tune_run()`'s `edge_stream`, no river,
    lake, wetland or manmade polygon; FDIS's fished-area filter does not apply, as for PSCIS).

## Phase 0: File the member (after approval, before the branch)

- [x] File the issue (#317) "Stream inventory sample-site and FISS workbook gradients against link's segment gradient"
      (`track:gradient`), its body holding this plan's Context, Decided and phases
- [x] Edit #70's body: Members row 2 to the new issue, a new row for the province-wide workbook harvest (to file when
      reached), and step 1's text naming the layer beside FDIS, PSCIS and the workbooks
- [x] Branch, claim and PWF on the new issue (planning-init steps 2–10 on it)

## Phase 1: What the layer's gradient is, and reading it

- [x] Read the catalogue record (description, fields, licence) and the RISC *Site Card Field Guide* on gradient and
      surveyed length. Record what `GRADIENT` and `SURVEYED_LENGTH` are, and how a site is located on the card, in
      findings, with page references
- [x] `inst/NOTICE.md`: a row for the layer under its OGL-BC terms (the tracked log carries aggregates from it)
- [x] `data-raw/sample_site_gradient_check.R` header (WHY, INPUT, OUTPUT, RUN, as `pscis_gradient_check.R`) and its
      read: bcdata `GRADIENT` not null, held to the server's own count (the WFS 10,000 cap), numerics coerced
      (bcdata types an all-missing column as character), cached in ignored `data/sample_site_gradient/` with the
      fetch date, plus a `.gitignore` line if `data/` does not already ignore it

## Phase 2: Placement on link's published segments (script, run on the database's host)

- [x] Funnel from every layer row: kept values, placeable UTM, same survey as FDIS (flagged), placed, stream branch
- [x] Snap as 0230 does (above); confirmed share and snap distance by class; workbook sites matched against the layer
      and FDIS, with the unmatched ones kept as the slice
- [x] `knw_link_place()` on `fresh_default`: the segment the site's point starts in (−1 to 5 m above it, else the one
      containing it), its minimal parent (`knw_parent_read()`, refused unless it names the published minimal run), the
      direct minimal placement and the Atlas line; both schemas' runs held by `knw_build_record()`. Corrected after
      Phase 1 and the plan review: the card puts the site's UTM at its downstream end and the site runs upstream, so
      the segment below a break is not the site's (#235 read both sides because a crossing sits at the break); a site
      starting a segment is a stratum instead
- [x] Distance above a 1 and 3 m³/s river by `knw_link_walks()` on `pick` (new walks enter the shared cache)

## Phase 3: Agreement and flips, to the log

- [x] `knw_gradient_agree()` against the published reading (above, below), the full segment and the Atlas line: the
      not-in-FDIS sites, all layer sites, the FDIS same-survey sites against FDIS's own value (the layer/FDIS check),
      and the workbook slice
- [x] Strata: gradient class, stream order, surveyed length class (does a longer site agree better?), distance above a
      river, break class (does the site start a segment?), placement confirmed or not, and survey era
- [x] `knw_gradient_flips()` at each published limit over the key's groups (`data/thresholds_groups.csv`) and ladder,
      access read on the segment (`access_<sp> > 0`)
- [x] Log `scripts/logs/habitat/<yyyymmdd>_sample_site_gradient_check.txt` (aggregates only); the per-site table goes
      to the ignored `data/sample_site_gradient/`
- [x] Run on the database's host and copy the log back

## Phase 4: Write-up

- [x] `research/field_gradient.md`: a section on the sample sites and the workbook slice, opening with a plain-language
      walk and a before/after table, then caveats, then the specification; revise the header line (Verified, Issues,
      Produced by, Status) and the opening paragraph's count of field checks
- [x] `research/README.md` row; one cross-reference line in `research/fdis_export.md`'s gradient section; #70's body
      Status
- [x] Check every number in the prose against the log (`every`, `each` and `between` checked against the evidence)

## Validation

- [x] Tests pass (`devtools::test()`; no package code changes, so no new tests)
- [ ] `/code-check branch` clean
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive`, then `/gh-pr-push`

How each change is proved:

- The log reproduces this exploration's numbers: 53,550 rows with a gradient, about 17,400 same-survey sites matching
  FDIS at rank about 0.97, and 353 workbook sites.
- Five sites hand-checked from the per-site table against the layer and the database.
- A second run on the database's host gives the same log apart from its timestamps and timings.
- Every number in the research prose is traced to a log line.

## Open decisions

- The write-up no longer sets repeat field readings beside the model: two rewordings of that comparison each failed
  review (round 2, then round 3 found its populations still differ). The repeats stay in the log; a caveat giving them
  was cut too after round 4 found its population claims unmeasured. Whether to compare them with the model on one population (placed, stream-branch repeat pairs) is
  the owner's call; round 3's probe found the model ahead in every gap class but one there.
