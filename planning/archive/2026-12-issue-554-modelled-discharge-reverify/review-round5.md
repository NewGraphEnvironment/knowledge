# Code review, round 5 (enumeration): research/modelled_discharge.md (#554)

## Checklist read

- code-check-python.md: in full.
- code-check.md: by heading (from the index), plus the prose of every H3 under `## Mechanisms` in full; no other section body opened.
- code-check-r.md: by heading (from the index); no section body opened.
- code-check-shell.md: by heading (from the index); no section body opened.
- code-check-spatial.md: by heading (from the index); no section body opened.

Index read from file. Changed files read from file: research/modelled_discharge.md in full, the research/README.md row, the NEWS.md bullet. Of the diff, the research/modelled_discharge.md hunks were read in full and the README and NEWS hunks from git; the planning/ hunks were not read, and planning/active/findings.md was read only in parts.

## Enumeration

U175 to U177 are the NEWS.md bullet, added to the set during the review, split in three.

| unit | verdict | source read |
|---|---|---|
| U001 | no claim | title |
| U002 | ok | live manifest; refs read at the named tags; findings.md for the refused fetch |
| U003 | no claim | heading |
| U004 | defect | discharge_publish.md, manifest, water_balance_method.md (REGULATED = 0 gauges); finding 1 |
| U005 | ok | pcic_routed_compare_20260717.txt 'pick, every gauge (315)' 23.2 / 14.0 |
| U006 | defect | finding 1 (the limits listed omit natural flow); both limits named are right |
| U007 | ok | manifest built and wet_commit |
| U008 | ok | 7 *_grades_record.csv discharge_load; segment_low_flow_run.csv wet_catalog_built |
| U009 | ok | wet NEWS (wet_load, 0.4.36); R/wet_db_load.R table comment |
| U010 | ok | discharge_publish.md, wet_catalog, manifest |
| U011 | ok | discharge_publish.md, wet_catalog, manifest |
| U012 | ok | manifest: 512 parts, three datasets |
| U013 | ok | crate v0.28.0 segment_monthly.yaml column list; manifest month coding |
| U014 | ok | R/wet_db_load.R, refusal of a table with other columns |
| U015 | ok | R/wet_db_load.R, refusal of a table with other columns |
| U016 | ok | discharge_publish.md source rule |
| U017 | ok | manifest source descriptions; discharge_publish.md |
| U018 | ok | manifest source descriptions; discharge_publish.md |
| U019 | ok | water_balance_method.md, shipped fit and donor shares |
| U020 | ok | water_balance_method.md, shipped fit and donor shares |
| U021 | ok | water_balance_method.md, shipped fit and donor shares |
| U022 | ok | discharge_publish.md pick rule |
| U023 | ok | discharge_publish.md pick rule |
| U024 | ok | segment_output_20260717.txt counts |
| U025 | ok | segment_output_20260717.txt counts |
| U026 | ok | discharge_publish.md, flow on segments measured further down; wet#387 open |
| U027 | ok | discharge_publish.md, flow on segments measured further down; wet#387 open |
| U028 | ok | discharge_publish.md, off-line segments |
| U029 | ok | discharge_publish.md, off-line segments |
| U030 | ok | monthly_error.md, fit 20260717 |
| U031 | ok | pcic_routed_compare and wb_validation reports |
| U032 | ok | pcic_routed_compare and wb_validation reports |
| U033 | ok | pcic_routed_compare and wb_validation reports |
| U034 | ok | water_balance_method.md on PCIC's unpublished calibration gauges |
| U035 | ok | wb_validation and pcic_routed_compare class rows |
| U036 | ok | wb_validation and pcic_routed_compare class rows |
| U037 | ok | wb_validation lake rows and monthly share NSE |
| U038 | ok | pcic_routed_compare monthly section, 283 gauges |
| U039 | ok | wet NEWS on wet#103 and #67 |
| U040 | ok | wb_validation monthly errors and within-20 % shares |
| U041 | ok | article bundle, held-out Buck Creek (read with R) |
| U042 | ok | water_balance_method.md, a gauge's own shares at its segment |
| U043 | ok | wb_validation / water_balance_method.md, Liard held out |
| U044 | ok | wb_validation / water_balance_method.md, Liard held out |
| U045 | ok | wb_validation / water_balance_method.md, Liard held out |
| U046 | ok | monthly_error.md, 'By region and season' |
| U047 | ok | wet_flow_window; article segment-discharge |
| U048 | ok | article bundle (months against days, Buck Creek, Houston) |
| U049 | ok | article bundle (months against days, Buck Creek, Houston) |
| U050 | ok | article bundle (months against days, Buck Creek, Houston) |
| U051 | ok | discharge_publish.md, segment_daily |
| U052 | ok | wet_routed_years documentation; pcic_hydrology.md |
| U053 | ok | departure_pcic_20260717.txt and pcic_hydrology.md sensitivities (order holds in other windows) |
| U054 | ok | station_flow_departure.md |
| U055 | ok | station_departure_report.txt ch_spawning rows and baseline counts, both gauges |
| U056 | ok | window_low_flow.md, 'The answer' |
| U057 | no claim | lead-in |
| U058 | ok | knw_link_* and walk code; scripts/0230 and parameter_sets score scripts |
| U059 | ok | knw_link_* and walk code; scripts/0230 and parameter_sets score scripts |
| U060 | ok | link v0.127.0 configs: discharge_source, method tables, rules.yaml |
| U061 | ok | link v0.127.0 configs: discharge_source, method tables, rules.yaml |
| U062 | ok | link v0.127.0 configs: discharge_source, method tables, rules.yaml |
| U063 | ok | fresh v0.68.0 frs_network_segment |
| U064 | no claim | heading |
| U065 | ok | manifest sources; wet R/ and scripts (fwapg MAD used only in parity checks) |
| U066 | ok | manifest sources; wet R/ and scripts (fwapg MAD used only in parity checks) |
| U067 | no claim | lead-in |
| U068 | ok | PCIC user guide / public repos; 1/16 degree area re-computed |
| U069 | ok | fwapg discharge.sql; wet pcic_hydrology.md |
| U070 | ok | fwapg discharge.sql; wet pcic_hydrology.md |
| U071 | ok | fwapg discharge.sql; wet pcic_hydrology.md |
| U072 | ok | hydromosaic-db README, netCDF layout |
| U073 | ok | hydromosaic-db README, netCDF layout |
| U074 | ok | hydromosaic-db README, netCDF layout |
| U075 | no claim | heading |
| U076 | ok | fwapg 88b5536 discharge.sql; bcfishpass load_habitat_linear_ch.sql |
| U077 | ok | fwapg 88b5536 discharge.sql; bcfishpass load_habitat_linear_ch.sql |
| U078 | no claim | list numbers |
| U079 | ok | discharge.sh; index dates re-computed; wet fwapg_mad_method.md on the redirect |
| U080 | ok | discharge.sh; index dates re-computed; wet fwapg_mad_method.md on the redirect |
| U081 | no claim | list numbers |
| U082 | ok | discharge.sh cdo step |
| U083 | ok | discharge.sh cdo step |
| U084 | no claim | list numbers |
| U085 | ok | discharge02 load, ST_Value at centroid |
| U086 | no claim | list numbers |
| U087 | ok | discharge03_wsd.sql accumulation |
| U088 | ok | discharge03_wsd.sql accumulation |
| U089 | ok | discharge03_wsd.sql accumulation |
| U090 | no claim | list numbers |
| U091 | ok | discharge03_wsd.sql order filter and comment |
| U092 | ok | discharge03_wsd.sql order filter and comment |
| U093 | no claim | list numbers |
| U094 | ok | discharge.sql lut copy |
| U095 | ok | discharge.sql watershed-code filter; fwapg extras/discharge README |
| U096 | ok | discharge.sql watershed-code filter; fwapg extras/discharge README |
| U097 | ok | discharge.sql watershed-code filter; fwapg extras/discharge README |
| U098 | ok | findings.md recount method and figures (database count not re-run here) |
| U099 | ok | discharge.sh and discharge SQL, seconds-per-year conversion |
| U100 | ok | discharge.sh and discharge SQL, seconds-per-year conversion |
| U101 | no claim | heading |
| U102 | dated | February 2026 quote, not re-fetched |
| U103 | ok | PCIC user guide / pcic_hydrology.md variables, naturalized |
| U104 | ok | pcic_channel_scale.md portal address |
| U105 | ok | chyp import_data.sh domain list |
| U106 | ok | chyp import_data.sh domain list |
| U107 | ok | chyp import_data.sh domain list |
| U108 | dated | API read of 2026-10-07 |
| U109 | ok | chyp import_data.sh field names |
| U110 | ok | pcic_hydrology.md, correspondence of 2026-07-20 |
| U111 | dated | API read of 2026-10-07; consistent with U110 |
| U112 | ok | chyp FwaNameSearch and fwa_index.json |
| U113 | ok | chyp and hydromosaic-db READMEs |
| U114 | ok | chyp and hydromosaic-db READMEs |
| U115 | ok | pcic_hydrology.md and pcic_channel_scale.md runs; 3 x (1 + 8 x 2) = 51 |
| U116 | ok | pcic_hydrology.md and pcic_channel_scale.md runs; 3 x (1 + 8 x 2) = 51 |
| U117 | ok | user guide run years; the API year is dated 2026-10-07 |
| U118 | dated | API read of 2026-10-07; consistent with the Series bullet |
| U119 | dated | API read of 2026-10-07; consistent with the Series bullet |
| U120 | no claim | heading |
| U121 | dated | 2026-10-07 reads; 2,319 km2 checked in HYDAT |
| U122 | dated | 2026-10-07 reads; 2,319 km2 checked in HYDAT |
| U123 | dated | 2026-10-07 reads; 2,319 km2 checked in HYDAT |
| U124 | dated | month count and n checked in HYDAT |
| U125 | dated | month count and n checked in HYDAT |
| U126 | no claim | table header |
| U127 | dated | gauge means and n checked in HYDAT; ratios re-computed |
| U128 | dated | gauge means and n checked in HYDAT; ratios re-computed |
| U129 | dated | gauge means and n checked in HYDAT; ratios re-computed |
| U130 | dated | gauge means and n checked in HYDAT; ratios re-computed |
| U131 | dated | gauge means and n checked in HYDAT; ratios re-computed |
| U132 | dated | gauge means and n checked in HYDAT; ratios re-computed |
| U133 | dated | gauge means and n checked in HYDAT; ratios re-computed |
| U134 | dated | gauge side checked in HYDAT; ratios re-computed |
| U135 | dated | gauge side checked in HYDAT; ratios re-computed |
| U136 | dated | gauge side checked in HYDAT; ratios re-computed |
| U137 | ok | literature_evidence.csv data row 121 |
| U138 | dated | follows from the dated model values |
| U139 | ok | flow_requirements.md |
| U140 | ok | life_history_timing.csv BULK row against the table |
| U141 | ok | follows from the Houston table |
| U142 | ok | pcic_channel_scale.md; consistent with U032 |
| U143 | ok | pcic_channel_scale.md; consistent with U032 |
| U144 | no claim | heading |
| U145 | ok | pcic_hydrology.md 'Terms' |
| U146 | ok | pcic_hydrology.md 'Terms' |
| U147 | ok | re3data record fetched 2026-12-30 |
| U148 | ok | LICENSE files of the PCIC repos |
| U149 | ok | fwapg load.sh and README |
| U150 | ok | fwapg load.sh and README |
| U151 | ok | pcic_hydrology.md 'Terms' |
| U152 | ok | pcic_hydrology.md 'Terms' |
| U153 | no claim | heading |
| U154 | ok | NewGraph fwapg #6, PR #22, load.sh on its default branch |
| U155 | ok | fwapg#68 open; fresh and link reads above |
| U156 | no claim | heading |
| U157 | dated | record of 2026-10-07 |
| U158 | ok | pcic_hydrology.md 'Access and robots.txt' |
| U159 | no claim | instruction; shell variable |
| U160 | no claim | instruction; shell variable |
| U161 | dated | probe result of 2026-10-07 |
| U162 | no claim | commands, not run |
| U163 | no claim | commands, not run |
| U164 | no claim | commands, not run |
| U165 | no claim | commands, not run |
| U166 | no claim | commands, not run |
| U167 | dated | 2026-10-07 timing |
| U168 | dated | consistent with pcic_hydrology.md domains |
| U169 | dated | 2026-10-07 reads |
| U170 | dated | 2026-10-07 reads |
| U171 | dated | 2026-10-07 reads |
| U172 | ok | research/modelled_discharge.md sections, row against file |
| U173 | ok | research/modelled_discharge.md sections, row against file |
| U174 | ok | research/modelled_discharge.md sections, row against file |
| U175 | ok | NEWS bullet, what it was re-read against: file header |
| U176 | ok | NEWS bullet, what the file now opens with: file's first section |
| U177 | ok | NEWS bullet, no definition, grade or code change: git diff --stat of the branch |

