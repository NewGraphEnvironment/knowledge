# Task: research/modelled_discharge.md: re-verify against what it describes (#554)

`research/modelled_discharge.md` says which modelled flow to use. It was last verified on 2026-10-27 (older sections
2026-10-07), and its first section describes a flow build of wet that has since been replaced. Re-read every statement
against wet's current release and published build and link's current bundles, and revise it in place, so each figure
says which build it is on and the header carries a current `**Verified:**` date.

## Decided at the gate

No decision here is the owner's: the change is to one research file and its index row. Decided by this session while
planning (mechanism):

- Each figure names the build or release it was read on. No sentence says what a database holds as a lasting fact.
- **No request goes to PCIC's `/hydromosaic` or `/data/` paths**, which its robots.txt disallows (wet's
  `research/pcic_hydrology.md`, "Access and robots.txt"). Statements that rest on the API probes and the Houston gauge
  check keep their own date and are said to be not re-run.
- **Read wet and link by ref, never from the files on disk** (review: both checkouts were hundreds of commits behind,
  and wet's bundles on disk are the build before the live one). Pin one wet ref (`v0.17.3` or newer) and one link release
  tag, read every file with `git show <ref>:<path>`, and name the refs in `findings.md`.
- wet's figures are read from its tracked reports, research files, article and published manifest at that ref. A figure
  wet does not print is computed from its bundles (`inst/vignette-data/`, piped from `git show`; they open with
  `unserialize(memDecompress(raw, "unknown"))`), only after `provenance$published$built` reads the live manifest's
  `built`. The commands go in `findings.md`. Re-read the manifest's `built` just before the last commit.
- No reload, rerun or retune: the database reload is #348's (#541's low-flow flag
  rerun is done: `research/segment_low_flow.md` is on the 2026-12-27 build).

## Phase 1: measure every claim

Record in `findings.md` a table with one row per **factual sentence** the file makes, causal and qualitative ones
included: the claim, `repo@ref:path:line` of the source read now, the build it is on, and `holds` / `changed (new value)` /
`not re-run (keeps its date)`. No `holds` without a line reference, and `not re-run` only after wet's research files were
searched and nothing there contradicts the claim. Do not take the issue's list as the list: walk the file line by line. Starting facts and places to read are in `findings.md`, "Read at planning".

- [x] Walk the file and fill the claim table, from wet's `research/discharge_publish.md`, `monthly_error.md`,
      `water_balance_method.md`, `data/checks/segment_output_20260717.txt`, `pcic_routed_compare_20260717.txt`,
      `gauge_monthly_compare_20260717.txt`, `wb_validation_20260717.txt` and the live manifest
- [x] The older sections against wet's `research/pcic_hydrology.md`, `pcic_channel_scale.md` and `fwapg_mad_method.md`.
      Known to contradict: "It is not the FWA" (PCIC wrote that the network is based on the FWA; a segment still carries
      no FWA key), water temperature and CMIP6 "not checked" (wet has checked both), "8 CMIP6 models, 51 series" (coast
      outlets only; 9 GCMs elsewhere), the subid prefix "not confirmed", and `discharge.sh` as written now saving a
      redirect page
- [x] "Weakest" items, each with its metric: under 100 km² and headwaters hold on annual error; lake outlets do not (22.4 %
      against 27.8 % in `wb_validation_20260717.txt`; they are weak on monthly NSE only)
- [x] **Buck Creek (08EE013): the flattened peak still holds, though the issue calls it the old method.** Measured at
      review on the live bundle: held out, the balance's highest month is 0.48 of the gauge's (49.8 mm in June against
      104.1 mm in May), so keep the sentence. Keep apart the held-out score (what an ungauged creek gets) and the
      published segment value at a calibration gauge (which borrows its own shares and is not flattened like this)
