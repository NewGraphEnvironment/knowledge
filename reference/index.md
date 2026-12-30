# Package index

## Habitat evidence

Read and validate the cited literature evidence and the
intrinsic-potential model registry, and list their controlled
vocabularies.

- [`knw_literature_read()`](https://newgraphenvironment.github.io/knowledge/reference/knw_literature_read.md)
  : Read the literature evidence table, filtered by species and variable
- [`knw_literature_vocab()`](https://newgraphenvironment.github.io/knowledge/reference/knw_literature_vocab.md)
  : Controlled vocabularies of the literature evidence table
- [`knw_ip_read()`](https://newgraphenvironment.github.io/knowledge/reference/knw_ip_read.md)
  : Read the intrinsic-potential model registry, filtered by species
- [`knw_ip_vocab()`](https://newgraphenvironment.github.io/knowledge/reference/knw_ip_vocab.md)
  : Controlled vocabularies of the intrinsic-potential model registry

## Life-history timing

- [`knw_timing_read()`](https://newgraphenvironment.github.io/knowledge/reference/knw_timing_read.md)
  : Read the life-history timing table, filtered by group and species
- [`knw_timing_stages()`](https://newgraphenvironment.github.io/knowledge/reference/knw_timing_stages.md)
  : Life stages in the life-history timing table

## Fish records

- [`knw_size_class()`](https://newgraphenvironment.github.io/knowledge/reference/knw_size_class.md)
  : Size class of each fish from a table of length breaks

- [`knw_species()`](https://newgraphenvironment.github.io/knowledge/reference/knw_species.md)
  : The species the habitat evidence is built for

- [`knw_fdis_hauls()`](https://newgraphenvironment.github.io/knowledge/reference/knw_fdis_hauls.md)
  : Join the FDIS rows that are one haul typed in once per species

- [`knw_fdis_passes()`](https://newgraphenvironment.github.io/knowledge/reference/knw_fdis_passes.md)
  : FDIS electrofishing passes and the catch on each

- [`knw_fdis_age_catch()`](https://newgraphenvironment.github.io/knowledge/reference/knw_fdis_age_catch.md)
  : FDIS electrofishing catch by age code, per pass and per visit

- [`knw_fdis_span()`](https://newgraphenvironment.github.io/knowledge/reference/knw_fdis_span.md)
  : The stretch of stream an FDIS site visit fished

- [`knw_fdis_place()`](https://newgraphenvironment.github.io/knowledge/reference/knw_fdis_place.md)
  : Pick each FDIS site visit's stream from the nearest snap and the
  streams its 1:50k code names

- [`knw_fdis_quality()`](https://newgraphenvironment.github.io/knowledge/reference/knw_fdis_quality.md)
  : Drop the FDIS site visits that cannot carry evidence, and count
  every drop

- [`knw_fdis_species()`](https://newgraphenvironment.github.io/knowledge/reference/knw_fdis_species.md)
  : Catch, presence and absence per FDIS site visit and species

- [`knw_spawner_evidence()`](https://newgraphenvironment.github.io/knowledge/reference/knw_spawner_evidence.md)
  : Spawner evidence per visit for the char species, from maturity codes

- [`knw_fiss_visits()`](https://newgraphenvironment.github.io/knowledge/reference/knw_fiss_visits.md)
  : Fish Data Submission workbook sites as visits, with the effort they
  recorded

- [`knw_fiss_method()`](https://newgraphenvironment.github.io/knowledge/reference/knw_fiss_method.md)
  : Read a Fish Data Submission workbook's sampling method

- [`knw_fiss_parse_step()`](https://newgraphenvironment.github.io/knowledge/reference/knw_fiss_parse_step.md)
  : Parse one step of one workbook, naming why it yielded nothing

- [`knw_fiss_read_step()`](https://newgraphenvironment.github.io/knowledge/reference/knw_fiss_read_step.md)
  : Read one step sheet, finding its header row

- [`knw_fiss_match_sheet()`](https://newgraphenvironment.github.io/knowledge/reference/knw_fiss_match_sheet.md)
  : Find a workbook's sheet for one step

- [`knw_fiss_select()`](https://newgraphenvironment.github.io/knowledge/reference/knw_fiss_select.md)
  : Keep a step's wanted columns and drop rows that carry only keys

- [`knw_fiss_columns()`](https://newgraphenvironment.github.io/knowledge/reference/knw_fiss_columns.md)
  : The columns, name variants and sheet patterns the workbook parser
  reads

- [`knw_fiss_utm_zone()`](https://newgraphenvironment.github.io/knowledge/reference/knw_fiss_utm_zone.md)
  : Read a UTM zone as entered

- [`knw_fiss_nfc()`](https://newgraphenvironment.github.io/knowledge/reference/knw_fiss_nfc.md)
  : Roll Fish Data Submission Step 2 records up to sites, flagging no
  fish caught

- [`knw_bcfishobs_match()`](https://newgraphenvironment.github.io/knowledge/reference/knw_bcfishobs_match.md)
  : Match bcfishobs records to the FDIS site visits they came from

- [`knw_bcfishobs_match_workbook()`](https://newgraphenvironment.github.io/knowledge/reference/knw_bcfishobs_match_workbook.md)
  : Class Fish Data Submission workbook records against bcfishobs

- [`knw_nuseds_fetch()`](https://newgraphenvironment.github.io/knowledge/reference/knw_nuseds_fetch.md)
  : Fetch a release of DFO's NuSEDS All Areas file

- [`knw_nuseds_records()`](https://newgraphenvironment.github.io/knowledge/reference/knw_nuseds_records.md)
  : NuSEDS escapement records, each with the kind of evidence it is

- [`knw_nuseds_kinds()`](https://newgraphenvironment.github.io/knowledge/reference/knw_nuseds_kinds.md)
  :

  The evidence classes
  [`knw_nuseds_records()`](https://newgraphenvironment.github.io/knowledge/reference/knw_nuseds_records.md)
  assigns

## Evidence on link’s segments

Place site visits on link’s segments with every species’ access and
habitat flags; read a species’ segments, flow, width, regulated reaches,
natural barriers downstream and the walks to rivers; read the records
behind each barrier link lifts, and judge which visits its access lets
in without their own; count where link’s two access columns disagree;
carry each segment’s minimal-network parent; and check that a
database-bound run is on the database’s host.

- [`knw_link_place()`](https://newgraphenvironment.github.io/knowledge/reference/knw_link_place.md)
  : Place site visits on link's segments, with access and habitat for
  every species
- [`knw_parent_join()`](https://newgraphenvironment.github.io/knowledge/reference/knw_parent_join.md)
  : Carry each visit's minimal-network parent onto its full-network
  segment
- [`knw_parent_read()`](https://newgraphenvironment.github.io/knowledge/reference/knw_parent_read.md)
  : Read link's parent table, held to the two builds it joins
- [`knw_link_segments()`](https://newgraphenvironment.github.io/knowledge/reference/knw_link_segments.md)
  : link's segments for one species in a set of groups, with flow and
  access, for grading
- [`knw_link_flow()`](https://newgraphenvironment.github.io/knowledge/reference/knw_link_flow.md)
  : wet's annual flow on FWA segments, with a parent fallback
- [`knw_link_flow_window()`](https://newgraphenvironment.github.io/knowledge/reference/knw_link_flow_window.md)
  : wet's flow in a seasonal window on FWA segments, on the segment MAD
  came from
- [`knw_link_width()`](https://newgraphenvironment.github.io/knowledge/reference/knw_link_width.md)
  : The channel width link reads on a stream nobody measured, and the
  waterbody tests
- [`knw_link_regulated()`](https://newgraphenvironment.github.io/knowledge/reference/knw_link_regulated.md)
  : Points on the FWA network downstream of a regulating dam
- [`knw_link_barrier_dnstr()`](https://newgraphenvironment.github.io/knowledge/reference/knw_link_barrier_dnstr.md)
  : Whether a natural barrier to a species lies downstream of each point
- [`knw_link_lifts()`](https://newgraphenvironment.github.io/knowledge/reference/knw_link_lifts.md)
  : The lifted natural barriers downstream of each point, and the
  records behind each lift
- [`knw_access_gate()`](https://newgraphenvironment.github.io/knowledge/reference/knw_access_gate.md)
  : Which visits link's access lets in, each judged without its own
  records
- [`knw_link_walks()`](https://newgraphenvironment.github.io/knowledge/reference/knw_link_walks.md)
  : Network distance downstream to the first river of each size, on each
  flow source
- [`knw_walk_md5()`](https://newgraphenvironment.github.io/knowledge/reference/knw_walk_md5.md)
  : The walk's code, by its md5
- [`knw_discharge_load()`](https://newgraphenvironment.github.io/knowledge/reference/knw_discharge_load.md)
  : The flow load the database serves, by its table comment
- [`knw_build_record()`](https://newgraphenvironment.github.io/knowledge/reference/knw_build_record.md)
  : The database build a run reads, and the check that it is the
  evidence's
- [`knw_db_latency()`](https://newgraphenvironment.github.io/knowledge/reference/knw_db_latency.md)
  [`knw_db_latency_check()`](https://newgraphenvironment.github.io/knowledge/reference/knw_db_latency.md)
  : The database's round trip, and the check that a database-bound run
  is on its host
- [`knw_link_access_check()`](https://newgraphenvironment.github.io/knowledge/reference/knw_link_access_check.md)
  : How link's two access columns disagree, per species

## Tuning

Build candidate rules around link’s thresholds and score them on
held-out watershed groups, fit the joint use curve at the pick, and
grade every segment by expected use. The building, scoring and fitting
run in one call for every species and stage the evidence can speak to.

- [`knw_tune_grid()`](https://newgraphenvironment.github.io/knowledge/reference/knw_tune_grid.md)
  : The candidate rules for one species and stage, around link's own
  thresholds
- [`knw_walk_index()`](https://newgraphenvironment.github.io/knowledge/reference/knw_walk_index.md)
  : Index the walks by source and river size, for the exception test
- [`knw_rule_in()`](https://newgraphenvironment.github.io/knowledge/reference/knw_rule_in.md)
  : Whether each visit is in under one rule, on the stream branch
- [`knw_tune_score()`](https://newgraphenvironment.github.io/knowledge/reference/knw_tune_score.md)
  : Score candidate rules on held-out watershed groups
- [`knw_tune_repick()`](https://newgraphenvironment.github.io/knowledge/reference/knw_tune_repick.md)
  : Pick a rule again from a tuning table, at another width of the
  region
- [`knw_tune_pick_report()`](https://newgraphenvironment.github.io/knowledge/reference/knw_tune_pick_report.md)
  : Set a tuning run's pick beside the published one
- [`knw_tune_anchor()`](https://newgraphenvironment.github.io/knowledge/reference/knw_tune_anchor.md)
  : How far each starting point moved the pick from the best-scoring
  rule
- [`knw_tune_curve()`](https://newgraphenvironment.github.io/knowledge/reference/knw_tune_curve.md)
  : One curve per species and stage: use against size, gradient and
  distance to a river, together
- [`knw_grade()`](https://newgraphenvironment.github.io/knowledge/reference/knw_grade.md)
  : Grade segments by expected use, 0 to 1
- [`knw_grade_species()`](https://newgraphenvironment.github.io/knowledge/reference/knw_grade_species.md)
  : Grade every segment of a species' groups by its tuned curve
- [`knw_tune_smoke()`](https://newgraphenvironment.github.io/knowledge/reference/knw_tune_smoke.md)
  : Score a handful of rules and gate the scorer before a full tuning
  run
- [`knw_tune_run()`](https://newgraphenvironment.github.io/knowledge/reference/knw_tune_run.md)
  : Tune every species and stage the evidence can speak to, in one run

## Published results and comparison

- [`knw_thresholds_table()`](https://newgraphenvironment.github.io/knowledge/reference/knw_thresholds_table.md)
  : The published thresholds table, from a tuning run's outputs

- [`knw_tune_promote()`](https://newgraphenvironment.github.io/knowledge/reference/knw_tune_promote.md)
  : Promote a candidate tuning run into the tracked tables

- [`knw_grade_record_write()`](https://newgraphenvironment.github.io/knowledge/reference/knw_grade_record_write.md)
  [`knw_grade_record_read()`](https://newgraphenvironment.github.io/knowledge/reference/knw_grade_record_write.md)
  [`knw_grade_record_check()`](https://newgraphenvironment.github.io/knowledge/reference/knw_grade_record_write.md)
  : A grade table's record: what the run made, in one tracked row

- [`knw_evidence_receipt_write()`](https://newgraphenvironment.github.io/knowledge/reference/knw_evidence_receipt_write.md)
  : An evidence build's provenance receipt

- [`knw_grade_receipt_write()`](https://newgraphenvironment.github.io/knowledge/reference/knw_grade_receipt_write.md)
  : A grade table's provenance receipt

- [`knw_receipt_keys()`](https://newgraphenvironment.github.io/knowledge/reference/knw_receipt_keys.md)
  : A receipt declaration knowledge ships

- [`knw_archive_setup()`](https://newgraphenvironment.github.io/knowledge/reference/knw_archive_setup.md)
  : Where the archive keeps a run: its setup folder

- [`knw_archive_plan()`](https://newgraphenvironment.github.io/knowledge/reference/knw_archive_plan.md)
  : What the archive stores for a run, and where

- [`knw_archive_put()`](https://newgraphenvironment.github.io/knowledge/reference/knw_archive_put.md)
  : Store a run in the archive, and record where

- [`knw_archive_pull()`](https://newgraphenvironment.github.io/knowledge/reference/knw_archive_pull.md)
  : Restore a run from the archive into a tree's ignored data/

- [`knw_archive_undo()`](https://newgraphenvironment.github.io/knowledge/reference/knw_archive_undo.md)
  : Record an undone promotion in the archive's index

- [`knw_archive_index_read()`](https://newgraphenvironment.github.io/knowledge/reference/knw_archive_index_read.md)
  : The archive's index: what is stored where

- [`knw_site_gradient_visits()`](https://newgraphenvironment.github.io/knowledge/reference/knw_site_gradient_visits.md)
  [`knw_site_gradient_population()`](https://newgraphenvironment.github.io/knowledge/reference/knw_site_gradient_visits.md)
  [`knw_gradient_agree()`](https://newgraphenvironment.github.io/knowledge/reference/knw_site_gradient_visits.md)
  [`knw_gradient_flips()`](https://newgraphenvironment.github.io/knowledge/reference/knw_site_gradient_visits.md)
  : How a measured site gradient compares with a modelled one

- [`knw_run_ledger()`](https://newgraphenvironment.github.io/knowledge/reference/knw_run_ledger.md)
  : The evidence ledger a set of tuning tables was scored on

- [`knw_publish()`](https://newgraphenvironment.github.io/knowledge/reference/knw_publish.md)
  : Write a set of tables as Parquet with a manifest, and upload them

- [`knw_compare_rules()`](https://newgraphenvironment.github.io/knowledge/reference/knw_compare_rules.md)
  :

  Set a tuned rule beside link's `default` on link's own segments

- [`knw_floodplain_ha()`](https://newgraphenvironment.github.io/knowledge/reference/knw_floodplain_ha.md)
  : Floodplain hectares beside each segment, from a catalog item's
  floodplain

- [`knw_compare_map()`](https://newgraphenvironment.github.io/knowledge/reference/knw_compare_map.md)
  : Map a group's segments under two rules, by grade, and its floodplain
  by the grade beside it

- [`knw_compare_mapgl()`](https://newgraphenvironment.github.io/knowledge/reference/knw_compare_mapgl.md)
  : The interactive map of a group's segments under two rules

## Crossings and past reports

Pull PSCIS crossing layers for a watershed group and derive the crossing
and past-report tables; check stream names before searching by name.

- [`knw_pscis_layers()`](https://newgraphenvironment.github.io/knowledge/reference/knw_pscis_layers.md)
  : Provincial PSCIS layers, by phase
- [`knw_pscis_pull()`](https://newgraphenvironment.github.io/knowledge/reference/knw_pscis_pull.md)
  : Pull PSCIS layers clipped to a watershed group
- [`knw_pscis_crossings()`](https://newgraphenvironment.github.io/knowledge/reference/knw_pscis_crossings.md)
  : Crossings table from the PSCIS assessment layer
- [`knw_pscis_reports()`](https://newgraphenvironment.github.io/knowledge/reference/knw_pscis_reports.md)
  : Past reports referenced by PSCIS records
- [`knw_gnis_collisions()`](https://newgraphenvironment.github.io/knowledge/reference/knw_gnis_collisions.md)
  : Which GNIS stream names collide across watershed groups?

## Package

- [`knowledge`](https://newgraphenvironment.github.io/knowledge/reference/knowledge-package.md)
  [`knowledge-package`](https://newgraphenvironment.github.io/knowledge/reference/knowledge-package.md)
  : knowledge: Tests Fish Habitat Definitions Against What is Known
  About Where Fish Live, and Tunes Them from the Fish Records
