# knowledge

Watershed-group fisheries background for British Columbia: the past-report corpus (EcoCat
reports filed to Zotero → ragnar stores built by cred → content tags), provincial fish records (FISS data submissions
and the FDIS electrofishing export), the cited habitat literature, and the habitat thresholds
tested against them. The unit of work is the **watershed group**; downstream report and model
repos consume snapshots from here instead of carrying the pipeline.

## Repository Context

**Repository:** NewGraphEnvironment/knowledge, public since 2026-11-01 (#56); the pkgdown site is
<https://newgraphenvironment.github.io/knowledge/>
**Primary Language:** R, with Python (`0153`, `0270`) and workflow JS (`wf_*.js`)
**Origin:** seeded in September 2026 with history from an earlier fish-passage reporting template.
Issue and PR numbers in the seeded history and in `planning/archive/2026-07-*` refer to that repo.

## Layout

- `R/`, `man/`, `tests/` at the root — R package `knowledge` (`pak::pak("NewGraphEnvironment/knowledge")`).
  Only code that has run on two regions graduates here. `.Rbuildignore` keeps `data/`, `scripts/`,
  `planning/` and `research/` out of the build, and `tests/testthat/test-data-dir.R` keeps `.R` and
  `.rda` files off the top of `data/`, where `pkgload::load_all()` would source or load them.
- `vignettes/tuning-chinook-rearing.Rmd` — "Tuning habitat: chinook rearing", the case study of chinook rearing (#62). The
  tuning articles are one series, `tuning-<name>` (#118), laid out as hubs and spokes (#291): `_pkgdown.yml` groups them as
  "How the tuning works" (the methodology article, the hub, then the stream-splits article) and "What the tuning found"
  (the outcomes article, the hub, then each case study, `tuning-<species>-<stage>`), with one internal article, a spoke
  of the method hub, and redirects their earlier names. A hub section answers its question in a few sentences (three to five so far)
  and links the spoke; the spoke opens with a line linking that section back and defines its own terms;
  `test-pkgdown-navbar.R` holds each section's order, hub first, and every hub-spoke link (a section of one article,
  "Past reports", has no spokes). Their prose says "fish
  habitat definition" at first mention and "habitat definition" after, never "rule" (#156). A package or lower-case
  tool name (`link`, `wet`, `bcfishpass`) is in code font at every mention and linked at its first only (#258; the
  methodology article's "Software and citation" links four again, and the text it prints from its bundle is #201's).
  Three things to know, found by rendering before and after and comparing the text and then the attributes: after a
  code span pandoc can turn a straight apostrophe into an opening quote, in prose and in a table's string alike, so
  write the possessive with the apostrophe itself (`` `link`’s ``); an HTML kable's caption, footnote, header and cells
  take a backtick as prose does, with the default `escape` (pandoc reads markdown inside HTML blocks), so they need no
  `<code>` tag and no `escape = FALSE`; and knitr gives a figure's alt text the caption's source, backticks and all,
  so each article's setup chunk strips them with a `fig.cap` hook, which must hand knitr a call, since a caption
  built by `paste0()` is not yet evaluated when the hook runs. The outcomes article's table and the methodology
  article's tables of close calls and of settings are `chef`'s (#500). A table prints a definition through
  `.knw_rule_short()` (`R/rule_short.R`; a file of its own, because the research pages pin `R/tuning_report.R`), and a
  paragraph under the table, not a kableExtra footnote as the shared rule below has it, says how to read it: pkgdown makes
  every table a block that scrolls sideways, so on a phone a footnote as wide as the table is cut off. Pass
  `chf_kable()` `scroll = FALSE` and `row.names = FALSE` (a column from `vapply()` is named, and a row-name column shifts
  `col_width_min` by one). A `chf_lt()` cell is drawn in the browser, so it needs `<code>`, not a backtick. The chinook article reads
  `inst/vignette-data/`, which `data-raw/vignette_chinook.R` writes from the tune and compare tables and the
  database (`SCHEMA` names the run's schema, as `0320` and `0330` take it). A promotion (`0335`) reruns it, and only a
  promotion changes its sources, because `tests/testthat/test-vignette-data.R` fails when a tracked source's md5 moves
  (#111). It takes the tuning log of the run its CH rearing summary names (`tune_run`), not the newest. Every number in its prose is computed inline from those files. Its references
  are `vignettes/tuning-chinook-rearing.bib`, which `data-raw/vignette_bib.R` writes from the group library through Better
  BibTeX (Zotero must be running): rerun it after any citation change. It refuses a key Zotero does not return, strips
  each entry's local attachment path, and sets software versions from the run's ledger, one token each, because
  citeproc prints a version with a space as "Versions …". Its map is interactive only when pkgdown builds the site
  (`IN_PKGDOWN`), on Esri's World Topographic Map. Check a cited
  claim against the PDF's text: cred's `crd_aud_verify_all()` cuts each claim at the Rmd's line breaks and matches
  unrelated passages (#79). Its numbers can come from two link builds: the tuning's (`meta$link_sha`), which scored
  link's rule at sites, and the comparison's (`config_sha` in its tables), which regenerated the habitat totals and the
  map. Under #145's run they differed and disagreed on lines through wetlands; since the minimal network's promotion
  (2026-11-13) both are link's minimal build at one commit, and the totals and map are that network's, not the full
  one link draws habitat on. So a sentence about link's near-river handling, and every site or group count or km,
  names the build, network and population it holds for (#143). The register's `code:` phrases in
  it are matched one line at a time and must each stay whole on one line.
- `vignettes/tuning-method.Rmd` — the methodology article (#93), "Tuning fish habitat definitions with fish sampling
  records": the reference home for the method and its citations. A species article (the chinook one first, #64) gives
  its own records and result in a sentence or two and links it rather than restating the method. It reads `inst/vignette-data/method.rds` (and, for its `#cuts` section, `cut_points.rds`), which `data-raw/vignette_method.R` writes from
  `inst/method/pipeline.csv` (the steps) and `inst/method/settings.csv` (every number that shapes a result, with where
  its value lives); the script refuses to run with its code or registers uncommitted. A promotion reruns it, last; it
  reads the ledger the published tables name (`knw_run_ledger()`), and refuses on a machine whose `data/fdis/derived`
  is not that build's evidence. `tests/testthat/test-settings-register.R` fails when a register value and the code
  disagree: change both together, and add a row for any new number that shapes a result (the test cannot see one with
  no row). Beside it, `inst/method/baselines.csv` (#139, #280, #331) is the baselines register: one row per species × stage × part
  of link's `default` rule we stand behind (grayling's and chinook's six each), with the link version that holds it (or `proposed`), its sources
  (`literature_evidence:<row>`, `gr_use:<response>:<variable>:<class>`, `hagen_segments`, `borrowed:`, `start`), purpose
  and standing; `test-baselines-register.R` holds each row with a version to link's `default` at tag `v<version>` in the
  checkout `LINK_REPO` names (default `../link`), and `0320 START=register` (DEV only) reads the tuning's start from it. A cited literature row must match its register row's species, stage (an
  `overwintering` row is not rearing) and parameter, and every row it cites or names is read against its PDF first (#331).
  Beside them, `inst/method/checks.csv` is the check register (#232): the tuning's stability checks in the order every
  research page prints them, each with the tables and columns it reads, what it counts, its question and its value,
  limit and direction as R expressions over the tracked tables and existing `settings.csv` keys (a check with no
  comparator is `reported`, and a stage the comparison does not run, BT spawning's catch rates, is `NA`). It adds no
  setting, so an edit to its prose does not stale `method.rds`, but one that moves a check's value, limit or verdict
  does: `method.rds`’s `outcomes` (#291) carries each key's checks pointing away and the value, limit and direction of
  every check not `reported` (#455), and pins the tables they read; `R/checks_register.R` reads, checks and evaluates it, and
  `test-checks-register.R` holds it on its own, on made-up tables and on the seven keys' real ones.
  `test-vignette-data.R` holds `settings.csv` to the copy in `method.rds` on every column the article prints
  (all but `where` and `note`), so a changed value, label, unit, step, source, tested or issue, or a row added or
  removed, stales the bundle and a moved `where` path does not (#118). `method.rds` pins each grade table's tracked record (`data/tune/<key>_grades_record.csv`), not the table
  (#119), and the md5s of the ignored evidence it was built from, which `test-vignette-data.R` checks wherever they
  exist, so on a machine whose copies differ it fails there and nowhere else (CI has no `data/`). A checkout without
  them restores them with `PULL=TRUE scripts/0336-archive.R`, the run its records name, `data/fdis/build/fish.rds` among them
  (read by `0320` and, for the Bayesian-practice article's group counts, `vignette_method.R`; held to the run's ledger
  since #214). A build archived before #214 lacks it, and `HAULS=recorded PLACE=FALSE 0230` rebuilds it with no database (byte-identical under the
  R that wrote the build: an RDS header carries the writing R version). The methodology article's references come from `data-raw/vignette_bib.R` with the chinook article's. A draft article is named
  `vignettes/_<name>.Rmd`: pkgdown skips it, `.Rbuildignore` keeps it out of the tarball, and pkgdown.yaml fails if
  one reaches `docs/articles/`.
  Its `#terms` section defines the codes and words the settings and step lists use (#299), and each step's settings
  fold links it; a new code in a setting the edge-type list lacks stops the build.
- `vignettes/tuning-stream-splits.Rmd` — "Splitting streams at fish records shifts the steepest slope mapped as habitat" (#149): the share
  of sites starting their own segment on three networks, three example sites, chinook rearing on four setups and a
  group map. It reads `inst/vignette-data/cut_points.rds`, which `data-raw/vignette_cut_points.R` writes from a stage
  that `data-raw/cut_points_stage.R` copies on the database's host into the ignored `data/stage/` (both builds, the
  setup runs, the evidence), and `cut_points_places.rds` (`data-raw/vignette_cut_points_places.R`). The stage stays on
  that host; the bundle needs nothing else, and the staged md5s are tested only where the stage exists. The methodology
  article's "Does where `link` cuts a stream change the habitat definitions?" (`#cuts`) answers it in brief and links it, reading
  `cut_points.rds` for its two numbers; a promotion does not rebuild that bundle, so the section's guard stops the build
  when the methodology bundle's chinook rearing pick no longer matches the bundle's `minimal` setup (the published
  network since 2026-11-13, #120; the bundle's setup `published` is #145's full-network run).
  Its maps fetch Esri tiles when it builds, so a build needs network. Internal names (bundles, scripts, tests) keep
  `cut_points`.
- `vignettes/tuning-outcomes.Rmd` — "What the tuning changed in each fish habitat definition" (#291), the hub of what
  the tuning found: one table of the tuned keys beside `link`’s `default` at the version the tuning ran against (dated,
  since `link` has moved since), and a section per species, each life-history sentence cited to a literature row read
  against its PDF. It reads `method.rds`’s `outcomes`, one row per key with a summary and its checks' values (bar the `reported` ones, so a
  sentence can say which half of a check pointed away, #455), which `data-raw/vignette_method.R`
  builds with `.knw_report_outcomes()`, the helper behind `research/tuning/README.md`’s table, so the article and the
  research pages cannot differ; `test-vignette-data.R` holds `outcomes` to a fresh run of the helper and to the chinook
  bundle. Its links to the research pages are typed, and `test-tuning-report.R` holds them to `research/tuning/`, so a
  new page means a new link.
- `vignettes/tuning-bayesian-practice.Rmd` — "Checking the tuning of fish habitat definitions against Bayesian practice" (#204): states
  `research/bayesian_alignment.md`'s findings for a reader, with *Statistical Rethinking* and *BDA3* cited, and what
  is tested next. It sits in `_pkgdown.yml`'s `internal` section, so pkgdown builds it at its own URL and leaves it out
  of the articles index and navbar (not out of `sitemap.xml`, the site search or the installed vignette index); the
  methodology article's `#bayes` links it. Because that section has no navbar entry, `_pkgdown.yml` writes the Articles
  menu out by hand (pkgdown would add "More articles..."), and `tests/testthat/test-pkgdown-navbar.R` holds the menu to
  the sections (run by the pkgdown workflow, since R CMD check has no `_pkgdown.yml`). It reads `method.rds`, whose `scope` (each published key's groups, split into
  both outcomes, all caught and none caught, and the grade gate) `vignette_method.R` writes for it through the tuning's
  own population code (`.tune_population()`), stopping unless it reproduces the summaries' group counts, so a promotion
  keeps it current. It also reads `cut_points.rds`, which a promotion does not rebuild, so like the methodology
  article's `#cuts` its guard stops the build when the two bundles' chinook rearing picks part, when their visit tables'
  md5s differ (a promotion onto a new evidence build) or when their key sets differ. Its glossary closes it. Its book quotes are checked against the PDF
  pages by `MD=vignettes/tuning-bayesian-practice.Rmd Rscript data-raw/bayesian_alignment_check.R`; rerun that after
  any change to its quotes.
- `vignettes/planning-method.Rmd` — "How the fish passage priorities in past reports are mapped" (#1), the menu's
  "Past reports" section on its own: what a priority on `data/rag_priorities.gpkg` is, which reports were read, how a
  table becomes rows, how a row is matched to a PSCIS crossing and placed, how far a point can be trusted and what the
  map misses, written for reports to port as a methods appendix (`/vignette-to-appendix`). It reads
  `inst/vignette-data/planning_method.rds`, counts only (no crossing, stream or position, since the report text's terms
  are open, #361), which `data-raw/vignette_planning.R` writes from `data/priority_farmed_all.csv` and both layers of
  the GeoPackage with `0162`'s own functions taken from its text; `tests/testthat/test-vignette-planning.R` fails when
  either source's md5 moves, so a rerun of `0161` or `0162` stales the bundle, and the article's prose and guards
  follow it by hand. Its references come from `data-raw/vignette_bib.R` with the tuning articles'.
- `research/tuning/` — one generated research page per tuned key, `<species>_<stage>.md` (chinook rearing and bull
  trout's two so far; the other tuned keys follow, #211, #232, #413), and `README.md`, the table across every key with a summary. `data-raw/tuning_reports.R`
  (`KEYS=`) writes them through `R/tuning_report.R` from the tracked tables and a hand-written block per page,
  `research/tuning/blocks/<page>.yml` (`_opening.md` is the README's opening). A block's prose types no digit outside a
  placeholder, `{expression}` over the facts, nor inside one bar a cited row's number or a formatter's digits (a typed
  digit stops the generator, bar an issue reference or a literal the block allows with its reason; a number word or a
  base R value is not caught); its expectations must each return one `TRUE`, and test only the claims written for; a literature row it cites
  is held to its eight fields and its line's md5, and read against its PDF before it is cited. The generator refuses a
  summary, grade record or thresholds rows of another run or rule and a comparison of another rule or link commit (the
  key's `_checks.csv` is not refused), refuses a declared source that is untracked or outside the tree, writes nothing on a refusal, takes the
  comparison's totals from its `ALL` row, and prints no floodplain hectares: it says they are withheld unless every row
  of `data/compare/floodplain.csv` for the key names this tuning run, and that it does not yet print them when they do. It
  words a page by the summary's `response` (rearing's catch, spawning's spawner evidence; any other stops), and refuses
  graded km that disagree with the grade's verdict, a `change_pct` that is not finite where `default` draws km (a group where
  it draws none is named and left out of the range), a blank threshold the pick does not explain and a gain through an allowance
  the pick lacks (#413). A page carries no wall-clock date (its `Verified` date is its tuning run's) and pins the md5 of the files it reads,
  the register's tables (from `checks.csv`'s `tables`) and its generator's code among them, and whether its article exists; the README carries no pins;
  `test-tuning-report.R` holds every committed page and the README to a fresh run, byte for byte, where `research/` and
  `data/` exist. A page names its figures in #398 and, until then, the article's. Edit the block, never the page. A block written from another
  key's carries that key's assumptions (chinook's: a juvenile-only catch, every group drawing `default` km): read each of its sentences against this key's code and rows, which #413's review found one at
  a time over four rounds.
- `scripts/` — the run order (`scripts/README.md`), calling the package (`pkgload::load_all()` from
  the root) and `cred`. Legacy literals in scripts are fixed forward as they are touched.
- `data/<wsg>/` — per-group snapshots (csv/md) and small spatial deliverables (gpkg/kml). Tracked.
- `data/` root — cross-group tier: `corpus_tags.csv`, `priority_farmed_all.csv`,
  `zotero_key_map.csv` (`data-raw/store_key_map.R`: one row per document of `fraser`, read from cred's item record,
  with its Zotero item, report id and watershed group, which `0154` reads; #338, #374), `rag_priorities.{gpkg,kml}`, `nfc.gpkg` and `nfc_coverage.gpkg` (`0225`: the placeable
  no-fish sites of every group `0220` parsed, and one polygon per group with its counts, each row stamped with the
  commit that built them; report repos read them from the raw URL at a commit, #248; a site whose only fish were seen
  is in it, and `fish_seen`, not `nfc_source`, marks every site where fish were seen, #403), `fdis_repeat_surveys.csv` (FDIS copies `0230` drops, #35), `fdis_split_hauls.csv` (FDIS rows that share a method and time and hold two or more species, each group read as one haul, passes or unsure; #499),
  `fiss_site_species.csv` (every workbook site × species × method `0250` reads, all species, with its dates, UTM and
  FDIS judgement; `n_caught` the fish in hand and `n_seen` the fish seen and not caught, #403), `fiss_seen_rows.csv` (the
  Step 2 rows a word search over the comments finds, bar those recorded by an observation method, one line per form row
  read with its reading: the fish of its total seen and those it names beyond it, often none;
  `data-raw/fiss_seen_candidates.R` finds the rows to read, #403) and `fiss_bcfishobs_class.csv` (each workbook site × species classed against bcfishobs by
  `knw_bcfishobs_match_workbook()`, one row per unit and matched record; `data-raw/workbook_bcfishobs_class.R`, #333; a
  fresh bcfishobs load's reading is `fiss_bcfishobs_class_<yyyymmdd>.csv`, #384), `life_history_timing.csv` (seeded by `0260`,
  then hand-edited; read with `knw_timing_read()`), `literature_evidence.csv` (cited habitat-threshold
  values with verbatim quotes, read with `knw_literature_read()`, gated by `0280`; a row stating an
  intrinsic-potential model's threshold carries that model's `model_id`; a temperature, air-temperature or
  degree-day value names its `metric`; a `fish_length` row is a body length tied to first-winter survival, in `mm`, whose `metric` names the length type (#47); a `groundwater` row is a statement with no value; a `leap_height` or `swim_speed` row is what a fish can do, the basis of a passage limit, and carries no model parameter (#234); `discharge` is stream
  size and `instream_flow` a flow need: a valued one names its `metric`, and none carries a model parameter),
  `ip_model_registry.csv` (one row
  per IP model × species × stage: how it sizes streams, its confinement variable, its validation, with its
  flow claim and any validation claimed each quoted; read with `knw_ip_read()`, gated and link-checked by
  `0280`),
  `bt_rear_use_curve.csv` and `habitat_weight_bt_rear.csv` (BT rearing use by gradient class from FDIS
  visits on link's segments, and the candidate weight per class; `0290`-`0292`, `research/habitat_weights.md`),
  `bt_spawn_evidence.csv` (BT spawner-evidence rates by gradient class; `0293`, `research/bt_spawning.md`),
  `ch_mad_use.csv` (CH detection by wet's MAD class and, on small streams, by distance to a large river,
  from FDIS visits; `0294`-`0295`, `research/chinook_stream_size.md`),
  `window_low_flow_gauge_years.csv`, `window_low_flow_gauges.csv` and `window_low_flow_run.csv` (each life-stage
  window's mean, 7-day minimum and minimum by year at every natural HYDAT gauge in the lon/lat box wet pools for each
  timing group, approved days only; the summary per gauge and window against the 1981–2010 normal, with the group the
  gauge lies in and wet's lake-outlet flag; and the run record naming the HYDAT release and wet's commit;
  `data-raw/window_low_flow.R`, `research/window_low_flow.md`, #227),
  `segment_low_flow_gauges.csv`, `segment_low_flow_reach.csv` and `segment_low_flow_run.csv` (September at every
  gauge `window_low_flow_gauges.csv` lists under BULK; the km and segments of the upper Bulkley mainstem above the
  Morice in each class against its 1 m³/s September need, per flow source and reading, never a flow per segment; and
  the run record; `data-raw/segment_low_flow_flag.R`, `research/segment_low_flow.md`, #448),
  `gr_use.csv` (GR detection by gradient, channel width and MAD class on the tuning's own GR rearing population,
  effort-corrected, with stream-bootstrap intervals; `data-raw/grayling_use.R`, `research/grayling_habitat.md`, #140),
  `ch_rule_{tune,curves,flips,compare,checks,change}.csv` (the tuned CH rearing rule: every rule's held-out
  score on the main reading, with each other reading's region and picks, the GAM curves, flow-source flips, and the rule beside `default` on link's segments; `0296`-`0298`,
  #54's record, archived at `planning/archive/2026-10-issue-54-chinook-rearing-tuned/chinook_rearing_tuned.md`),
  and
  `habitat_modelling_{members,additions}.csv` (what `0270` puts in the group's `Fisheries/habitat_modelling`
  collection, which with the species collections feeds the `habitat_modelling` store), and
  `temperature_{members,additions}.csv` (what `0270 --collection temperature` puts in `Fisheries/temperature`, the sole
  input of the `temperature` store), and `flow_{members,additions}.csv` (what `0270 --collection flow` puts in
  `Fisheries/flow`, the sole input of the `flow` store; #44, `research/flow_requirements.md`), and
  `bull_trout_{members,additions}.csv`, `grayling_{members,additions}.csv` (what `0270 --collection <name> --parent
  9U54XAND` puts in `species/bull_trout` and `species/grayling`, the inputs of the `bull_trout_grayling` store; hand-curated
  collections, so the files list what the cleanup ensured, and 0270 never removes a member; #122; `species/bull_trout`
  is also the sole input of the `bull_trout` store, its recovery, management and monitoring documents, and one of
  `habitat_modelling`'s, #194), and
  `sturgeon_{members,additions}.csv` (the same for `species/sturgeon`, the sole input of the `sturgeon` store: the
  White Sturgeon recovery documents, the NWSRI's reports and curated Nechako mainstem history; #124), and
  `westslope_cutthroat_{members,additions}.csv` (the same for `species/westslope_cutthroat`, the sole input of the
  `westslope_cutthroat` store: the management and recovery documents, East Kootenay monitoring and the Environmental
  Damages Fund's Elk Valley reports; #190), and
  `coho_{members,additions}.csv` (the same for `species/coho`, the sole input of the `coho` store and one of
  `habitat_modelling`'s: the core coho freshwater habitat and life-history literature, the DFO Interior Fraser coho
  assessments, COSEWIC 2002 and 2016, and the reports behind upper Fraser coho records; #284), and
  `sockeye_kokanee_{members,additions}.csv` (the same for `species/sockeye_kokanee`, the sole input of the
  `sockeye_kokanee` store and one of `habitat_modelling`'s: telling kokanee from juvenile sockeye, kokanee above
  barriers and in sockeye lakes, introduced kokanee, and the core life history of both forms; hand-curated, so the
  files list what the build ensured, and 0270 never removes a member; #304), and
  `passage_limits_{members,additions}.csv` (what `0270 --collection passage_limits --parent ESNB4BQB` puts in
  `Fisheries/Fish Passage/passage_limits`, the sole input of the `fish_passage` store: the sources of link's access
  gradients and the leap and speed behind them; the rest of `Fisheries/Fish Passage` stays out; #234), and
  `statistics_{members,additions}.csv` (what `0270 --collection statistics --parent top` puts in the top-level
  `statistics` collection: the texts the method is read against; #95), and `detection_{members,additions}.csv` (what
  `0270 --collection detection --parent LP4R4VYR` puts in `statistics/detection`: the methods literature for
  detection, occupancy, removal, eDNA, camera surveys and diversity; #216; the `statistics` store is built from the
  whole `statistics` tree: those two collections, `survey_design` and `model_selection`), and
  `zotero_attachment_verdicts.csv` (what `0275` did to each group item with several PDFs or wrong fields, one decided
  row per item, kept as the record; #126, #151), and
  `zotero_duplicate_groups.csv` (the verdict on each group of central records that look like one work, whether or not a store
  reads one: `merge`, `different` or `left`, with why, Zotero keys only; `data-raw/zotero_duplicate_groups.py` lists the groups and
  exits 1 on one with no verdict or a merge not carried out, and its `--detail` prints titles, so its output is never committed; #482, #521), and
  `zotero_library_triage.csv` (each item of the five satellite group libraries and of the personal library, `user` in
  `group_id` (#295, #313), whether the central library holds it
  and by what evidence, whether it holds the item's file (`central_file`), and the verdict on each it does not, `present`,
  `merge` or `discard` (a personal row's are `present`, `merge` or `keep`, left where it is), with who decided each row (`decided_by`: the script rewrites every column of its own rows each run and refuses one
  whose verdict or reason was edited; a `hand` row keeps its verdict and reason, and a hand `present` its key); Zotero ids only, since a
  satellite library's name or titles can name a client; `data-raw/zotero_library_triage.py`, #13; a hand `present` whose
  reason starts `same document:` counts its files as held while its central copy holds a file), and `zotero_library_merges.csv` (what `0276` carries into the
  central library: a `copy` row per `merge` verdict with its collection (and, for a standalone attachment, the record made
  from its file, `fields`), an `upload` row per `present` item whose central copy held no file (`central_file` `none`),
  a `file` row per central copy that joins a collection, and the files a row carries where not all; Zotero ids only;
  #251, #313), and
  `thresholds.csv` and `thresholds_groups.csv` (the tuned thresholds per species × stage × component in link's
  parameter names, with the near-river pair's scope where a rule has one (`near_river_scope`, from the comparison's
  tuned structure), and link's build the rule was scored on in link's own tokens (`link_tokens`, from the grade
  records), and the groups each rule was scored on; `0325`, #57, #73, #219; `ONLY=thresholds 0325` builds and
  publishes them alone from tracked files, with no grade table or database). `data/tune/` holds the tuning run's
  per-rule scores and curves (its grade tables and fitted curves are ignored; each grade table's record,
  `<key>_grades_record.csv`, is tracked, and `0336` keeps the tables in the bucket's private `archive/knowledge/`, with
  `data/archive_index.csv` saying where, #119, `research/run_archive.md`), `data/compare/` the comparison
  tables (its catalog cache and interactive maps ignored), `data/publish/` the Parquet sets (ignored).
  `data/tune/exception/` (tracked, #63) holds `data-raw/exception_evidence_check.R`'s reading of the near-a-river
  exception on the run its run table names (each key's gap on its grid and its curve with and without distance); a
  promotion does not rerun the script, so it is rerun by hand after one; `0325`, `0330` and `knw_thresholds_table()` do
  not read it.
  `data/tune/grad_ext/` and `data/compare/grad_ext/` hold `0322`'s CH rearing run on a gradient ladder extended to
  30 % (#67, on the evidence build before #73; the main run carries that ladder for every species since #68);
  `0325`, `0330` and `knw_thresholds_table()` do not read them, because they list their directories non-recursively;
  `data-raw/vignette_chinook.R` reads `data/tune/grad_ext/` into the chinook bundle, whose article no longer quotes it
  (#143). `data/compare/gpkg/` (ignored) holds one GeoPackage per species × stage, the comparison's view for QGIS
  (#81): `0330` writes them only when asked (`GPKG=TRUE`, or `STAGE=gpkg`, which with `TUNE_DIR=data/tune` writes the
  promoted run's here without a promotion; #173), so one can be older than the tables, and its `run` table says which
  run wrote it. `0330` draws no maps; the README figure and the chinook article draw the only example maps. `data/tune/candidate/<run>/` and `data/compare/candidate/<run>/` (ignored, #111)
  hold the full runs of `0320` and `0330` until `0335` promotes one, and the `replaced_<stamp>/` archive of what each
  promotion replaced (promoting it undoes the promotion); `data/tune/dev/` (ignored) holds `DEV=1 0320`, its log and
  its `pick_report.csv`. The tracked tables change only by promotion.
- `data/rag/` — ignored local cache of the ragnar stores. Source of truth is `s3://fresh-bc/rag/` (not public).
- `data/fdis/` — ignored cache of the FDIS export (`0230` syncs it) and of the visit tables built from it
  (`data/fdis/derived/`; `0299` publishes them as `knowledge/fdis/v3`, uploaded 2026-12-23 from the published
  evidence build (#219). `PULL=TRUE` writes a published version's tables to it as CSV: v3 by default, `VERSION=v2` the
  pre-#57 set that the frozen one-species analyses (`0291`–`0293`, `0295`, `0297`, `0298`) read. It rewrites them from the Parquet, so its evidence tables are not the bytes the
  grade records pin; the published evidence itself comes back with `0336 PULL=TRUE`).
- `data/nuseds/` — ignored: each release of DFO's NuSEDS All Areas zip (`knw_nuseds_fetch()`), the records `0340`
  builds from it through crate (`knw_nuseds_records()`, #108) and their published set. `data/nuseds_release.csv`
  (tracked) records each release built, and `data/nuseds_README.md` is the README of `knowledge/nuseds/v1`, which
  `0340 PUBLISH=TRUE` uploads. NuSEDS is OGL-Canada (`inst/NOTICE.md`). One row is one estimate (`act_id`): a
  population, stream (`gfe_id`) and year is unique, and a population, species and year is not.
  `data-raw/timing_nuseds.R` (#240) reads the published set over HTTPS and writes every group's and species'
  spawning windows to `scripts/logs/timing/`, beside the timing table's rows. A population whose watershed code
  crosses several groups (a mainstem) joins no group's window and is listed "apart" under each group, unless
  `data/nuseds_reach_groups.csv` (tracked, keyed by `gfe_id`) names the group its reach lies in. Add a reach there
  when a review places it. `data/nuseds_psf_changes.csv` (tracked) lists each record the Pacific Salmon Foundation's
  cleaned NuSEDS removed, moved or changed, with the reason from its code, and each that differs for no stated reason
  (`absent`, `unit_differs`), and `data/cu_du_decoder.csv` is
  its crosswalk from conservation unit to designatable unit, its bytes unaltered (join on `full_cu_in` with leading zeros
  dropped, per record); `data-raw/nuseds_psf_compare.R`, #285, `research/nuseds_psf.md`. A record absent from the
  Foundation's set is usually one with no number, not a doubted one.
- `data/flow_window/` — ignored: the window flow per FWA segment for every complete timing window
  (`data-raw/segment_window_flow.R`, #42), both of wet's sources from one published build; and
  `segment_low_flow.parquet`, the upper Bulkley's September flow and class per segment, source and reading
  (`data-raw/segment_low_flow_flag.R`, #448). `data/tune/flow_window/`
  (tracked) holds #105's Phase 1 tables (`data-raw/chinook_window_flow.R`) and #226's Phase 2 (chinook rearing tuned
  on late-summer flow beside MAD: `ch_rear_{readings,pairs,verdict,tune_run}.csv` and a directory per reading, from
  `data-raw/chinook_window_tune.R`), which `0325`, `0330` and `knw_thresholds_table()` never read;
  `research/chinook_window_flow.md` is their write-up (no window beats MAD, so the rule stays on MAD). Phase 2 scores
  a copy of the published evidence, ignored `data/fdis/derived_window/` (`data-raw/chinook_window_evidence.R`): the
  published tables with `flow_0801_0930` on every visit and the window walk's rows on `pick@0815-0915`, built without
  `0310`, so it has no ledger and `0320` cannot read it.
- `data/tune/parameter_sets/` (tracked, #276) — bcfishpass's example parameter sets reduced to their chinook rules at
  one pinned bcfishpass commit (`data-raw/parameter_sets_read.R`) and the rearing rules that cover enough of the 45
  groups scored beside the published chinook rearing grid (`data-raw/parameter_sets_score.R`, `ch_rear_*.csv`); and,
  from #323, the chinook spawning rules (the sets, link's `default` regenerated by fresh and the 168 exception-free
  ladder rules) scored against bcfishpass's known spawning reaches on link's minimal network
  (`data-raw/known_spawning_read.R` writes `ch_spawn_{known,presence}.csv`, aggregates only, the reaches re-read over
  HTTPS at the pin; `data-raw/parameter_sets_spawn_score.R`, on the database's host, writes
  `ch_spawn_{scores,by_group,nested,run}.csv`). `research/parameter_sets.md`
  is the write-up. `0325`, `0330` and `knw_thresholds_table()` never read it, and a chinook promotion stales the
  rearing tables (their run table names the tuning run they were scored beside); a new minimal build stales the
  spawning ones (their run table names the build).

## One discipline: everything here is public

The watershed group is an argument, never a project or a client. Nothing tracked here, and no
issue, PR or commit message, carries client or project identifiers, host or machine names,
database hosts, ports or logins, credential file paths, password-manager references, or links to
private repositories. This file is held to all of it. `planning/` is a record of the work and may
name what was removed, hosts included, but from 2026-10-16 it carries no
client or project identifiers and no home paths; the `planning/archive/` and `scripts/logs/` written
before then are left as they were. Context that needs any of them belongs in a private coordination
repo, not here. Credentials come from the environment (`PG*`, `ZOTERO_API_KEY` or the file `ZOTERO_API_KEY_FILE` names,
AWS). The #56
public sweep, `data-raw/public_sweep.py` (moved from the #56 archive by #411), is the check: it searches tracked files outside `planning/archive/` and
`scripts/logs/` (`planning/active/` for client slugs and local paths only), issue and PR text,
retitles and a branch's commit messages, and with `history` every earlier revision GitHub keeps.
Name the mode: `tree` and `commits` read the checkout and git and take seconds, while no argument means `all`, which adds
`github`, the API, and took over nine minutes on 2026-12-21 (#487).
Its patterns are a list, not the class: a new kind of identifier needs a new pattern. In the tree scan a new allowance for a measured false
positive is a (file, text) pair in the script's `ALLOWED`, never a whole file or pattern: a file name or URL allowance covers
that one token, and a text allowance (a model object's name in a test, one record id in a table) every occurrence of that
text in its file, so anything else, in an allowed file or another, still shows. The other modes read no `ALLOWED`: issue,
PR and commit text must not spell an allowed token. One retitle entry, which cannot be edited, is accepted by
`ALLOW_RENAME`, keyed on its event and matched text, and the project-name pattern itself passes over the backlog
sweep's branch name in every mode (#463).

Tracked data from other sources carries their terms, and `inst/NOTICE.md` lists each source with its files (it
installs with the package because `inst/vignette-data/` ships Freshwater Atlas geometry). A new tracked source
gets its row there, its licence read from the source's own catalogue record; one whose terms are unconfirmed goes
to an issue instead. The PSCIS snapshots stay tracked as incidental copies of an "Access Only" catalogue layer,
with the README pointing to the catalogue (Al, 2026-11-01). The sources NOTICE lists under "Terms not yet settled"
(the EcoCat-derived files, the files derived from bcfishpass, whose database is ODbL and share-alike, and the modelled
flows on the segments in `inst/vignette-data/`) are #361 (#76, which held them, was deleted): the repo went public on
2026-11-01 with them still open.

## Working notes

### Ragnar stores live in S3 through `cred`; a local ingest must be pushed

`.Rprofile` sets `options(cred.store_source = "s3://fresh-bc/rag/")` (committed there so it travels
with the repo; a project `.Renviron` would replace the user's, see Database access). A project `.Rprofile` replaces
`~/.Rprofile` the same way, so ours sources it first: on CI that file holds the Posit binary repository `setup-r` writes, and
without it every package built from CRAN source (#94). `cred::crd_store_connect("<store>")` pulls
and md5-verifies; `cred::crd_store_push()` uploads and merges the `log.json` manifest. After a
local write (a build or an update) the local md5 no longer matches the manifest, and the
next `verify = TRUE` connect **replaces the local file with the bucket copy**. Push first.
A push that failed partway (a dropped connection) leaves the same state, so read each push's result before any verified
connect: #172's reconnect after one replaced an updated `habitat_modelling` with the older bucket copy. To bring a
cred-built store up to date after a library change, `0150 ACTION=update` with the store's whole build list
(`scripts/README.md`): cred's `crd_store_update()` drops every document outside the keys it is given, so `0150` refuses
a store holding any document from outside Zotero storage (a harvest store, as `fraser` was until #374). From cred 0.8.1 an update
writes the store into a fresh file, the size a fresh build would be (NewGraphEnvironment/cred#48; before it, #194's
updates left 32 to 76 % of their blocks free, `habitat_modelling` 3.6 GiB holding 0.9, and an updated store was rebuilt
before its push); `scripts/README.md`'s `ACTION=update` bullet says what a rebuild reads that an update does not.

Every build and update needs the PDF reader held: from 0.1.6 `markitdown`, which `ragnar` takes unpinned, runs the
words of a two-column page together, and nothing reports it (#420). `0150` holds it for `build` and `update`, setting
`UV_CONSTRAINT` to `scripts/uv_constraints.txt` where the caller has not (#447, until cred holds the reader's version);
a build that calls cred another way needs the variable itself (`scripts/README.md`).

`crd_store_build()` reads the local `~/Zotero/zotero.sqlite`, takes the Better BibTeX citation keys it is given, and
names each document by its attachment's path (`storage/<attachment key>/<file>`), which `crd_search()` resolves back to
a citation key. From cred 0.13.0 it also records each document's parent item, library, attachment and version (#14),
and `0150 ACTION=check` (`crd_store_check()`) compares that record with Zotero now: a store built before reads
`not_recorded` until it is rebuilt or updated, and an update records kept documents' items but reads no page range
(nor a newer item version: a kept document whose item was edited reads `changed` until a rebuild, #357, #382). The path stays the document's
identity, so a document's name carries no watershed group (the harvest store `fraser` was until #374 named each
document `<EXTENT>__<reportId>.pdf`, and an attachment can still carry such a name). `fraser` is cred-built from
`regions/fraser` and its nine extent collections, 0153's (#374); the harvest store it replaced is kept in the bucket's
private archive (`data/archive_index.csv`, key `rag_fraser`). `data/zotero_key_map.csv`, which
`data-raw/store_key_map.R` writes from `fraser`'s item record, gives each document its report id and watershed group
(the extent collections its item sits in, joined by `;` for an item in several, and `fraser` for one in
`regions/fraser` and none of its extent collections), so `0154` runs with no Zotero; each row names the store copy it was read from, `store_md5`,
and `0154` refuses another. `pine` and `peace` are cred-built from collections of their own under Fisheries (#375, #376), `peace`'s
holding New Graph's five Peace and Parsnip reports on their own group items, the four whose repositories publish a PDF
with that PDF.

### Read `zotero.sqlite` from a guarded copy while Zotero runs

Under its old rollback journal Zotero held the file in exclusive locking mode, so a normal
read-only connection blocked and an `immutable=1` read taken during a sync could fail with
"database disk image is malformed" or see half a transaction (hit on every member right after
`0270`'s own writes started a sync). Since Zotero 10 the file is in WAL mode (header bytes 18-19
`02 02`; a plain read-only connection did not block on 2026-10-31, but the readers still copy,
which keeps them off the live files in either mode): a commit sits in
`zotero.sqlite-wal` until a checkpoint folds it into the main file, so a copy of the main file
alone, like an `immutable=1` read, opens, passes `quick_check` and silently misses it, and a sync
moves the `-wal`'s mtime while the main file's stays put (#127). cred 0.12.0's `crd_zot_snapshot()`
copies the main file with its `-wal`, keeps the pair only when both files' size and mtime held across the copy, and
folds the log into the copy; a cred build, update or check takes it whenever the `-wal` holds anything (the keys
`crd_search()` names fall back to the live file, with a warning, when the copy is refused), and `0150`'s
`collection_keys()` and `0280` read through it (#306, #337). `0270`'s `db()` (Python) alone keeps its
own guard: the pair copied (not the `-shm`, which SQLite rebuilds), kept only when both files' mtime and size and the
header's journal mode are unchanged across the copy, no rollback journal is open, and the copy opens and passes
`quick_check`. The header change counter is no guard: SQLite did not bump it per commit in Zotero's exclusive mode,
and need not in WAL mode. `data-raw/zotero_copy_check.R` runs cred's snapshot and read path and `0270`'s guard
on fixtures whose `-wal` holds rows the main file lacks; what each piece of the guard is for, measured by removing it
from the three scripts' guards as they stood on 2026-10-31, and cred's guard measured on the same fixtures, interference and stress, are
`research/zotero_database.md`. After a Web API write (`0275`, `0270`, `0153`),
build only once Zotero has synced it, the file as well as the item: a `replace` keeps the citation key, so a build before the sync takes the old
attachment again and gives no sign (#217, 2026-11-21). A synced row whose file has not downloaded, or whose older
file is still on disk (`syncState` 1 or 4), stops `0150 ACTION=build|update`, which names it (`R/zot_check_files.R`, #440). A stub (no file hash and `syncState` 0 or 2) is named and
passed, and `ALLOW_MISSING_FILES=TRUE` passes the rest. Zotero writes a row's hash only when the file is downloaded or
uploaded, so a hash alone does not tell a stub from a file still to come. From cred 0.9.0 a push's dry run prints only the pushed store's
manifest entry and the names of the others, and the push itself only the names; `0150 ACTION=push CONFIRM=TRUE` prints
its dry run first, so each push log holds its own store's entry and names no other repository (#290). The entry's `branch` and `head_sha` are read with `git -C` on the store file's directory, so push
from a checkout or worktree of the issue's branch holding a real `data/rag/` (a symlinked one resolves to the checkout
it points into; #223). A log to be committed
is written by the script, `LOG=<path>` on `0150` or `data-raw/store_key_map.R`, which writes the home directory as `~`,
drops duckdb's tempdir notice and writes nothing where a home or per-user temp path would survive; a log piped by hand is
not sanitized (#419). Citation keys are not unique across libraries (the same key names different
papers in the personal and group libraries), so resolve a key inside the group
(`groups.groupID = 4733734`), never across the whole database.

Every `0150` action needs cred 0.13.0, which `0150` checks first: the item record and `crd_store_check()` (0.13.0,
`ACTION=check`), the read with the `-wal` (0.12.0), the push that prints only its own entry (0.9.0), the compacting
update (0.8.1, NewGraphEnvironment/cred#48) and a key resolved inside one library, the trash skipped and every live PDF
of an item ingested (0.5.0, NewGraphEnvironment/cred#40); `0150` passes the group as `library`.

### An EcoCat report is several documents

3 to 19 per report. The harvest workflows take only the first PDF, and the first PDF is not always the main report.
`0153` files each report's main PDF and its data files to Zotero, from which `fraser` is built, every document its page lists with `--all-docs`; a report already filed is skipped by a
normal run, so `--top-up` (#407) visits the filed ones and attaches the data files their page lists and their parent lacks
(never a PDF). Widening the harvest is open work.

### Reconcile per crossing, not per report

A report spans several watershed groups but a farm target names one (one of the report's groups in
`data/corpus_tags.csv`, which joins with `;` the groups of a report filed in several extent collections; `0161` refuses a
joined code). `0161` reconciles against
the union of all groups' crossings and stamps the true group. Road-deactivation and riparian
tables use the same high/moderate wording as fish-passage priorities — filter by `table_source`.
Recon reports number reaches 1, 2, 3; those are not crossing ids.

### Don't harvest NGE's own reports from EcoCat

They are the stale submitted versions. They reach Zotero from the report repos.

### One Zotero library is the source

The `NewGraphEnvironment` group library (group 4733734) is the single source of every reference, PDF and citation key.
A share library holds copies only, and a copy gets a key of its own, so nothing joins on a share-library key. Four
satellite group libraries were retired on 2026-11-29 (#251) once `0276` had carried their merges and files into the
central library; the fifth, which a collaborator owns and shares with us, is kept, and `data/zotero_library_triage.csv`
still reads it, so an item added there that the central library does not hold comes back undecided. The triage script lists the retired groups in `RETIRED`.
The personal library is triaged in the same file (#295, #313) and never retired: what our documents cite, its fish
passage collection and its reports on BC freshwater fish were carried, and its reading stays where it is (`keep`).
The triage refuses a personal library holding fewer than half the item keys it records (another account signed in),
a linked file found nowhere unless its `KNOWN_ABSENT` lists it, and a stored file still to download (a stub, which
Zotero holds no file for, is named and passed).
`research/zotero_libraries.md` has the counts.

### Zotero access is local, except for filing

Store builds read `~/Zotero/zotero.sqlite` read-only, so they need a synced Zotero data directory
and no key. `0153` and `0270` write to the group library through the Web API with the key in
`ZOTERO_API_KEY`, or when that is unset the first non-blank line of the file `ZOTERO_API_KEY_FILE` names (#168,
`0153`'s `api_key()`, which `0270` reaches through its load of `0153`), and exit at once when neither gives a key,
because an empty key otherwise reads as a JSON parse error three calls later. Items `0270` creates through the Web API sync and
get Better BibTeX keys without a Zotero restart (measured 2026-10-02), so `0270` → `0150` build →
`0280` runs end to end in one sitting, once Zotero has synced `0270`'s writes and their files (cred reads what Zotero has not yet
checkpointed from 0.12.0, NewGraphEnvironment/cred#45).

CrossRef's record can be wrong against the work's title page, and a Better BibTeX key is set from what 0270 files,
so check each DOI row's built title and creators against its PDF before the live run (#216): titles deposited in
capitals (which make keys like `taylor_etal2013HYDROLOGICCORRELATES`), a surname split (`Andrew Royle`), an institution
deposited as an author (which `crossref_item()` files as an empty creator), and pretty-printed `<scp>` markup that
`plain()` leaves as "H ill". A wrong field takes the row's value through its `override` column (`title;creators`):
0270 keeps the DOI and CrossRef's abstract, patches an item already filed, and finds it by its DOI. OpenAlex's
abstracts are no fallback where CrossRef has none: Zippin 1958's carried another paper's text and Carle & Strub 1978's
was garbled OCR.

A build's "Skipping missing file" for a key can mean its attachment never got a file while a
duplicate item (same DOI) holds the PDF: Opperman et al. 2010 sat that way through two builds. Search
the group by DOI before chasing the paper; the Web API's `/items` omits trashed items, so a trashed
copy shows only as a parent key. Merge through the Web API (PATCH the attachment's `parentItem`, the
kept item's `collections` and `relations: {"dc:replaces": [...]}`, then `deleted: 1` on the duplicate
and the empty attachment). The document joins a store at its next `0150 ACTION=update` with the store's whole
build list (cred 0.7.0, NewGraphEnvironment/cred#44). Before trashing either copy of a pair, search the organisation's repositories for
both citation keys (a local grep of every checkout, and GitHub code search): a key a report's committed `.bib` cites
keeps building from that file, and fails only when the report next rebuilds its bibliography from Zotero (#357).

### The FDIS electrofishing export: public as received, and richer than the public layers

`s3://fresh-bc/fdis/` holds province-wide FDIS extracts the Province supplied for the 2021–22
channel-width work (exports of 2020-11-16 and 2022-03-22; `MANIFEST.md5`). The Province agreed on
2026-10-16 to their publication provided they carry a note of when and from where they were
received: that note is `fdis/README.md`, whose source is `data/fdis_README.md`, so edit it there
and publish with `0299`. Nothing that is not part of the extract goes under `fdis/`, because the
whole prefix is public; working files go to the bucket's private `archive/`. The visit tables built
from it are published under `knowledge/fdis/v3/` (a change of columns or meaning is a new version; v2 is the set
before #57's evidence, which the frozen one-species analyses (`0291`–`0293`, `0295`, `0297`, `0298`) read, and v1 predates #35).
It is electrofishing only.
The 2022 `Details*` files contain every 2020 fish row, and exact duplicate rows are distinct fish.
`counts` is the abundance table; `details` is a length subsample. `scripts/0230`–`0240` build
from it, and `research/fdis_export.md` is the reference. The FWA "field measurement" channel
widths are these same sites, so never score the width model against them.
The visit tables sum over passes; the passes themselves are `0230`'s `passes.rds` and `pass_catch.rds`
(`knw_fdis_passes()`, #225), published as `fdis_passes` and `fdis_pass_catch` in v3. `counts` records each count by
age code, and often by length range: `catch_age.rds` and `pass_catch_age.rds` keep the age split, the counted number
per visit (pass), species and code as recorded (`knw_fdis_age_catch()`, #245; `fdis_catch_age` and
`fdis_pass_catch_age` in v3), and the tracked `data/fdis_age_codes.csv` (published as `fdis_age_codes`) reads each code,
so a revised reading never moves the age tables; `0230` refuses a code the table lacks. These are built before
placement and read no database, so `PLACE=FALSE 0230` (with `HAULS=recorded` on a build from before #499, the published one
among them) rebuilds them, `catch.rds` and `fish.rds` and stops before
placement: it writes the ones absent (a restore brings back `fish.rds` but not `catch.rds`, the passes or the age
tables), keeps any present whose contents match, so their bytes stay the build's, and refuses any that differ; then
`ONLY=passes 0240` writes the pass and age CSVs and nothing else (a full `0240` would rewrite the restored, md5-pinned `fdis_sites.csv`, which carries each
visit's fished span, `upstream_route_measure` and `flag_span_capped`, since #231). A full `0230` also
rewrites `sites.rds`,
which need not reproduce: on 2026-11-20 a rerun on another database and fresh 0.53.0 placed 245 of 51,587 visits
differently from the published build (#246). Restore the published placement with `0336 PULL=TRUE`, never by
rerunning `0230` in full. To change the load and keep every visit where it is, `PLACE=KEEP BUILD_DIR=<dir> 0230` takes the
placement from the published build (#499); `0240` then needs that `BUILD_DIR` and a `SITES_DIR`, and `0310` that `BUILD_DIR` and an `EVIDENCE_DIR` of its own.
Some crews typed one haul in once per species, so its time and area repeat on every row (#499). `0230` joins the rows
`data/fdis_split_hauls.csv` names (`knw_fdis_hauls()`): 95 hauls on 82 visits, read group by group, since a real series of
passes can carry equal times too. Edit a reading with its `haul` (the KEY its rows join on, blank unless read `one_haul`) and `reason` by hand and rerun `data-raw/fdis_split_hauls.R`, which
checks the list against the export. The published build and v3 predate it and the wider codes below; the retune (#491)
takes both up. In `data/fdis_species_codes.csv` a code's `blocks_absence_of` names codes, a species group or `any`, every fish
species (#277); the lists before `any` stay, because scripts search the column for a code.
Some surveys were loaded under two to four collection ids (same UTM, date, per-pass effort and
catch). `0230` keeps one copy, the one with the most measured fish, because the fish often sit on
the later id only, and lists the rest in `data/fdis_repeat_surveys.csv` (#35). Downstream scripts
carry no duplicate logic of their own.

`0230` places a visit with `fresh::frs_point_snap()` twice (#91): to the nearest stream, and to each 20k stream its
FDIS 1:50k code names (`fwa_streams_20k_50k`), passed as a per-point hint so that snap lands only on that stream.
`knw_fdis_place()` takes the nearest named stream in reach ("confirmed", moved past a nearer stream where need be),
else the nearest one, and holds the two kinds of pick to their own limits (`snap_limit`, `snap_limit_code`;
`research/fdis_export.md`, "Placement"). "Confirmed" means on some stream the code names, which for a code naming
several keys is not necessarily the one the surveyor meant. fresh never snaps to an unmapped or placeholder line, so
the visits `fwa_indexpoint()` put on one, which link's segments lack, now reach a mapped stream. The FISS workbook
sites (`0250`) still snap with `fwa_indexpoint()` and a 100 m flag, so `flag_far_snap` means two things in the
bound `fdis_evidence.csv` and `fiss_evidence.csv`. `0310` takes `SCHEMA` and caches its visit walks in
`knw.walk_cache` from #91.

From #57, `0310` builds every species' visit table on the province-wide
`fresh_default` in one pass and `0290`, `0294` and `0296` write their tables from it; `0291`–`0298` are frozen on
the published v2 tables (`0299 PULL=TRUE VERSION=v2`).

### The tuning scores link's segment gradient, and link cuts a segment where its species were caught

From #92, rules and curves read `segment_gradient`, the gradient of the link segment a visit sits on, which the grade
reads (on the full network, the one link applies a rule to; since 2026-11-13 the published run's segments are the
minimal network's, and link reads them on the full network through the parent's slope, link#463); `fwa_gradient` (the whole Atlas line's) is the sensitivity
(`GRADIENT=fwa_gradient 0320`, main fold seed, `data/tune/grad_fwa/`, never graded, and read by no publisher: `0325`,
`0330` and `knw_thresholds_table()` list `data/tune/` without recursing; `data-raw/vignette_method.R` reads it for the
methodology article's sensitivity sentence).
`knw_grade_species()` refuses a curve fitted on any other gradient. link breaks streams at the bcfishobs observations
of the species it models in each group, and an FDIS visit that caught one is usually such an observation, so the
segment and its length depend on the outcome: on the tuning's stream branch 86 % of visits with fish start a segment of
their own against 10 % of empty ones, with median lengths of 113 m and 305 m. By any catch the gradient's gap from the
Atlas line's does not (median 0.0083 either way), but by each species' own outcome it is smaller where the species was
present for CO, GR, ST and WCT (WCT 0.0076 against 0.0164; `data-raw/segment_gradient_check.R`). Fixed-window gradients, whose length would
not depend on the outcome, are #70's. These numbers, and #92's tune, are on link 0.66.0's build
(`fresh_default_20261017`). link has since cut gradient breaks only where a present species' access changes
(link#326, 0.69.0) and fish records only at each species' highest record per stream (link#396). The build promoted by
#145 (link 0.78.2, run `20261103_163715-269b585a`) carries both: 44.2 % of stream-branch visits with fish start a
segment of their own against 6.6 % of empty ones, medians 305 m and 466 m
(`scripts/logs/habitat/20261103_segment_gradient_check-derived_default_20261103.txt`). Since 2026-11-13 the published
tables are tuned on link's minimal network instead (run `20261103_0838`, #120), where 3.4 % of stream-branch visits with
fish start a segment of their own against 3.0 % of empty ones.

A setup (#120) is a run on another gradient than the segment's own, graded and compared on it and never promoted:
`0320 SETUP=1 GRADIENT=parent_gradient` (each full segment reads its minimal parent's, from link#444's
`fresh_default.streams_parent`, joined by `0310 PARENT=TRUE` through `knw_parent_read()`) or `segment_fwa_gradient` (the
Atlas line of the segment a visit sits on; `fwa_gradient` is the visit's own line, #92's sensitivity, and differs at 732
visits). `knw_link_segments(gradient =)` reads the segments with the curve's gradient for the grade and `0330`'s
regeneration; the grade record carries the setup's `grad` token (`grad-parent`, `grad-fwa`, link#460), which the
archive checks against `curve_grad`; `knw_tune_promote()` refuses any `curve_grad` but `segment_gradient`. Chinook
rearing on every setup: `research/minimal_network_tuning.md`, `data-raw/setup_compare.R`.

### FISS submission workbooks: editions drift, and most EF fish are already in FDIS

The pre-2012 edition names columns differently (`species_code`, `method`, `haul_or_pass`,
`date_yyyy_mm_day`) and puts its header rows elsewhere (Step 1 at row 26 or 17 and the others at 6, against the
V2.0 template's 31, 23, 18 and 20 for every banner from 2012 to 2022). The parser is the package's `knw_fiss_*`
(`R/fiss_parse.R`, `R/fiss_nfc.R`, #7), tested on one synthetic workbook per layout in `inst/testdata/fiss/`
(`data-raw/fiss_fixtures.R`, which copies only the template's labels and banner lines). Any new column needs checking
against every layout's header, or it silently comes back NA on the old ones. Step 4's `average_gradient_percent` is in
percent: the template's percent-formatted cell stores a fraction, which `0220` converts and refuses outside 0 to 1 (#34, #248). A site is no-fish only if no
Step 2 record under its reference number caught anything: one trap with fish makes it a fish
site. `NFC` and "No Fish Caught" are the no-fish entries (confirmed with Al, 2026-09-28). A fish seen and not caught
is no catch (#403; Al, 2026-12-15): a Step 2 total a comment says was seen, a row or Step 3 fish recorded by an
observation method (snorkelling, visual observation, `VO`), and fish a comment names beyond its row. The comment rows are
read from `data/fiss_seen_rows.csv`, row by row, never by a rule on the comment's words; rows and fish recorded by an
observation method are read by their method and are never listed. All are kept as `n_seen`; a site whose only
fish were seen is no-fish with `fish_seen` TRUE (its `nfc_source` reads "submitted" where a no-fish entry was also made
there, else "seen"), and seen fish never reach the evidence. A new
workbook means rerunning `data-raw/fiss_seen_candidates.R` and reading its new rows into the list: `0220` and `0250`
stop on a line that matches no form row, but cannot see an unlisted one. `0220` refuses uncommitted changes to its
script, the package code under `R/`, the codes table, the seen list and the group's fetch log, manifest and reports file
(#402), so commit package work before running it. Its GeoPackages carry one fixed `last_change` date (#449), which says
nothing about the code that built them, so no commit moves it. The
FDIS export was built from these submissions, so `0250` dedupes against it before counting
anything as new. The harvest records no submitter, so NGE-authored workbooks cannot be picked
out. `research/fdis_export.md` has the overlap figures.

### Drafting evidence or registry rows: the gate checks words, not meaning

`0280` proves a quote is verbatim in its PDF and a value sits in its quote (and, since #198, that each quote in a
research file its `QUOTED` list names is verbatim). A `text` quote is matched on `pdftotext`'s reading order with the
hyphens it drops at a line's end put back where a number starts the next line (`R/literature_verify.R`, #475: "3-" and
"6%" had read "36%"), so quote a range or a negative number as the page prints it, not as plain
`pdftotext` does. It reads only the file Zotero holds as current: a quote in none of an item's current files fails as
`pdf_out_of_date`, `pdf_not_downloaded` or `pdf_not_on_disk` where one was not read, so let Zotero sync before rewording
a quote (#498). The gate cannot see a row that says the wrong thing around a true quote. On #29, every quote verified
and a full row-by-row audit against the PDFs still found 22 errors of meaning over three rounds, several of them inside
earlier fixes. Audit meaning per row, not a sample. Settled conventions:
- `validation` is a comparison with fish records the model was not fitted to; one that set the model's
  classes is calibration (`none`).
- An interior curve breakpoint (a non-zero score, a curve switch) has a blank `bound`; `min`/`max` is a
  limit or a zero-suitability edge.
- A source that names a stream-size variable but not how it was obtained is `flow_source = unstated`.
- A temperature value whose source does not name the statistic is `metric = unstated`; never infer one. An
  air temperature, including a model's air proxy for water, is `air_temperature`. A degree-day row's note
  gives its base temperature. `species_code` is the species measured: Colorado River cutthroat (Coleman &
  Fausch 2007, the `gsdd` growing season) is `CRCT`, not `WCT` (#38).
- A flow need is `instream_flow`; a MAD that sizes a stream is `discharge` (#44). A need's `metric` is the flow
  statistic it is held to (`unstated` if the source does not say), and its unit is as written: `percent MAD`,
  a `percentile` (90th is high) or a `percent exceedance` (Q95 is low); never convert. Depth and velocity are
  what a fish meets at a site, in the unit the source wrote; a bankfull depth is `m bankfull`. An optimum
  (a WUA peak, Tennant's optimum range) is `bound = optimum`, never `range`. A standard that names no species
  is coded for the scope it states, `FISH`, `SALMON` or `SALMONIDS` (Al, 2026-10-07), one row per statement and
  stage, not one per species, and fills no grid cell.
- `kind = lab` is a laboratory or hatchery measurement (UILT, CTmax, survival at a held temperature,
  development in thermal units); `expert` is a recommendation or criterion. Rows from one table or page are
  coded alike unless the note says why, and the source decides, not a sibling row: #38's round-2 audit found
  a round-1 fix that had recoded Sauter Table 4 from a neighbouring row when the paper calls it observed
  temperatures (`dist`).
- A convention a drafter brief sets is a claim about a source, so check it against the source like a row: #44's
  brief coded Tennant's flows `seasonal_mean` and 14 rows inherited it, though Tennant asks for instantaneous
  flows. And a note gives each statement its own page and sentence: all seven errors that #44's audits found
  inside earlier fixes merged two near-identical statements into one parenthesis (a text's edges and a figure's,
  a review's row and the original's). Read the original, not a review that restates it, wherever both are held:
  Ford et al. 1995 misstated five values its originals print differently.
- When a report and its paper publish one study, read each figure's data (its point count against the stated design,
  its coefficients) before saying which values the two share. #40 applied the report's methods sentence ("only the
  third experiment is reported") to every result, and four audit rounds each found an error inside the previous fix
  until an enumeration of every note sentence ended it. A growth optimum the source measured at held temperatures
  is `kind = lab`; one a source states or reviews is `pref`.
- A first-winter size threshold is a `fish_length` row with the length type the source measured (`total_length`,
  `fork_length`, or `unstated`); a conversion the source prints (30–35 mm TL as 28–33 mm FL) is a second row. A
  relation with no threshold (survival on fall length, length on GSDD) is a `qual` row with the equation in the note,
  never solved for a value the source does not print. `growing_season` is only Coleman & Fausch's window; a
  degree-day sum on any other window the vocabulary lacks (Holtby's February–March thermal summation) is `unstated`
  with the window in the note (#47).
- Where a paper cannot be had, a row may quote its publisher abstract: `quote_source = abstract`, no page, checked
  against the Zotero item's abstract (`0270` takes it from CrossRef for an additions row with `pdf = none`; never
  typed by hand). It says only what the abstract says, so a length type the abstract omits is `unstated`, and its
  note opens "Abstract only". `0280` refuses it once the item has a PDF, one still to download on this machine included
  (#471): re-quote it from the paper then (#48).
- Append new rows; never insert. `research/` files cite evidence by data row, and data row N is file line
  N + 1 (#36's plan named file lines and called them data rows). A statement that bears on two variables is
  two rows sharing one quote, each noting the other. Copy a sibling's fields only after checking them: #36
  copied a wrong `region` from a sibling and fixed all three rows that share the sentence.
- A quoted research file (`QUOTED`) is held to the same reading (#444). Its gap and "read and not quoted" bullets
  summarise a document without quoting it, which is where #309's audit found its last errors: say only what the
  document is and why it was not quoted. Quote the original, not a document that repeats it unacknowledged: Decker
  and Irvine 2013's habitat sentences are COSEWIC 2002's word for word, and Sandercock 1991's 15 cm nest depth is
  Burner's Washington figure. Some text layers defeat the gate: Sandercock 1991 reads "smolts" as "smelts" in its BC
  smolt-size sentences, Swales and Levings 1989's is garbled, and Donas and Newman 2010's scan cuts off the right edge.

A research file's quotes check in seconds with no evidence run: `ONLY=research QUOTED=<file> LOG=<scratch>` (#444)
checks its quotes alone and writes only the `_research` log. It exits 1 on a research file's quote or form, or where it
cannot read the tables or Zotero, never on an evidence row's quote, coverage or a grid. It refuses with no `LOG` (the day's
committed log would be overwritten) and with `QUOTED` set but empty.

The #29 archive holds the drafter brief and the two helper scripts (`scratch_keytext.py` extracts a
group-library key's PDF text; `scratch_merge_drafts.py` merges family drafts onto the committed tables).

### Reading use against link's segments: `access_bt = 2` is circular

link codes a segment `access_bt = 2` when a BT observation sits upstream. Those observations are mostly
FDIS records, the same visits an FDIS use analysis counts. A visit that caught BT therefore tends to
put its own segment in code 2: on steep segments, 68 % of BT-caught visits against 2.6 % of the rest.
Keep code 2 in the population, but never use it as a covariate, a stratum, or evidence about where BT
live. #28 used it as evidence once, after the plan review had flagged it (archive
`2026-10-issue-28-habitat-weights`). link segments also overlap by up to ~1.4 mm at breaks, so a
point join needs a deterministic tiebreak (`0290`).

### link's access: gate on `streams_access`, not the habitat tables' `accessible`

`streams_habitat_<sp>.accessible` and `streams_access.access_<sp>` disagreed in link's `default` builds up to #92's
(`fresh_default_20261017`): about 2 % of habitat-accessible segments for most species, 17–27 % for RB and 90 % for KO,
with rearing and spawning set on segments `streams_access` blocks (NewGraphEnvironment/link#349). link#360 (2026-10-20)
traced it to four causes and since then settles the habitat flags on `streams_access` (`lnk_habitat_gate()`): on the
published build (run `20261103_163715-269b585a`) no segment is `accessible` where `streams_access` blocks it, and 123 to
666 segments per species are the reverse, none rearing and at most 3 spawning (`knw_link_access_check()`, 2026-11-16).
Still gate on `streams_access`, as `0290` does with `access_bt`, re-gate the habitat flags on it, and record the
cross-tabulation per species with each build (#57), so an older build reads the same way.
link 0.78.1's `default` models nine species (BT CH CM CO PK SK ST WCT GR), pauses KO and RB, and models neither CT nor DV:
read the set from `link::lnk_config("default")` (`species`, `species_paused`), never from its parameter table (#178).

### link's CH rearing: regenerate it, never compare to the stored flags

`default`'s CH rearing has three stages:
1. fresh's predicate (`fresh::frs_habitat_predicates()` on link's `configs/default`), gated by access;
2. the user-habitat overlay;
3. `.frs_run_connectivity()`, which drops rearing clusters with no spawning within 10 km.

`fresh_default.log` has no rows for the 31 CH groups, and a regeneration differs from their stored flags on 4,584 km.
So compare rules regenerated through all three stages on scratch copies (`0298`), never against the stored flags.

Width and flow carry two traps (#54):
- **Widths.** fwapg models width only where `stream_order > 1`, and its FIELD_MEASURMENT widths are FDIS sites. An
  order-1 stream therefore has a width only where it was measured. A width rule scored at visits sees widths link
  never sees on unmeasured streams; use `0296`'s `cw_deploy`.
- **Flow on river polygons.** Connector lines inside river polygons (edge 1450) carry their tributary's small wet
  flow, and the main lines (1250) of some small double-line rivers carry a small flow of their own. At `default`'s gradient, a 0.75 m³/s
  floor on the river branch drops 636 km of edge 1450, 1250 and 1350 lines in the 31 groups.

### link's parity reference is its `bcfishpass` config, not `default`

`default` is the bundle knowledge tunes against, not a copy of bcfishpass, so never argue for or against changing it on
parity grounds. `default` reads fwapg's annual flow table (`fwa_stream_networks_discharge`) until `default_tuned`, which
reads wet (link#331), has been reviewed; moving `default` to MAD in every group is planned and will be done
deliberately, not as a side effect (Al, 2026-10-27). A MAD `default` must read wet: fwapg's table covers only the
Fraser, Peace and Columbia and skips order-8+ mainstems (`research/modelled_discharge.md`).

### Reading the tuning's stability checks: say what each one counts

The checks answer different questions, and #67's article needed four review rounds to stop quoting them past what
they show. The check register (`inst/method/checks.csv`, #232) holds each with what it counts and the way it points,
and the generated pages print it in that order:
- **Exact rule or component.** `seeds_same_rec` and a rule's `boot_rec_share` in `<key>_tune.csv` count the exact rule;
  `boot_rec_share` in `grad_ext/<key>_by_grad.csv` counts any rule at that gradient. On #67's 30 % ladder the exact
  15 % rule came back on 0 of 4 seeds while all 4 picked a 15 % limit, and the published 9 % rule was itself the
  exact pick on 0 of 4.
- **Nested selection tests the choosing, not an option.** `honest` picks from the whole grid on four folds and
  scores the fifth. Read its fold picks before citing it for or against a value: the 30 % ladder lost to `default`
  overall because its picks swung between 11, 15 and 30 %, while its three 15 % picks beat `default`.
- **A decision made before the run is stated as one.** List every check with its direction; do not sort them by
  the side they support.
- **How far the start moved a pick is read against the best rule a pick may be.** The best is the lowest score over
  every rule, converged or not, and may carry an exception under `d_floor`; a pick is a region rule clear of the floor.
  `knw_tune_anchor()` reports both distances; #141's first definition missed the region, then convergence
  (`research/baseline_anchoring.md`).

### A few groups are graded on the published reference, never on their own

A grade is a rate over the 95th percentile of the rates in every group given, so four groups graded alone read on another
scale. `data/tune/grade_reference.csv` (`data-raw/grade_reference.R`, tracked, #302) holds each published key's
reference, recovered from its archived grade table, and `knw_grade_species(reference =)` takes it; a promotion stales
the file and `test-grade_reference.R` says so. `scripts/0326-review-grade.R` grades link's tuned build of the review
map's groups with it (#301), to the private `habitat/review_grade/`, and uploads only a set `data-raw/review_grade_check.R`
has passed: the code on known answers, then that set against the published grades and link's export. The key table there says what link draws of each tuned rule, worked out from the
thresholds link logged: of the six, link draws bull trout rearing's alone in full. link's `default` sizes every group
by channel width (at `ec033c70`) and its tuned build by flow, so a key drawn with `default`'s thresholds there does not
draw `default`'s own lines, but for sockeye rearing (lakes alone). Its columns are link's contract (`.knw_review_types()`); change them with link.
The set uploaded on 2026-12-26, its figures and its limits are `research/review_grades.md`, revised by each later build.

### A run's record travels with its table, and its readers compare it, not only its presence

Every `data/tune/<key>_grades.csv` row carries the run that made it: `rule`, `run_uid`, `walk`, `ref_edge`,
`discharge_load`, `curve_prior_sd`, `grade_withheld`, `null_heldout_curve` (the gate's own number), `evidence_md5`
(the md5s of the three derived tables) and `curve_grad` (the gradient the curve was fitted on, #92); the summary and
`<key>_curve.rds` carry `evidence_md5`, `run_uid` and the gradient, and the score cache its settings (`spec`: fit,
prior, seed, folds, d_floor, extra, evidence, grad, the three columns `cols` names, `src` and `nested`: since #260 a cache of another
reading, or one from before those two were kept, is rescored, and since #203 one from before the nested check was nested). `0320`'s keep-check compares every one of those fields with the
run's own values (`null_heldout_curve` by presence). The readers after it compare what they can hold a field to and
refuse a table that fails: `0325` and `0330` the rule, run, walk, evidence, gradient and flow load (the live table's),
and `0325` the reference edge types across tables; `data-raw/vignette_chinook.R` the rule, walk, evidence and gradient;
`0330`, `0325` (bar `ONLY=thresholds`) and `vignette_chinook.R` the reference edge types against the curve's (#72);
`data-raw/vignette_method.R` the gradient, the evidence and one flow load. The gate's fields (`curve_prior_sd`,
`grade_withheld`, `null_heldout_curve`) `0330` and `vignette_chinook.R` check by presence, `0325` all but the prior, and
`vignette_method.R` only the flag's presence (#204's `scope`). `0325` refuses before it writes anything. So a change to the gate, the prior, the walk or the evidence
regrades every key (53 min on the database's host with the walks cold, 2026-10-27; minutes for a key whose walks are cached), which is the cost of never publishing a verdict the code
no longer makes. #73's branch review (five rounds, `planning/archive/2026-10-issue-73-rebuild-evidence-retune-bank/review-round*.md`)
found four axes where a reader had checked presence alone, one of them the gate itself: it compared the curve's
held-out deviance over the visits with a size against no rule's over every modelled visit, so for the width-ruled keys
it favoured publishing, and bull trout spawning's grade rested on it. Compare two deviances only when they are summed
over the same rows (`null_heldout_curve` is no rule scored on the curve's own visits).

The grade tables are ignored and run to gigabytes, so `0320` writes each one's record beside it, `<key>_grades_record.csv` (tracked, #119): the table's constant columns exactly as written, its md5, size and rows, the run, its evidence ledger, the knowledge commit and link's build (version, commit and output-vocabulary tokens, blank before link 0.70.0). `knw_tune_promote()` refuses a promoted key whose record is missing or describes another table, and reads kept keys from their records; the article bundles read and pin the record, and check a table present against it (`KNW_CHECK_GRADES=TRUE` makes `test-vignette-data.R` do the same).

Beside the record, `0320` writes the grade table's receipt, `<key>_grades_receipt.json` (tracked, #154), and `0325`
writes one beside each published set's manifest: crate's provenance receipt (`crate::crt_receipt_write()`), which says
how the output was made (the full knowledge commit, the walk's SQL and the method register, the run's settings and
fold seed, link's build as its run uid, the flow load, the evidence) and what came out, so a rebuild compared with the
archived receipt (`crate::crt_receipt_compare(keys = knw_receipt_keys(<output>))`) is identical, equivalent within the
declared roundings, or different. What each output is judged on, and its roundings, are declared in
`inst/receipt/<output>.yaml`, and `test-receipt.R` pins them; #165 set the grade and grade-set totals from chinook rearing
rebuilt on two databases and each total's summing-order bound, and checked the evidence build's across the same two
(`research/run_archive.md`), and a revision makes earlier receipts compare
`different` unless the comparison softens `result.tolerance.*`. A grade table is judged on its
pick and totals, its bytes only listed, so for a grade `identical` does not mean the same bytes
(`research/run_archive.md`, "The receipt says whether a rebuild came out the same"). A receipt names no host: always
`publish = TRUE`. A receipt is written only by the pass that graded its table: `0320` regrades a kept table whose
receipt does not name its record's `grades_md5`, since the run's settings, seed and code it records cannot be
recovered later. Promotion and the archive refuse such a receipt, the archive stores one where a run wrote one, and
`0325` holds each grade table to its record before its receipts name the records' run.

`0310` writes the evidence build's receipt, `evidence_receipt.json` in the evidence directory (#160,
`knw_evidence_receipt_write()`, held to `inst/receipt/evidence.yaml`): every table it writes exact but `access_check`'s
km, rounded to 1e-6 km, which is the rule the receipts started from. It hashes each input as it reads it, removes an
earlier receipt before its first table, and on a refused receipt writes its ledger under the `_refused` name. A grade
receipt names the evidence as one input, `evidence`: the build's receipt's `recipe_id`, so an equivalent evidence rebuild
is the same input, or the visit tables' md5s for a build from before receipts; a receipt that does not describe the
tables, or a ledger naming a receipt that is gone, is refused. `0299` publishes through `knw_publish()`, and v3 carries
a receipt (`inst/receipt/fdis.yaml`) naming the evidence by that `recipe_id`, or, for the published build, which
predates receipts, by its visit tables' md5s, only where every grade record names that build and its ledger names no
receipt (#365); v2 carries none. The archive stores the
evidence receipt in its build's folder, outside the MANIFEST, so the `evidence_id` stays the tables' (a receipt's bytes
carry its write time); a restore refuses an `evidence_receipt.json` present with other bytes, as it does any file, and
one present where the archived build has none. `0310`'s `bcfishobs_fdis_match.csv` and `access_check.csv` are stored
the same way (#365), held to the build's ledger (records per class, which no build moves, and the link run), and
added to an archived build with `0336 EVIDENCE_ONLY=TRUE`, which refuses any build but the one a restore of the records
takes (the newest batch holding them, `cf4f0020…` for the published run, not the promoted batch's): a restore with
`BATCH=` naming another build gets neither table. crate rounds a table's values to its tolerance's
decimals (a total it compares as a band), so judge an evidence or fdis rebuild with the tables re-read (`crt_receipt_compare(tables =)`): receipts alone
can read a value either side of a rounding edge as different.

A build names its evidence directory (#120). `0310` writes `EVIDENCE_DIR` (default `data/fdis/derived`) and a ledger
whose first row names it; a directory other than the default tags the ledger with its base name
(`<date>_evidence_build_ledger-<base>.csv`), outside the name `knw_run_ledger()` falls back to, and `0310` refuses the
default directory to a build settled on another schema's log (or on a log named with `SETTLE=`), so a test build never
becomes the build a default reader takes. `0320` and `data-raw/segment_gradient_check.R` take the same `EVIDENCE_DIR`
and find that ledger by it; each summary names its `evidence_dir` (the grade record does not, so the tracked records
keep their columns); `0330` reads the directory the summaries name, or `EVIDENCE_DIR` for a staged copy, and refuses
tables whose md5s are not the curves' `evidence_md5`. The evidence, settle, parent and DEV directories these scripts write into
ledgers, summaries and logs are relative to the repo root, or under `~`, never a home path (`.knw_path_rel()`). link's output tokens are on `<schema>.log`, one row per pipeline call and group, never on
`log_recompute`. A provincial run leaves the previous run's rows in `log` (link#458), so `knw_build_record()`, `0300`'s
record and `0310` read the rows of the runs `log_recompute` names, and every row only where none of those runs is in
`log` and `log` holds one run (link's four-group proofs log their build and recompute under different run ids); a run
set aside that was logged after the build is refused (#145).

A test on a few groups of another schema (#120, `research/minimal_network_tuning.md`): `0300` takes `SCHEMA` and
`POLL_MIN` and writes both on every row of its log (`<date>_link_settle-<schema>.csv`), and `0310` takes that log with
`SETTLE=`; the gate stays the log's `run_uid`, never its schema, because a provincial schema is renamed after its run.
A `fresh_default` build to be compared before it is promoted settles with `SETTLE_TAG=<tag>`
(`<date>_link_settle-<tag>.csv`), so a plain `0310` never takes it (#145).
`0320` takes `MIN_WSG` and `FOLDS` (the tuning's are 5 and 5); each summary records them and `knw_tune_promote()`
refuses any other. On link's four proof groups only bull trout rearing has four groups with both outcomes, and the
smoke gate refuses chinook rearing on three folds (separation), so a test of grading and the comparison runs on a key
the groups can fit.

The provincial minimal build (`fresh_default_minimal`, link#441, run `20261102_203300-60ab009d`; the published build
since 2026-11-13) and #145's full build (`fresh_default`, run `20261103_163715-269b585a`) live in a database other than the one holding #92's
build (`fresh_default_20261017`), reached with a `~/.pg_service.conf` entry and `PGSERVICE=`; that older database holds a
`fresh_default_minimal` with no segments. Each database keeps its own flow load and walk cache: the minimal build and
#145's full build read wet's 2026-10-24 build (#120's second branch loaded it), #92's grades wet's 2026-10-19 load, and
wet's public prefix keeps no older manifest, so the older load exists only where it was loaded. Its evidence is
`data/fdis/derived_minimal` (ledger tagged `-derived_minimal`); since its promotion `data/fdis/derived` must hold the
same tables, because `vignette_method.R` refuses any other evidence there. `0310` reads each species' range from the installed
link's `default` presence table (`lnk_load_overrides()`), not from the schema, so a build on a newer link moves
`in_range` even on the same network: link#402's review moved 12,083 visit × species rows between link 0.66.0 and
0.78.1. Compare two builds' picks knowing which of network, flow load and range changed.

### The segment flows can change under a run; the table comment names the build

`discharge.fwa_v1_segment_monthly` is wet's database load, and wet can reload it between two runs: NewGraphEnvironment/wet#103
reloaded it on 2026-10-19, after #57 tuned and before #65 regraded, and most segment flows moved by up to about ±5 %.
Before comparing two runs that read flows, read the table comment
(`obj_description('discharge.fwa_v1_segment_monthly'::regclass)`, which names the build), and expect a rule-unchanged
check to fail when it differs. `0325` publishes the comment as `discharge_load_at_publish`; recording it at grading
time is #72.
wet writes one comment per table, naming only the scenario loaded last, while the walk and the grade read only
`historical`, so `knw_discharge_load()` refuses a comment that does not name `scenario historical`: after an ssp load
the comment no longer identifies the historical rows, and the walk cache would serve walks made on an older load.
wet 0.4.36 records each loaded part in `discharge.wet_load`, keyed by dataset, scenario and part, and an ssp load leaves
the historical rows' record in place (NewGraphEnvironment/wet#88), so a reader can key on the historical load itself;
`knw_discharge_load()` still reads the comment, and a database last loaded by an older wet has no such table.

The walk (`inst/sql/ch_dist_profile.sql`) ends at a double-line river's bank, by fresh 0.42.0's rule (#73): a
connector (edge 1400/1450) is never a target, the connector run and the jump's crossing inside the target's polygon
are left out, and every other hop's gap counts. It differs from fresh's `frs_near_river()` in what it is for, not
in the rule: it walks seven river sizes on three flow sources in one pass, uncapped, across watershed-group outlets,
and from any point (a visit's own; the grade starts it at a segment's downstream end). `data-raw/walk_bank_check.R`
is the check against fresh's walk on one group (BULK, 2026-10-22: 0 of 2,460 starts differ by the bank rule; the
`path` class is the two walks' entry conventions, fresh by local code, ours by nearest point). `scripts/sql/` keeps
#54's centreline walk for the frozen `0298`.

A window walk (`knw_link_walks(window = )`, #226) is another file, `inst/sql/ch_dist_profile_window.sql`: the annual
walk's text outside three marked regions, which `test-link_walks.R` holds it to, sizing a river by the day-weighted
mean of the window's months (`knw_link_flow_window()` reads the same flow at a segment, by `wet::wet_flow_window()`).
Its rows' `src` is `<source>@<mmdd>-<mmdd>`, and its cache rows are keyed on that and on its own md5 with the months
and weights it was walked on, in `knw.walk_cache_window`. It takes a segment only where every month of the window
carries a flow on one source, and refuses a NULL month or weight. `knw_walk_md5()` stays the annual walk's, the one every grade names: never edit the annual
walk for a variant, because its md5 moving regrades every key. A reading on another size column or walk is scored
with `knw_tune_run(cols =, src =)`, and the score cache records the size column and `src` (#260), so a reading is never served
another's score, and a window run still keeps a `cache_dir` per reading beside its `evidence_id`. To set two readings' rules beside each other, score a
grid of the two rows (`data-raw/chinook_window_tune.R`): `se_diff` is against the grid's best, so only then is it the
pair's.

The evidence's numbers are what readr reads: `write_csv()` writes 15 significant digits and `read_csv()` does not
return a 17-digit number's nearest double, so hold a value read from the database to the evidence within a tolerance
(`1e-9`), never to equality. And 4 of the published evidence's 45,529 visits carry a parent's flow from before #161
gave a tie to the lower id, so a re-read of MAD differs there (river-polygon lines, none scored).

The schema can change under a run too: a provincial run in link renames `fresh_default` to `fresh_default_<date>` and
builds a new `fresh_default` in its place (link#361 did so on 2026-10-23 while #73's chain was running, and the comparison
failed on connect). `0320` and `0330` take the schema from `SCHEMA`; every step of one retune names the schema its
evidence was built on, and a chain of runs sets it once.

### Database access

Every script connects with `DBI::dbConnect(RPostgres::Postgres())`, so libpq reads `PGHOST`,
`PGPORT`, `PGDATABASE`, `PGUSER` and `PGPASSWORD` (or `~/.pgpass`), and nothing in the code names a
server. Each script's header names the schemas it needs: most need an fwapg load; `0100`, `0110`
and `0160` need a bcfishpass database, and `0200` prefers one (its FISS snapshot was a superset,
and `0200` says when the database has no `bcfishpass` schema). There is no fallback from one
database to another: point the variables at the one the script needs.

R reads `~/.Renviron` at startup and its values **replace** the shell's, so where it sets `PG*`, a
`PGDATABASE=… Rscript …` on the command line is silently ignored (measured 2026-10-16). Set the
database there, or select a `~/.pg_service.conf` entry with `PGSERVICE=<entry>`, which libpq takes
over the `PG*` variables. Set `PGCONNECT_TIMEOUT`, or an unreachable server hangs the script.
A shell that never read `~/.Renviron` has no `PG*` at all (an agent's shell, on a machine that keeps them there), so
`psql` from it fails on the local socket: probe the database through `Rscript -e`, with `PGCONNECT_TIMEOUT` set, or
export `PGSERVICE` in the shell first (measured 2026-10-27).

**Run the comparison on the database's own host, against its own database.** A query's fixed cost is a round trip:
1.6 ms on the host, 104 to 110 ms from a machine on a remote link (2026-10-24, 2026-10-26). Since #87 grading walks
500 segments per query and keeps every walk in `knw.walk_cache`, so a batched walk costs about 3 ms per walk per
worker on the host and 12 to 18 ms from the remote link, against 116 ms one query per walk; a cold regrade of every key
took 53.4 min on the host, and one key regraded with its walks cached 4.1 min. `0330` regenerates link's flags group by
group on 6 connections, one key at a time (BT rearing 33.4 min, every key 162.9 min without GeoPackages; from the remote link #92's took 269 min to compare and 197 more to
write the GeoPackages, which take 14 min on the host, so since #173 a run writes them only with `GPKG=TRUE`, #81): it is bound by
the database's cores, so run it on the host. Those minutes are every structure's; since #112 `0330` regenerates
`default` and `door` alone unless `STRUCTURES=all` (the rules it drops took 29 to 33 % of the worker minutes on three
keys), so the research files' `free` and `door_wetland` figures (#92's) are refreshed only on that setting. `0310`, a grading `0320` and every `STAGE` of `0330` check this at
connect with `knw_db_latency_check()`: over a 20 ms round trip they stop with the round trip and what the remote link
cost #92's comparison, unless `REMOTE=TRUE`, and every run logs the round trip and whether `REMOTE` overrode it (#110). A refused run writes its ledger or log under a `_refused` name (`<date>_evidence_build_refused.csv`, and `_tune_refused-<run>` and `_compare_refused-<run>` logs in the run's directory), outside the patterns later steps read (the newest `*_evidence_build_ledger.csv`, the `_tune_run*.txt` that `0335` promotes and `0325` lists), so a run that stopped never becomes the one they read: any new refusal does the same.
`0330` also logs each key's minutes by stage, so a remote run shows which stage the link slows. A second machine helps a database-bound step only with a database of its
own holding the same build (the schema's run and the flow load named in the table comment; the walk travels with the
code). `0320` and `0330` refuse a schema built by another run at connect (`knw_build_record()`), and every grade table's
flow load and walk md5 are compared by its readers; `research/database_builds.md` has the numbers and the load recipe.
One such database reproduced the published retune (#158): every pick, score and km drawn agreed, but two nearest-row
lookups with no tiebreak differ between databases. #161's parent flow gave up to 441 segments per key another size, moving
up to 276 grades, and is fixed from knowledge 0.4.32 (the lower id takes a tie; the two databases then read identically).
Grading reads the parent flow live, so the fix reaches grades at their next grading; `0320`'s keep-check does not compare a
grade record's knowledge commit, so a candidate graded before 0.4.32 is regraded, not resumed. #162's walk landing moved 0.05 to
0.12 % of cold walks' distances by more than 5 mm. Until #162 is fixed, a promotion takes all its keys from one database.
Scoring is CPU-bound: the remote machine scored every key in about an hour on 12 workers (2026-10-23).
The host keeps its own ignored `data/` (grade tables, curves, `data/fdis/derived`), which can be an older build than the
promoted run: on 2026-10-28 its visits md5s were 2026-10-25's while the promoted grades named #92's. Before a run there
is held to the tracked tables, compare `data/fdis/derived`'s md5s with the grade table's `evidence_md5`, and stage the
promoted inputs beside the repo where they differ (`data-raw/compare_structures_check.R` takes `TUNE_DIR`,
`COMPARE_DIR` and `EVIDENCE_DIR`). And before timing anything on the database, read `pg_stat_activity`: other sessions
run link builds and comparisons on it, and #112's first timings overlapped one for 20 minutes unnoticed.

**Never chain tuning and comparison until every key's smoke gates have passed (#84).** Score every key, check, then
grade, then compare: `0320` runs its four smoke gates for every key first and stops on a failure, and a chain of runs
must stop at a failed step, so nothing downstream reads a key whose gates failed.

**A full retune and a promotion each start on Al's word, not an agent's judgement.** After a change upstream (a link
build, placement, a flow reload), run `0310` on the new build and `DEV=1 0320`, and report its pick report
(`data/tune/dev/pick_report.csv`: each key's pick beside the published one, whether the published rule is still in the
region, and how far behind the best it now sits). All 22 keys took 7.7 min on 14 workers with no database (#111,
2026-10-28). A full `0320` and `0330 TUNE_DIR=` write ignored candidates and wait for Al's word; so does
`RUN=<run> 0335`, which moves a candidate into the tracked tables, whole or by key, and reruns `0325` (local),
both bundles, the bibliography and the README figure (Al, 2026-10-28: "we will be retuning continuously ... I help
decide when we are retuning"). By key works only onto the kept keys' build: after a new link run or evidence build
every fitted key moves together. A candidate's provenance is by construction: `0320` and `0330` clear a key's files in
the run before a pass rewrites them and write the large ones whole (a GeoPackage, the grade and comparison tables land
only complete), so `0335` trusts what a run holds; never put a file into a candidate by hand
(#111, five review rounds, `planning/archive/2026-10-issue-111-candidate-runs-promotion/`). A promotion that moves the
published numbers also moves pins it cannot revise
(`test-tune_repick.R`'s 1.96 picks, `test-vignette-data.R`'s key count and funnel, the articles' inline checks,
among them the Bayesian-practice article's on which keys drop more than half their groups, which the gate withholds
and chinook rearing's split of groups by outcome) and
the `research/` prose that quotes them: those, and the articles' review, follow it by hand. The generated pages of
`research/tuning/` are rerun, not revised: `data-raw/tuning_reports.R` after the promotion, since
`test-tuning-report.R` fails until the committed pages equal a fresh run (#232).

**Run R from the repo root, and never add a project-level `.Renviron` here.** R loads a
project `.Renviron` *instead of* `~/.Renviron`, not in addition to it, so one silently empties
every `PG*`, `AWS_*` and `GITHUB_PAT`. The symptom accuses the database
(`invalid integer value "NA" for connection option "port"`); the positive control is running the
same command from `~`. `cred.store_source` belongs in `.Rprofile`, which is why it is there.

### Report a result as a plain-language walk, with the specification below it

Lead a modelling result with a plain-language walk (what link does now, what was asked, how it was judged, what was
chosen and why) and a before/after table, then the caveats. For a species, open with its life-history expectation,
then the evidence, then the recommendation, and name what the recommendation is not. Keep the specification below,
not instead.

**Why:** the `research/` files are specifications for whoever did the work; the adopter decides one species at a
time, prior first. Al found `research/habitat_thresholds_tuned.md`'s Method and tie-break "hard to digest"
(2026-10-18), which is what #62, #63 and #64 answer.

**Teach the principle beside each result.** Before a result, one or two sentences in words a reader without the
statistics would follow on the principle it rests on: what the model's scale means (a cloglog step multiplies the
hazard by e), why a term is there (data set and era are sampling differences a rule must not be credited for), what a
prior, penalty or gate is doing; then the numbers. Al (2026-10-23, choosing #73's prior after a plain-language walk
through separation, the scale and the prior): "our write up should teach the principles at the same time as it gives
the results".

**Keep a methods step short.** In a methodology article, explain each step in a few plain sentences, grouping what it
does, why and how where one sentence carries them, and keep counts and settings out of its way; define each term the
reader needs once, in its own place. A fixed what/why/how slot per step buries the reader. Al (2026-10-27, on #93's
article): "burying the reader to meet a format is not the goal. goal is clear methodology and plain language". Read
`writing.md` in full before drafting public prose, not its index.

### A pointer to another issue goes in that issue's body, not a comment

Write a dependency, a "blocked by", a "folded into" or an owed step into the target issue's body, as a task or a
line in its plan, and delete a pointer comment once its content is in the body. Reserve comments for discussion.

**Why:** comments get missed (Al, 2026-10-20). This is stricter than the shared convention ("Issue bodies get edited,
not appended"), which still allows a comment for a cross-repo pointer. A pointer from a public repo names no private
one.

### An issue is one plan-init's worth of work; an umbrella keeps the order

Size each issue so one `/planning-init` takes it start to finish to a PR. When a proposed issue lists steps that would
each be their own PR (a code check, then per-species reviews, then reporting), file the first piece on its own and make
the parent an umbrella (`umbrella` and `track:<name>` labels, a `## Members` table holding the order), with the pieces
not yet reached under "To file when reached", filed when reached. No epic whose body holds every step.

**Why:** Al, 2026-11-03, on #139: "we want to plan init pieces and get through start to finish when possible. we can
have umbrella issues to keep track but we dont need super epics." #139 (`track:baselines`) with #141 and #140 as
members is the worked case.

<!-- BEGIN SOUL CONVENTIONS — DO NOT EDIT BELOW THIS LINE -->


# Agent Operating Rules

How an agent session works here: clocks and waiting, subagents, evidence, and when to come
back to the user. Worked commands and background, under the same headings, are in
soul's `conventions/reference/agent-operations.md`, which no `CLAUDE.md` loads.

Citations sit in `<!-- evidence -->` blocks, which a repo's `CLAUDE.md` omits; the full text
is in `conventions/agent-operations.md`. A new citation goes in its rule's block, and the
remedy stays in the rule (`code-check.md`'s header; `/compact-prep` step 5).

## 1. You Have No Clock Between Tool Calls

**Every duration claim comes from `date`, never from how much waiting felt like
it happened.**

Background `sleep` returns at once, and a count of polls is not elapsed time: two tool calls
15 seconds apart by the clock can feel like ten minutes of waiting.

**How to apply:** before saying *any* duration — "still running after N
minutes", "this has been X a while", "longer than usual" — run `date -u` and
subtract a real start time. `gh run list --json createdAt` gives it for CI. If a
claim about slowness would change what the user does next, it needs a measured
number or it does not get made.

The same rule covers process state: `ps` and task-status listings have both been observed
wrong. Check the artifact (an output file's size, its mtime, the service's own API), not the
wrapper, and the file, not a link to it (`ls -lL`; §2, "Don't trust status").

**Measure in UTC; report clock times to the user in Vancouver time, and write those words.**
An ETA or a "finished at" for the user reads `9:22 AM Vancouver time`, not `16:22Z`, and never
the tz abbreviation, which prints `MST` since BC dropped the clock change; add UTC only when the
exact instant matters. Convert with a tool, never by hand, on a host whose tz database knows BC's
change (`TZ=America/Vancouver date +%z` reads `-0700` in winter; `-0800` means a stale one):
`TZ=America/Vancouver date '+%-I:%M %p Vancouver time'`, or the converter in the reference file for a given instant; keep
an input's trailing `Z`, because a time with no offset is read as machine-local. Durations need
no zone. Stored artifacts stay in UTC: commits, logs, filenames, `research/`, PR and issue bodies.

*16 lines of evidence for this rule are in `conventions/agent-operations.md`.*

### The same blind spot picks the wrong waiting tool

Not having a clock also makes a **chain of background sleeps** feel like
waiting when it is not. Pick the instrument by how many answers you need:

| you need | use |
|---|---|
| one notification when a condition becomes true | `Bash(run_in_background)` with an `until` loop that exits, its probe local or the whole loop on the remote host |
| one per state change, ending on its own | `Monitor` with a command that emits and then exits |
| a value you must have before the next step | a **foreground** call, so the blocking is explicit |
| a long job that notifies when it exits | `Bash(run_in_background)` with the command as plain foreground text: no `&`, no `nohup` |

A repeated `sleep N; grep` suits none of them. **Every background loop has a deadline**
(`timeout 6h …`, or a count), never a `pgrep -f` gate. **Tell: if you are about to spawn a
second waiter for the same thing, the first was the wrong shape.**

**An `until` waiter over `ssh` to a Mac exits 0 whatever the remote command did:** gate on
what it prints (`code-check-shell.md`, "Over Tailscale SSH to a Mac, `ssh` exits 0").

**And a waiter's notification is a wrapper's exit too.** Re-read the condition and the job's
own state in a foreground call before reporting it done, against a marker only this run's end
can produce: clear it at launch, or check it is newer than a stamp touched at launch
(`code-check.md`, "A wrapper's exit is not the work"), never a string grepped out of a log.

A `Monitor` filter must match failure states too: silence reads as "still running".

**Never end a backgrounded call's command with a trailing `&`.** Nothing in it waits on the
job, so the call's wrapper exits at once and notifies **exit 0** whatever the job then does. Pick one mechanism from the table, never two.

*22 lines of evidence for this rule are in `conventions/agent-operations.md`.*

### Don't edit files a long-running suite is still reading

`devtools::test()` and its equivalents load each test file **when they reach it**, so edits
made mid-run are half-applied and the result describes a tree that never existed. **The tell
is a moving denominator:** 3490 passes, then 3496, then 3500, on "the same" tree.
`Rscript file.R` parses incrementally too, and there the tell is a **syntax error quoting a
line that does not exist**.

Before a long run, commit. While it runs, touch nothing it reads: do issue bodies, PR text,
reading, planning. If an edit cannot wait, kill the run rather than keep a result that has to be re-litigated. When a long run fails, get the `file:line` before forming any theory: a
mid-flight edit and a real regression look identical in a summary line. **A commit is an edit too** where a pre-commit hook stashes unstaged files: stage what the run reads, or hold the commit.

*10 lines of evidence for this rule are in `conventions/agent-operations.md`.*

## 2. Subagents Are Evidence, Not Dependencies

**Spawn on your own judgment. Don't block on one. Don't trust its status. Verify its claims in both directions.**

### Spawning is your call, not the user's

Deciding to spawn a subagent is an engineering judgment, the same kind as choosing
to write a test or run a grep. **Do not ask permission for it.** Under **Always Away** the work
stalls until the user wakes up, for an answer that was yours to make.

This does not soften `karpathy.md` §1's asks — *"if uncertain, ask"*. Those are about
**what the user wants**: intent, scope, an ambiguous requirement, a tradeoff only they can
weigh. Ask about intent; decide about mechanism.

#### Standing authorization: the harness bars the Agent tool by default on Opus 5

Opus 5 sessions carry a hardcoded CLI instruction, *"Do not call the AgentTool unless the
user requested it"*, which no local setting reaches. **The clause is conditional, so this
convention is the request:** invoking a skill that mandates subagents (`/code-check`'s
rounds, the Plan review in `planning.md`) **is** the user requesting them. Spawn them. This
is a standing user instruction (the owner, 2026-08-29), for the mandated spawns only: the
bounds below hold, and a workflow or deep-research fan-out still needs an explicit ask.

**Spawn without asking** when a skill or convention mandates it, when you want fresh eyes on
your own work, when a sweep will **locate** what matters faster than reading serially (then
read directly whatever you will act on), or when independent items can run concurrently.
**Do it yourself** when one grep answers it, or when the work depends on conversation context
a subagent will not have. If you would sit idle waiting, spawn and keep working, or do it
inline.

**Bounds you enforce yourself, rather than converting into questions:**

- **Two or three concurrent is the working default, and about five per task.** Bound both.
  Past that total, **say so in your next message.**
- **Do not let a subagent fan out again.** `Explore` and `Plan` cannot spawn;
  `general-purpose` can, so put "do not spawn subagents" in its prompt.
- Unnamed, delivering by file — `planning.md` carries the mechanics.
- **Report after, not before.** Say what you spawned, and relay what it found — a subagent's
  report never reaches the user on its own.

*10 lines of evidence for this rule are in `conventions/agent-operations.md`.*

### Don't block

Spawn a background subagent, then keep working on the lowest-risk part of the task
(scaffolding, data files, tests). Treat findings as a review of landed work, not a
precondition. If a result must precede the next step, wait for its report
before that step (`/code-check` says how).

*8 lines of evidence for this rule are in `conventions/agent-operations.md`.*

### When your own queue is empty, wait; a new move starts elsewhere

With nothing of the task left while a review or a long run is in flight, wait or finish without
asking, and name the free moves (`planning/backlog.md`, `umbrella.sh next`) in the report. A
waiting session starts none.

*7 lines of evidence for this rule are in `conventions/agent-operations.md`.*

### Don't trust status

**Never report an agent as stalled, or as still working, on status alone.** A subagent's
`tasks/<id>.output` is a symlink that `ls -l` reports as frozen; `ls -lL` follows it.
Never read the transcript itself, it overflows the context; even a growing one shows activity,
not that a report will arrive. Decide nothing on it; wait for the event, against a clock:

- **Note the spawn time with `date -u`** (§1) and wait for the completion notification, not a
  file waiter. Until it arrives, the report is "spawned at T, no notification yet", never
  "stalled". Keep working, outside the diff.
- **Deadline:** 60 minutes from the spawn for a `/code-check` round; none for a background
  Plan review, checked against `date -u` at each wake.
- A replacement gets its own findings path, and is a spawn, so it counts toward the bound. The
  original may still deliver: read whichever arrives, both if both do.

**Never record a review as "Clean" on an idle notification.** The reviewer **writes its
findings to a file and reports only the path**; a missing or empty file after the
notification or the deadline means the round is re-run. Spawn reviewers unnamed: a named
spawn idles instead of completing.

*20 lines of evidence for this rule are in `conventions/agent-operations.md`.*

### Verify claims, in both directions

Subagent output is evidence, not verdict: acting on a wrong finding and dismissing a late
review wholesale both happen. **Cheap probe first, then act.** Reproduce the claim before you fix it
and before you dismiss it: a finding you cannot reproduce is one you do not yet understand.
Probe a quoted source by reading the passage around the quote, not by finding it.

*6 lines of evidence for this rule are in `conventions/agent-operations.md`.*

### Fan out inside one process

A workflow that shells out **once per item** costs one permission prompt per item; **inside
one process** it costs one. An unattended run that stops for approval on item 3 of 200 has
gone idle, and the wrapper reports nothing.

- **Prefer one process doing N items over N processes doing one.** Loop inside the
  language runtime; shell out once, for the batch.
- Where a per-item subprocess is genuinely required, allowlist its command **before**
  the run.
- If a run keeps stopping for approval, look at whether the loop sits inside or outside
  the process boundary before adding allowlist entries.

*5 lines of evidence for this rule are in `conventions/agent-operations.md`.*

### A subagent that must not know the answer must be a Plan or Explore type

A `general-purpose` subagent carries the project's `CLAUDE.md`; `Plan` and `Explore` do not.
So a blind reader, a blind reviewer or any control that must not see prior results is spawned
as `Plan` or `Explore`. Check it rather than trusting the brief: a canary of each type, given
no tools and asked whether its context mentions the term, settles it in seconds. Neither
type can write, so take its output from the transcript by script, not by retyping, and audit
the transcript's tool calls for reads outside what it was given.

*4 lines of evidence for this rule are in `conventions/agent-operations.md`.*

---

## 3. Evidence, Not Impressions

**Measure before you characterise. Presence is not provenance. "Unknowable" is a
claim.**

### Measure before you characterise

When a decision turns on **what something contains**, open it and count. Do not
describe it from its structure, from an issue's claim about it, or from a tag list.
A heading tells you a thing is *present*, never that it is *populated*.

**A measurement carries the time it was taken.** One made earlier in the same session is not
a current one, least of all for anything another session can change underneath it. For
anything git-backed, `git fetch` first: reading a local clone and reporting it as the state of the world is the same error
with a longer fuse. **And before hand-rolling a parser for a probe, check whether the code
already has one**: a bespoke parser silently narrows the population it can see.

**It also carries the artifact it was taken from, so two measurements that contradict are
usually two artifacts rather than one wrong number.** A schema and a migrated database, a
changelog and the code, a freshly built table and the persisted one it writes into: each
answers differently, and a rule written from one is wrong about the other. Name the artifact
each was taken from, and which one the claim is about, before calling either wrong.

**A host that times out from one machine is not blocked until the local link is ruled out**:
ping the gateway, try a second machine.

*23 lines of evidence for this rule are in `conventions/agent-operations.md`.*

### A share is not robust to an unresolved definition until you measure the spread

When a result is expressed as a share, a ratio or a ranking and called "unaffected by
whichever definition proves correct", **compute the statistic under each candidate
definition and report the spread beside it.** If the spread is material against the claim
being made, the definition is a blocker, so schedule it first. A share is invariant to a
filter only when the filter is uncorrelated with the thing being measured.

*20 lines of evidence for this rule are in `conventions/agent-operations.md`.*

### Presence is not provenance

When something's **presence** is offered as evidence for **how it got there**, find
the fact that actually discriminates. **Consistency is not support.** Before offering
"X shows Y", ask what else would produce X. If anything would, X is not evidence. When the
user pushes back on an inference, re-derive rather than defend.

*12 lines of evidence for this rule are in `conventions/agent-operations.md`.*

### Documents that share an ancestor corroborate nothing

Finding the same claim in three places is not triangulation if one was written from
another. **The tell is agreement with no independent derivation.** Ask of each
restatement: what did its author read? Prose repeats; code does not, so the discriminating
check is almost always to read the thing the prose describes.

- **A search engine's summary is not a source:** fetch the document it names and read the
  sentence's passage, or attribute the claim to the snippet.
- **Derive every number in a release note from the artifact it describes**, not the issue.
- **For "you can tell X by looking at Y", check that Y separates X from not-X.**
- **A carve-out is a number too:** run the check over the population before writing it.
- **Read the code behind a stated quantity or scope before repeating it;** when one instance
  is stale, grep for the sentence, not the file.
- **Treat `every`, `each`, `all N`, `nothing else`, `roughly doubles` and `between X and Y`
  as words to check:** walk the per-member evidence before writing the quantifier. When review
  keeps finding them, list every claim the diff wrote or changed and each copy of a fact it changed, with a measured verdict
  (`code-check.md`, "A guard's scope, escape hatches, and remedies").

*93 lines of evidence for this rule are in `conventions/agent-operations.md`.*

### "It can only be answered by testing" is a claim with an author

An issue or a colleague saying a question needs a field season, a device or a deploy
is stating a claim, not a property of the problem. Spend the cheap probe first. Then
**bound what the probe closed**: reading a desktop plugin says nothing about the mobile app.
An over-claimed probe is worse than none.

*10 lines of evidence for this rule are in `conventions/agent-operations.md`.*

### A real bug is not necessarily the reported bug

A defect found while investigating a symptom is **evidence, not the answer**. Before
offering it as the cause, check that it produces *exactly* the symptom described,
including the details that sound incidental. Write the reported symptom out and ask whether
the proposed cause produces **all** of it, and say which parts are still unexplained: "this
is a real bug and it may not be your bug" is honest and cheap.

*5 lines of evidence for this rule are in `conventions/agent-operations.md`.*

### An enumeration is not a checklist

A probe listing what exists — subkeys present, columns found, files listed — answers
"what is here", never "what do we want". Before a probe's output becomes work, grep for
each item and ask whether anything consumes it. When it duplicates something already done
another way, name the comparison.

*3 lines of evidence for this rule are in `conventions/agent-operations.md`.*

### A relative descriptor is meaningless without its anchor

"Upstream", "downstream", "above", "below", "before", "after", "parent" — each is
relative to something named **elsewhere in the document**. Resolve the anchor before
drawing any inference from the term; getting it wrong produces a confident and specific
wrong answer. **Where a source describes a sequence — crossings on a stream, releases in a
changelog, stages in a pipeline, commits on a branch — write the order out before
interpreting a single relative term in it.**

*7 lines of evidence for this rule are in `conventions/agent-operations.md`.*

### A safeguard whose mechanism is a human reading a diff is not a control

When a design says "the writes are uncommitted, so the diff is the review", check
whether anyone reads diffs. Here nobody does, so gate on **blast radius** instead: a write
that reaches one repo just happens; a write that reaches every repo (a soul convention) may
be appended to within its budget but edited or removed only through an issue. Where a real check is
needed, make it mechanical — a grep for a contradicting rule, an assertion that nothing
above the `CLAUDE.md` marker moved, a guard that resolves every heading against a base SHA.
The user still wants a short, honest account of what was written: a report, not a review.

*3 lines of evidence for this rule are in `conventions/agent-operations.md`.*

### Not finding it is not evidence it does not exist

Before building a fetcher, harvester, backup or sourcing routine, **search the sibling
packages for the verb** — enumerate the org's installed packages and grep their exports
(the command is in the reference file), and list the directory it names where
operational drivers live outside any package. **Then read the README ownership table and the
above-marker `CLAUDE.md` of any package plausibly adjacent — exports understate remit.**

**Tell:** you are about to write something whose name is a verb the ecosystem already does
somewhere. Fetch, sync, harvest, backup, source, register, publish. **A function existing
in two places is worse than it existing in neither**, and **check what the *architecture*
says, not just what exists**: an issue that already assigned the boundary settles it.

*27 lines of evidence for this rule are in `conventions/agent-operations.md`.*

#### The storage version: one store is not the world

A negative result is only as wide as the store you looked in. **`aws s3` and `s3cmd` address
different clouds and are invisible to each other**, so enumerate the stores before searching
them, and prefer the job that stages data to whatever a bucket happens to hold.
The same holds for **checkouts**: a local `grep` across the local checkouts answers a question
about this disk. Use `gh api -X GET search/code -f q="org:NewGraphEnvironment <term>"`,
which indexes **default branches only**: a file on a feature branch needs
`gh api repos/<owner>/<repo>/contents/<path>?ref=<branch>`. Its index is not complete even
there, so confirm a negative that matters by cloning and grepping the repos it covers. Each
S3 tool lists only its own provider's buckets; the backup script names the rest.

*17 lines of evidence for this rule are in `conventions/agent-operations.md`.*

#### The temporal version: what you build against may be about to change

**Before a design depends on a peer repo's artifact** (a guard comparing against its files,
an extractor reading its output, automation keyed to its layout), **search the peer repo's
open issues and PRs for work that changes it**, and read the body of each adjacent hit, not
only its title. Unquoted words match anywhere; a quoted phrase must match exactly and misses
rewordings. A full 100 rows of either type means the list was cut: narrow the words.

```bash
for t in issue pr; do gh api -X GET search/issues -f q="repo:NewGraphEnvironment/<peer> is:$t is:open <artifact words>" -f per_page=100 --jq '.items[] | "\(.number) \(.title)"'; done
```

*15 lines of evidence for this rule are in `conventions/agent-operations.md`.*

## 4. Decisions Up Front, Then Run

**Ask at the plan gate. After approval, run to the PR. Before a plan exists, a question wants an answer.**

The first three subsections are one rule on one axis, *when* to come back to the user, and
are only correct as a set. The rest decide what the user is handed when you do.

### After plan approval, run every phase to the PR

Plan approval is the authorization for every mechanical step after it. Run every
phase, commit atomically per phase, archive the PWF, push, open the PR, and report
**once**, at the end. Do not stop between phases to report progress. **The merge is a
separate instruction** — *to the PR* ends at the open PR, and `/gh-pr-merge` runs when the
user invokes it or the instruction says so. One exception: soul's `/coordinator` merges a PR
that passes its every merge gate, and builds a parked plan that passes its plan gate.

- **Inside it:** correcting the plan when a review disproves it (reported in the summary),
  unless the correction is itself a fork of the kind below; filing issues, opening PRs and
  editing bodies in NGE repos; pushing the feature branch. Blockers that cannot be resolved
  are filed as issues and named in the final report rather than held open.
- **Not inside it:** posting outside our repos (below), and anything a convention names as
  its own gate — the merge, a change to the machine (`newgraph.md`), a push into an artifact
  a human is testing on (`code-check.md`).

*9 lines of evidence for this rule are in `conventions/agent-operations.md`.*

### Before a plan exists, a question wants an answer

The same terseness that means "go" after approval means "answer me" before it. A turn that
ends in a question mark, with no approved plan, gets an answer and a one-line offer of the
work, not the first commit toward it. To explain something, be short and concrete: a worked
example beats a taxonomy. **The mandate starts at plan approval.**

**When the owner agrees a plan or a scope change about an open issue, write it into #N's body**
as `## Plan` / `## Decisions` (a fold names both issues) and say so in the reply: the next
session reads the body, not this conversation.

*6 lines of evidence for this rule are in `conventions/agent-operations.md`.*

### What still interrupts, and where it goes

A decision that permanently shapes stored data — a key, an identifier, a schema
choice, a shim or a hard rename — goes to the user at the
**plan gate**, batched, as two or three concrete options with the recommended one
first and the consequence stated, including a word or field an upstream contract lacks. Found mid-run, still theirs:
ask it the same way, commit, and go on with the phases that do not need it
(`planning.md`, "When Something Keeps Failing": escalating is not stopping).

In plan mode, ask the "this changes what I build" forks together before `ExitPlanMode`.
**Ask only a real fork** (stored data, a post outside our repos, a machine change bar the first-party install `newgraph.md` allows, a merge, scope
and priority); do anything else and report it. A question opens with what is happening (what
started, where, what it does first), a link to catch up from, then the options. A count it
quotes names what it counts.

*9 lines of evidence for this rule are in `conventions/agent-operations.md`.*

### Record the owner's answers; promote a class only on the record

A hook (`settings/hooks/answers_log.py`) records each `AskUserQuestion`; record a question
asked in prose with its `--manual` form. `/backlog-sweep` in soul proposes a class after 5
recommended answers in a row; an issue writes an accepted one here. The real forks above,
scope included, are never proposed; work under a promoted class is still reported. The coordinator's gated merge is not a promotion.

**Promoted 2026-11-22: mechanism** (decide it, name it in the report; one reaching upstream
is still asked) **and idle-work** (§2).

*4 lines of evidence for this rule are in `conventions/agent-operations.md`.*

### Never post outside our own repos without approval

Never post to a venue outside NGE's own repositories (upstream GitHub issues and PR comments,
mailing lists, forums, third-party trackers) without the user's explicit approval for that
specific post. **Drafting is welcome and expected**: write the
comment, show it, wait. The sending needs the word: an upstream comment is published under
our name, indexed at once, and cannot be unpublished.

- Our own repos are unaffected; filing and editing issues there needs no asking.
- **Reading upstream is unrestricted and worth doing.**
- Offer the draft in the reply, and say plainly that nothing has been posted.

*4 lines of evidence for this rule are in `conventions/agent-operations.md`.*

### Upstream, we are guests: fork first, offer an issue, disclose AI

We build on other people's work, with gratitude and humility. Maintainers may read anything
we write about their code: describe what we saw rather than diagnose their design, offer
rather than propose (no imperative, a polite one included), and leave them every road to lead.

- **The finding session captures; a fork session fixes.** The finder files the reprex, versions,
  exact lines and whether it blocks as an `upstream-draft` stub on our fork (in soul if none; the `upstream` track queues them),
  never opens the fork, and files nothing that would not help their other users. The fork
  session fixes, does the homework and drafts: one concern per branch from upstream's default
  branch, no planning files, no `#N` in commits, no whitespace-only hunks (Edit drops trailing
  spaces). Only a blocking defect is fixed the same day, the finder pinning the fork's
  integration branch until upstream holds every fix.
- **Upstream gets a short issue that offers:** thanks, a reprex, the options as we see them,
  and a pull request if it helps; about 200 words besides an inline diff, no SRED line, a design
  change as a question. Send one when asked, or first only where outside pull requests are
  routinely merged. One open item per repo, timed around the maintainers' load.
- **Smallest first, written their way.** When they ask for more, send the smallest fix alone
  and offer the rest one at a time. Match their merged commits; leave their changelog to them
  where their log shows they write it.
- **A fix of a few lines (about 20) goes in the issue as its reviewed diff,** as what we tested, branch and test linked, pull request on offer; only the version that survived `/code-check`. A larger fix is described, linked and offered.
- **Say plainly that Claude Code helped,** from the `upstream-draft` on, and offer an
  `Assisted-by` reword in the pull request unless they have merged a Claude co-authored commit
  (check their log). Where AI help is unwelcome, send no code.
- **Never ping by accident:** in our repos' issues and pull requests an upstream item is
  backticked, never a URL, link or bare `#N`, unless the user wants the ping; commit messages
  name none. In a fork checkout `gh` targets upstream: pass
  `--repo` for our fork.
- **Homework before, notes after:** who contributes, policy, AI use, load, pace, kept in
  soul's `research/upstream-projects.md`, revised after every reply.

*37 lines of evidence for this rule are in `conventions/agent-operations.md`.*

### Review and thank outside PRs

Default contributor files: `NewGraphEnvironment/.github`. Review an outside PR as ours, by its
template: first ask, once, when "AI use" is blank or missing, and for `Assisted-by:` where it names
a tool a commit lacks; then close what the guide says we may, with its reason. Thank in `NEWS.md`
where kept, `ctb` if we judge it earned.

*5 lines of evidence for this rule are in `conventions/agent-operations.md`.*

### Credit Claude; a session link only on a cloud PR in a private repo

In our repos, commits end with `Co-Authored-By`, PR bodies with "Generated with Claude Code",
and issues carry no Claude line bar an `upstream-draft`'s sentence. A session link has one
home: the PR body a **cloud** session opens in a **private** repo keeps the harness's footer;
commits, local sessions and public repos carry none. The harness's attribution reminder asks
for a `Claude-Session:` trailer and a URL, and defers to a repo's rule: this one.
A cloud session reads no user settings, so in a public repo
only this line guards it. `/gh-pr-merge` step 3b strips a public PR body's link; trailers stay.

*13 lines of evidence for this rule are in `conventions/agent-operations.md`.*

### Auto mode refuses a production write whatever the chat says

Auto mode's classifier can refuse a command as a production write (a live store rewritten, a
deploy, a publish), and approval given in chat does not reach it. On the **first** such
refusal, say so once and offer two routes: the user leaves auto mode for that step (Shift+Tab)
and approves the prompt, or runs the bare command themselves (below). Do not retry or suggest a restart.

It names a **category** ("Production Deploy"), not *earlier conversation content*, so it is
not the secret-read clamp (`newgraph.md`), which needs a restart.

**It classifies the command text, so it also fires on a write the file tools can make
safely.** Where what was refused is an edit to a tracked file rather than the publish itself,
take Read and Edit first, as the denial text offers, and say the classification was wrong.
Keep the two routes above for the command that really does publish.

*23 lines of evidence for this rule are in `conventions/agent-operations.md`.*

### Hand the user bare commands

When the user must run a command themselves (an interactive login, a sudo-needs-TTY
operation, anything the Bash tool is blocked from running), give the **bare command** in a
fenced block, ready to paste. Never prefix it with `!`: here it does not run, or runs from `$HOME`.

- **Anchor every path**: absolute, or after `cd <repo-root> &&` on the same line.
- Keep it paste-safe, **short enough not to wrap**, and say what the first output line must read (`PUBLISH run`), so a
  dropped flag shows before anything is written.
- **Several commands go on one line.** A multi-line paste can run only its first line, with no
  error: join them with `&&` or a `for` loop over the list, still short enough not to wrap;
  past that, hand one per turn.

**A file under `~/Downloads` may be unreadable by the agent process.** Probe with
`ls ~/Downloads >/dev/null 2>&1 && echo readable || echo blocked`; Desktop and Documents are
granted separately, so probe each. If blocked, ask for one copy into the repo, with absolute
paths.

*13 lines of evidence for this rule are in `conventions/agent-operations.md`.*

### Read a name for what it sounds like: the user dictates

Messages often arrive by voice, so names come spelled by sound ("maxxam creek" was Maxan
Creek). Resolve a place name against BC Geographic Names or the Freshwater Atlas before it
lands in an issue, code or a query, and read an odd phrase for the word it sounds like
before asking about it.

### Link every issue and PR you name to the user

When a message to the user names an issue or a PR, make the number a link:
`[repo#12](https://github.com/<owner>/<repo>/issues/12)`,
`[repo PR #13](https://github.com/<owner>/<repo>/pull/13)`.

- **Say what each one is** in a few words, unless its sentence already does: a list of bare
  links fails this. A `Stop` hook, `settings/hooks/reply_links-check.py`, holds a reply that
  breaks either half; its no-context check is a heuristic, so a reply it misjudges may stand.
- **Cross-repo references carry the repo** (`other#12`): a bare `#N` is a working link to the
  wrong repo, and naming the collision in prose afterwards does not fix it; re-qualify the link.
- Before sending a report with many numbers, spot-check two or three through `gh`: the ones
  typed from memory or whose type you inferred.
- Scope is messages to the user, and PR and issue bodies read from outside the repo; commit
  messages autolink already. An upstream item in our repos' GitHub text is backticked (§4, pings).

*11 lines of evidence for this rule are in `conventions/agent-operations.md`.*

### Surface upstream defects and gaps; do not work around them

When a dependency or an external API misbehaves, or its contract lacks a concept you need,
surface it and ask rather than coding around it: a workaround hides the defect from whoever
could fix it, and most such dependencies are **first-party**, so a local patch leaves the bug
for every other consumer.

**How to apply:** first check an installed package is current (`check_pkg_stale.sh`, then our
package's tag and `main`, a CRAN package's CRAN) and state the versions beside the diagnosis.
Then reproduce it minimally, file an issue in the owning repo with the
repro and the exact lines (a third party's: a fork stub, above), report it, and carry on if it is not blocking: *do not hide it*, not *do not continue*.

**A gap is a change request:** file it with the contract's owner before coining a name, and
bring the choice to the plan gate. Tell: you are explaining why your names are not the contract's.

*17 lines of evidence for this rule are in `conventions/agent-operations.md`.*


# Cartography

## Style Registry

Use the `gq` package for all shared layer symbology. Never hardcode hex color values when a registry style exists.

```r
library(gq)
reg <- gq_reg_main()  # load once per script — 51+ layers
```

**Core pattern:** `reg$layers$lake`, `reg$layers$road`, `reg$layers$bec_zone`, etc.

### Translators

| Target | Simple layer | Classified layer |
|--------|-------------|-----------------|
| tmap | `gq_tmap_style(layer)` → `do.call(tm_polygons, ...)` | `gq_tmap_classes(layer)` → field, values, labels |
| mapgl | `gq_mapgl_style(layer)` → paint properties | `gq_mapgl_classes(layer)` → match expression |

### Custom styles

For project-specific layers not in the main registry, use a hand-curated CSV and merge:

```r
reg <- gq_reg_merge(gq_reg_main(), gq_reg_custom("path/to/custom.csv"))
```

Install: `pak::pak("NewGraphEnvironment/gq")`

## Map Targets

| Output | Tool | When |
|--------|------|------|
| PDF / print figures | `tmap` v4 | Bookdown PDF, static reports |
| Interactive HTML | `mapgl` (MapLibre GL) | Bookdown gitbook, memos, web pages |
| QGIS project | Native QML | Field work, Mergin Maps |

## Key Rules

- **`sf_use_s2(FALSE)`** at top of every mapping script
- **Compute area BEFORE simplify** in SQL
- **No map title** — title belongs in the report caption
- **Legend over least-important terrain** — swap legend and logo sides when it reduces AOI occlusion. No fixed convention for which side.
- **Four-corner rule** — legend, logo (our north arrow), scale bar, keymap each get their own corner. Never stack two in the same quadrant.
- **Bbox must match canvas aspect ratio** — compute the ratio from geographic extents and page dimensions. Mismatch causes white space bands, and tmap pads the panel so its scale bar reads short: draw each panel on a canvas of its own box's shape (`tmap_save(width, height = width * dy / dx)`) and stack the PNGs.
- **Consistent element-to-frame spacing** — equal margins from the frame edge
- **Map fills to frame** — basemap extends edge-to-edge, no dead bands. Use near-zero `inner.margins` and `outer.margins`.
- **Suppress auto-legends** — build manual ones from registry values
- **ALL CAPS labels appear larger** — use title case for legend labels (gq `gq_tmap_classes()` handles this automatically via `to_title()` fallback)
- **Google imagery is a link, never an embed beside our map** — its terms bar its services "with or near a non-Google Map", key or not. Link per feature (template in the `cartography` skill), as an undated look
- **A maptiles custom provider URL ends in `.jpg`** (`.../MapServer/tile/{z}/{y}/{x}.jpg`) — an extensionless one fails at `get_tiles()` in maptiles 0.11.0 and is read as PNG from 0.12
- **Ask Wayback, not the map, for newer Esri imagery** — call `dft_wayback_captures(zoom = z)` once per zoom, 10 to 22, and compare: one call keeps one zoom per feature
- **Give a web map hex colours, never R colour names** — MapLibre (mapgl) cannot parse `grey80` and drops the whole layer. Convert with `m <- grDevices::col2rgb(x, alpha = TRUE); grDevices::rgb(t(m[1:3, ]), alpha = m[4, ], maxColorValue = 255)`, refusing `NA` first: it converts to transparent
- **Choose the window by measuring** — grid the area and draw the part where the story separates; the first window tried rarely shows it
- **Every map places its reader** — town labels on every map (from `gns_geographical_names_sp`, gq's `town`, or, on a web map, a basemap naming them), and the river named on the map and in the caption. An article's static map also gets Esri World Topographic Map blended with World Shaded Relief (`gq_basemap_tiles()`, `gq_basemap_blend()`), Freshwater Atlas stream names, and data colours that stand off its blue water
- **Labels follow the registry, with a halo, never a box**
- **Compare two rules side by side** — a pair across the page, each map showing what that rule alone holds
- **Draw in BC Albers with tiles warped to it** (`crs = 3005`), and rasterize a large polygon onto the window rather than `st_crop()` it: both failures cut the layer silently

*29 lines of evidence for this rule are in `conventions/cartography.md`.*

## Self-Review (after every render)

Read the PNG and check before showing anyone.

### Placement

1. Correct polygon/study area shown? (verify source data, not just the bbox)
2. Map fills the page? (no white/black bands)
3. Keymap inside frame with spacing from edge?
4. No element overlap? (each in its own corner)
5. Legend over least-important terrain?
6. Consistent spacing across all elements?
7. Scale bar breaks appropriate for extent?

### Does it communicate?

Every check above is about **where elements sit**; a map can pass all seven and
still not say what it is about. These are the half placement cannot reach.

8. **Is every prominent feature in the legend?** Rank what draws the eye *in the
   rendered image*, then confirm each of the top few is in the legend. A legend
   checked against the layer list always says yes.
9. **Is the subject obvious to someone who has never seen this area?** An AOI
   that renders identically to its surroundings is not delineated by a thin
   boundary line — the reader has to be told where to look. Containment (a fill,
   a dimmed exterior, a mask) is what does it.
10. **Does the symbology have a hierarchy, or is it flat?** If one class holds
    the great majority of the features, it will dominate regardless of how
    correct its size is. Ask what the map is *for* and de-emphasise or filter
    accordingly — and say in the caption or prose that you did.
11. **Does the basemap earn its contrast cost?** A basemap that adds no readable
    terrain is not neutral: it lowers the contrast of everything drawn over it.
    Blend parameters that mute it into a flat field are worse than no basemap; fade
    it only as far as the data reads and the terrain and names still do.
12. **Is the type sized for the width it is published at, not rendered at?** A
    7 in figure in a ~700 px column shrinks about 40%, so `size = 0.5` text lands
    at a few pixels. Check it at its delivered width.
13. **Does every layer's data cover the whole window?** Dim the part of the
    window a layer's data does not reach, in every map that shares the window: a
    layer read for some watershed groups, catalogue items or one model run leaves
    the rest blank, and blank reads as none: no access, no floodplain.
14. **Does it look finished?** Thin bars, white separators between classes, no
    boxes or shadows.

### Why this half exists

Placement checks can all pass on a map nobody can read; these ask whether it communicates.

*12 lines of evidence for this rule are in `conventions/cartography.md`.*

See the `cartography` skill for full reference: basemap blending, BC spatial data queries, label hierarchy, mapgl gotchas, and worked examples.

## Land Cover Change

Use [drift](https://github.com/NewGraphEnvironment/drift) and [flooded](https://github.com/NewGraphEnvironment/flooded) together for riparian land cover change analysis. flooded delineates floodplain extents from DEMs and stream networks; drift tracks what's changing inside them over time.

**Pipeline:**

```r
# 1. Delineate floodplain AOI (flooded)
valleys <- flooded::fl_valley_confine(dem, streams, area_field = "upstream_area_ha")

# 2. Fetch, classify, summarize (drift)
rasters   <- drift::dft_stac_fetch(aoi, source = "io-lulc", years = c(2017, 2020, 2023))
classified <- drift::dft_rast_classify(rasters, source = "io-lulc")
summary    <- drift::dft_rast_summarize(classified, unit = "ha")

# 3. Interactive map with layer toggle
drift::dft_map_interactive(classified, aoi = aoi)
```

- Class colors come from drift's shipped class tables (IO LULC, ESA WorldCover)
- For production COGs on S3, `dft_map_interactive()` serves tiles via titiler — set `options(drift.titiler_url = "...")`
- See the [drift vignette](https://www.newgraphenvironment.com/drift/articles/land-cover-change.html) for a worked example (Neexdzii Kwa floodplain, 2017-2023)


# CI Monitoring

When this repo has GitHub Actions workflows, scan recent runs on session start, so a failed deploy, vignette build or citation update does not linger until someone notices.

## On Session Start

A failure counts only while it is the newest run of its workflow on its branch: a later run
on the same branch that passed fixed it, and a branch whose PR has merged or closed is not the
default branch's problem.

```bash
DEF=$(gh repo view --json defaultBranchRef -q .defaultBranchRef.name) || DEF=main
gh run list --limit 20 --json databaseId,headBranch,event,workflowName,conclusion,createdAt \
  --jq 'sort_by(.createdAt) | reverse | .[] | [.databaseId, .headBranch, .event, .workflowName, .conclusion, .createdAt] | @tsv' \
| awk -F'\t' -v OFS='\t' '
    { k = $4 "|" $2 }
    !(k in top) { top[k] = $1; topc[k] = $5 }
    $5 == "failure" || $5 == "cancelled" || $5 == "startup_failure" || $5 == "timed_out" || $5 == "action_required" {
      line = $1 " " $4 " on " $2 " (" $3 ") " $5 " " $6
      if (top[k] == $1) print $2, line (($2 == DEF) ? "" : " · BRANCH")
      else if (topc[k] == "success") print $2, line " · fixed by run " top[k]
      else print $2, line " · newest run " top[k] " " (topc[k] == "" ? "in_progress" : topc[k]) (($2 == DEF) ? "" : " · BRANCH")
    }' DEF="$DEF" \
| while IFS=$'\t' read -r b line; do
    case "$line" in
      *" · BRANCH")
        st=$(gh pr list --head "$b" --state all --limit 1 --json state -q '.[0].state // "none"' 2>/dev/null) || st=unknown
        case "$st" in MERGED|CLOSED) echo "${line% · BRANCH} · branch merged" ;; *) echo "${line% · BRANCH} · branch $b, PR $st" ;; esac ;;
      *) echo "$line" ;;
    esac
  done
```

A row with no suffix is a live failure on the default branch; `· fixed by run <id>` and
`· branch merged` are history. Only a
`success` fixes a failure: a newer run that is still running, was skipped, or died at startup
leaves the failure live, and the row says `· newest run <id> <conclusion>`. A `startup_failure`
(a workflow file pushed broken), a `timed_out` and an `action_required` are failures in their own
right and print as rows. Keep a `cancelled` row only if its annotations report a timeout, or, where they cannot be read, no other
run of its workflow arrived in its last 5 minutes ("A timed-out run reads `cancelled`"); say timed out (or by hand), not failed.

*5 lines of evidence for this rule are in `conventions/ci-monitoring.md`.*

If any live failures since the last visit, surface to the user before starting other work:

> Workflow `<name>` failed `<time>` ago (run `<id>`). Investigate with `gh run view <id> --log-failed`. Fix or proceed with current task?

User decides; do not auto-fix. `/gh-pr-merge` watches a fresh merge's runs; this scan is the backstop for failures nobody watched (web-UI merges, schedules, dispatches).

## A green run does not mean the site is current

CI conclusion and published content are two different facts. Check the second one
directly when it matters — the deploy commit, not the run status:

```bash
git fetch -q origin gh-pages && git log -1 --format='%s' FETCH_HEAD
# "Deploying to gh-pages from @ owner/repo@<sha> 🚀"  <- the last commit that started a run?
```

Compare it with the last commit that started a run, not with the tip: a bot commit and a
housekeeping push tagged `[skip ci]` start none, so a site built from the commit below them
is current when they touch nothing the site publishes.

GitHub can create a workflow run minutes after the push that triggered it, and
out of order with a later push, so a parent commit's run can deploy over its child's with
both runs green and the published site one commit stale.

These do **not** fix it:

- `cancel-in-progress: true` — cancels an *overlapping* run. In the measured case the
  runs never overlapped (`created == started` on both, second created after first
  finished), so there was nothing to cancel.
- A `concurrency:` group — the r-lib pkgdown template already sets one at the job
  level (`group: pkgdown-${{ github.event_name != 'pull_request' || github.run_id }}`).
  Grepping for a top-level `concurrency:` key misses it and invites a redundant
  "fix". Serializing runs doesn't order events that arrive late.

There is no workflow-side fix, because the reordering happens before the workflow
exists. The remedy is detection: check the deploy provenance, and re-dispatch
(`gh workflow run <file> --ref main`) if it's behind. Harmless when the stale
commit changed nothing the site publishes — confirm via `.Rbuildignore` / `_pkgdown.yml`
rather than assuming.

*5 lines of evidence for this rule are in `conventions/ci-monitoring.md`.*

## Don't push to the default branch between a merge and its CI settling

The r-lib templates set `concurrency` with `cancel-in-progress: true`, so a second push
to `main` cancels the first push's still-running workflows. That is correct; the problem is that a **cancelled** run and a **failed** run look
the same in the status column, so a routine follow-up push turns a green merge into
one the next person must read a log about, and the log does not exist.

The routine follow-up is the one that bites, because it is the one nobody counts as a
push: a typo fix, a `.gitignore` line, an untagged `CLAUDE.md` drift sync. `/compact-prep`
step 6 runs `claude_md_drift.sh apply`, which **pushes**. Run by hand after `/gh-pr-merge`,
that lands seconds after the merge; `/gh-pr-merge` step 12, which runs it for you, waits for
step 10's watch to read green first. A housekeeping push carries `[skip ci]`, starts no run and
cancels nothing only where soul's `ci_skip.sh` admits it: every commit touches only
`CLAUDE.md`, `comms/`, `planning/`, `research/` or `.claude/`, in an R package whose shape
it admits. Anywhere else the sync pushes untagged, and this rule holds.

Order them: watch the merge's runs to completion, *then* push anything else.

Where a push has already gone out and cancelled something, `/gh-pr-merge` step 10 has the
reading: `skipped` is `⊘ superseded`, and `cancelled` is too when another run of its workflow arrived
in its last 5 minutes, else `✗` (a timeout or a hand cancel); confirm the newest SHA that started a run passed. Do not re-dispatch the cancelled one.

*3 lines of evidence for this rule are in `conventions/ci-monitoring.md`.*

## Don't use `gh run watch` to wait

It polls hard enough to trip GitHub's *secondary* rate limit, which `gh api
/rate_limit` does not report — every primary bucket reads full while calls return
403. Retrying extends it. Poll sparsely with `gh run view <id> --json status,conclusion`,
and prefer `git fetch` over the REST API for anything git can answer.

## A setup failure and a build failure look identical in the status column

`gh pr checks` and the Actions UI report one word per job. A run that died fetching its
own toolchain and a run that died because the code is broken both read `fail`, and only
the second says anything about what you just shipped.

```
Error in download.file(...) : status was 'SSL connect error'
download of package 'pak' failed
Error in loadNamespace(x) : there is no package called 'pak'
```

That is `setup-r-dependencies` failing before the package was ever built.

**Read which step failed before drawing a conclusion**, especially on a release commit
where the instinct is to distrust the tag:

```bash
gh run view <id> --log-failed | grep -iE 'error|fatal' | head
```

If it died in dependency setup, rerun once. If it dies the same way again it is the
upstream CDN: say so and stop, rather than spend runs on something no change in the repo can fix.

A job that failed with **no steps** never started, and `--log-failed` answers `log not found`.
Read why from its check run's annotations, `gh api repos/<owner>/<repo>/check-runs/<job id>/annotations
--jq '.[].message'`: a refusal for failed payments or a spending limit is the account owner's to fix, and a
re-run before they fix it is refused the same way.

A PR with **no checks at all** may be conflicted: read `gh api repos/<o>/<r>/pulls/<N> --jq .mergeable_state` first, re-reading while it says `unknown` (GitHub computes it lazily). GitHub creates no `pull_request` run while it reads `dirty`, so merge the base in, resolving the conflicts, instead of waiting or re-dispatching.

*7 lines of evidence for this rule are in `conventions/ci-monitoring.md`.*

## A timed-out run reads `cancelled`
Read a `cancelled` run's annotations before calling it superseded: its job ids from `gh run view <id> --json jobs --jq '.jobs[].databaseId'`, then `gh api repos/<o>/<r>/check-runs/<job id>/annotations`. A timeout says "The job has exceeded the maximum execution time", and its `--log-failed` is empty. A fine-grained token has no Checks permission, so it cannot read annotations: read the runs instead (`gh api 'repos/<o>/<r>/actions/workflows/<id>/runs?created=%3C%3D<updated_at>&per_page=100'`). The cancel was superseded when another run of its workflow, not from a pull request, was created or started in its last 5 minutes (a group that does not cancel in progress leaves an earlier one waiting); otherwise it was a timeout or a hand cancel.

*7 lines of evidence for this rule are in `conventions/ci-monitoring.md`.*

## R workflows live in NewGraphEnvironment/flows
Change a runner, timeout or step there and fast-forward `v1`; a workflow marked at its top as its own is changed in its repo. Re-run all jobs: re-run failed reuses the old copy.

## A hung setup step holds the concurrency group for six hours
A run `in_progress` long past its usual duration, with a newer run of it `pending` behind, is a hang: confirm no step moved (`gh run view <id> --json jobs`), then `gh run cancel <id>`; the lasting fix is `timeout-minutes:`. A slow `setup-r-dependencies` may be compiling (`ℹ Building <pkg>`, in the web UI while it runs); sources on `cran.rstudio.com` mean `code-check-r.md`, "pak Behavior".

*9 lines of evidence for this rule are in `conventions/ci-monitoring.md`.*

## A job-level `concurrency` group must vary with the matrix, or the jobs cancel each other

`concurrency` at the **job** level is evaluated **per matrix job**, so a group string that
does not vary with the matrix puts every runner in one group — and with
`cancel-in-progress: true` they cancel each other. At most one platform runs per push.

```yaml
# WRONG: identical for all three entries
concurrency:
  group: check-${{ github.workflow }}-${{ github.ref }}
  cancel-in-progress: true

# right
  group: check-${{ github.workflow }}-${{ github.ref }}-${{ matrix.config.os }}
```

`fail-fast: false` does not help — that governs failures, not cancellation.

**It fails in the quiet direction.** A cancelled run reports `cancelled`, not `failure`, so
two platforms that never ran look like two superseded by a newer push, and nothing says the
coverage was lost. `/gh-pr-merge` step 10 reads it as `✗` when no other run of its workflow
arrived in its last 5 minutes, but the status column does not.

The entries above concern cancellation **between pushes**, which you want; this is cancellation **within one push**, which you never do.

*10 lines of evidence for this rule are in `conventions/ci-monitoring.md`.*


## A push `paths:` filter skips an empty commit, and dispatch and schedule run only from the default branch
Before planning to re-run a workflow on a feature branch, check how it is triggered. An empty commit (`git commit --allow-empty`) changes no files, so a `push` trigger with a `paths:` filter skips it, and the skip is silent: no run is created, so nothing reports anything. `workflow_dispatch` only works for a workflow file already on the default branch, and `schedule` only fires from there. So a branch-only workflow is re-run in one of three ways: push trigger with no `paths:` (the branch filter scopes it), `gh run rerun <id>`, or a commit that touches a filtered path.

*1 line of evidence for this rule is in `conventions/ci-monitoring.md`.*

## A commit pushed by the Actions token starts no workflow, so wait on the SHA you pushed
Key a CI waiter on the SHA you pushed, never on the default branch's tip: a bot commit made with `GITHUB_TOKEN` (an `update-citation-cff` auto-commit, a docs regen) lands on top of yours and, by GitHub's design, triggers no workflow run, so a loop waiting for runs on the tip waits forever.

The tip moves seconds after a release push, which is exactly when a waiter is started. The bot commit also needs no check of its own when it only touches a file the site does not publish; confirm the deploy provenance instead (the `gh-pages` subject names the SHA that was built).

*1 line of evidence for this rule is in `conventions/ci-monitoring.md`.*

## A pending run cancelled by a `concurrency` group runs no steps, so its failure alarm never fires
With `cancel-in-progress: false`, GitHub keeps one running and one pending run per group, and a newer run cancels the pending one before its job starts. An `if: failure() || cancelled()` alarm step is part of that job, so it never runs and the displaced run disappears silently. Count on the next scheduled run to pick the work up, or dispatch it by hand. Do not write that the alarm covers it.

*1 line of evidence for this rule is in `conventions/ci-monitoring.md`.*

## A deploy commit on `gh-pages` is not yet a served page
Before telling anyone a Pages URL is live, fetch it and compare the bytes with the source: the deploy commit lands on `gh-pages` before the `pages-build-deployment` run publishes it, and until that run finishes the URL still answers 404.

*1 line of evidence for this rule is in `conventions/ci-monitoring.md`.*

## A Quarto website renders every Markdown file unless `project: render:` lists its pages
Set `render:` in `_quarto.yml` (`["*.qmd", "!comms/"]`, or the site's own pages): with none, a Quarto website renders every `.md` in the repo, `CLAUDE.md` and `comms/` included, so one file Quarto cannot read fails every publish and one it can is published.

*1 line of evidence for this rule is in `conventions/ci-monitoring.md`.*

## `gh run list --commit` needs the full SHA, and `--workflow` cannot name the Pages run
Key a CI waiter on `gh run list --commit "$(git rev-parse <ref>)"` and pick a run by name in `--jq`: a short SHA returns an empty list with exit 0, and `--workflow 'pages build and deployment'` fails, because GitHub's built-in Pages run has no workflow file.

Both fail quietly in a waiter: an empty list reads as "no runs yet", so the loop runs to its cap, and a failed `--workflow` lookup leaves the run id empty.

*1 line of evidence for this rule is in `conventions/ci-monitoring.md`.*

# Code Check — Python
Traps in Python: the interpreter, pytest, the HTTP stack under pystac, and MkDocs.

*Index only: each rule's heading and first sentence. The full text is soul's `conventions/code-check-python.md`; read it before writing or reviewing code in its area. `/code-check` loads it in full.*

### A script named after a stdlib module shadows that module when run by path
Name a script so it cannot collide with the standard library (`enum_sites.py`, not `enum.py`).

### Proxy variables do not take a pystac test offline: block at the socket
To make Python tests network-proof, patch the socket layer to refuse every non-loopback lookup and connection, in `pytest_configure`, and clear the proxy variables with `NO_PROXY=*`.

### A conftest guard covers only the invocations that load it
Put a session-wide guard in the repository's root `conftest.py`, and pin it by behaviour in a child process.

### `mkdocs build --strict -q` passes a dead link
Run `mkdocs build --strict` without `-q`, and set all seven `validation:` keys to `warn` in `mkdocs.yml`.

### `tempfile.mkstemp` then `os.replace` leaves the target at mode 0600
Set the temp file's mode before the rename: the target's own (`os.stat(path).st_mode & 0o7777`) when it exists, `0o666 & ~umask` when it does not.

### A line break inside an f-string's braces parses only on Python 3.12+
Parse or test a script under its declared `requires-python` floor (`uv run --python 3.11 --script …`).

### Drive LibreOffice over UNO as an `soffice` macro, not with its bundled Python
Put the script in the private profile's `user/Scripts/python/` and start it as a macro, since on macOS LibreOffice's bundled interpreter run directly is killed at once.

### `re.match` with `$` accepts a trailing newline
Validate a whole string with `re.fullmatch()`, and write `[0-9]` for an ASCII digit.

### `urllib.parse` normalises differently on different routes
Remove dot segments yourself (RFC 3986 §5.2.4) and merge by hand before comparing a path from a URL with a key: `urljoin`, `urlsplit`, `urldefrag` and `posixpath.normpath` each normalise more, on some routes only.

# Code Check — R
Traps in R: the language and base/utils behaviour, package internals (`R CMD build`, `.Rbuildignore`, roxygen, lintr, `data-raw/`, testthat, pak), and the DBI/duckdb/arrow data layer.

*Index only: each rule's heading and first sentence. The full text is soul's `conventions/code-check-r.md`; read it before writing or reviewing code in its area. `/code-check` loads it in full.*

### Read-back shape must match write-back shape
A script that reads a file and writes it **back to the same path** is idempotent only if the reader accepts what the writer produces.

### Moving prose into a code chunk hides it from tools that scan the document
- Tools that scan an R Markdown document for prose (citations, cross-references, spell-check, word counts) skip code chunks.

### `fs::dir_ls(glob = )` matches the FULL path, so a bare filename pattern matches nothing
Give `fs::dir_ls()` an anchored `regexp =`, never a `glob =`: a glob matches the whole path, with `[...]` classes escaped.

### `glue()` trims common leading whitespace
- `glue::glue()` strips the common indentation of its input, so a template whose output must keep exact indentation (XML, YAML, Makefiles, Python) comes out valid-looking and wrongly indented.

### A `glue()` named argument shadows caller variables in the arguments after it
Compute each value before the call and pass the result.

### `f(g(x)) <- v` needs a `g<-`, not an evaluated `g(x)`
- R parses **any** call on the left of `<-` as a replacement function, all the way down.

### A replacement function on an `xml_missing` node is a silent no-op
`xml2::xml_find_first()` returns an `xml_missing` object when nothing matches — not `NULL`, not an error.

### `download.file(quiet = TRUE)` never tells you the HTTP status — read it from `curl`
Read an HTTP status from `curl::curl_fetch_disk()`'s `status_code`, never from `download.file()` messages.

### A URL handed to a reader goes through R's 60 s connection timeout
Download a large remote file to a `tempfile()` with httr2 or curl and read the copy, never `jsonlite::fromJSON(url)`, `readRDS(url(u))`, `read.csv(u)`.

### A raw-accept `gh::gh()` result is bytes, and a GraphQL failure arrives with HTTP 200
Read a raw-accept `gh::gh()` result with `rawToChar(unclass(x))`, and stop on non-NULL `$errors` after `gh::gh_gql()`.

### `on.exit()` at a script's top level never fires
- `on.exit()` registers a handler on the *current frame*.

### A `data-raw/` script must load the source tree, not the installed package
- `requireNamespace("pkg")` succeeds whenever **any** version is installed.

### `lintr` also resolves against the installed package, not the source tree
For a `no visible binding` lint on a constant added on this branch, check `exists(name, asNamespace(pkg))`.

### Regenerated binaries churn git even when nothing changed
- Formats that embed a creation timestamp or other run-varying metadata produce a different file on every rebuild.

### Tests that silently do not run
`expect_snapshot()` **skips on CRAN**, and `testthat` treats a non-interactive run as CRAN by default.

### testthat counts an uncaught error under `error`, not `failed`
Count `r$failed > 0 | r$error` over `r <- as.data.frame(testthat::test_file(f))`, never `failed` alone, and skips from `ProgressReporter`'s `n_skip`.

### A `skip_if_not()` skips only its own `test_that()` block
Before blaming a failure, or its absence, on a skip, find the `test_that()` block the skip sits in.

### `expect_gt()` and friends take no `info` argument
Passing `info =` to `expect_gt`, `expect_lt`, `expect_gte` or `expect_lte` is an **error**, not a warning.

### pak Behavior
- pak stops on first unresolvable package — all subsequent packages are skipped

### Reproducibility
- Branch pins (`pkg@branch`) are not reproducible — document why used; the fuller pin policy (no suffix by default, never a bare SHA) is under "Two repos pinning the same remote" below

### A duplicate knitr chunk label fails the build, and reading the diff will not find it
Chunk labels must be unique **within a document**.

### `R CMD build` ships every top-level directory not in `.Rbuildignore`
- Internal coordination directories (`comms/`, `research/`, `planning/`, `dev/`) land in the tarball and so in the library of anyone installing from GitHub.

### `R CMD build` ships the `.git` FILE when you build from a worktree
A package built from a `git worktree` ships `.git` (a file holding an absolute path); list `^\.git$` in `.Rbuildignore`.

### Shiny serves a dependency's whole `src`
Give an `htmlDependency` a `src` holding only its files: Shiny ignores `all_files`.

### `.Rbuildignore` has no comment syntax — every line is a live regex
`tools:::inRbuildignore` loops over every non-empty line and ORs `grepl()` of it against the file list.

### Base name shadowing in formal args
- Avoid `names`, `length`, `data`, `c`, `t`, `T`, `F`, etc. as formal argument names.

### Cross-function consistency for label/string normalization
- When two functions in a package both decide whether a string is a "system value" (or any normalized form), they MUST use the same comparison.

### `$` on a list partial-matches, so a longer sibling key answers for a missing one
- `x$foo` on a list returns `x$foo_bar` when `foo` is absent and `foo_bar` is the only key with that prefix.

### `modifyList()` can ignore an unnamed or empty list
Set whole named fields, `x[names(val)] <- val`, with every element of `val` named.

### A database driver's value is not a base R type — and it fails twice
A column fetched through DBI does not arrive as the base type its SQL type suggests.

### A value compared as `::text` in SQL has PostgreSQL's spelling, not R's
Write native types from R and cast once in SQL.

### arrow in R: grouped slice needs the duckdb bridge, and `col_select` is tidy-evaluated
- arrow's dplyr backend errors on grouped `slice_max`/`slice_min` (`arrow_not_supported("Slicing grouped data")`).

### as.POSIXct on a Date pins UTC midnight; on a character it uses the machine zone
Construct instants explicitly, passing `tz =` at parse time.

### as.POSIXct on character infers ONE format for the whole vector
- `as.POSIXct(x)` on a character vector picks one format, the first that parses **every** element, and `strptime` **ignores trailing characters**.

### Inserting a helper between a roxygen block and its function rebinds `@export`
- roxygen2 attaches a block to **whatever object follows it**.

### open_dataset(unify_schemas = TRUE) requires aligned types
- Schema unification across files only merges what types allow: `timestamp[us, tz=UTC]` will not merge with naked `timestamp[us]`.

### duckdb larger-than-memory dedup: shard the work — settings won't save you
- duckdb's **window operator** (QUALIFY row_number ...) does not spill enough to survive big partitions (OOM'd an 8 GB limit on a ~124M-row input).

### `nzchar(NA)` is TRUE — non-empty checks silently pass NA
- `nzchar(NA)` returns `TRUE`, so the natural "is this cell filled in" test — `all(nzchar(trimws(x)))` — waves through a column full of `NA`.

### A `for` loop that builds `aes()` captures the loop variable lazily
`aes()` quotes its arguments, so `aes(fill = lab[i])` is not evaluated until the plot is drawn, when `i` holds its **last** value.

### ggplot2 legends and labels: a key for an unused factor level, and ggrepel labels that must avoid each other
Keep `drop = FALSE` on the scale and give the layer a named `show.legend` that also sets `FALSE` for each other legend.

### `paste()` with a zero-length argument returns length ONE, not zero
`paste0("x", character(0))` is `"x"`, so a key built per element gains a phantom member for an empty vector; guard that case.

### `strsplit()` drops a trailing empty field, so a trailing separator vanishes
Leading empties survive and trailing ones do not, which is what makes it hard to reason about from memory.

### `identical()` on two reader results tests the reader, not the file
Compare the file itself (`tools::md5sum()`) to show it was not modified, never two reader results.

### Under `R CMD check`, tests run from a temp dir against the INSTALLED package
Three shapes, all green under `devtools::test()` and broken under `R CMD check`, the direction that costs the most time.

### `dbConnect(SQLite(), path)` CREATES the file, so a read has a write side effect
SQLite creates a database on connect.

### CSV whitespace: `trim_ws` and `strip.white` do not do what the name suggests
- `readr::read_csv()` defaults to **`trim_ws = TRUE`** and silently strips leading and trailing whitespace.

### readr crashes R on a byte its declared encoding does not define
Before a `readr` read with a single-byte `locale(encoding = )`, refuse a file holding a byte it leaves undefined.

### `R CMD check` rejects a filename containing a space
- "checking for portable file names" fails on any file in the built package whose name has a space.

### `sort()` and `order()` collate by `LC_COLLATE`, so a canonical form is locale-dependent
Sort with `method = "radix"` wherever the order builds a canonical string.

### A library call that dispatches on a global option is not a pure function
A function whose *units* or *algorithm* a session-wide setting chooses behaves differently by what the caller did before reaching it.

### `identical(-0, 0)` is TRUE in R, and the two still digest differently
A hash over R's serialized bytes, as `digest::digest()` takes by default, separates positive and negative zero.

### Two repos pinning the same remote at different tags is an unsolvable install
`Remotes:` pins are per-repo, but resolution is global.

### `file(open = "wb", encoding = )` does not re-encode on write
The `encoding` argument to `file()` governs how bytes coming *in* are interpreted.

### A scalar helper called from `glue()` or `mutate()` recycles instead of erroring
`glue()` vectorises over its inputs.

### Never name a durable artifact by a hash the library reserves the right to change
`rlang::hash()` carries **no cross-version stability guarantee**, and rlang says so in its own NEWS for 1.3.0:

### `vapply(..., USE.NAMES = FALSE)` strips ALL dimnames, row names included
A named `FUN.VALUE` looks like it guarantees row names on the returned matrix.

### `source()`ing a config into the render environment leaks it into the next render
`source(params$config)` inside an Rmd puts every config value into the environment `render()` evaluates in.

### One very long table cell hangs paged.js, and it presents as a Chrome timeout
A ~600-character free-text field in a `kable` cell wedged `pagedown::chrome_print` indefinitely.

### chromote waits on a private event loop, and a throw inside a paged.js hook hangs `chrome_print()`
Serve a page chromote must load from a separate process, and never `throw` inside a paged.js hook.

### `pagedown::chrome_print()` in a test leaves Chrome's scratch directories in `$TMPDIR`
Run it under `withr::with_envvar(c(TMPDIR = tempdir()))`: on Linux R CMD check reports the leftover `com.google.Chrome.*` directories.

### `kable()` with no `format` writes a pipe table, and `kable_styling()` rebuilds it without `table.attr`
Pass `format = "html"` to `knitr::kable()` when its `table.attr` must survive `kableExtra::kable_styling()`, and leave `label` at its default.

### `stats::aggregate()` has three separate silent behaviours, and each fails in a different direction
All three measured on R 4.5, all three met inside one 800-line script (drift#67).

### `stats::mad()` is already scaled to an SD
Use `stats::mad(x)` itself as the robust SD: its default `constant = 1.4826` already scales it, so multiplying again inflates it.

### A design matrix does not hold everything a formula says
Refuse an `offset()` or `|` your design matrix loses (`attr(terms(f), "offset")`, `all.names(f)`), and say what `predict()` re-evaluates.

### `deparse(body(f))` excludes formal defaults, so a body scan cannot see a default
A guard that scans function bodies for a forbidden literal is blind to that literal in a **signature**.

### `deparse()` re-encodes non-ASCII, so it answers about itself rather than the file
Scan R source for non-ASCII with `tools:::.check_package_ASCII_code()`, as `R CMD check` does, never `parse()` and `deparse()`.

### `package_version()` errors on a pre-release version string
`package_version("3.9.0beta1")` raises rather than returning `NA`: strip a pre-release suffix before asserting a version floor.

### `chk::chk_whole_number()` passes `Inf` and near-whole doubles
Round the value after `chk::chk_whole_number()`, before arithmetic, and refuse non-finite values separately.

### `tryCatch(warning = )` DISCARDS the value the expression produced
A `warning =` handler is not a filter: it replaces the whole expression.

### Do not abort inside a handler for a warning raised from C++; note it and abort after the call returns
Record a flag in the `withCallingHandlers()` handler, `invokeRestart("muffleWarning")`, and raise after the call returns.

### `match()` treats NA as a matchable VALUE, so two unknowns join to each other
`match(NA, c("1", NA))` is **2**.

### `expect_message(expr, regexp)` checks only the FIRST condition, so a progress line hides the message under test
testthat 3e captures the first message the expression emits and matches the regexp against **that one**.

### `pak` refuses to install a package that needs no compiler
Install a pure-R package with `R CMD INSTALL <checkout>` when `pak::pak()` reports missing build tools.

### `as.integer("NaN")` is `0`, and `as.integer(NaN)` is `NA`
The string round trip is the bug.

### `expect_false(identical(x, y))` cannot fail when the two are different types
`identical()` is type-strict, so it is already `FALSE` for any pair that differs in storage mode.

### `unlist()` prefixes a `split()` group's name, so reassembling by name silently yields all-NA
Putting per-group results back in input order by naming them looks right and returns nothing:

### `tolerance` in testthat is RELATIVE, so it pins a published figure far more loosely than it looks
`expect_equal(x, 12.529, tolerance = 2e-2)` accepts anything within **two percent**.

### `cli` reads `{.name}` as a STYLE, not a variable, and a fold can swallow an interpolation
Three ways a `cli` message misleads: two lose a value, one runs code.

### `[[` on a named ATOMIC vector with an absent key is an error, not `NULL`
A list returns `NULL` for a missing `[[` key.

### `data.frame()` recycles a scalar against a zero-length column
It does not yield a 0-row frame — it raises, because a length-1 column and a length-0 column cannot be recycled together:

### A dot-prefixed column name can be swallowed by the verb's own formal
`mutate(x, .d = expr)` does not create a column called `.d`.

### `summarise()` and `mutate()` evaluate in order, so a later argument sees the summarised column
Once `frames = sum(frames)` has run, `frames` inside the next argument is that one-row sum, not the group's vector.

### `\<` and `\>` are word boundaries in R's default regex, not escaped `<` and `>`
Leave `<` and `>` unescaped when you build a pattern from data.

### Long non-ASCII text makes base R extraction crawl
Use stringr or stringi, not `gregexpr(perl = TRUE)`, `regmatches()` or `substring()`.

### `tempfile()` lives in the session tempdir, so a path printed in an error names a file R is about to delete
R removes its session `tempdir()` on exit, including after `stop()`.

### R's `yaml` returns a mixed int/float sequence as a list, not a numeric vector
Normalise a numeric YAML sequence at load.

### testthat's failure snapshots land in `tests/` and ride in on `git add -A`
testthat 3e writes `tests/testthat/_problems/*.R` and `tests/testthat/testthat-problems.rds` when tests fail.

### Postgres row order is never fixed unless the query fixes it, so a pick, a float sum and a presence check can each depend on it
End every `ORDER BY` on a unique key.

### `sprintf("%g", x)` writes `Inf` and `NA` into SQL as bare words, which Postgres reads as column names
A numeric formatter such as `sprintf("%.10g", x)` has no SQL form for non-finite values.

### Verify a float-formatting fix in its consumer, not through `as.numeric()`
Compare where the literal is parsed, or compare IEEE 754 bytes, never through `as.numeric()`.

### An `information_schema` lookup by the literal table name misses what Postgres resolves
`WHERE table_schema = 's' AND table_name = 'T'` compares the text you passed.

### Rscript reads a script as it runs, so never edit a script while a run of it is in flight
Run a copy of the script for anything long-running, or leave the file alone until the run exits.

### A range total taken as the difference of two large running totals loses the small ranges
Sum a range directly (per-range `sum()` or grouped sums), not as `cumsum[hi] - cumsum[lo]`, when ranges are small against the running total.

### A `pkg::` call in a test passes `devtools::test()` and fails `R CMD check` if `pkg` is undeclared
List every package a test reaches with `::` in `DESCRIPTION`.

### Inside a dplyr verb, a column named like a local variable wins
Inject a local value into a data-masked verb with `!!x` or `.env$x`, never a bare `x`.

### `earthdatalogin`'s search and download calls overwrite the netrc when they find no Earthdata entry
Search NASA's CMR and download with `curl` given the netrc, or check `earthdatalogin:::has_edl_netrc()` first.

### A fetcher's test helper must make the network fail, not just mock the reader
Where a test mocks a downloader's reader, mock its search and download functions to `stop()` too.

### testthat 3e `expect_message()` returns the condition, not the expression's value
Assign inside the call, `expect_message(h <- f(x), "msg")`, never `h <- expect_message(f(x), "msg")`.

### `c()` dispatches on its first argument, so `c(NULL, <Date>)` is a plain number
Put a Date first when `c()` combines an optional piece with Dates: `c(NULL, <Date>)` returns a bare day count.

### `bind_rows()` of all-`NULL` is a 0 x 0 tibble, and a typed template must take its types from the rows' source
Bind per-group results under a zero-row template so an all-dropped result keeps its columns.

### `sample.int(prob =)` without replacement is not a probability-proportional draw, so weighting its result again double-counts
Draw a subsample to be design-weighted **uniformly** (`sample.int(n, k)`), or keep every unit.

### `system2(stdout = TRUE)` warns on a non-zero exit instead of raising, so a `tryCatch(error =)` around it never fires
Read the exit status off the result: `st <- attr(out, "status")`, which is `NULL` on success.

### Forked `parallel::mclapply()` workers segfault in `glm.fit` under macOS Accelerate BLAS
Fit models in parallel on socket workers (`parallel::makeCluster()` with `parLapply()`), not forks.

### `clusterApply()` returns `NULL` for no tasks, not an empty list
Guard an empty input before naming or indexing a `clusterApply()` or `clusterApplyLB()` result.

### `c(name = x)` keeps `x`'s own name, so a value from a named vector becomes `name.X`
Strip the name before you label it: `c(axis = unname(v[1]))` or `c(axis = v[[1]])`.

### `trace(exit =)` also fires when the function raises, and `returnValue()` then has no value
Give `returnValue()` a default and check its length.

### `Rscript -e` supplies `--args` itself, so adding your own shifts every argument by one
Write `Rscript -e 'expr' a b`, not `Rscript -e 'expr' --args a b`.

### `read.delim()` quotes by default, so a `"` in a field silently swallows rows
Read a TSV you wrote unquoted with `quote = "", na.strings = character(), comment.char = "", fill = FALSE`.

### duckdb in R: the query that autoloads `icu` binds unreliably, so `LOAD icu` before it
Run `LOAD icu` on the connection before any query that needs it, or use a function that needs no extension.

### duckdb refuses a parent delete in the transaction that deleted its children
Delete rows a foreign key still points at as separate autocommit statements, children first, never in one `DBI::dbWithTransaction()`.

### `fs::path()` collapses the `//` after a URL scheme, so it cannot build URLs
Join a URL with `paste(base, key, sep = "/")` or `file.path()`, never `fs::path()`.

### R's default curl user-agent fails on canada.ca, and the error names HTTP/2, not the agent
Set a user-agent on every R fetch of a `canada.ca` page: R's default fails with an HTTP/2 error that never mentions the agent.

### `utils::URLencode()` returns its input unchanged once it holds any `%xx`
Encode a URL's raw-unsafe characters with an encoder of your own: `URLencode()` does nothing to a partly encoded string.

### `curl`'s `timeout` handle option drops the fraction of a second
Pass `timeout_ms = round(seconds * 1000)` to `curl::new_handle()`, not `timeout = seconds`, when the limit can be fractional.

### `climr::downscale()` returns its reference-period row even with `return_refperiod = FALSE`
Keep only the observed series (`DATASET == "<obs_ts_dataset>"`, four-digit `PERIOD`) before averaging climr output over years.

### A `function(...)` mock hides arguments the real callee no longer accepts
Assert a `function(...)` mock's argument names against the real callee's `formals()`.

### `expect_message(regexp = "...$")` never matches, because `message()` appends `"\n"`
Do not end-anchor the regexp: the condition message carries the trailing newline.

### `load_all()` refuses an installed dependency below the `Imports:` floor, so measure old-against-new from a frozen worktree
Run the old-dependency side of a before/after comparison from a `git worktree` of the pre-bump commit.

### `tryCatch()` nests its handlers, so a `stop()` in one is caught by a later one
Record the condition in the handler (`hit <<- TRUE`) and raise after `tryCatch()` returns.

### `fs::file_move()` onto an existing directory nests the source inside it
Move a directory into place with `base::file.rename()` and check its return value, FALSE for a non-empty directory, a symlink or a file target.

### `normalizePath()` renames through a symlink and returns a missing path as it was
Make a path absolute with `file.path(normalizePath(dirname(x), mustWork = TRUE), basename(x))`, which keeps its name.

### Base `file.info()` has no inode column, so `file.info(x)$ino` is NULL and any comparison of it passes
Read an inode with `fs::file_info(x)$inode`.

### `cffr::cff_create()` writes a CRAN DOI for any package that shares a name with a CRAN package
Drop the generated DOI (`x$doi <- NULL`) unless it is your own, and supply your own through `keys = list(doi = ...)`.

### A `{python}` chunk needs reticulate even with `eval = FALSE`
Set `python.reticulate = FALSE` on a Python chunk that only displays code, or declare reticulate.

### `readBin(size = 4)` returns NA for exactly 2^31, so it cannot read an unsigned 32-bit field
Sum the bytes as doubles (`sum(as.numeric(raw[i + 1:4]) * 256^(0:3))`) to read a u32 or u64 from a binary header.

### ajv honours keywords beside a `$ref`; Python's jsonschema ignores them
Keep every `$ref` alone in a draft-07 schema tested with jsonvalidate and read by pystac.

### `load_all()` runs every `.R` file at the top of a package's `data/` as a data script
Keep helper and ad hoc scripts out of `data/`: `load_all()` sources any `data/*.R` it finds there as package data.

### `ifelse()` with an all-NA test returns a logical vector, whatever `yes` and `no` are
Resolve NA before an `ifelse()` whose result must keep a type (`!is.na(x) & x`), or use `dplyr::if_else(..., missing = )`.

### `sub()` takes one replacement, not one per element
Paste a per-element suffix on instead (`paste0(sub("]$", "", x), suffix)`): a `replacement` longer than one uses its first element, with only a warning.

### `officer::body_replace_all_text()` misses a phrase that spans Word runs
Replace whole paragraphs, not phrases inside them.

### Fill an xlsx template through its sheet XML, not openxlsx's `saveWorkbook()`
Write the input cells into the sheet XML with xml2 and re-zip, so only the parts you edit change.

### Copy a live SQLite database with its `-wal`
Keep the pair only if both files' mtime and size held across the copy.

### jsonlite writes an empty name as the element's position
Write a JSON object with an empty key as text, not through `toJSON()`.

### Probing a TMB objective can break `vcov()` on the fit
Compute `vcov()` and `SE()` before probing a TMB objective, or save and restore `env$last.par.best` and `env$value.best`.

### Numeric routines that err at their edge, and `round()`
`besselI(x, nu, expon.scaled = TRUE)` returns 0 with no warning for large `x`.

### knitr and pandoc rewrite a caption: `fig.cap` is evaluated late, and `alt` copies it
Set `fig.alt` from a call, not from the caption's value.

# Code Check — Shell
Tool-level traps in bash, sed, git and `gh`, and in the host toolchain those commands depend on.

*Index only: each rule's heading and first sentence. The full text is soul's `conventions/code-check-shell.md`; read it before writing or reviewing code in its area. `/code-check` loads it in full.*

### `git diff a..b` compares TIPS; a change on `a` shows up as the branch's
Use three-dot `git diff a...b` for what a branch changed; two-dot compares tips, so changes landed on `a` show up inverted.

### git pathspec excludes: use the long form
- `:!path` is short-form magic, and git keeps parsing magic characters after the `!`.

### `sed 1d f1 f2 f3` strips only the FIRST file's header
`sed` treats multiple file arguments as one stream, so a line-address script applies once across the set, not per file.

### `sed -n '/X/,$d' file` prints nothing at all
`-n` suppresses auto-print, and `d` only deletes — so nothing is ever emitted and the output is empty.

### Reading a file line-by-line drops the last line without a trailing newline
- `while IFS= read -r line; do ...; done < file` skips a final line that has no newline after it.

### Two bash 3.2 traps under `set -u`
Two traps: an empty array, and `BASH_SOURCE` after an imported function.

### Quoting
- Variables in double-quoted strings containing single quotes break if value has `'`

### Heredoc precedence in pipelines
- `cmd1 | cmd2 <<EOF` — the heredoc binds to `cmd2` (the rightmost simple command).

### A heredoc whose body contains its own delimiter ends early, and the rest runs as shell
Give an outer heredoc a delimiter its body cannot contain, or run the script from a file.

### Paths
- Hardcoded absolute paths (`/Users/<name>/...`) break for other users

### Diagnose env/PATH problems in the shell that actually runs, not the ambient one
- Get ground truth **before** forming any theory: `env -i HOME=$HOME TERM=$TERM bash -lc 'echo $PATH | tr ":" "\n" | nl'`.

### Parallel writers sharing one output file interleave mid-record
- `xargs -P N ... >> shared_file` (or any fan-out appending to one path) is safe only while each record fits in one `write()`.

### `mktemp` template needs enough X's, and a failed `mktemp` leaves an empty var
- BSD/macOS `mktemp -d -t <name>` requires the template to contain at least 3 `X`s (`XXXXXX` is the safe default).

### `cmd dir/*` dies on ARG_MAX at scale — and only after the expensive work succeeded
- A glob expands to argv.

### A `curl` in a parallel fan-out needs `--max-time`
- Without it, one hung connection pins a worker slot indefinitely.

### BSD vs GNU sed/grep portability (macOS hits this constantly)
- macOS ships BSD `sed`/`grep`.

### On this Mac `stat` and `date` are GNU, so the same flag letter means something else
Prefer a flavour-free form (`find -newermt`, `python3`), or call the binary by absolute path.

### `&` binds to the whole `&&` list, so assignments never reach the parent
- `cmd1 && VAR=$(...) && nohup prog > "$VAR.log" & disown` backgrounds the **entire list**, not just `nohup`.

### `gh` CLI
- **`gh pr create` resolves branch from CWD, not `--repo`**.

### On a fork, `main` may track upstream by design — comparing it answers nothing
`gh api repos/ORG/REPO/compare/upstream:main...ORG:main` returning `ahead: 0, behind: 0, status: identical` reads as *"no local work"*.

### A destructive setup and its undo must not share one timeout-able command
Never chain a destructive setup and its undo (`git stash && slow && git stash pop`) in one timeout-able command.

### `git checkout <path>` restores from the index, not from HEAD
After a `git add`, `git checkout <path>` reinstates the broken *staged* copy, so the "fix" reproduces the failure.

### Git plumbing calls whose default answers a different question
Pass the flag that names the question you mean.

### A value validated with one numeric grammar and consumed with another
Normalise a numeric string once (digits only and at most 9 of them, then `x=$((10#$x))`, then a bounded range).

### `wait` with no argument waits for every background job in the shell
Wait on the PIDs you started (`wait "$pid"`), because a bare `wait` also blocks on every other background job.

### `if ! cmd; then rc=$?` captures the negation, not the command
Inside the branch, `$?` is the status of the `!` compound — which is **0 by construction**, because the negation succeeded.

### A `pgrep -f` waiter matches a waiter's command line, so it never exits
Wait on a PID with `while ps -p "$PID" >/dev/null 2>&1; do sleep 30; done`, never `pgrep -f "job"`.

### `timeout` is GNU coreutils — a portable deadline
An assertion around something that might hang can only pass or hang, never fail (`code-check.md`, "Restore the bug and prove the guard fires").

### `aws s3 cp` cannot tell a missing key from a missing bucket
Probe `s3api head-bucket` then `head-object`: only a 404 from a reachable bucket means absent, and a 403 is permissions.

### An S3 multipart ETag depends on the uploader's part size, so try every size that gives its part count
Verify an upload by comparing each object's ETag with its file, trying every part size that gives its part count.

### A verification command can be shadowed by a shell function or alias
- The shell loads the user's profile, so `diff`, `grep`, `ls` and `cat` may be wrappers, not the binary you assume.

### `pwd` keeps typed case; key on `env pwd -P`
Key on `env pwd -P`.

### psql does not interpolate `:'var'` inside a dollar-quoted string, and `\quit N` exits 0
Two traps in the same file type, both of which read perfectly and fail at run time.

### A second `trap … EXIT` replaces the first
`trap` registers **one** handler per signal.

### A `local` statement cannot read a variable it is assigning in the same statement
`local a="$1" lab="$2" m="/tmp/marker_${lab}"` expands `${lab}` **before** `lab` is assigned.

### Inside an `EnterWorktree` session, the Bash tool refuses command text that names git
The harness guards a session that entered a worktree: *"a worktree-isolated session's git operations must target its own worktree."*

### A `git filter-repo` seed carries the source repo's tags, and a path sed misses the language's path constructor
Two traps from seeding one repo out of another's history (2026-09-02), both silent.

### `git check-ignore -v` prints the matching pattern, and its exit status is not a per-file verdict
`-v` reports the **last matching pattern**, negations included.

### `sips -Z` scales up as well as down
`sips -Z N` resamples so the longest side is N — in **either** direction.

### Assert capabilities, not versions — a tool upgrade can remove one silently
A tool upgrade across the fleet can remove a capability without reporting failure.

### An Excel save driven by AppleScript can report success while the file keeps the old version
Read the saved file back from disk (readxl or openpyxl) before every commit, never the save's return.

### An amd64-only image needs `--platform`, and it works on your machine because it is cached
Pass `--platform` to `docker run` for an amd64-only image.

### Headless Qt in a container needs `QT_QPA_PLATFORM=offscreen`, and without it the run hangs or crashes
Pass `-e QT_QPA_PLATFORM=offscreen` to any `docker run` that starts QGIS or another Qt program with no display.

### `s3cmd ls` given several paths lists only the FIRST, and says nothing
Query one path per `s3cmd ls` call, or `--recursive` on the prefix and `grep`: given several it lists only the first, exit 0.

### `grep -c` prints the count AND exits 1 when it is zero
Write `n=$(grep -c …) || n=0`, never `|| echo 0` inside the substitution.

### A failed `git fetch` leaves the comparison you make next reading stale refs
`git fetch` and the check that follows it are two commands, and nothing links them.

### macOS `/usr/bin/awk` aborts when a regex meets a byte slice that cuts a multibyte character
Test a `substr()` slice with `==`, never with `~`, `match()` or `sub()`.

### macOS `sed` dies on an invalid byte, and GNU sed misparses it
Parse logs with `LC_ALL=C sed`: invalid UTF-8 exits 1 on macOS and misparses silently with GNU sed.

### A variable in a sed replacement is parsed, so its `\` and `&` are not literal
Never interpolate data into the replacement half of `sed "s#…#$var#"`: sed reads `\(` as `(` and `&` as the whole match.

### A fetch can fail and still deliver the commit, so when you need an object, test the object
To get a commit, resolve its sha first (`git ls-remote`) and test `git cat-file -e "$sha^{commit}"`, not the fetch's exit status.

### A default `GIT_SSH_COMMAND` outranks the machine's own ssh choice
Supply a default ssh command only when `GIT_SSH_COMMAND`, `core.sshCommand` and `GIT_SSH` are all unset.

### `curl -o` without `-L` saves the redirect page as the download
`curl` does not follow redirects unless it is given `-L`, and it exits 0 on a 3xx.

### `conda run` captures its child's output, so a pipe gets nothing
`conda run -n env cmd` buffers the child's stdout and re-emits it, and that re-emission does not reach a pipe.

### `exit` inside a loop condition ends the shell, not the test
Count instead: `while :; do left=0; for i in $ids; do done_yet "$i" || left=$((left+1)); done; [ "$left" -eq 0 ] && break; sleep 90; done`.

### A failed `cd` lets every later command run in the directory you were already in
Write `cd "$D" || exit 1` (or `cd "$D" && …`), never `cd "$D"; …`.

### macOS `/bin/bash` 3.2 quote-matches a heredoc inside `$( )`, so an apostrophe in the body is a syntax error
Pass multi-line text through a file (`--body-file`, `-F`), never a heredoc inside `$( )`.

### A skill's bash blocks run as separate calls, and its `$` + digits are replaced by its arguments
Open every block after the first with guards.

### An apostrophe in a `${VAR:?message}` inside double quotes is an unterminated quote
Keep apostrophes out of the message of a `"${VAR:?…}"` guard.

### An apostrophe in a comment inside a single-quoted program closes the program
Keep apostrophes out of comments inside an `awk '…'`, `sed '…'` or `python3 -c '…'` program in a script.

### A `git push` can land and still report failure, so confirm the ref rather than the exit code
After a rejected push, read the remote ref first: `git fetch -q origin && git merge-base --is-ancestor HEAD origin/<branch>`.

### Over Tailscale SSH to a Mac, `ssh` exits 0 whatever the remote command returned
Test what `ssh <mac-host> cmd` prints over Tailscale SSH, never its exit status.

### awk `==` compares version strings as numbers, so `1.1` matches `1.10`
Compare a field to a version as strings, `($i "") == (v "")`.

### `gh api` prints an HTTP error's body on stdout and exits 1, ignoring `--jq`
Branch on `gh api`'s exit status before reading its output.

### Put cleanup on the EXIT trap, not RETURN: a shell killed by a signal never runs RETURN
Clean up temp files and worktrees in one EXIT handler that reads globals.

### `git worktree prune` deregisters every missing worktree in the repo, not only yours
Remove only your own registration: `git worktree remove --force "$wt"`, and on failure delete only its admin dir.

### `git push --porcelain` ends with `Done` on a rejection, so `tail -1` names no reason
Take the reason from the `!` row's third tab field, else the last non-`Done` line.

### In a Perl replacement, `$1` followed by a digit is a different group
Write `${1}` whenever the text after a backreference starts with a digit.

### `for x in $(cmd | grep … || true)` hides a failing `cmd`
Assign the command on its own line under `set -e` (`out=$(cmd)`), then filter `out` with `|| true`.

### A sed/awk range can run to EOF
Never pipe a `sed`/`awk` range extract into an interpreter.

### A Python CLI redirected to a log writes nothing until it exits, so the log cannot show progress
Run a long Python command with `PYTHONUNBUFFERED=1` (or `python -u`) when its output goes to a file.

### `aws s3` progress lines end in `\r`, so a line-based count of a saved log reads zero
Translate before counting: `tr '\r' '\n' < log | grep -c '^upload:'`.

### `a && b || c` runs `c` when any step before the `||` fails
Give each setup step its own `|| exit 1` and branch with `if`.

### An Actions `run:` step with no `shell:` has no `pipefail`
Set `defaults: run: shell: bash` on the job, since a Linux step with no `shell:` runs `bash -e {0}`.

### `git mv -k` on an untracked file exits 0 and moves nothing
Rename an untracked file with `mv` and a tracked one with `git mv` without `-k`, then check the new path exists.

### `pipefail` fails `cmd | head -N | grep -q` on SIGPIPE
Capture the output first (`out=$(cmd 2>&1)`) and test the variable, or run the probe without `pipefail`.

### A list read page by page repeats an item when the list grows between pages
Drop repeats (`awk '!seen[$1]++'`) before anything counts the list or refuses a repeat.

### An `ssh` inside a remote command whose script arrives on stdin reads that script
Pass `-n` to every `ssh` that runs before `bash -s` in a remote command, or the inner `ssh` takes the piped script.

# Code Check — Spatial
terra, sf, bcdata, GDAL/OGR CLIs.

*Index only: each rule's heading and first sentence. The full text is soul's `conventions/code-check-spatial.md`; read it before writing or reviewing code in its area. `/code-check` loads it in full.*

### Negative coordinates get parsed as CLI options — every BC bbox hits this
- BC longitudes are all negative, so `--bounds -124.73 49.485 -124.595 49.565` fails with `Error: No such option: -1`.

### bcdata: an empty result raises AttributeError, it does not return an empty collection
- A bbox query matching nothing exits non-zero with an `AttributeError` from geopandas about an unset geometry column.

### bcdata: `filter()` translates the calls inside it, so build strings, value lists and transforms before the query
Compute any query string, value list or transformed geometry into a variable before `bcdata::filter()`, or wrap the call in `local()`.

### terra: operator dispatch and edge cases in package code
- **SpatRaster `%in%` is not dispatched when terra is *imported* (only when *attached*).**

### A classed abort raised while computing an argument to a terra S4 generic loses its class
Compute an argument whose evaluation can abort before calling the terra generic: `pre <- f(); post <- g(); terra::cover(pre, post)`, never `terra::cover(f(), g())`.

### terra: `extract()` returns no row for ground beyond the raster, and counts cells by centre
- Two traps in one call, and both make a partial result look complete.

### A `...` constructor may discard trailing arguments based on the class of the first one
- A constructor that takes `...` is free to branch on **what its first argument is** and build the result from that alone.

### terra: `mask()` is `touches = TRUE`, so two "clip to the polygon" routines disagree by a cell ring
Swapping one polygon clip for another looks like a refactor and is a **methodology change**.

### terra: `sources()` on a derived raster is `""` or a random temp path, never the input
- A raster that came out of `crop()`, `project()`, `mask()`, or arithmetic is **derived**, so it has no source file.

### `sf::st_as_binary()` returns a LIST of raw vectors, so `is.raw()` on it is FALSE
The obvious way to feed WKB into a canonicalizer is a `is.raw(x)` branch that hex-encodes it.

### Canonicalize geometry before hashing it — ring order and orientation are not fixed by topology
`code-check.md`'s cache-key row prescribes hashing WKB (`sf::st_as_binary(sf::st_geometry(x), endian = "little")`) rather than the sfc object.

### sf: `st_join(largest = TRUE)` ignores the join predicate
`st_join(largest = TRUE)` matches by intersection area whatever `join =` says, and drops zero-area geometries, so point and line overlays cannot use it.

### A point on a polygon edge can test outside on arm64 and inside on amd64
Where a point can lie on an edge, use `ST_DWithin(p, geom, 0)` and break ties explicitly: `ST_Intersects` and `ST_Covers` differed between arm64 and amd64.

### sf: name validation must account for the geometry column
- The active geometry column is a named entry in `names(x)`, but its name is **not fixed**.

### sf: `st_intersection()` / `st_difference()` return a GEOMETRYCOLLECTION that QGIS will not draw
- Intersecting or differencing two polygon layers yields a `GEOMETRYCOLLECTION` wherever the inputs *also* touch along a line or at a point.

### sf: reproject the polygon to get a lat/lon bbox, never transform the projected bbox corners
- To hand a geographic (EPSG:4326) bounding box to a bbox-filtered query (WFS/OGC features, `?bbox=`), reproject the whole AOI **geometry** then take its bbox: `sf::st_bbox(sf::st_transform(aoi, 4326))`.

### An offset regex must be anchored to a time, or a date looks like a zone
- Refusing or stripping a trailing UTC offset with something like `[+-][0-9]{2}(:?[0-9]{2})?$` also matches the end of a plain ISO date.

### A reader that accepts a UTC offset may not be applying it
GDAL accepts a UTC offset in a GeoPackage `DATETIME` and silently drops it, returning wall-clock digits that are then read in the machine's zone, so one file gives a different instant on every machine.

### Ask the file about its field names, not R
`sf::st_read()` returns a data frame, and R makes column names syntactic on the way in.

### QGIS embeds a layer's style in the `.qgs`, so rewriting the `.qml` sidecar changes nothing
A `.qgs` carries each layer's style **inside** its `<maplayer>` node — the sidecar's children are copied in when the layer is declared.

### A QGIS value map's empty choice is a fixed GUID value; its `<NULL>` label is editable
When reading a value map's choices from a `.qml` or `.qgs`, drop QGIS's empty choice by its value, `{2839923C-8B7D-419E-B84B-CA2FE9B80EC7}`, not its editable `<NULL>` label.

### An XML comment written into a `.qgs` must not contain `--`, which xml2 writes and every reader refuses
Check comment text for `--` before `xml2::xml_comment()`: XML forbids it inside a comment, xml2 writes it without complaint, and QGIS then refuses the whole project with `Expected '>', but got '[a-zA-Z]'`, a message that names no comment.

### A GeoPackage is a SQLite database, and that leaks in three ways
Writing to one directly (a `layer_styles` row, an attribute fix) is a plain `INSERT` and needs no GDAL.

### The same leak reaches R and OGR SQL, and a GeoPackage's bytes are not its content
Edit a live GeoPackage through GDAL (`ogrinfo -sql`) rather than RSQLite, and assert row state rather than `dbExecute()`'s count, which includes trigger writes.

### Restoring a GeoPackage from a copy: refuse sidecars before the first read, delete them before the copy-back
A byte copy of the main file is a snapshot only when no `-journal`, `-wal` or `-shm` exists and the header is in rollback mode (bytes 18-19 = `01 01`).

### A coordinate stored as an attribute can disagree with the geometry it describes
A spatial layer that also carries `LATITUDE` / `LONGITUDE` columns has the same fact twice, and nothing keeps them consistent.

### GeoJSON in a projected CRS is silently non-portable
`sf::st_write()` and `ogr2ogr` will write GeoJSON from a projected object and emit a `crs` member naming it:

### `sf::st_perimeter()` needs lwgeom on projected data, and lwgeom is not a dependency of sf
An exported sf function whose body branches on `requireNamespace("lwgeom")` is an undeclared dependency.

### terra keeps a result in memory whenever it fits, so a per-class loop over a large grid accumulates full-grid rasters
`ifel()`, `focal()`, arithmetic and `rasterize()` return in-memory SpatRasters whenever the result fits under `memfrac` (60% of RAM by default).

### `geom_sf(data = NULL)` draws nothing, silently
A `NULL` `data` argument does not error and does not warn — the layer inherits the plot's data, which for `ggplot()` with no global data is empty, so it contributes a **zero-row layer**.

### terra: `app()` calls a vector-tolerant `fun` once per CELL, and reads a 5-column return on a 5-column raster as transposed
Two contracts inside `terra::app()` that read as the opposite of what they are, both measured on terra 1.9.34 (drift#9, 2026-09-05):

### terra: `levels<-` and `coltab<-` copy first; `set.cats()` mutates in place, setting or stripping
`terra::set.cats()` mutates the raster it is given whether it strips (`value = NULL`) or sets levels.

### terra `metags()`: the empty case is `NULL`, and the sidecar is half the artefact
Three measured facts about raster **container** metadata, all of which fail quietly (floodplains#83, 2026-09-05, terra 1.9.34 / GDAL 3.8.5).

### terra `metags<-` merges into the tags a raster already has, and its setters work only from 1.8-54
To replace a raster's dataset tags, clear them first (`metags(x) <- NULL`, only when there are any) and then set, and require `terra (>= 1.8-54)`.

### `ggmap`: a fixed `zoom` silently crops points off the basemap, and `calc_zoom()` does not fix it
`ggmap::get_map()` fetches ONE fixed-size image at whatever `zoom` it is given.

### terra: `zonal()` outside its six-function fast path materializes the WHOLE grid in R
`terra::zonal()` dispatches to C++ only when `fun` is one of `max`, `min`, `mean`, `sum`, `notNA`, `isNA`.

### sf: close a rotated ring by copying the first vertex, never by recomputing it
Rotating a polygon by multiplying its whole vertex matrix — `xy %*% rot` — looks exact, and for a ring built closed it is not.

### terra: `plot(type = "classes", levels =, col =)` maps colours by POSITION, per layer
A `levels`/`col` pair is not a value-to-colour mapping.

### terra: `wrap()` carries the tempfile basename in `varnames`, so a committed artifact churns
Set `varnames` and `longnames` before `wrap()` or writing a raster produced with `filename = tempfile()`, or its random basename makes a committed artifact churn.

### `terra::plot()` leaves the device in a state where a keyword-placed `legend()` draws nothing
`graphics::legend("topleft", …)` after a `terra::plot()` or `terra::plotRGB()` **silently draws nothing**.

### A name is not a key: `GNIS_NAME` matches features all over BC
`filter(GNIS_NAME == "Buck Creek")` returns every Buck Creek in the province.

### `sf::st_read()` on a KML drops `<SchemaData>`, silently
GDAL has two KML drivers and picks `KML` by default, which does not read the `<SchemaData>` block.

### GDAL applies `-srcnodata` and an alpha mask together, and the mask loses
Two ways of saying "these pixels are not data" reach `gdalwarp` independently, and giving it both is not an error — it is an instruction to do both.

### Check an alpha-masked raster by its mask flags, not its colorinterp
Assert that rasterio's `ds.mask_flag_enums` is `[per_dataset, alpha]` on every image band, as an absolute check.

### `parallel::mclapply()` over a remote raster aborts every fork on macOS, and the wrapper exits 0
GDAL's curl handles do not survive a fork.

### terra: `align()` defaults to `snap = "near"`, so the aligned window need not contain the input
`terra::align(e, r)` snaps each edge of `e` to the **nearest** cell boundary of `r`, which moves an edge *inward* as readily as outward.

### GDAL reserves 3,276 MB per process before reading a cell, and PSOCK workers outlive their master
Two independent reasons a parallel raster job uses far more memory than its data, both measured on a 64 GB machine (fly#58).

### `terra::distance(x, target = NA)` measures FROM the NA cells, so every data cell reads 0
Reaching for it to answer "how far is each data cell from the nearest nodata" gives the opposite.

### `summarise()` on a grouped `sf` returns an `sf`, and the geometry rides into your CSV
`dplyr::summarise()` dispatches to `summarise.sf` on an `sf` object.

### A raster's drawn footprint is its valid data, not its extent
Before comparing a rendered shape against a raster, get the raster's valid-data window, not its bbox.

### `sf::gdal_utils()` does not raise when GDAL cannot open the source
Test the result for `character(0)` or `NA` before parsing it.

### A shift measured on one grid is wrong when applied on another
Apply a displacement in the CRS it was measured in: transform the point there, add the shift, transform back.

### Writing KML: `<color>` is `aabbggrr`, and a remote icon href renders nothing offline
Do the hex swap in **one** helper and omit `<Icon><href>` entirely.

### `rio cogeo validate` exits 0 when the file is NOT a valid COG
It reports the verdict in text and returns success either way, so the exit status carries no information at all:

### `terra::rast()` on a SpatRaster returns an empty template, not a copy
Pass a SpatRaster through as is (`if (inherits(x, "SpatRaster")) x else terra::rast(x)`): `rast(x)` on one returns a template with the same geometry and **no values**.

### terra integer rasters: `rasterize(filename =)` writes the background as 0, and `project()` keeps NoData as data
Rasterise in memory and then `writeRaster(datatype = …)`, and cast an integer raster to float (`x * 1`) before `terra::project()`.

### GDAL's `average` warp across a rotated CRS weights the wrong pixels; average in the target CRS instead
To move class fractions or means from a fine grid onto a coarser grid in another CRS, resample nearest onto a grid aligned with the target and `fact` times finer, then `terra::aggregate(fact, mean)`.

### `terra::densify()` on lon/lat follows great circles, so a raster extent's parallel edges bow poleward
Pass `flat = TRUE` (with the interval in degrees) when densifying a lon/lat extent before projecting it.

### Planetary Computer STAC: a floodplain-scale read hits three limits a reach never does
Query a large AOI by its convex hull, re-sign items before each tile, and give `datetime` explicit times (`…T00:00:00Z/…T23:59:59Z`).

### gdalcubes records only a failed image OPEN; check `chunk_status`, and know what it misses
Read the `chunk_status` variable of every `write_ncdf()` output with ncdf4 and abort on any value but 0 or the int fill, and on the warning `could not be added to output` once the call returns.

### `gdalcubes::cube_view()` reads an aggregation or resampling it does not know as a default, with no error
Validate `aggregation` and `resampling` against sets measured by round-tripping each value through `cube_view()`, not against `?cube_view`.

### terra reads a multi-variable gdalcubes NetCDF with its variables in alphabetical order
Select layers by name after `terra::rast()` of a `gdalcubes::write_ncdf()` output, never by position.

### terra's COG writer emits a `.aux.json` sidecar when the raster carries a time
Strip `time` (and `units`, `varnames`, `longnames`, `metags`, `scoff`) before `writeRaster(filetype = "COG")`, or have the publisher move `<file>.aux.json` with the raster.

### `sf::st_read()` promotes a mixed POLYGON/MULTIPOLYGON layer to all-MULTIPOLYGON
Read with `promote_to_multi = FALSE` whenever a layer will be written back.

### `sf::st_make_valid()` rewrites geometry that was already valid
Run it on the invalid rows only (`!st_is_valid(x)`), or keep the original geometry and use the made-valid copy just for the computation.

### `st_union()` fails after `st_transform()` of a source mixing XY and XYZ rings
Drop Z with `sf::st_zm()` before any `st_union()` or `st_combine()` on data that may mix XY and XYZ rings and has been through `st_transform()`.

### terra: `unique()` and `freq()` on a factor return its labels, not its codes
Read a factor raster's codes from a copy with its levels stripped (`levels(y) <- NULL`), never from `terra::unique(x)[, 1]` or `terra::freq(x)$value`.

### A GDAL failure partway through `sf::st_read()` returns the rows read so far, with only a warning
Treat any warning during a read whose completeness matters as a failed read: wrap it in `withCallingHandlers(st_read(...), warning = function(w) stop(...))`, retry, then stop.

### `terra::project()` over a remote strip-organised TIFF issues a range request per strip, so download it first
Check `gdalinfo` for `Block=<width>x1` before reading a remote raster through `/vsicurl/`, and where it is strip-organised download the whole file to a tempfile and read that.

### LidarBC tiles can carry an undeclared nodata of -3.4e38, which a mean takes as data
Clamp a LidarBC DEM or DSM to plausible elevations before any aggregate: `terra::clamp(r, -100, 5000, values = FALSE)`.

### bcdata returns a column whose values are all missing as character, not numeric
Coerce every field you do arithmetic on (`as.numeric(v$PROJ_AGE_1)`) right after `bcdata::collect()`.

### The BC WFS caps an un-paged `GetFeature` at 10,000 features and still answers HTTP 200
Hold any raw WFS read to the server's own count.

### bcdata's error text does not carry a WFS failure's cause, so read it from the response
To tell a throttle from any other bcdata failure, record the status off the request itself (wrap `crul:::crul_fetch`), not from the message.

### sf and terra can link different GDALs, so a probe through one says nothing about the other
Check `sf::sf_extSoftVersion()[["GDAL"]]` and `terra::gdal()` before concluding that "GDAL" cannot read something.

### `arrow::write_parquet()` of a geoarrow table is not GeoParquet
Write GeoParquet with GDAL's Parquet driver (`ogr2ogr -f Parquet`), and check the file's schema metadata carries a `geo` key.

### `atan2(0, 0)` is 0, so two points at one place have a bearing of due north
Treat a zero-length step as having no heading: test the step length before taking its azimuth, and return `NA` rather than a bearing when it is 0.

### gdalwarp writes INTO an existing destination and keeps its grid
Delete the output before re-warping to the same path (`unlink(out)` before `sf::gdal_utils("warp", ...)`, or pass `-overwrite`).

### GDAL caches a failed `/vsicurl/` open, so an in-process retry sends no request
Before retrying a `/vsicurl/` read in the same process, set `CPL_VSIL_CURL_NON_CACHED` to the URL's prefix.

### THREDDS NCSS returns one time step unless the request says `temporal=all`
Add `&temporal=all` (or an explicit `time_start`/`time_end`) to every NetCDF Subset Service grid request.

### BC's water rights licence view repeats a row per licensee, so deduplicate before summing quantities
Keep one row per licence, purpose, point of diversion, `QUANTITY_FLAG` and units before summing `QUANTITY` from `WHSE_WATER_MANAGEMENT.WLS_WATER_RIGHTS_LICENCES_SV`.

### QGIS cannot draw Esri Wayback, and a Wayback release date is not a capture date
Fetch Wayback imagery with GDAL or curl into a local raster, choosing the release by its **capture** date (from the release's `metadataLayerUrl`), never by its release date.

### A VRT composites over a source's mask band, so overlapping chips must be clipped with nodata
Clip overlapping rasters bound for one VRT with a nodata value, not a mask band.

### Test HTTP range support by a 206, not by `Accept-Ranges`
Trust a `Range` GET's `206`, not a HEAD's `Accept-Ranges`, and refuse a `200` (the whole object).

### A label slice that ends exactly on a grid edge drops that edge when the stored coordinates drift
Pad a label slice by half a cell (`sel(latitude=slice(60.05, 47.95))`, not `slice(60, 48)`) and assert the cell count of the result before fetching anything.

### `terra::cells(r, lines, touches = FALSE)` gives each line's own cells, so a shared cell can belong to both
Take per-feature cell membership from `terra::cells(r, terra::vect(x), touches = FALSE)`, which returns `ID` and `cell` for exactly the cells `rasterize(touches = FALSE)` burns.

### A Freshwater Atlas main stem's downstream end lies on the receiving river's centreline, not at the confluence
Do not use the `DOWNSTREAM_ROUTE_MEASURE = 0` point of a tributary's main stem as its mouth on the ground.

### `terra::project()` given only a CRS lets GDAL and PROJ choose the grid and the datum step, and their choices move between versions
Pass `terra::project()` a template grid, and between east/north NAD83 CRSs a pinned `pipeline`, when a reprojection must reproduce.

### pystac `Collection.add_item()` rewrites the item's self href and fetches the root over the network
Re-set the item's self href after `add_item()`, and call `collection.set_root(collection)` once its self href is set.

### `pdist::pdist()` loses centimetres at projected coordinates
Subtract a local origin before `pdist::pdist()`: at BC Albers magnitudes it returns 0 for points up to 7 cm apart.

### FWA `upstream_route_measure` misses the next segment's start
Take a segment's top from the next segment's `downstream_route_measure`, and compare measures from different sources within 1 mm.

### FWA main flow is not edge type 1000 alone
Select main flow with `edge_type IN (1000, 1050, 1200, 1250, 1450)`, and test what the layer is for rather than that it is non-empty.

### FWA lookup area follows watershed codes, so side channels get the river's
Never take a side channel's area (edge type 1100, 1150, 1300 or 1350) from `fwa_streams_watersheds_lut`, and check a mouth segment's polygon has its own `wscode_ltree`.

### A relation between FWA watershed codes is not a place
A placement derived from watershed codes needs an independent check before it is trusted: codes say which watersheds are related, not which polygon a segment touches.

### terra: `focal(na.rm = TRUE)` drops NA cells from the vote, so where you fill NA around a filter changes its output
Fill NA with the value you mean (`ifel(is.na(x), 0L, x)`) **before** a `focal()` majority or min/max filter, not after it, whenever those cells should count.

### `terra::plot()` and `plotRGB()` draw at most 500,000 cells, so a large raster's thin features break up
Pass `maxcell = terra::ncell(r)`, or draw with `rasterImage()` at one cell per device pixel, whenever a figure's point is a thin feature.

### lidR's `rasterize_terrain()` masks every cell beyond the points' hull by default, whatever `extrapolate` says
Pass `shape = "bbox"` (or a polygon) to `rasterize_terrain()` when the DTM must cover the whole window.

### A plain difference of two DEMs can hide a half-cell shift between them
Before calling two DEMs the same surface, regress their difference on the reference's gradient, or difference them at each half-cell shift.

### A nodata value written to PNG comes back from magick as alpha
Read a PNG that terra or GDAL wrote with `magick::image_convert(magick::image_read(f), matte = FALSE)`: their nodata becomes a tRNS chunk, which magick reads as alpha.

### An ogr2ogr load's column order depends on whether it was the database's first
Set a loaded table's column order yourself when anything hashes its rows: the first load into a database puts the geometry last, every later one second.

### Headless Chrome's `--screenshot` captures a MapLibre map before it draws
Capture a mapgl or MapLibre page after a real wait (`chromote`, `Sys.sleep(15)`), never with Chrome's `--screenshot --virtual-time-budget`.

### tippecanoe stamps its command line into the file and tiles past an input it cannot open
Run tippecanoe in its own directory with relative names, set `-n` and `-N`, and check each input exists before the call.

# Code Check Conventions
Structured checklist for reviewing diffs before commit.

*Index only: each rule's heading and first sentence. The full text is soul's `conventions/code-check.md`; read it before writing or reviewing code in its area. `/code-check` loads it in full.*

## Mechanisms
Fourteen shapes that keep producing bugs.

### A guard that fails toward pass
A check decides whether to do something consequential — cut a tag, run a migration, report a sweep clean.

### A fixture that cannot reach the failure mode
Hand-picked fixtures test the cases you thought of.

### A proxy is not the property
A condition that stands in for the thing you actually want.

### Verification that reads its own output
A check whose reference was produced by the thing it checks cannot disagree with it.

### A guard's scope, escape hatches, and remedies
Every guard grows the things that silently disable it.

### A fix lands in one of two callers that share a harness
Two entry points over one library, two workflows over one action, two scripts sourcing one shell lib.

### Restore the bug and prove the guard fires
A test that stays green against the code it was written to reject is decoration, and reading it will not tell you.

### A shared working tree, and what generators leave in it
A working tree has one checked-out branch.

### A wrapper's exit is not the work
A wrapper reports its own exit.

### Zero-length, empty, and unset are three different things
`paste0(character(0), "x")` is `"x"` — one phantom row from an empty frame.

### The probe is broken before the world is
When an ad-hoc probe reports that long-shipped code is broken, the prior belongs on the probe.

### Written data outlives the fix
Changing the writer changes nothing already written.

### Serialization loses meaning silently
Set `na=` and `null=` explicitly on every writer.

### One fact derived twice
A count taken from one artifact and the things counted produced from another, with a guard comparing the two.

## Rules that stand alone
General, and not an instance of a mechanism above.

### Do not edit files a long test run is reading
- `devtools::test()` (and most runners) load each test file **when they reach it**, not at launch.

### Test a persistent change through its per-process override first
Try a persistent setting's per-process override before changing the setting.

### Adopting Existing Config
When importing config into a canonical location (a legacy `~/.bash_profile` into dotfiles, another project's `settings.json` into soul):

### Test the cold/create path of idempotent code, not just the warm no-op
- Idempotent provisioning has a **cold** path that creates and a **warm** path that finds the artifact present and skips.

### Fetch an expiring credential just before its first use, not at job start
Put the step that fetches short-lived credentials immediately before the first step that uses them.

### Do not write to an artifact a human is testing on
- Handing someone a deployed thing to test (a synced project, a staging database, a preview build) and then pushing changes into it makes two writers for one artifact.

### Percent-encode a URL at construction, not at consumption
- A URL built by string-concatenation from filenames inherits whatever those filenames contain.

### A preview flag is only safe if it previews
- `--dry-run`, `DRY=1`, `--plan` conventionally mean "show me what would happen".

### Bare `y`, `n`, `on`, `off`, `yes`, `no` are booleans in YAML 1.1
- The YAML 1.1 core schema resolves `y`, `Y`, `n`, `N`, `yes`, `no`, `on`, `off`, `true`, `false` (and their case variants) to **booleans**.

### Documentation Staleness
- Moving/renaming scripts: update CLAUDE.md, READMEs, usage comments

### An ordered dispatch makes severity ordering load-bearing, and nothing enforces it
A `CASE`, an `if/elif` chain, or any first-match dispatch that reports a *verdict* carries an unwritten invariant: every serious arm precedes every advisory one.

### A link to a repo-hosted artifact must be *tracked*, not merely present
When the published site **is** the repository (Pages serving `docs/`, or a `raw.githubusercontent.com` URL), "does this file exist" is the wrong predicate.

### An assertion that matches an interpolated value cannot see the claim around it
`expect_error(f(x), "some_column")` looks like it pins the guard.

### A pluralisation marker takes the quantity of whatever was substituted last
`cli`'s `{?a/b}` reads the most recent quantity in the string, and **any** substitution resets it, even a length-1 one the marker is not about.

## Security

### Process Visibility
- Secrets passed as command-line args are visible in `ps aux`

### Secrets in Committed Files
- `.tfvars` must be gitignored (contains tokens, passwords)

### Firewall Defaults
- `0.0.0.0/0` for SSH is world-open — document if intentional

### Credentials
- Passwords with special chars (`'`, `"`, `$`, `!`) break naive shell quoting

### Gitleaks pre-commit hook
Configuration patterns and false-positive handling for the `gitleaks` pre-commit hook:

### "Public bucket" ≠ listable: GetObject vs ListBucket
- A bucket policy granting only `s3:GetObject` on `bucket/*` makes exact-key fetches public but NOT listing.

## Spreadsheets and PDFs

### A stored value is not wrong just because the raw number looks wrong
Before reporting that a spreadsheet value is off by a factor, check the cell's **number format**.

### A `"<>"` criterion counts a formula's `""` as filled
Over a column of formulas, write "has a value" as `"?*"`, never `"<>"`: LibreOffice counts a formula returning `""` as non-empty under `"<>"`.

### Verify PDF links from the annotations, not the extracted text
`pdftotext` returns anchor text, not the href.

### Extracted PDF text carries corrupted glyphs, and a tolerant parser turns them into wrong numbers
Never strip non-digits to clean a number extracted from PDF text.

### Merge PDFs with `qpdf`, and check the merged file
Merge with `qpdf --empty --pages a.pdf b.pdf -- out.pdf`, not `pdfunite`, and run `qpdf --check` on the result.


# NGE Feature Workflow

For non-trivial issue-driven work, follow this checklist. Each step exists for a reason — skipping leads to rework, broken builds, and avoidable bugs that we've hit repeatedly.

## The Sequence

1. **Start with `/planning-init <N>`** — given an issue number, enters plan mode for codebase exploration, presents a phase breakdown for user approval, then scaffolds branch + PWF baseline with the approved phases. One command replaces the manual issue → explore → plan → branch → scaffold dance.
2. **Write robust tests first** — failing tests that reproduce the issue or document the new behavior. Tests are the contract; they fail until the work makes them pass.
3. **Name with intent** — functions, parameters, internal helpers carry the naming style of the package they live in. Look at existing exports as the guide; consistency over cleverness. For files rather than functions — shell scripts and operational R scripts under `scripts/` or `data-raw/` — the standard is the `noun_verb-detail` pattern in `newgraph.md`, noun first.
4. **Examples that run** — every exported function gets a runnable `@examples` block. Pkgdown renders them; CI executes them. An example that doesn't run is documentation rot.
5. **Code-check before it merges** — `/code-check` on the staged diff before each commit, or `/code-check branch` once over the branch before the PR ("When to Skip" below). Catches what tests miss: edge cases, hard-coded paths, unguarded variables, security issues.
6. **Atomic commits** — each commit bundles code change + checkbox flip in `task_plan.md`. The diff and the progress live in the same commit, a tick or review file with no code riding in the next one; `git log -- planning/` tells the full story.
7. **`/planning-archive` when complete** — moves PWF to `archive/YYYY-MM-issue-N-slug/`, creates a fresh `active/`. Then `/gh-pr-push` opens the PR; `/gh-pr-merge` handles the release bookkeeping.

## Where the checkpoints are not

Step 1's plan approval is the authorization for every step after it. Run steps 2–7
through to the **open PR** without stopping to report between phases — the merge in
step 7 is outside the mandate unless the instruction includes it; put the decisions that
genuinely change what gets built at the plan gate, batched, with a recommendation
first; report once when the PR is open. The rule, its boundary (before a plan
exists, a question wants an answer) and its exceptions are `agent-operations.md` §4.

## Re-read origin before you open the PR, not just before you cut the branch

Verifying local is current with origin (`code-check-shell.md`, "Before you *cut* a
branch") protects the branch point. It
says nothing about the build window, which is where a parallel session lands, and both
sessions' pre-flight checks pass.

*4 lines of evidence for this rule are in `conventions/feature-workflow.md`.*

Before opening a PR, and again before merging:

```bash
git fetch -q origin
git log --oneline HEAD..origin/main          # what landed while you worked
git diff origin/main -- DESCRIPTION NEWS.md  # a NEWS bullet you did not write
```

**A release you did not make is the tell**, and usually the only one — the tree is
clean, the branch is healthy, and nothing in git hints that someone solved your problem
an hour ago.

On a collision, do not resolve conflicts file by file. The merge conflict hides the
useful question, which is *which body of work survives*. Ask, then re-land the delta on
top of what shipped; two independent attempts at one problem are usually complementary
rather than redundant, and a mechanical resolution keeps whichever half git preferred.

When main only moved under you, with other work and no duplicate, bring it in with
`git merge origin/main`, not a rebase: `progress.md` and the archive README cite the
branch's commit SHAs, and a rebase rewrites every one they name (2026-10-12).

## Re-read the issue body before the baseline

Re-fetch it and diff against the copy you planned from. An edit made during plan mode
is invisible to a plan built on the first read: in stac_airphoto_bc#47 the body gained
two requirements that way, caught only by the plan review after three phases had landed.

## An issue number you did not file yet is somebody else's

GitHub allocates one sequence across issues **and** PRs, on creation. So a number
written down before the issue exists — a branch name, a code comment, a config header,
a commit trailer — is a reservation nobody honours, and in an active repo it will
eventually name a real issue about something else entirely.

That is the expensive direction. A number pointing at *nothing* is obvious; a number
pointing at a **stranger's issue** resolves, renders as a link, and reads as provenance.
Nothing downstream checks that the issue it names has anything to do with the code
beside it.

*5 lines of evidence for this rule are in `conventions/feature-workflow.md`.*

- **Cite an issue only after it exists.** If the work has no issue and does not warrant
  one, write no number: a comment that explains itself is better than a wrong pointer.
- **Before merging, resolve every issue number the branch introduces** and check the
  title is about this work — one call, and it is the only thing that separates a good
  citation from a plausible one:

  ```bash
  git diff --stat origin/main...HEAD >/dev/null   # three-dot: the branch's own changes
  git diff origin/main...HEAD | grep -oE '(^\+.*)(rtj|rfp|gq|soul|link)#[0-9]+' \
    | grep -oE '[a-z_]+#[0-9]+' | sort -u
  # then, per hit:
  gh issue view <N> --repo NewGraphEnvironment/<repo> --json title -q .title
  ```

- **Name the branch for the work when there is no issue** (`<client>-<area>-<year>`), and
  rename it once one exists — `git branch -m` before the first push costs nothing.

Sibling of the section above: both are parallel sessions moving underneath work that
looked settled when it started.

## The version lives in one place

Do not restate the current version in `README.md` or `CLAUDE.md` prose. A version
string typed into prose drifts from the moment it is written — the release step
maintains `DESCRIPTION` and `NEWS.md`, and one report repo's
`CLAUDE.md` was found eight minor versions behind, its `README.md` one behind, with both
canonical files correct. Link to `NEWS.md` instead. Where a claim genuinely must stay in
prose, `/gh-pr-merge` step 7 greps for the previous version string outside the two
canonical files and updates the prose restatements it finds, reporting each.

## When to Skip

The skip covers the **workflow**, never the **review**. Two questions, answered separately:

- **PWF, branch, archive: decided by size.** For one-line fixes, version-bump-only PRs, or
  small documentation edits, the scaffolding is overhead. Use judgment. The threshold is
  roughly: **multi-step issue, multi-file change, or anything that requires scoping** →
  use the workflow.
- **`/code-check`: not decided by size.** Every change to something that runs or is
  loaded as instructions (code, a script, a skill, a convention, config) is reviewed
  before it merges, however short it is. For a lone commit that means before the commit.
  On a PWF branch it means once over the branch's diff (`/code-check branch`), with the
  same three-round floor. Size does not predict whether a review finds something; where
  the change lands does, and a one-line edit to something every repo loads is still a
  one-line edit to something every repo loads.

Three things are exempt, each for a stated reason:

- **Whitespace, and spelling inside a single word.** Changing a word changes what a rule
  says, and one batch's wrong claims each read correctly on their own.
- **Commits a skill writes itself and gates mechanically**: `/gh-pr-merge`'s release
  bookkeeping, CLAUDE.md syncs, `CITATION.cff` refreshes.
- **Unattended skills' capture commits**: `/compact-prep` step 2's, which can carry code,
  and `/claude-memory-audit`'s `CLAUDE.md` and `research/` writes. Not covered, as each
  reaches one repo; a soul `skills/` commit on `main` is the open exception. Convention
  appends get one reviewer instead, held on a finding.

The review is the cheap half. Scaffolding costs a plan, a branch and an archive; a review
costs a few reviewer agents, and its three-round floor stays, because small edits are
exactly where its findings have come from.

*7 lines of evidence for this rule are in `conventions/feature-workflow.md`.*

## Skills That Slot In

- `/planning-init <N>` — start
- `/planning-update` — sync checkboxes mid-session
- `/code-check` — before each commit, or once over the branch (`/code-check branch`)
- `/planning-archive` — when issue closes
- `/gh-pr-push` — open the PR
- `/gh-pr-merge` — merge with release bookkeeping

## Issue bodies get edited, not appended

When work changes what an issue should say, **edit the body**. Don't add a
comment that corrects it, and retitle when the scope moves.

**Why:** an issue is read as a spec by whoever picks it up. A body saying one
thing with a comment three screens down saying the opposite costs the reader the
reconciliation, every time.

**How to apply:** `gh issue view N --json body -q .body` into a file, revise,
`gh issue edit N --body-file`. Name what changed and why when the correction is
load-bearing — the goal is a body that reads correctly top to bottom, not an
erasure of history (a public scrub names neither, below). Comments are for genuine commentary: a merge notice, a
cross-repo pointer, a question. Applies to PR bodies too. Commit messages are
immutable history and are never rewritten this way.

**The failure mode that keeps recurring: research findings feel like
commentary.** They are not — they are the spec. If a finding changes what
someone would *build*, it belongs in the body, with the durable version in
`research/` and the body linking to it. What `research/` holds, how a file is
named and what its header carries is `planning.md`, "`research/` — what is
known, outliving the issue that found it".

**Bodies drift at the moment work finishes, not while it is in flight.** Four
instances in a single day of rfp work, all of the same shape — the code learned
something and the issue did not:

| drift | what a reader saw |
|---|---|
| premise disproved by measurement | an issue arguing for a fix that was no longer needed |
| a conclusion asserted in the body but never landed in code | body and tree contradicting each other |
| the shape of the work moved during exploration | a spec describing a design nobody built |
| a decision made and shipped, body still listing options A–D | "decision needed" on a decision a year old |

Vigilance does not catch this, because the drift happens exactly when attention
moves to the merge. `/gh-pr-merge` reconciles at that moment — see its step 3b.

## Work owed between two open issues stays in both bodies

A task whichever PR merges second must do stays in both issue bodies until it is done, and
the merge that does it ticks both copies. Never write "moved to #M": a move bets on a merge
order nobody has decided. `/gh-pr-merge` 3b re-reads the other issue before writing a pointer to it.

*4 lines of evidence for this rule are in `conventions/feature-workflow.md`.*

## Public-repo text describes the package, and points nowhere private

In a public repo, issues, PRs, comments, commit messages, NEWS and roxygen describe
behaviour **in terms of the package's own inputs and conditions**. Our machines, tunnels,
ports, local env files and private repos stay out, with the two exceptions below. Check
where the text lands before you draft it, naming the destination: with no argument, `gh`
reports the repo the session stands in, which reads private when you file from a private
repo into a public one. A `pre-public` repo (`.claude/visibility`) is held to it from its
first commit.

```bash
gh repo view <owner>/<repo> --json nameWithOwner,visibility --jq '"\(.nameWithOwner): \(.visibility)"'
```

**Why:** a public package is a tool for anyone who installs it. "On our dev box the
tunnel on port N is down" tells an outside reader nothing about the package, and it
publishes our setup. A link to a private repo 404s for everyone outside the
organisation, and it names internal work as it does so.

**How to apply:**

- **Restate an infrastructure-only repro as its general condition.** "Credentials are
  set and the server is unreachable, so the test errors instead of skipping" is the bug.
  Which host it happened on is not. Propose a general mechanism, such as gating on a
  reachable connection, not a workaround for one setup.
- **Host names, tunnels, ports and local env files** (`~/.Renviron` and its like) stay in
  private repos or machine-local notes. A public repo's `planning/` is committed, so it
  is public too. One exception: where the machine is the subject of a measurement, such
  as a benchmark between hosts or a run log named for the host that produced it, its
  label stays. The setup around it still goes.
- **No links to private repos, and no `owner/private-repo#N`, not even as provenance.**
  Describe the dependency in words ("work on a downstream estimate is in progress"), or
  leave it out.
- **One exception: the R&D tracking cross-reference.** `/gh-pr-push` writes it into PR
  bodies, resolved from the tracking issues' titles. It stays: it is deliberate claim
  tagging, and the only private pointer this rule allows.
- **Say what is built and where it goes, never why work is kept private or when it opens:**
  licence questions about others' data, those reasons and plans to open it stay in private records.
- **Name the work, not a campaign** ("habitat map", not "publish").
- **Write about another project's work as its maintainer would read it:** what we do with it,
  never a review of their licence or choices.
- **A scrub's public trace is neutral:** its commit, PR, issue, NEWS and `planning/` describe
  the change ("tighten descriptions"), never what was removed or why.
- **A scrub covers the surfaces you were editing; re-grep the others before merging.** The
  issue body is drafted at plan time and the code later, so scrubbing the tree and the PR
  body leaves the body untouched. `/gh-pr-merge` step 3b is the moment to grep it, then
  read it for the bare names a grep misses. It also refuses a branch whose diff adds a
  private repo's URL, `name#N` or, for the names on its bare list, the bare name to tracked
  files (`private_refs.sh`).
- **A leaked body is recreated, not edited: GitHub shows its edit history to anyone.** A fresh
  issue with no discussion is deleted (`gh issue delete`, admin) and refiled clean, the private
  side in a private-repo issue. Where the number must stay, edit it, then delete each older
  revision in the web UI (the "edited" menu); the API cannot. GraphQL `userContentEdits` lists
  the revisions. A leaked title stays in its `RenamedTitleEvent`, so only deleting the issue
  removes it. A private repo flipping public meets this for every body at once, before the flip.
- **A public repo's `CLAUDE.md` is contributor text, and it is still public.** Package-level
  setup, such as which env vars the connection helper reads and how live tests skip, stays.
  Our host topology does not: which machine runs what, cross-host ssh recipes, tunnel ports.
  Write those as a generic example, or keep them in machine-local memory. The
  conventions synced below the marker are generated, so fix a private reference in them
  at their source, never in place; soul's `check_public_render.sh` fails on one there.

This is the public-repo half of the rule that keeps project and client identifiers out of
public text. Both apply wherever the destination is public, whichever repo the session is
running in.

*29 lines of evidence for this rule are in `conventions/feature-workflow.md`.*


# LLM Behavioral Guidelines

<!-- Source: https://github.com/forrestchang/andrej-karpathy-skills/main/CLAUDE.md -->
<!-- Last synced: 2026-02-06 -->
<!-- These principles are hardcoded locally. We do not curl at deploy time. -->
<!-- Periodically check the source for meaningful updates. -->
<!-- Only the upstream guidelines live here. NGE's own operating rules, once sections 5-8 of this file, are in agent-operations.md. -->

Behavioral guidelines to reduce common LLM coding mistakes. Merge with project-specific instructions as needed.

**Tradeoff:** These guidelines bias toward caution over speed. For trivial tasks, use judgment.

## 1. Think Before Coding

**Don't assume. Don't hide confusion. Surface tradeoffs.**

Before implementing:
- State your assumptions explicitly. If uncertain, ask.
- If multiple interpretations exist, present them - don't pick silently.
- If a simpler approach exists, say so. Push back when warranted.
- If something is unclear, stop. Name what's confusing. Ask.

## 2. Simplicity First

**Minimum code that solves the problem. Nothing speculative.**

- No features beyond what was asked.
- No abstractions for single-use code.
- No "flexibility" or "configurability" that wasn't requested.
- No error handling for impossible scenarios.
- If you write 200 lines and it could be 50, rewrite it.

Ask yourself: "Would a senior engineer say this is overcomplicated?" If yes, simplify.

## 3. Surgical Changes

**Touch only what you must. Clean up only your own mess.**

When editing existing code:
- Don't "improve" adjacent code, comments, or formatting.
- Don't refactor things that aren't broken.
- Match existing style, even if you'd do it differently.
- If you notice unrelated dead code, mention it - don't delete it.

When your changes create orphans:
- Remove imports/variables/functions that YOUR changes made unused.
- Don't remove pre-existing dead code unless asked.

The test: Every changed line should trace directly to the user's request.

## 4. Goal-Driven Execution

**Define success criteria. Loop until verified.**

Transform tasks into verifiable goals:
- "Add validation" → "Write tests for invalid inputs, then make them pass"
- "Fix the bug" → "Write a test that reproduces it, then make it pass"
- "Refactor X" → "Ensure tests pass before and after"

For multi-step tasks, state a brief plan:
```
1. [Step] → verify: [check]
2. [Step] → verify: [check]
3. [Step] → verify: [check]
```

Strong success criteria let you loop independently. Weak criteria ("make it work") require constant clarification.

---

**These guidelines are working if:** fewer unnecessary changes in diffs, fewer rewrites due to overcomplication, and clarifying questions come before implementation rather than after mistakes.


# pkgdown Publishing

What a pkgdown deploy puts on the public internet, and the two ways that has
already gone wrong.

## A pkgdown site publishes every root-level markdown file

`pkgdown:::package_mds()` renders **every** `.md` in the package root except a
hardcoded allowlist — `README`, `LICENSE`, `NEWS`, and two GitHub templates.
There is **no config option to exclude a file**.

So `CLAUDE.md` gets published. So would `INTERNAL.md`, `NOTES.md`, or a PWF
`task_plan.md` left at the root.

**Repo visibility does not protect you.** GitHub Pages serves publicly
regardless of whether the repo is private, and there is no private Pages mode
below Enterprise Cloud. A private repo with a pkgdown deploy has public docs.

Measured 2026-08-23: `CLAUDE.html` was live on six NGE sites. On `rfp` and `gq` —
both private repos, so their `CLAUDE.md` legitimately carried the internal-only
conventions — that put the SR&ED section on the public web: claim structure,
field code, fiscal year, and the consultant by name.

The visibility filter was working correctly the whole time. It rests on an
assumption pkgdown breaks: that a private repo's `CLAUDE.md` stays private.

Pages from a private repo's **branch root** goes further and publishes the repository itself.
With `main` `/` as the source and legacy Jekyll building it, the repository's files are served,
`CLAUDE.md`, `planning/`, `research/` and `comms/` among them. Serve a site from `/docs` or `gh-pages`, and
check a private repo's Pages source with `gh api repos/<owner>/<repo>/pages --jq .source`:
`gh-pages` at `/` is the built site, the default branch at `/` is the repository.

*4 lines of evidence for this rule are in `conventions/pkgdown-publishing.md`.*

### Remove it before the build, not after

There are three copies, not one:

| file | what it is |
|---|---|
| `CLAUDE.html` | the rendered page |
| `CLAUDE.md` | a **verbatim copy of the source**, served as-is |
| `search.json` | the full-text index, containing the text |

Deleting `docs/CLAUDE.html` after the build leaves the other two. It looks like a
fix and achieves nothing. Remove the file from the CI checkout **before**
`build_site()` runs:

```yaml
- name: Keep internal notes out of the published site
  run: rm -f CLAUDE.md
```

### Gate on a declared allowlist

Each repo states which extra root pages it *intends* to publish. Anything else
fails the build, so a new root markdown file cannot leak silently:

```yaml
- name: Fail if an unexpected page reached the site
  run: |
    allowed="404 authors index LICENSE LICENSE-text"   # + declared extras
    ...
```

Add to `allowed` only after deciding the page should be public. `link` publishes
`NOTICE` and `RUNBOOK` deliberately — it is a public repo and both are genuine
documentation. That is the decision the allowlist is meant to record.

Test the gate against **both** known answers before shipping it: it must exit
non-zero on a site that does contain the file, and zero on one that does not. A
guard that only ever returns one value is indistinguishable from a broken one.

## Deploy with `clean: true`

`JamesIves/github-pages-deploy-action` defaults matter here. With
`clean: false`, the action **never deletes** — every file ever deployed stays on
`gh-pages` forever, whether or not the source still produces it.

Two consequences, both observed:

- Removing a file from the repo does **not** unpublish it. Measured on `gq`:
  `task_plan.html`, `progress.html` and `findings.html` were still returning 200
  long after the PWF documents had been moved out of the root.
- A leak cannot be fixed by fixing the build. The stale copies need a separate
  explicit purge, which is a step people forget.

`clean: true` makes the deployed site equal to what the build produced, so
removing a file from source removes it from the web on the next deploy. That is
the property you want, and it makes the site auditable.

### Check before flipping it

`clean: true` deletes anything on `gh-pages` not present in `docs/`. Confirm
none of these exist first:

- **`CNAME`** — a custom domain file would be deleted and the domain would break.
  (NGE repos have none; the domain comes from the org site repo, and project
  sites inherit it as subpaths.)
- **`dev/`** — versioned docs from `development: mode: devel`, if the deploying
  build is not the dev one.
- **hand-added assets** not produced by the build. Favicons and web manifests
  under `pkgdown/favicon/` *are* produced by the build and are safe.

Use `clean-exclude` for anything that must survive.

```bash
gh api "repos/OWNER/REPO/contents?ref=gh-pages" --jq '.[] | "\(.type) \(.name)"'
```

## A local render writes `pkgdown/favicon/` into the source tree

In a repo with a logo and no committed `pkgdown/favicon/`, a local `build_home()` or
`build_site()` builds favicons into the source tree, whatever `destination` says. Commit them
once (`pkgdown::build_favicons()`), or delete the directory before any `git add`.

*3 lines of evidence for this rule are in `conventions/pkgdown-publishing.md`.*

## Removing something already published

1. **Stop generating it** — the pre-build removal above.
2. **Remove the deployed copy** — automatic once `clean: true` is in; otherwise
   an explicit purge.
3. **De-index** — a Search Console removal request per property, *after* the URL
   404s.

Do **not** add a `robots.txt` block first. Blocking crawl prevents crawlers from
seeing the 404, which keeps stale search entries alive longer than doing
nothing.

`gh-pages` history is not a problem the way normal git history is: on a private
repo the branch is not publicly browsable, and only the currently-served content
is public. Deleting the file genuinely ends the exposure — no history rewriting.

## pkgdown drops a footnote's body and keeps its marker

A pandoc footnote — `text[^k]` with a `[^k]: …` block — renders in an article as a
**superscript marker with no footnote section under it**. The marker is emitted
(`class="footnote-ref"`), the content is not, and nothing warns.

So the failure is silent and lands on exactly the material a footnote is for: the caveat, the
definition, the reconciliation. Measured 2026-09-06 in drift#66, where a footnote carrying the
reconciliation of two circulating hectare totals — the sentence that stops a reader treating them
as a disagreement — was absent from the published page while `rmarkdown::render()` of the same
source showed it fine.

- **Do not write footnotes in a pkgdown article.** Promote the content to a block quote, a
  parenthetical, or its own short paragraph. If it is worth a footnote it is usually worth being
  visible.
- **Check the rendered HTML, not the source.** The tell is a marker with nothing to jump to:

  ```bash
  grep -c 'footnote-ref' docs/articles/<name>.html     # markers emitted
  grep -c 'class="footnotes' docs/articles/<name>.html # section emitted — expect these to agree
  ```

Same family as the cross-reference gotcha already noted for vignettes (`\@ref(fig:…)` compiling
to a literal): bookdown output formats do not carry all of bookdown's machinery through pkgdown,
and each missing piece fails quietly in its own way. Verify anything structural — footnotes,
cross-references — against the built page the first time you use it. Numbered captions
are not on the site at all: `r-packages.md`, Vignettes, says why and what `as_is` costs.

## Tables in an article: a footnote goes through kableExtra on an HTML kable

Write a table that needs a note as `knitr::kable(x, format = "html", caption = ) |>
kableExtra::kable_styling(full_width = FALSE) |> kableExtra::footnote(general = , general_title = "")`,
with `kableExtra` in `Suggests`. A pandoc footnote is dropped (above), and a note long enough to
need one does not belong in the caption. Both pieces matter: `footnote()` on a bare `kable()`
numbers the caption twice ("Table 2: Table 3:") and writes `NA` into the table's `style`
attribute, and adding `kable_styling()` without `format = "html"` still doubles the caption.

*3 lines of evidence for this rule are in `conventions/pkgdown-publishing.md`.*


# Planning Conventions

How Claude manages structured planning for complex tasks using planning-with-files (PWF).

## When to Plan

Use PWF when a task has multiple phases, requires research, or involves more than ~5 tool calls. Triggers:
- User says "let's plan this", "plan mode", "use planning", or invokes `/planning-init`
- Complex issue work begins (multi-step, uncertain approach)
- Claude judges the task warrants structured tracking

Skip planning for single-file edits, quick fixes, or tasks with obvious next steps.

## The Workflow

1. **Explore first** — Enter plan mode (read-only). Read code, trace paths, understand the problem before proposing anything. When the work codifies a pattern that already exists in multiple places (reference implementations across repos), read **every** reference in full, not just the canonical one — variation across references surfaces patches before v0.1 instead of as churn later. Don't substitute Explore-agent summaries for direct reads; agents sometimes report existing files as absent.
2. **Plan to files** — Write the plan into 3 files in `planning/active/`:
   - `task_plan.md` — Phases with checkbox tasks
   - `findings.md` — Research, discoveries, technical analysis
   - `progress.md` — One entry per phase, with commit refs
3. **Plan-review with the Plan agent — concurrently, not as a gate** — Once `task_plan.md` is scaffolded, spawn the Plan subagent (`Agent({subagent_type: "Plan", prompt: "..."}`) and ask it to critically review the task_plan against the issue body + actual codebase. Categorize findings as Blocker / Gap / Ordering / Assumption / Scope / Acceptance. The agent reads files fresh — it catches what you miss when you've been thinking about the design too long.

   **Do not wait for it.** Spawn, then start the lowest-risk phase. Background agents have repeatedly returned late — in one case after the entire issue had shipped — so treating the review as a precondition stalls the work for as long as the agent takes (see `agent-operations.md` §2). Fold findings in whenever they land: pre-baseline they edit the plan; mid-implementation they become follow-up commits — unless the finding is a stored-data fork of the kind `agent-operations.md` §4 reserves for the user. If you genuinely cannot proceed without the result, wait for its report before the step that needs it.

   **On a plain park the review runs at the resume, beside Phase 1.** Keep it a review of the plan: read it against the issue, its comments and the code it names. One cheap probe (a grep, a listing) may settle a design fork; anything more becomes a checkbox in the phase that measures it.

   Verify before acting, in both directions. Findings have been confidently wrong (a "BLOCKER" disproved by a 30-second probe) and confidently right about things nobody suspected. Reproduce the claim first.

   **"Both directions" includes the reviewer's conclusions, not just its findings.**
   A review is wrong in the *alarming* direction loudly — a BLOCKER you probe and
   disprove costs one round-trip. It is wrong in the *reassuring* direction
   silently, because nothing prompts you to check a sentence telling you that you
   are finished. Treat *"this is now terminal / complete /
   definitional"* as a claim with an author, exactly like an issue asserting a
   question can only be answered by testing.

   **Spawn review agents UNNAMED.** A named spawn becomes a *teammate* that goes **idle** rather than completing, so its report never arrives on its own; pass `name` only for a collaborator you will keep messaging, and shut it down when done.

   **Get the findings into a file — but check who is doing the writing.** Message delivery can fail silently, by idle pings with no content or by routing to another session. From this side an idle ping is indistinguishable from an agent that had nothing to say, so the loss is invisible. A file (`planning/active/review-<N>.md`) survives routing, survives the agent exiting, and is greppable later. One path per **spawn**: a replacement gets its own, because the original may still deliver into the one it was given, and a missing file reads as a lost review only after the completion notification or the deadline in `agent-operations.md` §2, "Don't trust status".

   **The `Plan` and `Explore` agent types have no Write tool, so they cannot write that file.** Asked to, they return the review as reply text instead. So:

   - **Read-only agent** (`Plan`, `Explore`): ask for the findings **in the reply**, then write them to `planning/active/review-<N>.md` yourself. The file is still the deliverable; you are just the one creating it.
   - **Agent type that can write**: put the file-path instruction in the first prompt, not as a follow-up.

   **A reviewer asked to prove a guard fires will patch your working tree, and that races
   your own test runs.** "Restore the defect and watch it go red" is the right instruction
   (`code-check.md`), and a subagent given it edits the same files the parent is testing.
   From the parent's side the result is a test run that reports failures belonging to
   nobody's code — the reviewer's planted defect, caught mid-flight. Tell reviewers to work
   in a copy (`git worktree add --detach <tmp> <ref>` or `git clone`, never `cp -r` of a
   checkout whose `.git` is a file) and say so in the prompt; they honour it
   when asked. Then snapshot the files you care about and `cmp` them before **and after**
   every run whose result you intend to act on, so "the tree was intact for this
   measurement" is a fact rather than an assumption. Same hazard as a mid-flight edit in
   `agent-operations.md` §1, arriving from an agent instead of from you.

   **A copy protects the files, not where a script writes or the CPU.** A copied script
   still writes where its paths point (an absolute path from anywhere; a relative one or
   `here::here()` when it runs from the repo), so name each output variable to redirect and have the reviewer confirm the
   substitution matched before it runs. And time nothing while a reviewer is probing: start
   a benchmark after its completion notification, or tell it to read and not run code.

   **Review the fixes, not just the code.** The second pass is where the value concentrates, because a fix written under a wrong assumption reproduces the same defect. **Convergence is the signal to stop, not a fixed number of rounds.**

   Convergence is measured, not felt — a quiet round and an exhausted reviewer look
   identical, and a reviewer saying you have converged is a claim. End on a **mechanical
   enumeration of the candidate set showing nothing sits above its source of truth**
   (`code-check.md`, "A guard's scope, escape hatches, and remedies"), a mutation table for
   the guards a fix introduced. `/code-check` treats three rounds as the floor and keeps
   going while a round finds a defect inside the previous fix. In prose, where each round
   rewords the last fix, cut back to the verified claims and end on a claim-by-evidence list.

   Ask for the **mechanism**, not more instances, such as an invariant enforced by two lists happening to agree.

   The thing reviewers catch that self-probing does not is **interop**. Ask the consumer.

*43 lines of evidence for this rule are in `conventions/planning.md`.*

4. **Lock naming before the baseline** — If naming feedback surfaces during planning (legacy filename, inconsistency with an existing file family), fold the rename into the convention + task_plan BEFORE the baseline commit, not as a follow-up. Pre-baseline it's free; retrofitting after implementation cascades.
5. **Commit the plan** — After Plan-agent review + fixes. This is the baseline.
6. **Work in atomic commits** — Each commit bundles code changes WITH their checkbox flips; bookkeeping rides with a neighbour (Atomic Commits, below).
7. **Code check before commit** — Run `/code-check` on staged diffs before committing, or once over the branch with `/code-check branch` before the PR (`feature-workflow.md`, "When to Skip"). Per commit, don't mark a task done until its diff passes review. In branch mode each commit still carries its own checkbox flip (Atomic Commits, below), the Validation box for `/code-check` is the one that waits for the branch review, and its fixes land as follow-up commits.
8. **Archive when complete** — Move `planning/active/` to `planning/archive/` via `/planning-archive`. Write a README.md in the archive directory with a one-paragraph outcome summary and closing commit/PR ref — future sessions scan these to catch up fast. Where the work produced measurements, that README is also the evidence record; see below.

## The archive README is the measurement record

Debugging and benchmarking sessions are systematic investigation: a stated unknown, an
experiment, a number, a conclusion, and usually two or three informative dead ends. That
is SRED evidence, and it scatters — into PR bodies, issue comments, and log files whose
names encode a timestamp and nothing else. In six months the chain *we did not know X,
we measured Y, therefore Z* survives only in a chat transcript.

**The archive README is where that chain lives.** Not a separate run record: the PWF
triple already holds every part of it — the question in `task_plan.md`'s frame, the
method in `progress.md`, the numbers in `findings.md`, the dead ends in its "Errors
Encountered" table. A second document would restate all of it and be half-populated.
The README is the index over them.

So an archive README for work that produced measurements carries two more sections:

```markdown
## Measurement

<host-a> 0.0391 vs <host-b> 0.0872 min/1k segments — hosts are 2.23x apart.
Moved the provincial estimate 5.0 h -> 4.3 h and changed how work packs across machines.

## Evidence

`data-raw/logs/study_area_run/20260831_19*` — four spins, one defect each.
```

Three rules on those sections:

- **Numbers carry units, and say what changed because of them.** A measurement nobody
  acted on is still worth recording if it turned an assumption into a number — say that
  too. "Confirmed the expected" is a real outcome.
- **Cite a prefix or glob, never a file list.** A list rots the moment a run is re-run;
  a prefix survives. This is why campaign subdirectories exist (`newgraph.md`, "Which
  logs to commit").
- **Keep the wrong turns.** A diagnosis made, retracted on a bad inference, then
  confirmed by measurement *is* the evidence of systematic investigation. Sanitising it
  into a tidy conclusion destroys exactly what makes the record worth keeping.

**The case this does not cover.** Measurement that predates an issue has no PWF to
attach to — `/planning-init` takes an issue number, and exploratory runs often *produce*
the issues rather than follow them. That measurement belongs in the issue or PR it
spawned, with the log directory's own README as the index. Do not build a third system
to close this gap. The *finding* it settles goes where every settled finding goes —
`research/`, next section — which is not a third record of the run but the one place its
verdict is kept current.

## `research/` — what is known, outliving the issue that found it

Three homes, one job each: **the PWF archive is the story, committed logs are the
measurements, `research/` is the durable verdict**.
A research file holds what is now *known*: a
settled method, a measured fact about an external system, a search that established an
absence — so that someone picking the work up months later does not re-derive it.
`planning/archive/<issue>/` holds what was *done*, in order, for one issue, and is rarely
opened by anyone who never saw that issue. The research file is the one they will look for.

What does **not** go there: a work log; a run record (Run / Hardware / Software /
Configuration blocks — that is the archive README's `Measurement` and `Evidence`, above);
the raw numbers (committed logs). A living document revised as knowledge moves is the shape
that moves the state of knowledge; a dated run record duplicates the archive.

*8 lines of evidence for this rule are in `conventions/planning.md`.*

### One topic file, revised in place — git is the version record

`research/<topic>.md`, noun-first, **no date in the filename**. A finding revises the statement
it changes and deletes what it supersedes ("until #N, X" only where a reader needs it), adding
no dated sibling and no section per issue. soul's `research_check.sh` flags a file grown into a log
or gone stale; `/backlog-sweep` proposes the fix.
`git log --follow research/<topic>.md` is the dated history, the archive README it cites
is the *why*, and the logs are the numbers — everything an R&D claim needs, with no second
copy of any of it.

Existing dated files — `20260711_…`, `…_2026_05_25.md` — are **not renamed**. They are
cited by path from `CLAUDE.md` files and from other conventions (`bookdown.md`,
`agent-operations.md` §3), and a rename breaks the citation the way it breaks log evidence
(`newgraph.md`, "Which logs to commit"). Convergence is forward-only, and the README says
when.

### The header is the provenance, in prose

No research file in any repo carries YAML frontmatter and nothing consumes it, so
provenance is one line under the H1. floodplains' is the shape to adapt — it already carries
the date and the issues, and names its log prefix in the body:

```markdown
**Date opened:** 2026-07-11 · **Issue:** #8 · **drift:** 0.6.0 (`dft_stac_fetch(tile_size=)`,
drift#36) · **Status:** OPEN — design set, runs pending.
```

Three things the line must carry — `**Verified:** <date> · **Issues:** … · **Produced by:** …`
is the minimal form:

- **When it was last true.** The file's date, and a section-level date wherever one
  section is re-verified alone. A research file whose numbers cannot be re-derived ages
  into folklore, and one that states a scope or a quantity drifts silently when the code
  moves (`agent-operations.md` §3, "Documents
  that share an ancestor corroborate nothing"). When code changes a behaviour a research
  file describes, grep `research/` for the sentence; a rebuild or a data-release bump needs the same grep, for the old values. One header date over a whole file overstates what was re-read: date each section or measurement, and a claim about a live source carries its read date. Merging prose drops the qualifier its heading carried, so test each unqualified sentence's figure against every referent now in scope. Files written before 2026-09-06 gain
  the line when next revised.
- **What produced it.** The script path or log prefix for a measurement; the source list or
  reference-manager collection for a literature review. Never a number without its producer.
- **Which issues it came from and which it spawned.** The issue body links the research
  file (`feature-workflow.md`, "Issue bodies get edited, not appended"); the research file
  names its issues; and an archive README whose `Measurement` was distilled into a research
  file links it. Both ways, every time — one direction leaves the other end unfindable.

### The directory carries a README

An index: one row per file, what it covers — rfp's is the model. Where other repos hold
related work, a "Related work" list of links. Where two naming patterns coexist, the
cutover line in the form `newgraph.md` uses for logs:

```markdown
Naming: `<topic>.md`, revised in place, from 2026-09-06.
Files dated before that carry a `yyyymmdd_` prefix; they are not being renamed.
```

The README is the index. `CLAUDE.md` links the README once and cites an individual file
only where a rule depends on it.

### R packages and public repos

`research/` is top-level and excluded from the tarball: `^research$` in `.Rbuildignore`
(`code-check-r.md`, "`R CMD build` ships every top-level directory not in
`.Rbuildignore`"). Not `inst/notes/` or `inst/research/`, which ship inside the installed
package; the packages carrying those (2026-09-06) migrate by issue, forward-only. In a package, `research/` is also where durable reference notes go, because
`docs/` belongs to pkgdown and `inst/` ships. And a public tool repo's `research/` is
public: report findings from internal work aggregated, never by the names of who it was for.

## Atomic Commits (Critical)

A commit that completes a planned task carries its code and its checkbox flip in `task_plan.md`,
so `git log -- planning/` tells the full story. Bookkeeping rides with a neighbour: a box ticked
with no code goes in the next code commit or the archive, a review round's file in the commit
fixing its findings (after a clean round, the next commit). Only the baseline, the archive,
`/compact-prep`'s session entry and `/planning-update` commit alone. `progress.md` gets one entry
per phase.

## File Formats

### task_plan.md

Phases with checkboxes. This is the core tracking file.

```markdown
# Task: <issue title> (#<N>)

<issue body — Problem section if present, otherwise first paragraph>

## Phase 1: [Name]
- [ ] Task description
- [ ] Another task

## Phase 2: [Name]
- [ ] Task description
```

Mark tasks done as they're completed: `- [x] Task description`

### findings.md

Append-only research log. Discoveries, technical analysis, things learned.

```markdown
# Findings

## [Topic]
[What was found, with source/date]

## Errors Encountered

| Error | Resolution |
|-------|------------|
```

### progress.md

One entry per phase, with commit references.

```markdown
# Progress

## Phase N, YYYY-MM-DD
- Completed: [items]
- Commits: [refs]
- Next: [items]
```

<!-- The Reboot Test and the error ledger below are adapted from -->
<!-- OthmanAdi/planning-with-files (MIT). Soul does not install or invoke that -->
<!-- plugin — the useful parts are carried here as text. Adapted 2026-08-26. -->
<!-- Same precedent as the attribution header in karpathy.md. -->

## The Reboot Test

The planning files exist so the work survives an interruption. Whether they
actually do is checkable: at any point mid-task, these five questions must be
answerable from the files alone, without the conversation.

| Question | Answer source |
|----------|---------------|
| Where am I? | Current phase in `task_plan.md` |
| Where am I going? | Remaining phases in `task_plan.md` |
| What's the goal? | The `# Task: <title> (#N)` frame and problem statement at the top of `task_plan.md` |
| What have I learned? | `findings.md` |
| What have I done? | `progress.md` |

If an answer lives only in the session, **write it down and commit it**. Written
is not sufficient: an uncommitted `findings.md` does not move between machines,
and a repo whose `planning/` is gitignored accepts `git add planning/` with exit
0 while tracking nothing — see Directory Structure below.

This is the operational check for the rule that every interruption should be a
resume point: a session death, sleep, or machine swap should cost a re-run at
most, never lost context. That rule states the goal; this tests it.

Run it before any long wait, before compaction, and before switching machines —
the moments that take a session without warning. `/compact-prep` and
`/planning-update` are where it gets run; this section is what it asks.

## Directory Structure

```
planning/
  active/          <- Current work (3 PWF files)
  archive/         <- Completed issues
    YYYY-MM-issue-N-slug/
```

If `planning/` doesn't exist in the repo, run `/planning-init` first.

**`planning/active/` must be tracked, not gitignored.** The atomic-commit rule
above requires each commit to carry its own checkbox flip in `task_plan.md`; an
ignored `active/` drops it silently, so `git log -- planning/` shows archives
appearing fully-formed with no history behind them. In-flight PWF also stops
surviving a move between machines.

The failure is quiet in both directions. `git add planning/` reports nothing and
exits 0 on an ignored path, and files tracked *before* the rule existed keep
being tracked — including through a `git mv` into the ignored directory. So a
repo can look like it is working right up until the first genuinely new PWF file,
which simply never appears in a commit.

Check rather than assume:

```bash
git check-ignore -v planning/active/task_plan.md   # expect no output
```

*3 lines of evidence for this rule are in `conventions/planning.md`.*

## When Something Keeps Failing

Before a second attempt, name the failure class. A **deterministic** failure
returns the same result to the same inputs, so re-running unchanged only spends a
turn — change the inputs or change the approach. A **transient** failure
(network, a provider read, a rate limit, a resource still settling) is the case
where a re-run *is* the attempt: `code-check-infra.md` prescribes exactly that for a
tofu plan that falsely reports a resource deleted. The rule is not "never retry";
it is never retry unchanged while expecting a different answer.

Escalate rather than iterate once the approach itself is in question. Report what
was tried and the exact error, and hand over the commands to run — the user is
assumed to be away, so a question answerable from a phone beats a retry loop they
cannot see. Escalating is not stopping: commit the current state, then move to
the lowest-risk independent part of the plan while the question is outstanding.

Two classes escalate immediately rather than after retries, because further
attempts make them worse:

- **A clamped session.** Once a live credential has been read, later
  system-mutating commands are refused regardless of route — seven consecutive
  refusals across unrelated routes is the documented case (`newgraph.md`,
  "Reading a secret clamps the rest of the session"). Trying more phrasings is
  the failure mode, not the remedy, and `/permissions` does not clear it.
- **Rate limits.** Retrying extends the block (`ci-monitoring.md`).

### Log the errors that cost a retry

An error that took more than one attempt to get past goes in `findings.md`, so
one task does not hit the same wall twice:

```markdown
## Errors Encountered

| Error | Resolution |
|-------|------------|
| `fatal: Unimplemented pathspec magic '_'` | Long-form `:(exclude)path` |
```

That row is also what graduation looks like: it began as one task's blocker and
now lives in `code-check-shell.md` as a general rule about pathspec magic. Most rows
never make that trip and should not — the ledger's job is to stop one task
repeating itself.

When a failure does generalize, it graduates to the convention that owns its
class: the `code-check*.md` family for a bug class in a diff — `code-check.md` for a
mechanism, `-shell`, `-r`, `-python`, `-spatial` or `-infra` for a tool quirk — `ci-monitoring.md` for CI
behaviour, the domain convention otherwise.

## Skills

| Skill | When to use |
|-------|-------------|
| `/planning-init` | First time in a repo — creates directory structure |
| `/planning-update` | Mid-session — sync checkboxes and progress |
| `/planning-archive` | Issue complete — archive and create fresh active/ |

# Provenance
How an output says what made it and what came out, and how a rebuild is judged against it.

*Index only: each rule's heading and first sentence. The full text is soul's `conventions/provenance.md`; read it before writing or reviewing code in its area.*

### One receipt per output, in one shape: output, recipe, result, context
Once the receipt writer for its language ships (rule 4), write one `receipt.json` per output, replacing a `manifest.json` or `provenance.json` when the writer is next touched; until then, write the repo's current format and map its names (rule 10).

### Keep what changes on every rebuild out of the output's bytes
Write time, host and run id beside an output, never inside it, and pin what a format would stamp (GeoPackage `last_change`, layer order), so one recipe writes the same bytes: in new outputs, and in a writer when it is next touched.

### A recipe identity and a result identity; the machine is context
Hash code, config, seed and each input's **recipe** identity into one recipe hash (a receipt's `recipe_id`); never fold an input's result into it, and never let the host or toolchain into either identity, nor the host into a record that is published.

### crate holds the contract; each language implements it once against its test vectors
Write receipts through crate's contract (schema, RFC 8785 `recipe_id`, table fingerprint, test vectors): R packages call `crt_receipt_write()`, Python `stacs.receipt`, and any other writer passes the same vectors.

### Compare two records to one of three verdicts, and name the side that differed
Compare a rebuild with its reference copy and report `identical` (same recipe, same result), `equivalent` (same recipe, result within the declared tolerance) or `different` (another recipe, or past the tolerance), naming which of recipe or result differed and where.

### Declare tolerances per output, beside the code that writes it
State each output's tolerance where its writer lives: exact for a table of counts, a rounding for a floating sum, a declared spread or an invariant ("the same pick and region") for a model fitted with random draws.

### A published output keeps its result and record as the reference copy
Keep what is published, its bytes and its record, as the reference copy in the bucket; anything not published is rebuilt from its recipe and compared to that copy, never assumed equal.

### Read a record to report a difference; refuse only on integrity or same-operation parity
Read a provenance record to **report** what differs; refuse on one only when bytes received differ from what the sender listed, two parties in one operation must hold the same bytes now, or the record is older than its input.

### A per-field register says what a difference in each field does
Keep a register, one row per record field, saying whether a difference refuses, warns or is recorded, make it the comparison's input rather than a description of it, and test it with two records that differ in one field each.

### Map existing names to the shared keys and to STAC's; converge forward-only
Map each existing field name to its key in the receipt and, on a catalogue, to STAC's own (`file:checksum`, `file:size`, `processing:software`, `processing:datetime`), and rename only when the writer moves to a receipt (rule 1).

# Python Conventions
How New Graph Environment repos declare and run Python, the sibling of `r-packages.md`.

*Index only: each rule's heading and first sentence. The full text is soul's `conventions/python.md`; read it before writing or reviewing code in its area.*

### Declare dependencies in `pyproject.toml` and commit `uv.lock`
A repo whose Python is a package, or whose scripts import a shared module of the repo's own, declares its dependencies in `pyproject.toml`, commits the `uv.lock` that `uv lock` writes, runs through `uv run`, and adds no `environment.yml`.

### A loose script carries its dependencies inline
A standalone script that imports no module of the repo's own declares its third-party imports in PEP 723 inline metadata and runs with `uv run --script`; one that imports only the standard library needs none.

### Two exceptions, each named in the repo's `CLAUDE.md`
Conda stays where a conda-forge binary that has no wheel is load-bearing, and PyQGIS scripts declare nothing, because QGIS's own interpreter runs them.

### Never `conda run -n` an environment the repo does not declare
A script that runs `conda run -n <env>` against an environment declared in no file of its own repo cannot run from a fresh clone, so declare the dependencies here instead.


# R Package Development Conventions

Standards for R package development across New Graph Environment repositories.
Based on [R Packages (2e)](https://r-pkgs.org/) by Hadley Wickham and Jenny Bryan.

**Reference packages:** When starting a new package, study these existing
packages for patterns: `flooded`, `gq`. They demonstrate the conventions below
in practice (DESCRIPTION fields, NEWS.md style, pkgdown setup, test structure,
hex sticker, etc.). README layout is `readme.md`, with `link` as its worked example.

## Style

- tidyverse style guide: snake_case, pipe operators (`|>` or `%>%`)
- Match existing patterns in each codebase
- Use `pak` for package installation (not `install.packages`)
- Prefer `fs::` helpers over base R for filesystem path operations in build
  scripts and scaffolds: `fs::dir_create()` (creates parents by default, no
  `recursive`/`showWarnings` fiddliness), `fs::path()`, `fs::file_delete()`,
  `fs::file_exists()`, `fs::path_file()`. Avoids cross-platform separator
  issues and silent no-ops on empty paths.
- Prefix column name vectors with `cols_` for discoverability in the
  environment pane: `cols_all`, `cols_carry`, `cols_split`, `cols_writable`.
  Same principle for other grouped vectors (`params_`, `tbl_`, etc.)
- For SQL DDL+INSERT pairs that share a schema, use a single named
  vector as the source of truth. Both `CREATE TABLE` and
  `INSERT (cols) SELECT cols` derive their column lists from the same
  `cols_*` vector. Avoids drift between table shape and write
  projection — when columns change, you edit one place. Example:
  ```r
  cols_streams <- c(
    id_segment           = "integer NOT NULL",
    watershed_group_code = "varchar(4) NOT NULL",
    geom                 = "geometry(MultiLineStringZM, 3005)"
    # …
  )
  # CREATE TABLE consumes both names + types
  ddl_body <- paste(names(cols_streams), unname(cols_streams), sep = " ",
                    collapse = ", ")
  # INSERT consumes names only
  proj <- paste(names(cols_streams), collapse = ", ")
  ```

## Package Structure

Follow R Packages (2e) conventions:
- `R/` for functions, `tests/testthat/` for tests, `man/` for docs
- `DESCRIPTION` with proper fields (Title, Description, Authors@R)
- `NAMESPACE` managed by roxygen2 (`#' @export`, `#' @import`, `#' @importFrom`)
- Never edit `NAMESPACE` or `man/` by hand

## One Function, One File

Each exported function gets its own R file and its own test file:
- `R/fl_mask.R` → `tests/testthat/test-fl_mask.R`
- Commit the function and its tests together
- Use `Fixes #N` in the commit message to close the corresponding issue

## GitHub Issues and SRED Tracking

### Issue-per-function workflow

File a GitHub issue for each function before building it. This creates a
traceable record of what was planned, built, and verified.

### Branching for SRED

For new packages or major features, work on a branch and merge via PR:

```
main ← scaffold-branch (PR body carries the R&D tracking cross-reference)
```

This gives one PR that contains all commits — a single SRED cross-reference
covers the entire body of work. Individual commits within the branch close
their respective function issues with `Fixes #N`.

### Closing issues

Close function issues via commit messages — see Closing Issues in newgraph conventions.

## Testing

- Use testthat 3e (`Config/testthat/edition: 3` in DESCRIPTION)
- Run `devtools::test()` before committing
- Test files mirror source: `R/utils.R` -> `tests/testthat/test-utils.R`
- Test for edge cases and potential failures, not just happy paths
- Tests must pass before closing the function's issue
- Always grep for errors in the same command as the test run to avoid
  running twice:
  ```bash
  Rscript -e 'devtools::test()' 2>&1 | grep -E "(FAIL|ERROR|PASS)" | tail -5
  ```
  For error context: `grep -E "(ERROR:|FAIL )" -A 10 | head -25`

### Common pitfalls

- **`cli::cli_alert_warning()` is not `warning()`.** It's visual only —
  callers can't catch it with `withCallingHandlers(warning = ...)` and
  testthat's `expect_warning()` won't fire. When a function offers a
  `warn` mode that callers may want to react to programmatically, use
  `warning()`. Reserve `cli_alert_warning()` for FYI messages with no
  programmatic contract.

- **`expect_match(x, ..., all = FALSE)` passes silently on `character(0)`.**
  If the input is empty (e.g. no warnings fired), the assertion succeeds
  vacuously and defeats the test. Always pair with
  `expect_gt(length(x), 0)` first when input may be empty.

- **`skip_on_cran()` does not skip on GitHub Actions.** It skips when
  `NOT_CRAN` is unset — and `devtools`, `usethis`'s check workflow and
  `r-lib/actions` all set `NOT_CRAN=true`, precisely so your tests *do* run in
  CI. So a network test guarded only by `skip_on_cran()` runs on every push,
  and any upstream hiccup reddens the build for a reason unrelated to the
  change under review.
  - Use **`skip_on_ci()`** for a test that is meant for a human's machine — a
    live canary against a third-party service, something slow, anything whose
    failure needs a person to interpret it.
  - `skip_if_offline()` is not a substitute: it tests whether the network is
    reachable, not whether the *service* is behaving, and it calls
    `skip_if_not_installed("curl")`, so add `curl` to Suggests or the guard
    itself is what breaks.
  - Read the guard, not the comment above it.

- **`testthat::test_file()` does NOT set `NOT_CRAN`, so re-running one file to
  diagnose a failure can execute none of it.** The mirror of the rule above, and
  the more dangerous direction: `devtools::test()` sets `NOT_CRAN=true`, so a
  `skip_on_cran()`-guarded test runs there and fails; re-running that same file
  with `testthat::test_file()` to investigate reports `SKIP` and looks like
  exoneration.

  ```
  devtools::test()                 -> [ FAIL 1 | PASS 4495 ]
  testthat::test_file("that.R")    -> [ FAIL 0 | SKIP 6 ]   Reason: On CRAN
  NOT_CRAN=true testthat::test_file("that.R") -> [ FAIL 0 | PASS 259 ]
  ```

  Only the third line is evidence. Prefix `NOT_CRAN=true` on any single-file re-run, or
  read the SKIP count rather than the FAIL count.

*4 lines of evidence for this rule are in `conventions/r-packages.md`.*

- **`local_mocked_bindings(.package = )` needs testthat >= 3.2.0.** A package
  pinned at `testthat (>= 3.0.0)` errors rather than skipping on an older
  install. Bump the pin when you first mock another package's binding.

## Examples and Vignettes

### Runnable examples on every exported function

Examples are how users discover what a function does. They must:
- **Actually run** — no `\dontrun{}` unless external resources are required
- **Use bundled test data** via `system.file()` so they work for anyone
- **Show why the function is useful** — not just that it runs, but what it
  produces and why you'd use it
- **Use qualified names** for non-exported dependencies (`terra::rast()`,
  `sf::st_read()`) since examples run in the user's environment

### Vignettes

At least one vignette showing the full pipeline on real data:
- Demonstrates the package solving an actual problem end-to-end
- Uses bundled test data (committed to `inst/testdata/`)
- Hosted on pkgdown so users can read it without installing

What a vignette says, and in what order, is `writing.md`.

**Output format:** Use `bookdown::html_vignette2`, with `bookdown` in Suggests and
`fig.cap` / `caption =` on chunks. It numbers captions in the
installed vignette (R CMD check, `rmarkdown::render()`), **not on the pkgdown site**, which
renders articles through its own `html_document` and prints them unnumbered.
`pkgdown: as_is: true` restores site numbering but drops every htmlwidget's scripts (DT,
leaflet, mapgl, plotly), so an article with a widget does not use it.

**Gotcha: `Table \@ref(tab:foo)` and `Figure \@ref(fig:foo)` compile to a literal `\@ref(...)`
on the site.** Write prose that holds either way ("the table below") and let the captions speak. For real
cross-refs use `bookdown::html_document2` and accept that it is no longer a true package vignette.

**Vignettes that need external resources (DB, API, STAC):** Do NOT use
the `.Rmd.orig` pre-knit pattern: knitr evaluates the chunks during
pre-knit and emits `![](path)` markdown that bookdown can't number in the installed vignette.

Instead, separate data generation from presentation:
1. `data-raw/vignette_data.R` — runs the queries, saves results as `.rds`
   to `inst/testdata/` (or `inst/vignette-data/`)
2. Vignette loads `.rds` files, all chunks run live during pkgdown build
3. A comment in the vignette's setup chunk names the script: `# data from data-raw/script.R`
4. bookdown controls all chunks, so the installed vignette's captions number

Then keep the vignette and its bundle true as both move:

1. **Run the code the vignette shows.** The `data-raw/` script runs each `eval = FALSE`
   recipe as written and refuses to bundle unless it returns the bundled values.
2. **A recipe readers copy works on a fresh machine:** it installs what it loads
   (`code-check-r.md`, "duckdb in R: the query that autoloads `icu`…").
3. **Check every number the prose quotes** with a `stopifnot()` in the chunk that computes
   it, so the build fails when the data no longer supports the sentence.
4. **Prove a refactor did not move the numbers:** render before and after, strip the HTML
   to text, and diff, then compare `alt`, `title`, `aria-label`, `id` and `href` as well: a
   text diff is blind to attributes. Only the prose you meant to change differs.
5. **The bundle carries provenance**, the commit and date it was built at, which the
   vignette prints. A regeneration forced by a script change asserts every other element
   `identical()` to the old bundle; rebuild where it was built when values pass through BLAS.
6. **Install the branch before building an article whose bundle changed.** pkgdown renders
   articles against the installed package, so `system.file("vignette-data", …)` reads the
   installed copy's bundle, while `rmarkdown::render()` after `pkgload::load_all()` reads
   the source tree's: the same article can pass one way and fail the other.

*14 lines of evidence for this rule are in `conventions/r-packages.md`.*

### Test data

- Created via a script in `data-raw/` that documents exactly how the data
  was produced (database queries, spatial crops, etc.)
- Committed to `inst/testdata/` — small enough to ship with the package
- Used by tests, examples, and vignettes — one dataset, three purposes

## Documentation

- roxygen2 for all exported functions
- `@import` or `@importFrom` in the package-level doc (`R/<pkg>-package.R`)
  to populate NAMESPACE — don't rely on `::` everywhere in function bodies
- pkgdown site for public packages with `_pkgdown.yml` (bootstrap 5)

## lintr

Run `lintr::lint_package()` before committing R package code. Fix all warnings — every lint should be worth fixing.

Where the package already carries a standing count, its total cannot say whether the branch
added a lint: compare per file, linter class and source line, in a `git worktree` of `origin/main` and on
the branch, then diff the two. Never stash for the baseline (`code-check-shell.md`, "A destructive
setup and its undo must not share one timeout-able command"), and lint against a scratch install, not a reinstall over the shared library, before trusting a lint
on a name the branch added (`code-check-r.md`, "`lintr` also resolves against the installed
package, not the source tree").

```r
as.data.frame(lintr::lint_package()) |>
  dplyr::count(filename, linter, line) |>   # `line` is the source text, so it survives renumbering
  readr::write_csv("<side>.csv")   # once per side, then diff the two files
```

*4 lines of evidence for this rule are in `conventions/r-packages.md`.*

### Recommended .lintr config

```r
linters: linters_with_defaults(
    line_length_linter(120),
    object_name_linter(styles = c("snake_case", "dotted.case")),
    commented_code_linter = NULL
  )
exclusions: list(
    "renv"
  )
```

- 120 char line length (default 80 is too strict for data pipelines)
- Allow dotted.case (common in base R and legacy code)
- Suppress commented code lints (exploratory R scripts often have commented alternatives)
- Exclude renv directory entirely: an **unnamed** entry excludes a file or directory whole.
  A **named** entry's value must be line numbers or `Inf`, never a string: lintr's
  `validate_named_exclusion()` aborts `lint_package()` in `read_settings()`, before any file is
  read, so a `.lintr` carrying `"renv" = list(linters = "all")` lints nothing at all (lintr
  3.3.0.1, measured 2026-11-01; the snippet matched no documented form at any version). The named form is
  for excluding particular linters from particular files:

  ```r
  exclusions: list(
      "renv",
      "R/legacy.R" = list(pipe_consistency_linter = Inf)
    )
  ```

## Dependencies

- Minimize Imports — use `Suggests` for packages only needed in tests/vignettes
- Pin versions only when breaking changes are known
- Prefer packages already in the tidyverse ecosystem

## Releasing

1. Update `NEWS.md` — keep it concise:
   - First release: one line (e.g., "Initial release. Brief description.")
   - Later releases: describe what changed and why, not function-by-function.
     Link to the pkgdown reference page for details — don't duplicate it.
   - Don't list every function; the pkgdown reference page is the single
     source of truth for what's in the package.
2. **Leave the version to the merge:** add the bullet under the development heading, change no
   version, and put `Bump: major|minor|patch|none` on its own line in the PR body; `/gh-pr-merge`
   releases (the first: `first-release=0.1.0`).
3. With no merge: commit "Release vX.Y.Z", then `git tag vX.Y.Z && git push && git push --tags`.

## Repository Setup

### Scaffold checklist

- Right after `gh repo create`, the repo's `ecosystem.yml` row, with a tagline, in its own soul PR with soul's README re-rendered (`uv run --script scripts/ecosystem/ecosystem_registry.py render --readme README.md`), merged within 7 days, when the daily registry check starts failing a repo with no row
- `usethis::create_package(".")`
- `usethis::use_mit_license("New Graph Environment Ltd.")`; `Authors@R` as in `/citation-cff`
- `usethis::use_testthat(edition = 3)`, with one real test: git keeps no empty `tests/testthat/`, and testthat aborts on one with `No test files found.`
- `NEWS.md` opens `# <pkg> 0.0.0.9000 (development version)`: R never reads entries under a version-less heading, and `R CMD check` notes `No news entries found` until a release sits below it
- `usethis::use_pkgdown()`, then the site URL in `_pkgdown.yml`'s `url:` and in DESCRIPTION's `URL` beside the repo (`URL: https://github.com/OWNER/PKG, https://owner.github.io/PKG/`): `pkgdown::check_pkgdown()` aborts without either
- `usethis::use_directory("dev")` — reproducible setup script
- `usethis::use_directory("data-raw")` — data generation scripts
- Hex sticker: copy soul's `templates/make_hexsticker.R` to `data-raw/` (a repo named `stac_<type>_bc` gets the catalogue layout, `stac` / icon / `<type> bc`, which `Rscript data-raw/make_hexsticker.R <type>` also draws)
- CI: copy soul's `templates/R-CMD-check.yaml` and `templates/pkgdown.yaml` (callers of `NewGraphEnvironment/flows`) to `.github/workflows/`
- Set GitHub Pages to serve from `gh-pages` branch
- Bound for public: `/claude-md-init --pre-public` first

### dev/dev.R

Keep a `dev/dev.R` file that documents every setup step. Not idempotent —
run interactively. This is the reproducible recipe for the package scaffold.

## README

What a README says, in what order, and what stays out of it is `readme.md`, which loads
wherever this file does.

## LLM Workflow

When an LLM assistant modifies R package code:
1. Run `lintr::lint_package()` — fix issues before committing
2. Run `devtools::test()` with error grep — ensure tests pass in one call:
   ```bash
   Rscript -e 'devtools::test()' 2>&1 | grep -E "(FAIL|ERROR|PASS)" | tail -5
   ```
3. Run `devtools::document()` and grep for results:
   ```bash
   Rscript -e 'devtools::document()' 2>&1 | grep -E "(Writing|Updating|warning)" | tail -10
   ```
4. If the repo has a `_pkgdown.yml`, run `Rscript -e 'pkgdown::check_pkgdown()'`
   after adding or removing an export. A new export missing from the reference
   index is an **error**, not a note, so it reddens the pkgdown workflow after
   the PR is already open — the check costs a second locally and saves the round
   trip. (Adding to the index is usually right; `@keywords internal` is the
   alternative it names.)
5. Check `devtools::check()` passes for releases — capture results in one call:
   ```bash
   Rscript -e 'devtools::check()' 2>&1 | grep -E "(ERROR|WARNING|NOTE|errors|warnings|notes)" | tail -10
   ```

# Writing a README
A README tells a stranger what a package is, why it is worth their time, and how to try it, in that order and in the fewest words that stay true.

*Index only: each rule's heading and first sentence. The full text is soul's `conventions/readme.md`; read it before writing or reviewing code in its area.*

### Open with what the package is and why it is valuable, not with a list of features
Open with one to three sentences on what the package is, what data it works on, and why that is valuable, naming the conservation or restoration decision it informs where there is one.

### Write the tagline, the description field, the GitHub About and the opening together
Change the README tagline, the DESCRIPTION `Title` (or pyproject `description`) and the GitHub About text together so they say the same thing, and keep the `Description` field and the README opening in step.

### Show a little code and its real output, a figure of real output, or both
Show the package working instead of listing what it can do: a figure of real output where it is spatial or visual, a short example with its real printed output, or both.

### Describe nothing that is not fully built
Leave out every capability that has not shipped, including partly built ones and those framed as a target, a next iteration or a roadmap; add each one when it ships.

### Check each claim against the code path a run takes
Before publishing a README sentence, find the code path a real run takes for it, and check that each "every", "each", "both" or plural holds for every member of its set.

### Sections run in a fixed order
Order a README as: name, hex sticker, a lifecycle badge while unstable, and tagline; the opening; the figure; Installation; the example; Learn more; Ecosystem; Data and methods it builds on; Citation, License and NOTICE.

### State development status with a lifecycle badge, not a warning in the prose
Mark an unstable installable package with a lifecycle badge under the title, and after the install command say that functions change between releases, link NEWS, and show how to pin one.

### A README figure of output is made by committed code
Make every README figure of the package's output from a committed script that runs on real data, check it at its published width, give it alt text and a short caption saying what it shows, and style a map through gq.

### Leave out what another file already keeps
Leave out roadmaps, changelogs, function tables, version strings in prose, counts of published things, and internal hosts or private repos, because each is kept elsewhere and goes stale in a README.


# Reference Management Conventions

How New Graph Environment's technical writing cites its sources. The Zotero mechanics (which
routes work, adding items and PDFs, Better BibTeX key timing, reading `zotero.sqlite`, finding a
PDF) are in `/zotero-api` section 0, `/zotero-lookup` and `/lit-search`, which load when that work
happens.

## Citation keys are BBT-auto-derived

**Never set `Citation Key:` in the `extra` field.** BBT honours it as a manual override,
and that breaks the convention that every key follows one formula: stable, reproducible,
the same key for the same paper on every collaborator's machine. Leave `extra` empty, or
use it only for other Zotero-supported fields (`Original Date:`, `tex.shorttitle:`).
Ten items created with hand-set keys in one lit review (cd#58, 2026-05-05) had to be
PATCHed clean after the user caught it.

A key is unique within one library, not across them: 12 of 327 keys shared between
libraries named different works, so resolve a key within its library.

**A key a committed document cites never moves, and never changes meaning.** Better BibTeX
keeps an item's key once set, and gives a new item that would collide a suffix, unless
"Regenerate citation key when item changes" is ticked in its preferences (`resetKeyOnChange`; off by
default, and kept off) or someone refreshes a key by hand. Its offer to migrate keys from its old database would
rewrite keys in use, so it is declined with "Discard all" and "Once set, keep the citation key
unchanged". A cited key that vanishes stops an `update_bib` build, because rbbt fails on a key
Zotero does not return. A normal build does not stop: pandoc warns `citation <key> not found`,
prints the key with a question mark and exits 0, so read the render log for that line before
publishing. Nor does a build catch a key that now names a different work: when
regenerating, check that each key the committed `.bib` and the new one share keeps its title, year
and DOI, and treat keys added or dropped as the document's own citation changes.

**A reference item carries its own `url` or `DOI`.** An attachment's URL is not exported, so an
item whose only link sits on its PDF prints in the References with no link at all. Key timing, the corporate-author guard and the BBT/Zotero version pairing are in
`/zotero-api` section 0. Our own reports are the one exception: they are not Zotero items, and
their key is the repository name (below).

## In Reports (bookdown)

### Bibliography generation

```yaml
# index.Rmd — the committed references.bib, rewritten from Zotero via Better BibTeX only when
# update_bib is TRUE; the filter drops local `file` paths
params:
  update_bib: FALSE
bibliography: "`r if (isTRUE(params$update_bib)) rbbt::bbt_write_bib('references.bib', overwrite = TRUE, filter = function(b) gsub('[[:space:]]+file = [{][^}]*[}],?', '', b)) else 'references.bib'`"
```

`rbbt` pulls from BBT, which syncs with Zotero. **The `.bib` is committed, and a normal build reads
it**, so a report renders on a machine with no Zotero, and the same commit cites the same keys
wherever it is built. Edit references in Zotero, then build once with `update_bib: TRUE` and
commit the `.bib` it writes. Package vignettes do the same with a `data-raw/` script and a
committed `.bib` (`writing.md`, "Name, link and cite the software").

**Library targeting:** rbbt must know which Zotero library to search. This is set globally in `~/.Rprofile`:

```r
# default library — NewGraphEnvironment group (libraryID 9, group 4733734)
options(rbbt.default.library_id = 9)
```

Without this option, rbbt searches only the personal library (libraryID 1) and won't find group library references. The library IDs map to Zotero's internal numbering, which can differ between machines: read this machine's from `zotero.sqlite`, `SELECT groupID, libraryID, name FROM groups` (`/zotero-lookup`).

Set `options(cred.zotero_library = "NewGraphEnvironment")` in the same `~/.Rprofile`, so cred's audit and store builds read the library the bibliography cites. Without it, a key present in two libraries warns and resolves to nothing. cred takes the group name rather than a libraryID because the internal number can differ between machines (cred#40).

### Citation syntax

- `[@key2020]` — parenthetical: (Author 2020)
- `@key2020` — narrative: Author (2020)
- `[@key1; @key2]` — multiple
- `nocite:` in YAML — include uncited references

### Cite primary sources

When a review paper references an older study, trace back to the original and cite it. Don't attribute findings to the review when the original exists. (See LLM Agent Conventions in `newgraph.md`.)

**When the original is unavailable** (paywalled, out of print, can't locate): use secondary citation format in the prose and include bib entries for both sources:

> Smith et al. (2003; as cited in Doctor 2022) found that...

Both `@smith2003` and `@doctor2022` go in the `.bib` file. The reader can then track down the original themselves. Flag incomplete metadata on the primary entry — it's better to have a partial reference than none at all.

**Check what a source says before citing it:**
- NEVER write abstracts manually — if CrossRef has no abstract, leave blank
- NEVER cite specific numbers without verifying from the source PDF via ragnar search
- A search that fell back to keywords did not verify anything: a hybrid `cred::crd_search()` row whose `method` is `"bm25"` is a failed search, so restore the embedding service and search again (`/lit-search`)
- NEVER paraphrase equations — copy exact notation and cite page/section

## In articles (pkgdown)

An article's citations follow `writing.md`, "Name, link and cite the software": a `.bib` written by
script from the Zotero group library and the packages' own `citation()`, pandoc author-year
citations, and a `::: {#refs}` list. Every literature reference an article cites is in the group
library first.

## Our own reports

A New Graph report is cited from its own repository's `CITATION.cff`, the one record every
citation of it is rendered from.

- **The record:** the top level carries `title`, `authors`, `date-released`, `url` (the published
  site, `https://www.newgraphenvironment.com/<repo>/`) and `repository-code`. `preferred-citation`
  repeats them with `type: report`, `institution: {name: New Graph Environment Ltd.}`, `year` and
  `date-published`: CFF allows only `software` or `dataset` as the top-level `type`, and cffr gives
  a `@TechReport` only with `year` and `institution`.
- **The title is the report's public name** (the website's link text), not the cover, which can
  carry grant codes. **The date is that of the build being published:** the template's build
  sets the record's dates on every gitbook render, so they are never typed by hand.
- **The key is the repository name** (`[@<repo>]`): unique, stable, and
  free of the stem collisions Better BibTeX gives a series of same-titled reports.
- **DOI:** each publication of a public report is a GitHub release (`/gh-pr-merge` cuts one for a
  repo whose `DESCRIPTION` carries a version), archived by Zenodo. The concept DOI is written once,
  as `Config/DOI` in the report's `DESCRIPTION`, and the build copies it into the `.cff`. A repo
  Zenodo does not archive yet carries no `doi`.
- **A report cites a package** by `writing.md`, "Name, link and cite the software", **and another
  of our reports** through `references-newgraph.bib`, which the template builds from each cited
  report's public `CITATION.cff` (`params$cite_reports`). Those keys go to rbbt's `ignore =`, so
  Zotero is never asked for them.

# Writing for the Reader
Anything an outside reader sees answers their questions in their order and carries nothing that served only its authors.

*Index only: each rule's heading and first sentence. The full text is soul's `conventions/writing.md`; read it before writing or reviewing code in its area.*

### Headings are the reader's questions, in the order they ask them
Make each heading a question the reader brings, in their order, within any sections a report template fixes; in a data product's article, limits and validation go last.

### Open with the answer
State the finding, with its numbers, in a sentence or two before any method, so a reader who stops there has the right answer.

### Orient the reader in one sentence per place
Place each site by the river it joins and the nearest town with a compass direction, checked against the Freshwater Atlas, on regional maps with keymaps.

### Write each article to stand alone
Describe each method, bar and comparison on its own terms, never by a sibling article, and carry the sentence the reader needs rather than the sibling's figure or paragraph.

### A number says what it is of, in the sentence that carries it
Write a difference of two shares in percentage points, and a transformed value as what it means.

### Each section, bullet and caption reads alone
Restate in a few words what a passage depends on, since a reader arrives from a link.

### Define a term in its own place, before it is used
Give a term the article depends on its own short section before its first use, with its rule, why it exists, and how many cases fall each way.

### Prefer a plain phrase to a term
Name a quantity by what it does for the reader ("the score; lower is better"), and keep a term only if the article reuses it, giving it its own place.

### Species common names in lower case
Write chinook salmon, coho and steelhead in lower case in prose and captions: it is our house style.

### Choose the form that lands with the reader
Pick a sentence, table, figure or map by which tells the reader the story fastest, judged by its effect on the reader, not a preference for prose.

### A sentence beside a table says what it shows, never what it holds
Say the pattern beside a figure or table and leave its values to it: a restated value is read twice, and one the table lacks has no source on the page.

### A caption names every mark the figure draws
When a figure gains a mark, its caption gains a phrase, or the new mark reads as one the caption already names.

### Define, read and cite every statistic you name
At the table that carries a statistic, say what it compares, how to read its values and its source, with a published rating scale where one exists.

### Cut what serves the authors
Remove what the authors needed and the reader does not: parity with superseded products, paths to internal research, and how a decision was reached.

### State a weakness as what the product does, not what the reader should do
Describe each weakness in one sentence about what the product does, with no advice on working around it beyond the product's own rule.

### State each claim by the code's definition
Describe a set the code defines by that definition, never by its best-known member or a proxy, or the sentence and its guard cover the proxy, not the set.

### State the version a claim holds from, and link code at its tag
State the version a claim about software holds from ("since link 0.81.0") and the build a result came from, and link code at a release tag, not `main`.

### Check that each guard covers the set its sentence names
Guard each claim over the whole set its sentence names, at the precision written, and re-read the guard whenever the sentence moves or is reworded.

### When explaining a decision, list every check and the way it points
Count the checks from the data, not the conclusion, give each its direction, and call a choice the evidence did not make a decision.

### Name, link and cite the software
Cite each package inline at first mention, ours included, data to its publisher and each claim to its page, from one `.bib` of Zotero entries and `citation()`.

### Measure the simplification
Report word and line counts before and after a rewrite, against the forecast, and name what set the floor.

### Lead with what the product does and why it matters
Open every public piece with what the product does for the reader and why it matters, before anything about how it was made.

### Write shared work as one team, and fence nothing off
Where work is shared outside the organisation, write "we" as everyone doing it, say who does what once, and state needs and offers without assigning any part of the work.

### Let visuals carry the story where they land better
Put the story in a map, figure or table when the reader takes it in faster than from prose, and keep the prose to what the visual cannot say.

### Show one case before the statistic that counts cases
Show an effect in one case, a figure or worked example, before the table counting how often it happens, and say in its lead-in why the count matters.

### Review a rendered article where the reader will read it
Offer the rendered page in a form that opens on a phone, before the merge, without being asked.

### Cut any number or caveat that does not change what the reader understands
Drop a number, a precision or a caveat that leaves the reader's understanding where it was: detail the reader does not need walls them off.
