Fieldwork-prep: harvest the past-reports corpus for a watershed group, make it searchable, farm the
priority tables out of those reports, and export a field layer.

Run per watershed group (`WSG_TARGET`), or across a whole project region. Proven on Peace
(PINE/PCEA/PARA) and Fraser (BOWR/MCGR/COTR/WILL/UFRA/TABR/FRAN/LCHL/NECR).

**Why-decisions live in each script's header block**, not here — they stale-check with the code.
This file is the run order and the wiring.

<br>

## Run order

```
0100  PSCIS pull per watershed group          WSG_TARGET=COTR
0110  GNIS name-collision QA (before any name search)
wf_report_harvest.js / wf_bowr_mcgr_harvest.js   harvest reports  -> <extent>__<reportId>.pdf
0153  file the reports to Zotero (main PDF + data files)  <- do not skip: fraser is built from the collections it files into and regions/fraser
0150  bring fraser up to date      ACTION=update STORE=fraser COLLECTIONS=<its build list, below>
wf_farm_priority.js                          farm priority/crossing tables out of the PDFs
0161  reconcile farmed rows -> PSCIS, stamp watershed_group_code
0162  spatialize -> rag_priorities.gpkg
0150  query the rag store            ACTION=query STORE=fraser QUERY="..."
0150  update a store in place     ACTION=update STORE=sturgeon COLLECTIONS=WEUFTSDC  (its whole build list; every action needs cred >= 0.13.0)
0150  check a store's items       ACTION=check STORE=sturgeon  (each document's recorded Zotero item against Zotero now)

data-raw/store_key_map.R  read fraser's documents from its item record, with each one's Zotero item, report id and
                          watershed group -> data/zotero_key_map.csv (after any build or update of fraser, before
                          0154, which refuses a store whose md5 is not the map's store_md5)
0154  content-tag the corpus (after the map)
0150  push the store         ACTION=push STORE=fraser CONFIRM=TRUE  <- after ANY local write

--- FISS .xls track (independent of the report/PDF flow above; opt-in) ---
0200  enumerate the data-only .xls submissions per group   WSG_TARGET=COTR  (required, no default)
0210  fetch them            FISS_FETCH=TRUE   <- deliberate; pulls dozens-to-hundreds
0220  parse -> normalize -> flag No-Fish-Captured -> GPKG + CSV clipped to the group; reconcile gate
      (also writes Step 2 life stage and Step 3 individual fish, raw, per group)
0225  every group's placeable no-fish sites -> data/nfc.gpkg, one polygon per group with its counts ->
      data/nfc_coverage.gpkg; stamped with the building commit (after 0220 on every group, committed; PG* database)

--- FDIS electrofishing export (province-wide, not per group) ---
0230  sync s3://fresh-bc/fdis/, QA, roll passes to site visits, place on FWA with fresh's snap and the 1:50k code
      (#91; fwapg database (PG* env vars), fresh >= 0.40.0; SNAP_LIMIT / SNAP_LIMIT_CODE override the limits)
      also keeps the passes: data/fdis/build/{passes,pass_catch}.rds, knw_fdis_passes() (#225), and the counts by
      age code: {catch_age,pass_catch_age}.rds, knw_fdis_age_catch() (#245). PLACE=FALSE writes only what precedes
      placement (catch, fish, passes, age tables) and stops, with no database: the remedy on a restored build, with
      HAULS=recorded for one from before #499. PLACE=KEEP with BUILD_DIR rebuilds the site table on the published placement
0240  size classes + CH / char evidence + summary vs thresholds -> data/fdis_*.csv; fdis_sites.csv, the passes
      as fdis_passes.csv / fdis_pass_catch.csv and the age tables as fdis_catch_age.csv / fdis_pass_catch_age.csv
      (data/fdis/derived, for 0299); ONLY=passes writes the pass and age CSVs alone

--- FISS individual fish -> size-class evidence (after 0220 on each group, and 0230) ---
0250  Step 3 fish + Step 2 counts, deduped against FDIS -> data/fiss_evidence.csv, and every site x species x method
      -> data/fiss_site_species.csv (data-raw/workbook_bcfishobs_class.R's input) (fwapg database (PG* env vars))

--- Life-history timing (independent; re-run only when the template's Gantt CSV changes) ---
0260  reshape the template's Gantt CSV -> data/life_history_timing.csv   (read with knw_timing_read())

--- One evidence build and one tuning run for every species (#57; needs link >= 0.78.1 for 0310 since #120, fresh, wet's flow,
    fresh_default province-wide, and the link repo at LINK_REPO) ---
0300  wait until link's run has settled in fresh_default (log_recompute ended for every group, churn
      unchanged over three polls, no active session) -> scripts/logs/habitat/<date>_link_settle.csv (released row).
      SCHEMA= watches another schema, its log <date>_link_settle-<schema>.csv; SETTLE_TAG= tags the log instead
      (<date>_link_settle-<tag>.csv: a fresh_default build compared before it is promoted, #145); POLL_MIN= (default
      10) the minutes between polls; every row names both (#120). The SHAs come from the log rows of the runs
      log_recompute names (#145)
0310  one evidence build: quality-passed FDIS visits x every species (catch, size classes, presence, blocked
      absence, DV pooling), placed on link's segments with every species' access and re-gated habitat flags,
      wet's flow by source, cw_deploy, regulated reach, natural barriers downstream per species, walks to
      rivers of 1-50 m3/s on each source (to the river's bank, counting every hop's gap, fresh's convention; #73),
      hydrologic zone, the bcfishobs match, link#349's access check, the
      workbook sites -> data/fdis/derived/{visits_link,visits_species,walks,bcfishobs_fdis_match,access_check,
      workbook_sites,workbook_species}.csv (+ ledger, and evidence_receipt.json, the build's receipt held to
      inst/receipt/evidence.yaml, #160; 4 socket workers). SCHEMA names link's schema (default
      fresh_default; knw_build_record() refuses one another run built); the visit walks are kept in knw.walk_cache
      from #91, so the first run walks them cold; knw_db_latency_check() at connect stops a run off the
      database's host (round trip over 20 ms) unless REMOTE=TRUE (#110). EVIDENCE_DIR=data/fdis/derived_<name>
      writes a build of another schema there, its ledger tagged <date>_evidence_build_ledger-<name>.csv, outside the
      name the default readers take; SETTLE=<settle log> names that schema's settle log (the gate stays its run_uid);
      PARENT=TRUE adds each visit's minimal parent (parent_gradient, parent_length_m, parent_straddle_m) from
      <SCHEMA>.streams_parent (link#444), held to SCHEMA's build and PARENT_MINIMAL's (default fresh_default_minimal)
      by knw_parent_read(); PARENT_DIR=<the directory holding link's parent_<wsg>.csv.gz> does the same from link#415's
      prototype for the four-group proof schemas; segment_fwa_gradient is the Atlas gradient of the line the visit's
      segment lies on (fwa_gradient is the visit's own line's); access_check.csv is per species x group; needs link
      >= 0.78.1 (#120)
0290  bt_use_visits.csv written from 0310 (BT's rows and the columns 0291-0293 read; no held-out columns)
0294  ch_mad_visits.csv written from 0310 (+ two database reads: ambiguous placement, barriers without USER_DEFINITE,
      on the evidence build's own schema, which its ledger names for the run in access_check.csv, #365; SCHEMA= where
      that schema was renamed, held to the run)
0296  ch_rule_visits.csv and ch_rule_walks.csv written from 0294 and 0310 (barrier_schema: the same schema)
0320  a smoke run on four gates first, for every key (#84; a failure scores nothing), then score every rule of each
      species x stage on held-out groups (the shared gradient ladder to 30 %, #68; link's default_tuned row as a
      candidate; the fit absorbs the group intercepts and holds the data-set and era terms under a normal prior,
      #83, #84), pick from link's width default and from its flow version (#80), fit the joint curve with the same
      prior, grade every segment of the species' groups, each accessible one at its own walked distance to the bank
      of the pick's river (#65, #73), each grade table recording its reference edges, river size, walk, flow build
      and curve prior (#72); a key whose curve is no better than no rule on held-out groups gets no grade (#73)
      -> data/tune/candidate/<run>/ (ignored; RUN= names it, a UTC stamp by default, and resumes it; + its log;
      #111). DEV=1: the main seed only, no grades, no database -> data/tune/dev/, ending in pick_report.csv, each
      key's pick beside the published one: the run to make after a change upstream (all keys 7.7 min on 14 workers).
      EVIDENCE_DIR scores the build 0310 wrote there, with its own ledger; DEV_DIR (with DEV=1) writes another
      directory under data/tune; each summary names its evidence_dir; GRADIENT=parent_gradient scores the minimal
      parent's gradient into grad_parent/ (never promoted); MIN_WSG= and FOLDS= (default 5 and 5) lower the floors
      for a test on a few groups, written in each summary and refused by 0335 (#120). SETUP=1
      GRADIENT=parent_gradient|segment_fwa_gradient is a setup (#120): a full candidate of its own on the parent's or
      the segment's Atlas line's gradient, graded on the same gradient, its grade records carrying grad-parent or
      grad-fwa; 0330 compares it on that gradient and promotion refuses it.
      SCHEMA names the run's schema, refused when its run is not the evidence's; scoring runs
      on any machine with the build, WORKERS=14; grading walks 500 segments per query and keeps every walk in
      knw.walk_cache, keyed on the flow load and the walk's md5 (#87): on the database's host a cold regrade of
      every key took 53.4 min and one key regraded with the walks cached 4.1 min, 2026-10-27; CLAUDE.md
      "Database access"; a grading run stops off the database's host unless REMOTE=TRUE, #110)
0322  #67's record: CH rearing alone on the ladder extended to 30 %, on the evidence build before #73 (the main
      run carries that ladder for every species since #68): the scores -> data/tune/grad_ext/; STAGE=compare
      sets CH_rear_v1's parts at 11, 13, 15 and 30 % beside default and beside CH_rear_v1 -> data/compare/grad_ext/
      (+ logs). Writes nothing 0325 or 0330 reads; not rerun
0325  thresholds table (the near-river pair in link's parameter names since link 0.67.0, the picks from both
      starts), the groups each rule was scored on, and the grade table as Parquet + manifest
      -> data/publish/{thresholds_v1,habitat_grade_v1}/, data/thresholds*.csv; refuses a grade graded on another
      flow build than the live one; PUBLISH=TRUE uploads to s3://fresh-bc/knowledge/{thresholds,habitat_grade}/v1/
      (public on upload). Every row names link's build by its tokens (link_tokens, from the grade records, #219).
      ONLY=thresholds builds and publishes the thresholds set alone from tracked files (each row held to its key's
      grade record, no grade table, no database), so it runs from any clean checkout
0326  the review map's grades (#302, #301): the published curves on link's tuned build of a few groups
      (SCHEMA=fresh_default_tuned_review, WSG=MORR,BULK,PINE,SETN,ELKR), on the published run's reference rates
      (data/tune/grade_reference.csv, data-raw/grade_reference.R), every segment with its grade or why it has none, and
      a key table saying each rule's status and what link draws of it -> data/publish/review_grade/; PUBLISH=TRUE
      replaces the private s3://fresh-bc/habitat/review_grade/. On the build's database host, with the curves restored
      (0336 PULL=TRUE). data-raw/review_grade_check.R: STAGE=known (the code on the published build),
      STAGE=published and STAGE=export (a run's set), whose passes PUBLISH=TRUE requires, and STAGE=readback after it
0330  link's current default (the configs at CONFIG_SHA, origin/main by default; link >= 0.67.0, whose near-river
      pair is walked on the scratch copy with fresh's walk) against the recommended rule on link's segments for
      every species x stage and group, under TUNED_AS (door by default; `tuned`) for the through-wetland lines and the
      pair, or with STRUCTURES=all under every structure the species has (#73: free | door | door_wetland; #112): km, graded km, km by grade class, change by
      reason, FDIS and bcfishobs checks, of a candidate (TUNE_DIR=data/tune/candidate/<run>, required) ->
      data/compare/candidate/<run>/ (ignored, #111), and one GeoPackage per species x stage for QGIS only when asked
      (its gpkg/, #81; GPKG=TRUE, default off since #173; STAGE=gpkg writes them afterwards from the saved segments, or
      with TUNE_DIR=data/tune from the promoted run's into data/compare/gpkg/) (+ log; SCHEMA as 0320; on the database's host, keys in turn, each key's groups split across
      WORKERS=6 connections, #87: every key 162.9 min with GPKG=FALSE, BT rearing alone 33.4, the GeoPackages
      14.0, 2026-10-26, under every structure; door alone drops 29 to 33 % of the worker minutes, #112; every STAGE stops off the database's host unless REMOTE=TRUE, #110). No maps.
      STAGE=floodplain: floodplain ha beside each rule's habitat in the catalog's groups, from the saved tables -> the
      run's floodplain.csv, each row naming its run, link commit and tuned rule (#173). Reads the evidence directory the run's summaries
      name (EVIDENCE_DIR overrides it, for a staged copy), refused unless its tables' md5s are the curves' (#120).
      Segments are read with the gradient the run's curves were fitted on: a setup's (0320 SETUP=1) is the parent's
      or the Atlas line's, for every rule and stage (#120)
0335  on Al's word: RUN=<run> moves a candidate into data/tune/ and data/compare/ (SPECIES= for some
      keys; refused unless the result is one build: evidence, link run, gradient, flow load, walk, link config; a
      setup, tuned on another gradient than the segment's own, is refused, #120), its
      logs into scripts/logs/habitat/, archiving what it replaced as candidate run replaced_<stamp>; then 0325
      (local), SCHEMA=... data-raw/vignette_chinook.R, vignette_method.R, vignette_bib.R (Zotero) and
      readme_figure.R. DRY=1 lists; BUNDLES=FALSE moves only. Pins and prose that quote the run are revised by hand
      (#111). Archives the promoted keys first (as 0336; bucket credentials), and refuses before moving if it cannot
0336  the archive (#119): a run's grade tables (zstd -3), records, curves and segments, and the evidence build they
      name, to s3://fresh-bc/archive/knowledge/ (private, versioned) -> rows of data/archive_index.csv (tracked).
      RUN=<run> for a candidate, TUNE_DIR/COMPARE_DIR/EVIDENCE_DIR/BUILD_DIR/SITES_DIR for a staged copy, DRY=1 lists.
      fdis_sites.csv comes from SITES_DIR (data/fdis/derived, where 0240 writes it) for a tagged EVIDENCE_DIR too,
      held to BUILD_DIR's sites.rds (#136); a staged BUILD_DIR refuses without SITES_DIR
      PULL=TRUE restores into a checkout's ignored data/ the run its records name, by version id, md5-checked
      (evidence with 0230's fish.rds from #214, curves, segments; GRADES=TRUE adds the grade tables), and the
      build's bcfishobs_fdis_match.csv and access_check.csv where it was archived with them (#365)
      EVIDENCE_ONLY=TRUE adds those two to a build already archived, with no grade table here (DRY=1 marks what is held)
0340  DFO's NuSEDS escapement records (#108): knw_nuseds_fetch() keeps each release of the All Areas zip in
      data/nuseds/<release>/ (ignored), knw_nuseds_records() reads it through crate (dfo/nuseds_all_areas) and adds
      evidence_kind -> nuseds_records.csv there, a row of data/nuseds_release.csv (tracked; a recorded release that
      arrives with other bytes stops it). PUBLISH=TRUE uploads knowledge/nuseds/<VERSION, v1>/ with its receipt and
      data/nuseds_README.md; a clean tree only. Logs: scripts/logs/nuseds/, tee'd to $TMPDIR and copied in after a
      run that succeeded, since a tee into a tracked log truncates it and the clean-tree check refuses (#230)

--- Frozen on the published v2 tables (0299 PULL=TRUE VERSION=v2): the one-species analyses #57 superseded ---
0291  BT use curve (#28)   0292  BT candidate weight   0293  BT spawner evidence (#33)
0295  CH detection by MAD class (#52)   0297  CH rule tuning (#54)   0298  CH rule beside default (#54)
      They read the v2 bt_use_visits / ch_mad_visits / ch_rule_* tables and are not run on v3's.

--- Publish the FDIS visit tables (after any of 0240, 0290, 0294, 0296 changes its table) ---
0299  data/fdis/derived/*.csv -> Parquet + manifest.json (+ receipt.json for v3, naming the evidence build by its
      evidence_receipt.json, #160, or, for the published build from before receipts, by the visit tables' md5s the
      grade records name, #365) in data/fdis/publish/ through knw_publish(); with PUBLISH=TRUE (clean
      tree) uploads them to s3://fresh-bc/knowledge/fdis/<VERSION>/ (default v3; v2 is the pre-#57 set) and
      data/fdis_README.md to s3://fresh-bc/fdis/README.md
      PULL=TRUE [VERSION=v2] writes data/fdis/derived/*.csv rewritten from the published Parquet (NO_SIGN=TRUE: no
      credentials); v3's evidence CSVs so written are not the bytes the grade records pin (0336 PULL=TRUE restores them)

--- Habitat literature (independent of the watershed-group flow) ---
0270  build the group's Fisheries/habitat_modelling collection   --dry-run first, then live
      (--collection temperature: Fisheries/temperature, from data/temperature_members.csv)
      (--collection flow: Fisheries/flow, from data/flow_members.csv and data/flow_additions.csv)
      (--parent <key> for a collection under another parent: --collection grayling --parent 9U54XAND is species/grayling)
      (--collection sturgeon --parent 9U54XAND: species/sturgeon, from data/sturgeon_members.csv and _additions.csv)
      (--collection westslope_cutthroat --parent 9U54XAND: species/westslope_cutthroat, from data/westslope_cutthroat_*.csv)
      (--collection bull_trout --parent 9U54XAND: species/bull_trout, from data/bull_trout_*.csv, #194)
      (--collection coho --parent 9U54XAND: species/coho, from data/coho_*.csv, #284)
      (--collection sockeye_kokanee --parent 9U54XAND: species/sockeye_kokanee, from data/sockeye_kokanee_*.csv, #304)
      (--collection statistics --parent top: the top-level statistics collection, from data/statistics_*.csv, #95)
      (--collection detection --parent LP4R4VYR: statistics/detection, from data/detection_*.csv, #216)
      (--collection passage_limits --parent ESNB4BQB: Fisheries/Fish Passage/passage_limits, from
       data/passage_limits_*.csv, #234; Fish Passage itself holds the culvert reports, which stay out of the store)
      (an additions row's `override` column, "title;creators" say, keeps the DOI but takes those fields from the
       row where CrossRef's are wrong against the title page, on a new item and patched onto an existing one;
       removing an override leaves the held value, #216)
0275  carry out data/zotero_attachment_verdicts.csv on the group's attachments   --dry-run first, then live
      (merge an item's report parts into one PDF, keep one copy, split a separate document to its own item, #126, #151)
0276  carry data/zotero_library_merges.csv out of the satellite and personal libraries into the group   --dry-run first, then live
      (copy each `merge` item, upload the files a `present` item's central copy lacks, file a central copy in a
       collection, #251, #313; --only naming the rows to run, since the retired groups' rows fail here; run where
       Zotero holds their libraries, then data-raw/zotero_library_triage.py once Zotero has synced)
      data-raw/zotero_duplicate_groups.py lists the central records that look like one work, and exits 1 on a group
      data/zotero_duplicate_groups.csv gives no verdict, or on a merge not carried out (--table reads another copy of
      the table; --detail prints titles, to the terminal only; #482, #521)
0150  ACTION=build STORE=habitat_modelling COLLECTIONS="U9ZCZ6RN,RXNFPBPH,VHWEK6RE,GELFSUTU,9U54XAND,SW2RXUJC,DQP29KU7,X29BX4U8,W4425VK5,545K8HP4,ZPUIT73I,RFMHD7P5"
      (habitat_modelling, chinook, bull_trout, grayling, species, temperature, wedzin_kwa_chinook, hydrology, the
      two salmon collections, coho (#284) and sockeye_kokanee (#304), by key)            then ACTION=push
0150  ACTION=build STORE=bull_trout_grayling COLLECTIONS="VHWEK6RE,GELFSUTU"               then ACTION=push
0150  ACTION=build STORE=bull_trout COLLECTIONS=VHWEK6RE                                   then ACTION=push
0150  ACTION=build STORE=sturgeon COLLECTIONS=WEUFTSDC                                     then ACTION=push
0150  ACTION=build STORE=westslope_cutthroat COLLECTIONS=TIDR3PNN                          then ACTION=push
0150  ACTION=build STORE=coho COLLECTIONS=ZPUIT73I                                         then ACTION=push
0150  ACTION=build STORE=sockeye_kokanee COLLECTIONS=RFMHD7P5                              then ACTION=push
0150  ACTION=build STORE=temperature COLLECTIONS=SW2RXUJC                                  then ACTION=push
0150  ACTION=build STORE=flow COLLECTIONS=FWTJDD8Z                                         then ACTION=push
0150  ACTION=build STORE=fish_passage COLLECTIONS=HJZKI75D                                then ACTION=push
      (passage_limits alone: where the access gradients come from and the leap and speed behind them, #234)
0150  ACTION=build STORE=pine COLLECTIONS=M4MDENDH                                       then ACTION=push
      (Fisheries/pine: the five reports the harvest store held, #375)
0150  ACTION=build STORE=peace COLLECTIONS=TU9SEDAI                                      then ACTION=push
      (Fisheries/peace: the items behind the documents the harvest store held, New Graph's five reports on their
       own items, the four whose repositories publish a PDF with that PDF, #376)
      (its 17 scans with no text layer, and the three such scans of habitat_modelling (two also in coho, one also in
       bull_trout_grayling), were OCRed with ocrmypdf --deskew and replaced in the group library by 0275 replace rows,
       #385 and #397, so those four stores hold them as text)
0150  ACTION=build STORE=fraser COLLECTIONS="XC9H2B6Q,KVAZMDU9,8PE924W9,TD384BBA,6MAEDJJK,9GE8WK2K,E8SC2MAW,JVPHQ8KK,UKKDUN7W,977GE58E"
      (regions/fraser and its nine extent collections, 0153's, by key, #374; then data-raw/store_key_map.R and
       0154)                                                                                  then ACTION=push
      (67 of its 68 scans with no text layer were OCRed and replaced in the group library by 0275 replace rows, #437; the
       68th, a vector map whose labels are strokes, is still skipped)
0150  ACTION=build STORE=statistics COLLECTIONS="LP4R4VYR,73PNRGJF,Z7JP8UN2,K2P7XGFG"         then ACTION=push
      (the statistics tree: statistics, detection, survey_design and model_selection, by key; McElreath 2020, BDA3,
      the detection, removal, eDNA, camera and diversity methods and the works their documentation cites (simulation
      studies, unmarked, circular densities, separation in logistic regression), #95, #216, #274; Wood's GAM book,
      the occupancy and hierarchical-modelling books and Seber 1982 join when a PDF is in hand)
      (after a library change, ACTION=update with the same COLLECTIONS brings a store up to date instead)
      (a rebuild over an existing local store needs OVERWRITE=TRUE; ACTION=push needs CONFIRM=TRUE to upload)
0280  verify data/literature_evidence.csv and data/ip_model_registry.csv against their PDFs, and the
      model_id link between them (gate; read with knw_literature_read() / knw_ip_read()), and the quotes in
      the research files QUOTED lists (ONLY=research LOG=<csv>: the research quotes alone)
```