## Findings

One defect.

- **[severity: fragile]** research/modelled_discharge.md:15-18 (U004, U006) — The first section does not say that wet's `pick` is natural flow, with no dam operation or licensed water use in it. The water balance is calibrated on unregulated gauges only (wet `water_balance_method.md` line 335: `wet_station_select()` keeps `REGULATED = 0`), and PCIC's channel-scale flow is naturalized where flow is regulated (wet `pcic_hydrology.md` line 40). The file says "naturalized" only of PCIC's portal product further down (lines 159-160), not of `pick`, and the lead's list of limits ("normal years only", routed flow further down the river) reads as complete. A reader would take `pick` below a large dam or a heavy diversion as the water a fish meets there, and set it against a flow need. `research/large_rivers.md` line 56 states the limit: "MAD is modelled natural flow. Below a large dam it is not the flow the fish meet". The omission predates the branch; one clause in the lead would close it.
  - **Rule:** none
  - Written or reworded by an earlier round's fix: no. The limits sentence dates from c8c28e5e; d0c355d0 and 74fca8e4 reflowed it and added text around it without changing what it says.

## Other tracked files

`git grep modelled_discharge`, outside planning/ and scripts/logs/: CLAUDE.md, data-raw/segment_flow_resolution_check.R, research/chinook_stream_size.md, research/chinook_window_flow.md, research/discharge_resolution.md, research/flow_requirements.md, research/habitat_thresholds_tuned.md, research/ip_models.md and research/README.md were read at the citing lines; NEWS.md's new bullet is U175 to U177. None states something this branch has changed. A further search for statements that link does not read wet's flow, or that `default`'s flags rest on fwapg's table, found none outstanding.

Private text in the research and NEWS hunks (credentials, hosts, ports, local paths, links to private repositories): none found; the organisation repositories the file names are public.