- [x] Balance in low winter where routed does not reach: January to March at the 19 Liard (10A–10C) gauges, held out,
      naming the statistic. At review the median per-gauge error was −0.7 to −2.2 % and the summed runoff depth −11 to −13 % (summed flow −3 to −5 %): print
      the median (wet's statistic) and say the other. Routed is absent at 25 gauges, not only the Liard's
- [x] The window comparison: rebuild the chinook timing-window table at 08EE013 and 08EE003 as the code of wet's
      `vignettes/segment-discharge.Rmd` does, for "within 5 % except fry migration, up to 27 % off" and "both sources miss
      by more". Give both bases (from months and from days), labelled as published values at calibration gauges, not
      held-out scores. The review's rough recomputation had the balance only +10 % at 08EE013 in fry migration from months,
      so "both sources miss by more" may not hold
- [x] The dry-year departures, from wet's `data/checks/station_departure_report.txt` (`ch_spawning_example`, 2023–2026,
      both gauges), not `research/station_flow_departure.md`: window means 58.5 to 81.5 % below normal (58–82 holds), 7-day
      minima 51.6 to 86.4 % below (the file's 51–88 is wrong). 2025 and 2026 are wholly provisional, and 08EE003's normal
      has 18 years; say both
- [x] link at its current release tag: which bundles read wet's flow, inherited through `extends` included
      (`default_tuned_review` through `default_tuned_parent`), and which read fwapg's table; whether fresh reads either; and
      each bundle's method table and rules. `default` sizes all 188 groups by channel width, so do not say or imply that
      flow decides its habitat flags unless its rules show it
- [x] fwapg: what commit `8af59a4` changed in `extras/discharge` since `fbcb0a3`, and recount the order-5+ and order-8+
      `mad` lines on a local database (read-only), or keep the 2026-10-27 count with its date
- [x] This repo's readers of wet's flow (the walks, the window walk, `data-raw/segment_low_flow_flag.R`, the functions
      the file names), and the flow build the published thresholds and grades were made on
      (`data/tune/*_grades_record.csv`); the low-flow flags are on the 2026-12-27 build
- [x] The files that cite this one for a figure (`planning/backlog.md`, entry 99): `discharge_resolution.md`,
      `chinook_stream_size.md`, `chinook_window_flow.md`, `ip_models.md`, `habitat_thresholds_tuned.md`,
      `flow_requirements.md`. Edit one only if its figure moved

## Phase 2: revise the first section ("Use this")

- [x] "Which build": the live build of 2026-12-27 (wet `79ce4296`), and the 2026-10-24 build (wet `b4bbc50`) the
      published thresholds and grades were made on, which wet no longer publishes; drop what the database holds. Keep
      the advice to read the table comment or `discharge.wet_load` before comparing runs
- [x] The published layout (parts, datasets, columns with `area_source`), the two sources (the balance's monthly shares
      from the five most similar gauges, its zone adjustment blended across zone lines, its flow on segments measured
      further down their river), `pick` and its counts. The 0.20 cut is against the balance **at the watershed's outlet**
- [x] **Routed flow is not yet at the segment**: on the 53,833 segments measured further down their river the routed rows
      are unadjusted, the pick on 33,314 of them, and wet's open work can move the routed figures again (`planning/backlog.md`
      entry 99 requires the file to say so; source the manifest's `pcic_routed` description and `segment_output`)
- [x] "How good it is": annual and monthly scores and where each source is weak, each naming the fit it is on and its
      metric. Also: the balance median at 290 is 17.9, not 18.0; the "on matching periods" 11.5 / 15.8 % are now 12.4 /
      17.3 %, and the 1951–2012 comparison is kept only as dated history; the line saying monthly bias by region and season is
      still an open wet issue is out of date: it is measured, in wet's `monthly_error.md`
- [x] Windows, daily flow and dry years: day-of-year means are published for both sources; a mean day gives no dry
      year's 7-day minimum
- [x] "Who reads it": link's bundles by name, and this repo's readers

## Phase 3: the older sections, the header and the index

- [x] "Where the flows come from", fwapg and hydromosaic: correct what has moved (the last section's "still what link
      and fresh read", the Houston section's gauge counts), and date what was not re-run
- [x] "Terms": read against wet's "Terms" in `research/pcic_hydrology.md` (verified 2026-11-25), which finds that PCIC's
      data portal pages do state terms
- [x] `beehive.pacificclimate.org` disallows **everything** in robots.txt (wet's record): say so, move the portal link to
      `services.pacificclimate.org/chyp`, keep the probe commands only as the dated record of what was run (not as the way to
      pull outlets), and point to wet's "Access and robots.txt" for reading
- [x] Header: a new `**Verified:**` date first on its line, what was and was not re-read, #554 and #541 in Issues,
      "Produced by" naming the releases, reports and build
- [x] The `research/README.md` row says what the file covers today
- [x] The research-file check reads the file OK (under 3,000 prose words); `data-raw/public_sweep.py` `tree` and
      `commits` modes are clean

## Validation

- [ ] Tests pass
- [ ] `/code-check` clean (each commit, or once over the branch with `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

**Proof.** No code changes, so the test is the claim table: every factual sentence in the revised file has a row in it
naming `repo@ref:path:line` and the build. The review reads the file against that table and the sources, not against the
old text. The research-file check flags only length, issue-headed sections and age, so its OK and the public sweep (Phase 3's
last box) say nothing about whether a sentence is true.