## Report discovery — four axes

A report is reachable from more than one place; using only one axis misses reports.

1. **FISS `acat_report_url`** — the biggest source. `fiss_stream_sample_sites_sp`,
   `fiss_fish_obsrvtn_pnt_sp`, `fiss_obstacles_pnt_sp`, clipped to the watershed-group poly.
2. **Region-unique GNIS stream names** — run `0110` first; names repeat across BC.
3. **Thematic keyword phrases** — "fish passage \<group\>", "habitat confirmation \<name\>". Finds
   planning/priority reports the other axes structurally miss.
4. **`[PSCISnn]` project ids** — the `ecocat_url` on PSCIS assessments is often
   `advancedSearch.do?keywords=[PSCIS1180]`, not a `reportId`. Resolve it by fetching that search
   URL and reading the `viewReport.do?reportId=` out of the result. Low yield overall, but this is
   the only axis that reaches some reports (Hooft 2015 / EcoCat 50797 came in this way).

**Geo-filter every name/keyword hit** — EcoCat matches same-named streams province-wide.

<br>

## 0100-pscis-acat-reports.R
- Pulls the 4 PSCIS SVW layers (assessment / habitat confirmation / design proposal / remediation),
  spatially clipped to a watershed group (the raw layers carry no `watershed_group_code`)
- Emits `data/<wsg>/crossings.csv` (+ `reports.csv`, `pscis_<wsg>.gpkg`)
- `crossings.csv` is the reconciliation target for 0161 — `external_crossing_reference` is the key

## 0110-gnis-collision-check.R
- Counts how many watershed groups province-wide share each stream name
- Run BEFORE any name-based report search; "Boulder Creek" is in 12 groups

## wf_report_harvest.js / wf_bowr_mcgr_harvest.js
- `wf_peace_report_harvest.js` is the region-specific ancestor of `wf_report_harvest.js`, kept for the
  record; `wf_keyword_backfill.js` re-harvests by keyword for groups whose first pass ran thin
- Multi-agent harvest: geo-filtered EcoCat search + batched resolve/download/verify
- `wf_report_harvest.js` takes one group; `wf_bowr_mcgr_harvest.js` takes several at once
- Writes `<EXTENT>__<reportId>.pdf` into a harvest dir

## 0153-reports-to-zotero.py
- Files each harvested report into its watershed-group Zotero collection, **with its main report PDF and its data
  files attached**: every `xls xlsx xlsm zip csv doc docx` file and one PDF (a name saying report or final and not appendix, attach, map, plate, figure, photo or overview;
  else the first such PDF; else the first PDF; none when the report has no PDF). Every other document (the other PDFs,
  `.txt` files) is left out and listed in a new item's Extra with the EcoCat link (a re-file writes no Extra), and a
  chosen file over `MAX_MB` (25) is skipped at upload, the main report excepted. `--all-docs` attaches every document
  the report page lists as pdf, zip, xls, xlsx, xlsm, doc, docx, csv or txt (the size cap still holds, except to a leading
  PDF). In either mode a document EcoCat does not serve, or one under 512 bytes, is not attached.
- `python3 0153-reports-to-zotero.py --reports COTR:137,157` (the report ids a harvest names)
- Idempotent (#334): one listing of the collection (live children only, each with its `md5`) sorts each report, by
  its report id in either form the library uses (`EcoCat reportId: N`, `EcoCat reportId N; extent X`, `reportId=N`,
  read from parent items only), into four sets, printed per collection. **Filed** (one parent holding a live
  attachment with a stored file): skipped, partial reports included. **Re-file** (one parent holding no stored file):
  the documents are attached to that parent, no new item; its children are read again just before, so a document of a
  name already held is not attached twice, and a live empty attachment of a document's name is trashed once that
  document's file lands. **Ambiguous** (two or more parents): printed with their keys and skipped. **New** (no
  parent in two listings, so a parent a paged read missed gets no twin): a new item. `--dry-run` prints each set's count, the new report ids, and each re-file and ambiguous report with its parent keys,
  and writes nothing. Zotero dedups files by md5
- **`--top-up`** (#407) visits the other way round: the **filed** reports, which a normal run never revisits, so the data
  files a first run could not attach (before #399 an `.xlsx` href was read as `.xls`, a name EcoCat does not serve) reach a
  report already in the library. It needs no store: it reads every parent of each collection (`--codes` narrows,
  `--reports CODE:id` restricts to ids), reads each report's EcoCat page once (a pause between pages, one retry, one fetch
  per report id when two collections carry it), and attaches the data files the page lists (`select_docs()`'s, so
  `xls xlsx xlsm zip csv doc docx`) that the parent lacks, **never a PDF** (`--all-docs` is refused).
  A file is not attached when a live attachment with a stored file already carries its name (filename or title), when
  one holds its bytes under another name (`held-as-<name>`, from the md5), when the name has a **trashed copy** (an
  owner may have trashed it on purpose, or a failed upload did: counted and listed, never re-attached), or when a
  `bytes=0-0` Range probe says it is over `MAX_MB`, under 512 bytes or not served (`skip-<n>MB`, `tiny`, `dead`; the probe
  downloads nothing, so a dry run reads no file and a live pass never downloads an over-cap one). A live empty attachment
  of an attached file's name is trashed once the file lands. Reports left alone and printed: no stored file (a re-file),
  two parents (ambiguous), a parent carrying several report ids (a workbook could land on the wrong report) and ids
  `--reports` names that are not in the collection (new). `--dry-run` reads only and prints, per report, the missing
  names with their sizes, then the totals by extension, the files not attachable and why, the pages that failed or list
  nothing (with the `--reports` argument that re-runs only them) and the extensions the pages carry that `DOC_RE` does
  not read. A live pass's check is a second dry run whose missing set equals the live log's not-attached set, each file
  named; it is not "nothing missing". Logs: `scripts/logs/zotero/`
- A failed upload leaves no empty attachment (#286): `upload()`, which `0270`, `0275` and `0276` share, reads the
  attachment it created back after any failure, returns `uploaded` where the file landed and otherwise trashes it
  (`; attachment <key> trashed`, or `; TRASH-FAIL <key>`), never once a file has landed on it. Where a file may yet
  land it leaves the attachment: when that read fails (`UNREAD, left`), and when the authorization or the registration
  was sent and not refused with a 4xx (`UNSETTLED, left`). A later `0270` run clears one that stays empty beside a
  stored PDF of its name, and a later `0153` re-file of the report clears one of a document's name once that file lands;
  any other waits to be trashed by hand (`0275` and `0276` refuse an item holding one)
- The Web API key comes from `ZOTERO_API_KEY`, or when that is unset from the first non-blank line of the file
  `ZOTERO_API_KEY_FILE` names (#168); `0270` reads it through the same `api_key()`. Neither set: exits at once.
- **Never skip this step.** The harvest dir is in `/tmp`, and `fraser` is built from Zotero (`regions/fraser` and the
  nine extent collections this files into), so a harvested report reaches the store only once it is in Zotero. (Learned the hard way, before #374, when the harvest was ingested
  into the store directly — COTR/FRAN/LCHL/NECR were
  ingested in July 2026 and had to be re-downloaded from EcoCat to be filed.)
- A report filed here joins `fraser` at its next `0150 ACTION=update` with the store's whole build list (#374)

## 0154-corpus-tag.R
- Content-tags every document in the store from **table captions, headings and opening text** —
  not the title — and writes `data/corpus_tags.csv`
  (`file, watershed_group_code, report_id, n_table_captions, tags, origin_kind, n_priority_rows, farmed`;
  `file` is cred's `origin_id` in a cred-built store, where `origin_kind` is `cred`; in a harvest store `origin_kind` is
  read from the file name: `harvest`, `zotero-key` or `filename`)
- Regex over stored text, no LLM pass; runs in seconds
- Answers "what do we actually have?" without farming. Farming is expensive (~4M subagent tokens per
  ~120 reports) and most reports yield no priority rows, so tag first and farm deliberately
- Joins the farm outcome, which is what surfaces **table-dense reports that were never farmed** —
  the class of miss that a title-keyword triage produces (EcoCat `53762` ranks 28 salmon streams by
  10 sensitivity indices and was skipped as "narrative")
- Takes each document's reportId and watershed group from its row of `data/zotero_key_map.csv`, which
  `data-raw/store_key_map.R` writes from the store's item record, so it needs no Zotero, and a document named by its
  attachment is not read as un-farmed; it stops on a document the map lacks (#374)

## 0150-store.R — build / query / push through `cred`
- The ragnar stores live in `s3://fresh-bc/rag/` with a `log.json` provenance manifest;
  `.Rprofile` points `cred` at it. Pull: `Rscript -e 'cred::crd_store_connect("fraser", dir = "data/rag")'`
  (md5-verified against the manifest). Push: `ACTION=push STORE=fraser CONFIRM=TRUE Rscript scripts/0150-store.R`
- **Pull with a profile that can only read the stores**, by setting `AWS_PROFILE` on the command:
  `AWS_PROFILE=<read-only profile> Rscript -e 'cred::crd_store_connect("fraser", dir = "data/rag")'`, or
  `AWS_PROFILE=<read-only profile> ACTION=query STORE=fraser QUERY="beaver dam culvert" VERIFY=TRUE Rscript scripts/0150-store.R`
  (with no `QUERY` the store is pulled and the script then stops on the empty search). cred passes the profile to the AWS CLI
  as `--profile`, which outranks access keys set in the environment, so none need unsetting. Without it the pull runs as the
  default identity. A push needs an identity that can write.
- **Offline, once a store is local**, pass both `verify = FALSE` and `check_model = FALSE` to `crd_store_connect()`:
  `verify = FALSE` alone skips the bucket and still calls the store's embedding service
- `ACTION=update` takes the same `COLLECTIONS` as the store's build line and calls cred's `crd_store_update()`: PDFs new or
  changed since the build are ingested, documents whose source no longer resolves (trashed, replaced, taken out of the
  collection) are dropped, the rest are kept without re-reading. Give the whole build list, or the documents of the
  collections left out are dropped. It needs the store local (`ACTION=query VERIFY=TRUE` pulls it) and the store's
  embedder answering, refuses a store holding any document from outside Zotero storage (`storage/<key>/`), which never
  resolves and would be dropped: a harvest store, as `fraser` was until #374), and prints the document counts before and after and every document it dropped. The
  update writes the store into a fresh file, the size a fresh build would be, from cred 0.8.1
  (NewGraphEnvironment/cred#48; before it, #194's updates left 32 to 76 % of their blocks free and an updated store was
  rebuilt before its push). An update records each kept document's Zotero item but reads no page range for it, which
  a rebuild does. A rebuild re-reads every PDF, so it drops
  any the current reader finds no text in, which an update keeps (#194's dropped 1 and 10 image-only scans, #217).
  cred names those only in a warning R cuts at 1,000 characters, so `0150` prints a rebuild's whole dropped list, as
  it does an update's: read it before the push.
- **A `build` or `update` stops on a PDF whose file has not downloaded** (#440). Before cred reads anything, `0150`
  names every build-list PDF whose current file is not on this machine (attachment key, citation key, file), an older
  copy of a file replaced elsewhere included, and stops if Zotero expects any of them there: let it finish syncing, then
  run again. A stub left by a failed upload (no file hash,
  `syncState` 0 or 2) is named and passed, as is a linked file. `ALLOW_MISSING_FILES=TRUE` goes on without the rest
  (a machine set to download files only as needed). After a Web API write (`0153`, `0270`, `0275`) this does not cover a
  row that has not synced, or one synced before its upload finished (it passes as a stub), so check the new attachment
  keys themselves (#217). `ZOTERO_DIR=<dir>` reads
  another Zotero data directory than `~/Zotero`, for both the check and cred.
- **Push after every local write** (a rebuild or an update). The next verified
  connect replaces a local file whose md5 no longer matches the manifest with the bucket copy —
  an unpushed ingest is simply gone
- `COLLECTIONS` takes names or 8-character Zotero collection keys and resolves them **inside the NGE group
  library only** (`GROUP_ID=` for another group), skipping trashed collections. A name that occurs twice in
  the group (`hydrology`, `salmon`) is refused and its keys are printed; pass a key. A name that exists only
  in a personal library no longer resolves (it used to, and a name in both was refused).
- `ACTION=build STORE=<name> COLLECTIONS="<zotero collection>[,...]"` builds a store from the citation keys
  of the collections' items, each document named by its Zotero attachment path (`storage/<attachment key>/<file>`), with
  its parent item, library, attachment and version recorded beside it (#14), from the local `~/Zotero` (no API key;
  cred and `collection_keys()` read a consistent copy of the database with its `-wal`, so a build sees what Zotero has
  synced and not yet checkpointed, cred#45). It names every member it leaves out (no citation key, no live PDF, a
  standalone PDF no keyed item of the build holds), because cred is handed keys and never sees those members (#122). That naming carries no watershed group and no
  reportId; cred records each document's item instead, from which `data-raw/store_key_map.R` reads both for `fraser`
  (#374)
- The manifest records document/chunk counts, **embedding model + size**, bytes, md5 and the
  `head_sha` that produced it. A store built with a different embedding model is not comparable, so
  pull rather than rebuild. The `rag/` prefix stays **private permanently**: these stores accumulate
  unpublished reports, at-risk-species and culturally-important-site locations
- Semantic search is weak on proper nouns — for a specific creek name, grep the PDFs
- `ACTION=check STORE=<name>` runs cred's `crd_store_check()` on the local store: counts by status, then every document
  that is not `ok` (`changed`: the item was edited since the document was read; `attachment_gone`, `trashed`, `missing`;
  `no_library`: the recorded library is not in this Zotero, so nothing was compared; `not_recorded`: a store built
  before cred 0.13.0 and not since updated). After a rebuild, a pass is every row `ok`, with any `changed` row
  explained (#306)
- A push's dry run prints only the pushed store's manifest entry and the names of the others, and the push itself only
  the names (cred 0.9.0); `CONFIRM=TRUE` prints its dry run first, so each push log holds its own store's entry and
  names no other repository (#290)
- **A log to be committed is written by the script**: add `LOG=scripts/logs/rag/<yyyymmdd>_<name>.log` to any
  `ACTION`, and to `data-raw/store_key_map.R`. The script runs itself again with its output in a scratch file, writes
  that to `LOG` with the home directory as `~` and duckdb's tempdir notice dropped, and exits with the run's status. It
  refuses a `LOG` that exists, and writes none where a home or per-user temp path would survive, keeping the raw output
  and naming the line (#419). A log piped by hand is not sanitized; `tests/testthat/test-run_ledger.R` holds every log
  under `scripts/logs/rag/` from 20261016 to it
- **`0150` holds the PDF reader for a `build` or `update`** (#447). `ragnar` converts each PDF with the newest
  `markitdown`, and from 0.1.6 that runs the words of a two-column page together (measured 2026-12-15, 0.1.6 to 0.1.10:
  one paper read as 4,863 words for 10,790). Nothing reports it: the document count, the drops and `ACTION=check` all
  look right. With `UV_CONSTRAINT` unset, `0150` sets it to `scripts/uv_constraints.txt` and says so; the variable
  reaches `ragnar`'s worker processes, which a `py_require()` in the calling script does not. A value you set is left as
  it is, and the output says where no local file of it has a `markitdown` line. It stops where an entry of it,
  `http(s)` URLs aside, is not a file at that path (split on spaces only; no `~`, no `file:` URL), or, with it unset,
  where the checkout's path holds a space. A `query`, `check` or `push` reads no PDF. A build that calls `cred` another
  way needs `UV_CONSTRAINT="$PWD/scripts/uv_constraints.txt"` itself
- Replaced `0150`/`0151` (build), `0155` (query) and `0157` (sync) in September 2026; `cred` 0.3.0. Every action needs
  cred 0.13.0 and refuses an older one (the item record; the read with the `-wal`, 0.12.0; the push, 0.9.0; the
  compacting update, 0.8.1; a key resolved inside one library, 0.5.0)

## wf_farm_priority.js
- One agent per report PDF; lifts priority / crossing / habitat-reach tables into structured rows
- Rows carry the report's OWN crossing id (+ the PSCIS id when the report prints one)
- `kind` per target picks the extraction hint: crossing / recon / restoration / habitat / permit

## 0161-priority-farm-reconcile.R
- Reconciles farmed rows against the **union of all groups' crossings** and stamps the true
  `watershed_group_code` — a report tagged to one group often covers several
- `FARM_JSON=` accepts task `.output` files **or** workflow `journal.jsonl` (journals outlive outputs)
- Emits `data/priority_farmed_all.csv`

## 0162-priority-spatialize.R
- Writes `data/rag_priorities.gpkg` (tracked — a small deliverable):
  - `rag_priorities` — report-flagged **fish-passage crossing** standouts only
  - `rag_sites_all` — every placed site; filter by `table_source` for deactivation / riparian /
    habitat priorities
- `priority_rank` 1=high 2=moderate 3=low 4=ruled-out, NULL=no priority stated
- `coord_source` records provenance: `pscis` (surveyed) > `report-utm` (transcribed) >
  `stream-snap` / `stream-snap-parent` (approximate — placed on the named FWA stream)

## 0230 / 0240 — FDIS electrofishing export → size-class evidence

Province-wide, from the FDIS export the Province supplied (`s3://fresh-bc/fdis/`, published as received
with the Province's agreement; `research/fdis_export.md` documents it). Electrofishing only. Individual fish lengths, weights
and maturity, per-pass effort, measured channel width and gradient, and explicit zero catch
(`NFC`): none of it is in the public FISS layers.

- **Grain is the site visit**, not the pass: a visit's passes, of one method or several, fish one population. The passes are kept beside
  it (#225): one row per pass of a kept visit and one per pass and species code caught, for removal estimates
  and repeat-survey models (`knw_fdis_passes()`; `fdis_passes` and `fdis_pass_catch` in `knowledge/fdis/v3`).
- **A haul typed in once per species is one pass (#499):** `data/fdis_split_hauls.csv` (tracked, read group by group) names
  the rows, and `0230` joins them (`knw_fdis_hauls()`) before it sums a visit's passes, time and area.
  `data-raw/fdis_split_hauls.R` lists the groups, seeds the list where it is absent, and stops where the list and the
  export disagree. The published build and `knowledge/fdis/v3` came before it: `HAULS=recorded` loads the rows as they did.
- **A changed load without moving a visit:** `PLACE=KEEP` takes each visit's placement from the published build, held to its
  ledger, and writes to a build directory of its own. The corrected build, which the next retune reads:
  ```
  PULL=TRUE Rscript scripts/0336-archive.R
  HAULS=recorded PLACE=FALSE Rscript scripts/0230-fdis-load.R
  PLACE=KEEP BUILD_DIR=data/fdis/build_hauls Rscript scripts/0230-fdis-load.R
  BUILD_DIR=data/fdis/build_hauls SITES_DIR=data/fdis/derived_hauls Rscript scripts/0240-fdis-evidence.R
  Rscript data-raw/fdis_hauls_check.R
  ```
  The last holds it to the published build and logs what moved. `0310` takes the same `BUILD_DIR`, with an
  `EVIDENCE_DIR` of its own, and names it in its ledger.
- **Counts by age code (#245):** `counts.csv` records each count by age code and often by length range; the visit and
  pass tables sum over both, and `catch_age.rds` / `pass_catch_age.rds` keep the age split, the counted number per
  visit (pass), species and age code as recorded (`knw_fdis_age_catch()`; `fdis_catch_age` and `fdis_pass_catch_age`
  in `knowledge/fdis/v3`). `data/fdis_age_codes.csv` (tracked, hand-maintained, published as `fdis_age_codes`) reads
  each code as whole years, a range, a set, an open bound, a life stage, unreadable or unknown;
  `data-raw/fdis_age_codes.R` lists the codes weighted by fish and stops on one the table lacks, and `0230` refuses
  one too.
- **Abundance comes from `counts`**; `details` is a length subsample (87% of counted CH have no length).
- **Placement (#91):** `fresh::frs_point_snap()` (500 m radius), to the nearest stream and to each stream
  FDIS's own 1:50k watershed code names; `knw_fdis_place()` takes the nearest named stream in reach, else the
  nearest stream. A pick beyond its limit (one for a code-confirmed pick, one for the rest) and a code naming no
  stream in reach are flagged here and dropped by `knw_fdis_quality()` in `0310`.
- **CH gives rearing evidence only**; EF caught no adult CH. Char spawner evidence is maturity
  (SP/ST, or M in Aug–Oct), not length.
- Outputs: `data/fdis_evidence.csv`, `data/fdis_summary_ch_bt.csv`, `data/fdis_size_breaks.csv`,
  `data/fdis_maturity_check.csv` (tracked), and `fdis_sites.{csv,gpkg}` (about 19 and 16 MB, ignored) and
  `fdis_passes.csv` / `fdis_pass_catch.csv` and `fdis_catch_age.csv` / `fdis_pass_catch_age.csv` (ignored), which
  `0299` publishes as Parquet under `s3://fresh-bc/knowledge/fdis/<version>/` (the passes and age tables from v3).
- Checks on the built tables: `data-raw/fdis_downstream_end_check.R` (#23: where a bcfishobs record sits against
  its visit's fished span) and `data-raw/segment_flow_resolution_check.R` (#137: how far flow grows within a segment,
  against where records sit), each on the published build: `0336 PULL=TRUE` restores `sites.rds`, `fish.rds` and
  the visit tables, `HAULS=recorded PLACE=FALSE 0230` adds `catch.rds`, the passes and the age tables, which the archive does not
  hold, and `ONLY=passes 0240` writes the pass and age CSVs without rewriting the restored `fdis_sites.csv`.
- Logs: `scripts/logs/fdis/` (the flow check's in `scripts/logs/flow/`).

## 0200 / 0210 / 0220 — FISS `.xls` → No-Fish-Captured layer

A separate track from the report/PDF flow: the FISS layers link to **data-only `.xls` submissions**
(fish-collection permit data), not narrative reports. Those carry site-level effort and survey
comments — including the negative results ("electrofished 1200 m, caught nothing") that no standard
product gives you, and that should stop a crossing being prioritized on a reach already sampled
fishless. Run on five groups (PINE, COTR, UNTH, LNTH, UPCE; #5).

**Prerequisites**

- `WSG_TARGET=<code>` is **required** on all three (or `wsg_target` in an interactive session).
  There is no default: an unset variable used to run PINE silently and overwrite its outputs.
- LibreOffice: `soffice` on PATH (Homebrew puts it at `/opt/homebrew/bin/soffice`), or
  `SOFFICE_BIN=/path/to/soffice`. ~40% of legacy `.xls` fail readxl/libxls with *unsupported
  encryption*; `0210` converts those to `.xlsx` headless. Run groups **sequentially** — parallel
  headless conversions contend for one LibreOffice profile lock.
- Database: `0200` and `0220` connect to the database the `PG*` environment variables name. Point
  them at a bcfishpass database where one is available: its FISS snapshot was a superset of a plain
  fwapg load (measured 2026-09-04, 5 report ids across COTR/UNTH/UPCE existed only there), and `0200`
  says so when the database has no `bcfishpass` schema. `0220` needs only the group polygon. `0200`
  records the database name (`db_source` in `fiss_xls_reports.csv`) so a short manifest is
  explainable; rows written before 2026-10-16 say `tunnel` (a bcfishpass database) or `local_fwapg`
  (an fwapg load).
- R: `curl` (page fetch with explicit HTTP status), `readxl`, `janitor`, `rvest`, `xml2`, `sf`, `RPostgres`.

**What each step writes to `data/<wsg>/`**

- `0200` — `acat_report_url` on `fiss_fish_obsrvtn_pnt_sp` is a `viewReport.do?reportId=N` **page**,
  not a file; the `.xls` are attachments on it. Writes `fiss_xls_manifest.csv` (one row per
  attachment) and `fiss_xls_reports.csv` (one row per page: `page_status` ok / no_xls / http_403 …,
  `n_xls`, `db_source`). ACAT returns **403** for restricted reports (COTR 3 of 47, UPCE 1, PINE 2);
  that is recorded, not retried. A transport failure, 5xx, 408 or 429 is retried once and then
  **stops the run** and removes the manifest, so it can never be silently short.
- `0210` — **opt-in** (`FISS_FETCH=TRUE`). `fiss_xls_fetch_log.csv` carries `idx` + `xls_url` so it
  joins the manifest by key (`file_name` collides across attachments), one row per manifest URL,
  `status` ok / converted / unreadable / download_failed. Two dead links (HTTP 404 on ACAT's side)
  are the only failures across ~230 files.
- `0220` — the driver over the package's tested parser (#7): `knw_fiss_parse_step()` per workbook and step,
  `knw_fiss_nfc()` for the Step 2 roll-up, on fixtures in `inst/testdata/fiss/` (`data-raw/fiss_fixtures.R`). The
  column set is **passed config** (`wanted_cols`, from `knw_fiss_columns()`), not hardcoded. Header is auto-detected
  by anchoring on the `REFERENCE NUMBER` label row, because row 1 of the provincial template is a title banner: Step
  1 sits at row 31 in the V2.0 template (every banner from 2012 to 2022) and at 26 or 17 in the pre-2012 edition, and
  Steps 2 to 4 at 23, 18 and 20 (V2.0) or 6 (pre-2012). UTM zone is parsed as its leading
  digits (`"11U"` is common on North Thompson submissions and used to drop the site). NFC is taken
  from the sheet's own `No Fish Caught` value, or a zero-catch code from `data/fdis_species_codes.csv`
  (`NFC`, `ZZZ`) in the editions that record codes (`nfc_source = "submitted"`); a real zero count
  with recorded effort is `"derived"`. Blank counts are **not** treated as zero. Either way a site
  is NFC only if **no record there caught anything**: editions before 2016 record NFC per trap or
  pass, and a site with one empty trap beside a full one is `nfc_conflict`, not NFC. **`nfc = NA` means the
  site has no Step 2 record at all** (a location with no fish-collection rows), not FALSE. Fish seen and not caught
  are no catch (#403): `0220` passes `data/fiss_seen_rows.csv` (the rows a word search over the comments finds, bar those recorded by
  an observation method, each with its reading) to `knw_fiss_nfc()`, which also reads a row recorded by an observation method as seen. A site whose only fish
  were seen is NFC, with `nfc_source = "seen"` unless a no-fish entry was also made there ("submitted"), and `fish_seen`
  marks every site where fish were seen. `0220` refuses
  uncommitted changes to its script, the package code under `R/` (all of it: `load_all()` sources it), the codes table, the seen list and the group's fetch
  log, manifest and reports file (#402); commit parser work before running it. The GeoPackage's `last_change` is one
  fixed date (#449), so no commit moves it and a rerun that builds the same rows writes the same bytes on one
  sf/GDAL/SQLite build and one database. The date says nothing about which code built the file; git history does.
  Writes `fiss_xls_parse_log.csv` (one row per workbook × step, with a `status` naming why a step
  yielded nothing: no_sheet_match for tissue-data and summary workbooks, no_header, no_rows …,
  plus `header_row` and the edition `banner`), then the site tables, then `fiss_xls_reconcile.csv`.
  Template editions name columns differently (`species_code`/`species`, `method`/`sampling_method`,
  `haul_or_pass`/`haul_number_pass_number`, `date_yyyy_mm_day`/`survey_date`); `knw_fiss_columns()$variants`
  folds them to one name. Step 4's `average_gradient_percent` is written in percent: the template's cell is
  percent-formatted and stores 2.5 % as 0.025, so `0220` takes each site's value × 100, rounded to 4 decimals of a
  percent, and a site value above 1 or below 0, which cannot be such a fraction, fails the reconcile before any site
  table is written (`site_gradient_raw_outside_0_1`; #34, #248). Step 3 (Individual Fish Data) is written raw to `fiss_step3_fish_<wsg>.csv`, and
  a per-fish sheet filed under a Step 2 name is read as Step 3 (`fish_layout` in the parse log).
  The reconciliation is a **gate**: manifest ↔ reports ↔ fetch log ↔ parse log are checked before
  any site table is written and site counts after; any failed check exits non-zero.

**Results (inside-group layer; 2026-09-04/05)**

| | PINE | COTR | UNTH | LNTH | UPCE |
|---|---|---|---|---|---|
| report pages / with `.xls` | 78 / 69 | 47 / 30 | 42 / 37 | 58 / 54 | 53 / 45 |
| `.xls` fetched | 77 | 30 | 38 (1 dead) | 56 (1 dead) | 48 |
| workbooks yielding a step | 72 | 29 | 34 | 52 | 45 |
| sites parsed (`_all`) | 1,610 | 736 | 996 | 1,429 | 7,023 |
| inside the group | 411 | 154 | 531 | 619 | 4,921 |
| NFC inside (submitted / derived) | 142 (128 / 14) | 62 (62 / 0) | 136 | 136 | 228 (218 / 10) |
| `nfc` NA inside | 31 | 31 | 0 | 12 | 383 |

Re-run 2026-09-28 (#21) after the edition-variant and NFC roll-up fixes, inside-group NFC:
PINE 142 → 146, COTR 62 → 67, UNTH 136 → 106, LNTH 136 → 90, UPCE 228 → 251. The falls are mixed
sites (a no-fish trap beside a catch) that the old roll-up flagged; the rises are pre-2016 `NFC`
codes it never read. Derived NFC fell (PINE 14 → 2) because a species entered with no count is now
presence, not a zero.

UNTH and LNTH share 10 submissions (both clip the same workbooks). UPCE's inside-group layer is
76% mainstem-named (Peace, Moberly, Dinosaur); 97 of its 228 NFC sites are on tributaries.
Sites outside the linked group are expected — a submission spans groups — and are kept in
`fiss_sites_<wsg>_all.csv`. Run logs: `scripts/logs/fiss/`.

## 0225 — the no-fish layer across groups, and what it covers

`0220` writes one group at a time; `0225` puts every group's no-fish sites in one layer for report repos (#17, #248).

- **`data/nfc.gpkg`** (layer `nfc`, BC Albers): the rows of each group's `fiss_sites_<wsg>.gpkg` with `nfc` TRUE, every
  column kept, sorted by group and `site_key`. `nfc` means no fish caught, so a site whose only fish were seen is in it
  (`nfc_source` "seen", or "submitted" where a no-fish entry was also made); a reader taking the layer as absence drops
  the rows with `fish_seen` TRUE (#403).
- **`data/nfc_coverage.gpkg`** (layer `nfc_coverage`): one Freshwater Atlas watershed-group polygon per group `0220` has
  parsed, so a place with no point reads as "not parsed here" or "parsed, none placed", never as fish present. Its
  counts: `n_workbooks` parsed, `n_sites` and `n_nfc` over every site in those workbooks wherever it lies (a submission
  spans groups, and a site without usable coordinates cannot be placed), `n_sites_mapped` and `n_nfc_mapped` inside the
  group, and `n_no_step2` (sites with no Step 2 record, `nfc` NA). `polygon_source` names the database.
- **Groups** are those with a `fiss_xls_manifest.csv`; one without a fully passing `0220` reconcile stops the run, as
  does any count that disagrees with the group's own files or reconcile, a `site_key` in two groups, or a point
  outside its group's polygon.
- **`knowledge_commit`** on every row of both layers is the last commit touching `0225` or any file it reads, not
  `HEAD`; `0225` refuses uncommitted changes to those files, a deletion included. The layers are committed after the
  run, so the commit that holds them has the stamp as an ancestor. Two runs at one commit write the same bytes on one
  sf/GDAL build and one database (the polygons are the database's, outside the stamp): `gpkg_contents.last_change` is
  the stamp's commit date. Rerun `0225` after any change to `0220`'s outputs or to it.
- **Reading them from a report repo:** the repo is public, so a layer at a commit is
  `https://raw.githubusercontent.com/NewGraphEnvironment/knowledge/<commit>/data/nfc.gpkg` (and `nfc_coverage.gpkg`),
  which GDAL reads directly. The `knowledge_commit` column says which commit built the file the URL returns. Their
  terms of reuse are open (#76, `inst/NOTICE.md`).

## 0250 — FISS individual fish → size-class evidence

Supplements `0240` (#21). The FDIS export stops at 2020/2022 and at electrofishing; submission
workbooks carry every method.

- **Grain:** site (`site_key`) × species × size class × **method**. Rows match
  `data/fdis_evidence.csv` column for column, with `source` and `method` on both, so the two bind.
- **One group per report:** a report parsed under several groups is taken from the first.
- **Dedupe against FDIS:** no shared key exists. A FISS site is the same survey as an FDIS site visit
  when date and UTM zone agree, the sites are within 50 m, and at least one fish matches on species
  and length (a multiset match: repeated FDIS rows are distinct fish). Only the **electrofishing**
  rows at such a site are dropped. 45 of 68 reports with electrofished fish match ≥ 90 %, 13 match
  none; the radius is not sensitive (50 m → 2 km adds ~1.5 % of matched sites, mostly weak).
- **Site gradient in percent (#34):** `gradient_pct` is `0220`'s `average_gradient_percent`, already in percent, as
  `fdis_evidence.csv`'s is (`0220` converts the workbook's stored fraction and fails a value that is not one).
  `site_gradient_vs_fwa_median_ratio` holds the median ratio of `gradient_pct` to `fwa_gradient_pct` at the same
  sites within 0.25–4 (1.008 over 17 sites, 2026-12-04, with grayling's sites; 0.925 over 16 before #281); it is taken over all sites together, so one workbook typed
  in percent with every value at or below 1 % would pass it.
- **Only a group whose `0220` passed:** `0250` refuses a group whose `fiss_xls_reconcile.csv` is missing or holds a
  failed check, since `0220` writes its tables before its last check stops it, and one without the
  `site_gradient_raw_outside_0_1` row, whose tables predate the gradient in percent (#248). `0225` refuses the same.
- **Grayling as presence (#281):** `0250` keeps grayling (`GR`) with its counts and no size class: its rows are
  `size_class` `unmeasured`, carry `n_caught` and the Step 3 lengths, and have `species_group` `GR`, which
  `data/fdis_species_codes.csv` does not give it. That table stays as it is because it is a tracked source of the
  methodology bundle, and a group there would send grayling through `0240`'s size classing, which has no grayling breaks. Its electrofished fish at sites that are an FDIS survey drop as every species' do; the reconcile's
  `presence_species_in_fdis` counts them by method.
- **Life stage vs length:** `data/fiss_stage_vs_class.csv` compares the Step 2 label with the length
  class per fish and per Step 2 row.
- Outputs: `data/fiss_evidence.csv`, `data/fiss_fdis_overlap.csv`, `data/fiss_stage_vs_class.csv`,
  `data/fiss_evidence_reconcile.csv` (a gate: every Step 3 fish lands in one bucket).
- Logs: `scripts/logs/fiss/`.

<br>

## 0260 — life-history timing table

Seeds `data/life_history_timing.csv` from the fish-passage reporting template's
`data/inputs_raw/fish_species_life_history_gantt.csv` (#25). Reads a checkout of it named by
`TEMPLATE_DIR`; the log records its commit SHA.

- **Grain:** `wsg_code` × `species_code` × `life_stage` × window. `start`/`end` are `MM-DD`;
  `start > end` crosses 1 January. Stages are `knw_timing_stages()`.
- **Citations** are positional in the template (`citation_1` Bulkley, `citation_2` Morice).
  `source` holds Better BibTeX citation keys, `"; "`-separated.
- **Split windows** (`..12-31` + `01-01..`) are merged into one row, and 1901 end dates become
  `start > end`. Invariants: day coverage per key unchanged, no day covered twice, half windows and
  citations carried. `knw_timing_read()` refuses overlapping or split windows, so a hand edit
  cannot reintroduce them.
- The table is meant to be edited and challenged. Once edited by hand, do not re-run `0260` over it.
- Since #96, UFRA and COTR chinook rows come from DFO's NuSEDS spawn dates and the literature, each claim a `timing`
  row in `data/literature_evidence.csv` that `0280` checks. `data-raw/timing_nuseds.R` (#240) reads the published
  `knowledge/nuseds/v1` set and writes every group's and species' window, and every population's, by FWA watershed
  code (`WSG=`, `SPECIES=`; `OUT=` for the windows CSV), and sets each row of the table beside its group's window.
  A population on a code that crosses several groups is listed apart under each, unless `data/nuseds_reach_groups.csv`
  names its reach's group; it stops unless it reproduces the UFRA, COTR and BULK chinook windows. It writes no row.
  Since #256 each window carries four readings: as recorded (#240's), the bulk of spawning (bins as midpoints, records
  whose adults were present), the peak, and an edge only where 5 or more records had a survey of 3 or more visits
  beyond it; `research/nuseds_timing.md` says what each may claim. `data-raw/nuseds_dates_check.R` measures what each
  NuSEDS date is made of and tests the candidate edge rules; both read the set through `data-raw/nuseds_dates_read.R`.
- `data-raw/nuseds_psf_compare.R` (#285) sets the published NuSEDS records beside the Pacific Salmon Foundation's cleaned
  version and writes `data/nuseds_psf_changes.csv`; its first run downloads 300 MB into the ignored `data/nuseds/`. Both
  sets, the Foundation's script and the crosswalk are pinned, so a newer release means moving the pins and rerunning
  (`research/nuseds_psf.md`).
- `data-raw/segment_window_flow.R` reads every complete window onto every FWA segment of its group (#42; ignored
  `data/flow_window/`); rerun it after a timing change.
- `data-raw/window_low_flow.R` (#227) reads how low flow gets in every window of the timing table with both ends given, at the unregulated
  HYDAT gauges in wet's box for each group: the window mean, the lowest 7-day mean and the lowest day of each year, and
  the first two against the gauge's 1981–2010 normal. It writes `data/window_low_flow_gauge_years.csv`,
  `data/window_low_flow_gauges.csv` and `data/window_low_flow_run.csv`; it needs HYDAT (`HYDAT=`, else tidyhydat's
  default), wet's site boxes over HTTPS and a database with fwapg, and refuses uncommitted changes to itself, `R/` or
  the timing table. Rerun it after a timing change, before the script below. `research/window_low_flow.md` is the
  write-up.
- `data-raw/segment_low_flow_flag.R` (#448) holds the upper Bulkley mainstem above the Morice to its 1 m³/s September
  migration need: September at every BULK gauge of `data/window_low_flow_gauges.csv`, how often it runs under the need
  at the Bulkley near Houston (08EE003), and each reach segment's class in a normal, typical and dry year on both of
  wet's flows, as published and scaled to the gauge. It needs wet 0.15.0 or later (it refuses an older one), the
  database, HYDAT at the release `data/window_low_flow_run.csv` names (`HYDAT=`), and stops unless it reproduces the
  window-mean figures of the tracked chinook spawning rows of BULK's gauges; `LOG=` writes its log, which also lists
  the reach's segments whose upstream area wet takes from the main-flow tree, with their size class.
  `research/segment_low_flow.md` is the write-up.
- `data-raw/chinook_window_evidence.R`, then `data-raw/chinook_window_tune.R` (#226): the published evidence copied
  into ignored `data/fdis/derived_window/` with the rearing window's flow on every visit and a walk to the first
  river by its spawning-window flow (the first needs the database; `0310` is not run), then chinook rearing tuned on
  four readings (MAD, the window at the stream, at the river, both) into `data/tune/flow_window/`, with the verdict
  by the rule `research/chinook_window_flow.md` set first. `STAGE=smoke` runs the smoke gates alone. Nothing here is
  graded, compared or published.
- `data-raw/parameter_sets_read.R`, then `data-raw/parameter_sets_score.R` (#276): bcfishpass's example parameter
  sets read at one pinned commit and reduced to their chinook rules (`ch_sets.csv`, `ch_set_methods.csv`), then the
  rearing rules that cover enough of the 45 groups scored on the published chinook rearing population beside the
  published grid, after a control that
  must give the published run back, by the verdict rule `research/parameter_sets.md` set first. No
  database; `EVIDENCE_DIR` must hold the published evidence. Output in `data/tune/parameter_sets/`; nothing here is
  graded, compared or published.
- Checks of the tuning and comparison code on the published run (#177's move): `data-raw/compare_fresh_check.R` (#355:
  chinook rearing through `knw_compare_rules()` on two groups in one bin on the installed fresh, beside the tracked
  comparison; on the database's host), `data-raw/tune_score_nested_check.R` (#203: the seven fitted keys scored with
  the extras and no grade, each key's minutes and nested-check rows, run before and after a scorer change),
  `data-raw/tune_worker_history_check.R` (#496: whether past parallel runs scored with their checkout's code, from
  tracked tables and git history; since then a run's workers always do, whatever version is installed),
  `data-raw/grade_edge_check.R` (#72: the readers' edge-type gate on the published grades, and on copies altered
  under the same `ref_population`) and `data-raw/exception_evidence_check.R` (#63: the near-a-river exception's gap on
  each grid and the curve with and without distance, held first to each summary's `dev_curve` where the key's curve
  counts no visit at an unseen level (the others are reported beside their count); writes
  `data/tune/exception/`, which `0325`, `0330` and `knw_thresholds_table()` never read). None needs a database but the
  first; logs in `scripts/logs/habitat/`.
- Logs: `scripts/logs/timing/`.

<br>

## 0270 / 0280 — habitat literature: collection, store, evidence table

The cited basis for CH and BT habitat thresholds (#19). Not per watershed group.

- `0270` builds the group library's `Fisheries/habitat_modelling` collection (`U9ZCZ6RN`). It takes a curated
  key list (`data/habitat_modelling_members.csv`) and adds works no library held
  (`data/habitat_modelling_additions.csv`: CrossRef by DOI, or grey-literature metadata, with a PDF URL or a
  standalone group attachment). `--collection <name>` builds another collection under Fisheries the same
  way, from `data/<name>_members.csv` (and `_additions.csv` if present); `Fisheries/temperature`
  (`SW2RXUJC`, #38) and `Fisheries/flow` (`FWTJDD8Z`, #44) are built that way. `--parent <key>` builds one under another parent: the species
  collections sit under `species` (`9U54XAND`), and a name found elsewhere in the group without `--parent` is
  refused rather than created twice (#122). An additions `pdf` may also
  be a path from the repo root, for a PDF only a browser can fetch; such copies sit in the ignored
  `data/rag/pdf/flow/`. A member row may give a `pdf` (a URL, or a path from the repo root)
  for an item no local library holds a PDF of, such as an analytic appendix printed from the web.
  A member whose group copy lacks a PDF gets one uploaded from any local library, with three limits:
  - only from an item with the same title, because citation keys are not unique across libraries;
  - linked files from the old Windows machine (`D:\...\storage\...`) are rebased onto Zotero's
    `baseAttachmentPath`, read from the profile `profiles.ini` marks as default (#484);
  - a PDF counts only when the server has its md5.

  A failed upload leaves nothing behind (`0153`'s `upload()` trashes the attachment it created, #286), and a run that
  finds an item holding a stored PDF trashes an empty attachment `upload()` left beside it (`trashed empty <key>`):
  one with no file, titled with its file name, named as a stored PDF of the item, and added over an hour ago. So a
  rerun clears one left before #286, and never a different document or an upload still in flight. A journal name from CrossRef is decoded as the title is (`&amp;` to `&`,
  #278).

  Live state is read from the Web API. The local database is read from a **checked copy** of the file and its
  `-wal`, because Zotero locks the live file, an `immutable` read during a sync sees half-written pages, and
  in Zotero 10's WAL mode the main file alone lacks commits not yet checkpointed (#127). Re-runs are no-ops.
- The store is built from that collection plus the species, temperature, hydrology and Wedzin Kwa collections,
  by `0150`. Wait for Zotero to sync `0270`'s writes before building; `0150` stops on a file that has not downloaded.
  The `temperature` store is built from `Fisheries/temperature` alone (`COLLECTIONS=SW2RXUJC`), and the `flow`
  store from `Fisheries/flow` alone (`COLLECTIONS=FWTJDD8Z`). `Fisheries/flow` does not feed `habitat_modelling`
  (the temperature collection does). The `fish_passage` store is built from `Fisheries/Fish Passage/passage_limits` alone
  (`COLLECTIONS=HJZKI75D`, #234); the parent `Fish Passage`'s culvert and passage reports stay out of it.
  The `sturgeon` store is built from `species/sturgeon` alone (`COLLECTIONS=WEUFTSDC`, #124): the White Sturgeon
  recovery documents, the NWSRI's reports and curated Nechako mainstem history. `0150` reads only the items filed
  directly in each collection it is given, so `species` (`9U54XAND`) does not bring `species/sturgeon` into
  `habitat_modelling`.
  The `westslope_cutthroat` store is built from `species/westslope_cutthroat` alone (`COLLECTIONS=TIDR3PNN`, #190): the
  management and recovery documents (BC, federal and Alberta), East Kootenay and Elk monitoring series, and the
  Environmental Damages Fund's Elk Valley reports. For the same reason it does not feed `habitat_modelling`.
  The `bull_trout` store is built from `species/bull_trout` alone (`COLLECTIONS=VHWEK6RE`, #194): the COSEWIC
  assessments (2012, 2025) and the SARA registry pages of the South Coast and Western Arctic units (neither unit has a
  federal management plan), BC's 2023 management plan, Alberta's status report, the US recovery plan and critical
  habitat rule, the Williston, Peace and Columbia series and the reviews.
  Unlike sturgeon and cutthroat, `VHWEK6RE` is also in `habitat_modelling`'s list and in `bull_trout_grayling`'s, so a
  change to the collection is followed by `ACTION=update` on all three.
  The `coho` store is built from `species/coho` alone (`COLLECTIONS=ZPUIT73I`, #284): the core coho freshwater habitat
  and life-history literature (Sandercock 1991, the Pacific Northwest rearing and overwinter papers), DFO's Interior
  Fraser coho assessments from 2000 to 2021, COSEWIC 2002 and 2016, and the reports behind upper Fraser coho records.
  `ZPUIT73I` is also in `habitat_modelling`'s list, so a change to the collection is followed by `ACTION=update` on
  both.
  The `sockeye_kokanee` store is built from `species/sockeye_kokanee` alone (`COLLECTIONS=RFMHD7P5`, #304): telling
  kokanee from juvenile sockeye (genetics, otolith chemistry, body form), kokanee above barriers and in sockeye nursery
  lakes, introduced and native kokanee, the field key and provincial standards, and the core life history of both forms
  (Foerster 1968, BC kokanee and nursery-lake reports); `research/kokanee_sockeye.md` is written from it. Its seven
  scans that had no text layer (five reports and two Fraser sockeye rearing-lake map sheets, whose title blocks and lake
  names read) were OCR'd with `ocrmypdf --deskew` and replaced in the group library (#357, `0275` `replace` rows), so
  the store holds them as text. `RFMHD7P5` is also in `habitat_modelling`'s
  list, so a change to the collection is followed by `ACTION=update` on both.
  The `statistics` store is built from the whole `statistics` tree (#216): the top-level collection (`LP4R4VYR`,
  `--parent top`, #95), the texts the tuning method is read against (#185), and its subcollections `detection`
  (`73PNRGJF`, the methods literature for detection, occupancy, removal, eDNA, camera surveys and diversity, from
  `data/detection_*.csv`), `survey_design` (`Z7JP8UN2`) and `model_selection` (`K2P7XGFG`). 0150 reads only items
  filed directly in a collection, so a new subcollection under `statistics` joins the build list by its key. The last
  two are filled by other work, so the store's freshness follows that work too.
- `0275` carries out `data/zotero_attachment_verdicts.csv`, one decided row per item (#126, #151): `merge` joins an
  item's report, appendices or parts into one PDF in reading order (each part downloaded and checked against its
  md5, joined with `qpdf --deterministic-id`) and trashes the parts; `keep` keeps one copy and trashes the rest;
  `split` moves a separate document to a new item in the parent's collections; `relabel`, `patch` and `replace` fix
  an attachment's type, an item's fields or its file; `merge-items` is the duplicate recipe under "Zotero access is
  local, except for filing" in CLAUDE.md, for a pair whose kept item holds a stored PDF (it refuses otherwise, since the
  trashed copy could be the only one). A row may name, after the other copy, attachments of it to move onto the kept
  item first (another document of the same EcoCat report, or the work's only PDF, #372), and the PDF check counts what
  moves; such a row is done only once each one's parent is the kept item, beside the trash, collections and
  `dc:replaces` every `merge-items` row needs. A pair with no PDF on either item is merged by `patch` rows (the kept item's
  `collections` and `relations`, then `{"deleted": 1}` on each duplicate, #357). A row is done when its end state holds, so a re-run after a crash finishes
  the row. It prints the attachments it added, trashed and moved: a store that holds one is brought up to date
  with `0150 ACTION=update` (every store is cred-built since #374).
  A `replace` of a scan that an evidence row quotes is followed by a `0280` run, because the replacement is other
  bytes and an `ocr` row's text is the OCR of that file (#308: three OCRed replacements failed 42 rows until each
  was re-quoted to what the new file prints).
- `0276` empties the five satellite group libraries into the central one, so they can be retired (#251, #273), and
  carries what the personal library holds that the central library should (#295, #313). It
  reads `data/zotero_library_merges.csv`, one row per satellite item: `copy` takes a `merge` verdict of
  `data/zotero_library_triage.csv` into the central collection `collection_key`, by its library and item key (never
  its citation key, which is not unique across libraries), with no tags; `upload` carries the files a `present`
  item's central copy (`library9_key`) lacks; `file` adds a `present` item's central copy to `collection_key`. A
  standalone attachment has no record to copy, so its `copy` row's `fields` (JSON, `0275`'s `split` convention) gives
  the record, read from the file, and the file becomes its child. A personal row's linked files count as stored files,
  found by `0270`'s `attachment_file()`. Each uploads every stored file of the item with its own content type,
  or the attachment keys `files` names, with `why` saying the rest need not be kept; it never puts a second PDF on a
  central item. Each item it touches gets a child note naming the satellite group (or the personal library) and item by
  id, never an account. It refuses a
  `merge` verdict with no row. A copy already made is finished, not skipped, and the triage row is written only once
  the item's files are held: a copied row becomes a `hand` `present` naming the copy, and a row carrying only some
  files one whose reason starts `same document:`. Run `data-raw/zotero_library_triage.py` after Zotero has synced:
  its summary prints, per group, whether it is ready to retire, and for the personal library what it still holds back.
- `data/literature_evidence.csv` has one row per value a source gives: species, stage, form, variable, the
  model parameter it bears on, bound, value, unit, `metric`, kind, region, key, page, verbatim quote,
  `quote_source`, scale, cited source and `model_id`. `kind = none` records a search that found nothing.
  Gradient is in percent. `metric` says which statistic a `temperature` or `air_temperature` value is, or the
  window of a `degree_days` total (whose note gives the base temperature), or the flow statistic an
  `instream_flow` need is held to. `discharge` is stream size (usually MAD, the filter an IP model applies);
  `instream_flow` is a flow need, in m3/s, cfs, `percent MAD`, a `percentile` or a `percent exceedance`, and
  carries no model parameter. Depth and velocity are what a fish meets at a site, in the unit the source wrote
  (`m`, `cm`, `ft`; `m/s`, `cm/s`, `ft/s`); a bankfull depth is `m bankfull`. `groundwater` (upwelling,
  hyporheic exchange, springs) takes no unit, so its rows are statements with no value. `leap_height` (`m`, `cm`,
  `ft`) and `swim_speed` (`m/s`, `cm/s`, `ft/s`, its `metric` `burst`, `prolonged`, `sustained`, `critical` or
  `unstated`) are what a fish can do, the basis a source gives for a passage limit; they carry no model parameter.
- `data/ip_model_registry.csv` has one row per intrinsic-potential model × species × stage. It records how the
  model sizes streams (`flow_metric`, `flow_source`, `flow_inputs`, `flow_surrogate`), its valley-confinement
  variable, and its validation; its flow claim and any validation claimed are each quoted. It holds no
  threshold values: a model's thresholds are the evidence rows carrying its `model_id`.
- `0280` is the gate. Every key must name one live item in the group library with a PDF on disk. Every quote
  must be found in that PDF: normalized text (`pdftotext`'s reading order, with the hyphens it drops at a line's end put
  back where a number starts the next line, #475), the numbers of a table cell on one page, or an OCR of a scan,
  cached in `data/rag/ocr/` and keyed to the PDF's md5, so an `ocr` row is bound to the file it was quoted
  against. An abstract-only row fails once its item has a PDF, one still to download on this machine included (#471).
  Only an item's current files are read (#498): a quote found in none of them fails as `pdf_out_of_date` where Zotero
  has a newer file to download, or one in conflict with it, and the old one is still on disk, `pdf_not_downloaded` where the file has not arrived,
  and `pdf_not_on_disk` where it was here and is gone. Let Zotero sync, then run it again.
  Registry quotes (flow and validation) are checked the same way. The `model_id`
  link must hold both ways on model × species × stage × life-history form: no tagged evidence row without a registry row, and no
  registry row without a tagged evidence row. Every timing-table source must resolve, and every species ×
  parameter cell in its `COVERAGE` list must have a row, and every species × cell of its `THERMAL` grid
  (water-temperature upper and lower limits for spawning, incubation and rearing; degree-days to hatch, to
  emergence, and over the growing season for rearing and overwintering) must be met by a value, or by a
  `none` row naming the bound or window searched. So must every species × cell of its `FLOW` grid (CH, CO, SK,
  BT, GR, WCT, ST): a flow need for spawning, incubation, rearing, overwintering and migration, met by a
  minimum, a span or an optimum; depth lower limits for spawning and migration (never a bankfull depth); and
  velocity upper limits for spawning and rearing. SK has no rearing or overwintering flow cell and no rearing
  velocity cell, because it rears in lakes. The research files its `QUOTED` list names (#198) quote sources
  as `"<passage>" (<citekey>, p. N)`, with `, OCR` before the `)` for a scan; each passage is checked as a
  registry quote is. The file is read through cmark-gfm (`commonmark`), as GitHub renders it, and a quotation
  mark or an HTML quote outside that form, text in a blockquote outside a quote, code, a link or emphasis
  inside a quote, or a file with no quote fails (`<LOG>_research.csv`). `EVIDENCE=`, `REGISTRY=`, `QUOTED=` and `LOG=` check drafts
  without touching the committed logs. `ONLY=research` with `LOG=` checks the research files' quotes alone (#444):
  it skips the evidence rows, the registry quotes, the model links, the timing sources and the four grids, writes only
  `<LOG>_research.csv`, and refuses with no `LOG` and with `QUOTED` set but empty.
- Logs: `scripts/logs/habitat/`.

<br>

## 0140 / 0160 — Guppy-specific (Peace)
- `0140` farms the Guppy 2006 Table 8 priority list; `0160` enriches it with bcfishpass metrics
- Predate the generalized farm; kept for the Peace pipeline

<br>

## Data sources

- **PostgreSQL.** Every script connects with `DBI::dbConnect(RPostgres::Postgres())`, so libpq
  reads the standard `PGHOST`, `PGPORT`, `PGDATABASE`, `PGUSER` and `PGPASSWORD` (or `~/.pgpass`);
  nothing in the code names a server. Point them per run at the database the script's header names:
  - an [fwapg](https://github.com/NewGraphEnvironment/fwapg) load with the BCGW layers (`fwapg`) carries the
    PSCIS SVW layers, FISS fish observations (`acat_report_url`), `fwa_watershed_groups_poly` and
    `fwa_named_streams`, so most of this runs against it;
  - a [bcfishpass](https://github.com/NewGraphEnvironment/bcfishpass) database adds
    `fiss_stream_sample_sites_sp` / `fiss_obstacles_pnt_sp` and the bcfishpass model columns
    (`0100`, `0110`, `0160`; `0200` prefers it, above);
  - the CH and BT work (`0290`–`0298`) also needs wet's flow and link's `fresh_default` loaded.

  R reads `~/.Renviron` at startup and its values **replace** the shell's, so where it sets `PG*`, a
  `PGDATABASE=… Rscript …` on the command line is ignored. Either set the database there, or name a
  `~/.pg_service.conf` entry with `PGSERVICE=<entry> Rscript …`: libpq takes a service's settings over
  the `PG*` variables. Set `PGCONNECT_TIMEOUT` so an unreachable server fails instead of hanging.

## Gotchas worth knowing before you start

- **A report can span several watershed groups.** A farm target names one of them; reconcile
  per-crossing or you silently lose the sibling groups' sites.
- **"Priority" is domain-specific.** Road-deactivation prescriptions and riparian reaches use the
  same high/moderate wording as fish-passage priorities. Filter by `table_source`.
- **Recon reports number reaches 1,2,3…** — those are not crossing ids; don't reconcile them.
- **Don't harvest NGE's own reports from EcoCat** — they're stale; sync from the repo instead.
- **An EcoCat report is usually SEVERAL documents** — 3 to 19 observed (report `163` has 19): main
  report, appendices, 1:20k map sheets, and `.xls`/`.zip` data files. The harvest workflows take only
  the **first** PDF; `0153` files the main PDF and the data files to Zotero (every document with `--all-docs`), and
  `fraser` is built from `regions/fraser` and those nine extent collections (#374). Two consequences: (a) the first PDF is not always the main report — report `52264`'s is
  `Appendix1`; (b) the FPCI form spreadsheets carrying per-site *no fish captured* comments are **not** in the rag. Widening the harvest to all documents is open work.
