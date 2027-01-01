# Changelog

## knowledge (development version)

- The baselines register holds bull trout rearing’s gradient at 13.49 %,
  where `link`’s `default` has had it since 0.128.0, in place of the 15
  % we proposed
  ([\#571](https://github.com/NewGraphEnvironment/knowledge/issues/571)).
  It rests on professional judgement from field experience with bull
  trout in British Columbia, taken with `link`’s check against fish
  records, and the register gains a standing for that, `judgement`.
  `link` had first read the figure off bull trout and Dolly Varden
  records, which include catches from visits the tuning scores. The
  literature it cites reads both ways and stays. From 13.49 % the tuning
  would keep its published flow floor; the bull trout rearing page and
  research notes say what was adopted. No published definition, km or
  grade changes.

## knowledge 0.24.7

- The published `fresh-bc` files are read and linked at their new
  address, `https://fresh-bc.data.a11s.one/`, with the same paths and
  bytes
  ([\#568](https://github.com/NewGraphEnvironment/knowledge/issues/568)):
  the NuSEDS reader, the links in the README, the notice and the FDIS
  provenance note (whose published copy is updated with the next FDIS
  publication), the methodology article’s flow figure, and the FDIS
  extract in three articles’ reference lists. The old S3 address keeps
  working, and `s3://` paths are unchanged.

## knowledge 0.24.6

- `research/modelled_discharge.md` is re-read against wet 0.17.3 and its
  published build of 2026-12-27, link 0.127.0 and fwapg, and now opens
  with which modelled flow to use: wet’s published flow per stream
  segment, how good it is, and where it is another part of the river’s
  ([\#554](https://github.com/NewGraphEnvironment/knowledge/issues/554)).
  No habitat definition, grade or code changes.

## knowledge 0.24.5

- `research/large_rivers.md` now says where young westslope cutthroat
  and bull trout are caught on the large rivers the review map draws
  ([\#564](https://github.com/NewGraphEnvironment/knowledge/issues/564)).
  Cutthroat were caught on 9 of the 28 electrofishing visits counted on
  the Elk River where it carries 45 to 55 m³/s, 5 of the 9 in the pond
  above Elko Dam and 4 at three places on the open river, and nearly all
  the fish measured were young. That contradicts, on one river, the 40
  m³/s mean annual discharge at which `link` stops cutthroat rearing
  outside the review map; other rivers that size hardly test it. Bull
  trout have no upper limit: fish in their first year were caught on the
  Elk where it carries 32 to 45 m³/s and a few of 70 to 132 mm on the
  Pine, while reports put most of their young in smaller streams.
  `data/large_river_use.csv` gains both species, and its rows for
  chinook, coho and steelhead are unchanged. No published definition or
  grade changes.

## knowledge 0.24.4

- The outcomes and methodology articles now say what six watershed
  groups show about westslope cutthroat trout rearing, and what they
  leave open, where they had said the choice was not to be trusted
  ([\#557](https://github.com/NewGraphEnvironment/knowledge/issues/557)).
  Crews caught cutthroat on 109 of the 317 visits the tuning scores on
  segments steeper than `link`’s 8.49 % limit, in all six groups; a new
  table gives the catch by slope. The records do not show where the
  limit belongs: the definitions that score alike have limits of 4 % and
  of 13 to 30 %, and the tuned 25 % and `link`’s 20 % barrier slope are
  parted by three visits. The section adds
  [\#131](https://github.com/NewGraphEnvironment/knowledge/issues/131)’s
  check with visits above natural barriers let in, keeps the four checks
  that point against the choice, and calls the ten-group floor a working
  cutoff. No published definition, km or grade changes.

## knowledge 0.24.3

- The starting values for bull trout rearing are read against five more
  sources
  ([\#547](https://github.com/NewGraphEnvironment/knowledge/issues/547)),
  and none of them moves. The channel width and mean annual discharge
  values stay placeholders. On gradient the studies still split: at 56
  tributary sites in British Columbia, picked as good bull trout
  habitat, bull trout followed temperature and not gradient or width
  (Parkinson and Haas 1996), while in Alberta’s Kakwa River they were
  found less often on steeper reaches (Ripley et al. 2005). The 15 %
  limit we propose to `link` was still in use by its authors in 2022, on
  the same stream network, so it gains no second source. The evidence
  table has 14 more rows.

## knowledge 0.24.2

- The upper Bulkley low-flow flag is rerun on `wet`’s flow of
  2026-12-27, which gives a segment measured further down its river its
  own water balance flow
  ([\#541](https://github.com/NewGraphEnvironment/knowledge/issues/541)).
  On the water balance as published, no segment changes class. On the
  balance scaled to the Bulkley near Houston gauge, two segments (0.9
  km) are now under the 1 m³/s migration need in a normal September,
  where they were under it only in a typical one. The routed flow
  results and the gauge table are unchanged.
  `research/segment_low_flow.md` has the new table.

## knowledge 0.24.1

- The review map’s grades cover a fifth watershed group, the Elk River
  ([\#301](https://github.com/NewGraphEnvironment/knowledge/issues/301)),
  where `link` models westslope cutthroat. Bull trout is graded there,
  4,308 km for rearing and 3,221 km for spawning, and no species, stage
  and group moves by more than 0.016 in its mean grade from the
  published ones. All 902,391 rows of the first four groups are
  unchanged. `link` draws the published westslope cutthroat rearing rule
  there so it can be looked at beside its `default`: it rests on six
  groups, too few to call tuned, and its grades stay withheld, because
  its curve predicts no better than no rule does.
  `scripts/0326-review-grade.R` now takes such a rule where `link` draws
  it whole, and a group where a species reaches nothing (grayling in the
  Elk River). `research/review_grades.md` has the new tables. No
  published definition or grade changes.

## knowledge 0.24.0

- The tuning can now be run on the visits `link`‘s access lets in
  ([\#131](https://github.com/NewGraphEnvironment/knowledge/issues/131)).
  Today it leaves out electrofishing visits above a falls or a steep
  reach, though `link` opens such water where fish records or confirmed
  habitat lie above it and applies the habitat definition there.
  [`knw_link_lifts()`](https://newgraphenvironment.github.io/knowledge/reference/knw_link_lifts.md)
  reads what each opened barrier rests on,
  [`knw_access_gate()`](https://newgraphenvironment.github.io/knowledge/reference/knw_access_gate.md)
  lets a visit above such a barrier in only where the barrier would
  still be open without its own survey’s records, so its own catch never
  decides whether it counts, and
  [`knw_tune_run()`](https://newgraphenvironment.github.io/knowledge/reference/knw_tune_run.md)
  takes the result as `gate`. No published run uses it, and no published
  definition, km or grade changes. On the published build it takes the
  westslope cutthroat catches the tuning can use from 577 to 1,121 and
  the watershed groups that can score a definition from 6 to 13; the
  published cutthroat definition stays among the close calls, and the
  records still do not settle how steep cutthroat rearing water can be.
  `research/access_gate.md` has each tuned species’ counts and the four
  cutthroat readings.

## knowledge 0.23.7

- `research/large_rivers.md` says what fish records show for chinook,
  coho and steelhead rearing on rivers above the upper flow limits
  `link`’s tuned build held them to until 0.120.0 (100, 40 and 60 m³/s
  mean annual discharge), which came from one published table
  ([\#549](https://github.com/NewGraphEnvironment/knowledge/issues/549)).
  Chinook were caught above their limit on 61 of 172 electrofishing
  visits to unregulated rivers and coho on 95 of 224, on 9 and 15
  rivers, every fish measured under 125 mm long, so the records support
  having cleared both limits; no comparison with smaller rivers of the
  same watershed groups shows clearly less use. Steelhead were caught on
  none of 177 such visits, which does not settle it: only one of the 13
  watershed groups those visits lie in caught steelhead at any river
  size. Two reports describe young steelhead rearing in the main stems
  of the Bulkley and Morice. The visits sample river margins, not the
  whole channel. No published definition, km or grade changes.

## knowledge 0.23.6

- The review map’s grades are made again on `link`’s rebuilt tuned build
  of the Morice, Bulkley, Pine and Seton
  ([\#301](https://github.com/NewGraphEnvironment/knowledge/issues/301)),
  and every one of the 902,391 rows equals the first set’s. `link` no
  longer stops chinook, coho and steelhead rearing at an upper flow of
  100, 40 and 60 m³/s, limits no fish record set, so it now draws the
  published rule in full for all three, as it did for bull trout
  rearing. The rearing drawn over the four groups rises from 3,465 to
  3,720 km for chinook, 4,370 to 4,735 km for coho and 3,646 to 4,008 km
  for steelhead, on the Bulkley, Morice, Fraser and Bridge rivers.
  `research/review_grades.md` has the new tables and what the lines on a
  large river do not say. No published definition or grade changes.

## knowledge 0.23.5

- The tuning’s starting values for bull trout rearing are read against
  the literature and recorded with what each rests on
  ([\#544](https://github.com/NewGraphEnvironment/knowledge/issues/544)).
  We propose that `link` keep streams to 15 % gradient in place of 10.49
  %, for which `link` records no source: bull trout were found between
  10 and 16 % in three places, though two papers read Idaho’s as rare or
  absent above 10 % and a curve from the Northwest Territories nears
  zero there; its 1.5 m width and 0.021 m³/s mean annual discharge stay
  as placeholders: the limits sources give for width are of the wetted
  stream in summer, not the channel `link` measures, and none gives a
  mean annual discharge. From the new start the tuning would pick 0.15
  m³/s and 15 % where it now picks 0.35 m³/s and 10.49 %. The published
  definition does not change; it is picked again at the next full
  retune. The evidence table gains 22 rows, from three newly filed
  papers and six sources already held (`research/habitat_literature.md`,
  “Bull trout rearing’s baselines”).

## knowledge 0.23.4

- [`knw_compare_rules()`](https://newgraphenvironment.github.io/knowledge/reference/knw_compare_rules.md)
  calls
  [`fresh::frs_near_river_specs()`](https://newgraphenvironment.github.io/fresh/reference/frs_near_river_specs.html)
  and
  [`fresh::frs_habitat_connect()`](https://newgraphenvironment.github.io/fresh/reference/frs_habitat_connect.html)
  in place of two internals of fresh, so a fresh release cannot remove
  them unannounced, and needs fresh 0.62.0 or later: it stops on an
  older one by version
  ([\#531](https://github.com/NewGraphEnvironment/knowledge/issues/531)).
  fresh 0.67.0 breaks link 0.56.0 to 0.115.0, so a library holding one
  of those takes fresh 0.62.0 to 0.66.0. No published definition, km or
  grade changes.

## knowledge 0.23.3

- The review map’s first grades are made
  ([\#302](https://github.com/NewGraphEnvironment/knowledge/issues/302)):
  `link`’s tuned build of the Morice, Bulkley, Pine and Seton, graded
  with the published curves for bull trout rearing and spawning and for
  chinook, grayling and steelhead rearing (58,816 km, a stream counted
  once for each). No species, stage and group moves by more than 0.016
  in its mean grade from the published ones. The set is at a private
  address, for `link`’s map layers to read. `research/review_grades.md`
  has the tables, what `link` draws of each rule, and the limits. No
  published definition or grade changes.

## knowledge 0.23.2

- The central Zotero library’s look-alike records are all settled
  ([\#529](https://github.com/NewGraphEnvironment/knowledge/issues/529):
  [\#521](https://github.com/NewGraphEnvironment/knowledge/issues/521),
  [\#482](https://github.com/NewGraphEnvironment/knowledge/issues/482)).
  69 more duplicate records are merged into the 65 kept, so of the 106
  groups found, 84 are one record, 7 were different works, and 15 stay
  double, 13 because our documents cite two of their keys and 2 because
  their EcoCat report ids differ. No citation key changed. Ten kept
  records had a wrong or missing field put right, such as an author, a
  DOI, the pages or the kind of record, and the unnamed lake inventory
  titled as the Whittier Creek report has its own title. The
  planning-method article cites the provincial inventory standard under
  the key our reports use, and the coho notes cite Swales and
  Levings (1989) under theirs. `data-raw/zotero_duplicate_groups.py` now
  covers every group, not only those a search store reads.
  `research/zotero_libraries.md` has the detail.

## knowledge 0.23.1

- `data-raw/segment_low_flow_flag.R` reads wet’s new `area_source`
  column to tell which upper Bulkley segments take their upstream area
  from the Freshwater Atlas main-flow tree, where it used to query the
  tree itself, and needs wet 0.15.0
  ([\#527](https://github.com/NewGraphEnvironment/knowledge/issues/527)).
  `wet` now gives those segments their own area: 24 of the reach’s 295,
  7.66 km, five of them in another size class (2.58 km). No km changes
  low-flow class, and the gauge and reach tables are unchanged, byte for
  byte. `research/segment_low_flow.md` says what this leaves: the
  balance’s flow on those segments still stands on the area at the
  outlet of their watershed polygon, further down the river.
- The workflows name each GitHub action by its commit, and a pre-commit
  hook runs gitleaks on staged changes
  ([\#536](https://github.com/NewGraphEnvironment/knowledge/issues/536)).
  No change to the package’s code.

## knowledge 0.23.0

- Grades can be made for a few watershed groups on the published scale
  ([\#302](https://github.com/NewGraphEnvironment/knowledge/issues/302)).
  [`knw_grade()`](https://newgraphenvironment.github.io/knowledge/reference/knw_grade.md)
  and
  [`knw_grade_species()`](https://newgraphenvironment.github.io/knowledge/reference/knw_grade_species.md)
  take a `reference`, the expected-use rate that reads as 1, and
  `data/tune/grade_reference.csv` holds the published one for each of
  the five keys with grades: a group graded on its own would otherwise
  set its own top. `scripts/0326-review-grade.R` uses them to grade
  `link`’s tuned build of the Morice, Bulkley, Pine and Seton for the
  review map, and says for each species and stage how much of its
  published rule `link` draws. No published definition or grade changes.
  [`knw_publish()`](https://newgraphenvironment.github.io/knowledge/reference/knw_publish.md)
  can declare a true-or-false column.

## knowledge 0.22.1

- The upper Fraser coho records now carry a rule for which watershed
  groups `link` models coho in
  ([\#506](https://github.com/NewGraphEnvironment/knowledge/issues/506)).
  A group comes in on surveys in two or more years, or on one survey
  confirmed by a photo, a genetic or an eDNA sample, and a group already
  in stays. By it the Nazko is to come in, the Francois Lake group stays
  out, and the Bowron and Willow stay in with no survey behind them. The
  rule covers upper Fraser coho only, and the change itself is proposed
  to `link`. `research/coho_upper_fraser.md` has the detail.

## knowledge 0.22.0

- The FDIS load counts a haul once where a crew typed it in once per
  species
  ([\#512](https://github.com/NewGraphEnvironment/knowledge/issues/512):
  [\#499](https://github.com/NewGraphEnvironment/knowledge/issues/499),
  [\#277](https://github.com/NewGraphEnvironment/knowledge/issues/277)).
  Those rows repeat the haul’s fishing time and area, so a visit’s
  effort was summed several times and its rows read as repeat passes.
  `data/fdis_split_hauls.csv` lists the 152 groups of rows that look
  that way, each read as one haul, repeat passes or unsure, and
  [`knw_fdis_hauls()`](https://newgraphenvironment.github.io/knowledge/reference/knw_fdis_hauls.md)
  joins the 95 read as one haul: 82 visits lose 147,341 s of fishing
  time in all. A fish recorded only as a species group now blocks the
  absence of more species: an unidentified fish (`SP`, `AF`) every fish
  species, an unidentified trout or char brook trout too, an
  unidentified whitefish mountain whitefish, and a char given as a
  hybrid, as either of two species or with no species, Dolly Varden. The
  tuned species’ rows do not change. `0230` can rebuild its tables on
  the published placement with no database (`PLACE=KEEP`), and load the
  rows as before (`HAULS=recorded`). The published habitat definitions
  and `knowledge/fdis/v3` are unchanged: they take the correction at the
  next retune.

## knowledge 0.21.6

- `data-raw/segment_low_flow_flag.R` reads and checks wet’s published
  trees through the functions wet 0.14.0 exports, and refuses an older
  wet
  ([\#509](https://github.com/NewGraphEnvironment/knowledge/issues/509)).
  Its log now counts the upper Bulkley segments whose upstream area wet
  reads further down the river: 24 of 295, 7.66 km, five of them in
  another size class at the main-flow tree’s area, which moves 0 km
  between low-flow classes. The gauge and reach tables are unchanged,
  byte for byte; the run record names the new commit and wet.
  `research/segment_low_flow.md` says what this leaves unmeasured: the
  balance’s flow on those segments.

## knowledge 0.21.5

- The central Zotero library holds one record for each of 23 works it
  held two or three times, and the record of the Missinka River fish
  inventory holds that report instead of a lake inventory from the same
  project
  ([\#477](https://github.com/NewGraphEnvironment/knowledge/issues/477),
  [\#482](https://github.com/NewGraphEnvironment/knowledge/issues/482)).
  No citation key changed. `data/zotero_duplicate_groups.csv` gives the
  verdict on each of the 39 groups of look-alike records a search store
  reads, and `data-raw/zotero_duplicate_groups.py` lists them; the other
  67 groups are
  [\#521](https://github.com/NewGraphEnvironment/knowledge/issues/521).
- `0270` finds linked Zotero files through the profile Zotero marks as
  default, where it took the first profile in the folder
  ([\#484](https://github.com/NewGraphEnvironment/knowledge/issues/484)).

## knowledge 0.21.4

- The outcomes article’s table of tuned definitions and the methodology
  article’s table of close calls print each habitat definition in a
  short form, such as “≥ 0.35 m³/s, ≤ 10.5 %”, with a paragraph under
  the table saying how to read it
  ([\#500](https://github.com/NewGraphEnvironment/knowledge/issues/500)).
  A definition used to run to many short lines: on a desktop page the
  outcomes table’s rows now stand 509 px tall where they stood 821 px.
  The methodology article’s table of settings can be filtered by any
  column and downloaded. All three are built with
  [`chef`](https://github.com/NewGraphEnvironment/chef), now a suggested
  package.

## knowledge 0.21.3

- The evidence gate, `scripts/0280-literature-verify.R`, says why it
  could not read a PDF
  ([\#510](https://github.com/NewGraphEnvironment/knowledge/issues/510):
  [\#486](https://github.com/NewGraphEnvironment/knowledge/issues/486),
  [\#498](https://github.com/NewGraphEnvironment/knowledge/issues/498),
  [\#492](https://github.com/NewGraphEnvironment/knowledge/issues/492),
  [\#493](https://github.com/NewGraphEnvironment/knowledge/issues/493),
  [\#487](https://github.com/NewGraphEnvironment/knowledge/issues/487)).
  A quote found in none of an item’s current files now fails as
  `pdf_out_of_date`, `pdf_not_downloaded` or `pdf_not_on_disk` where
  Zotero holds a file this machine does not, and “zero” in a quote
  counts as 0. The tests that read a PDF run in CI. Three rows quote
  Brett 1952’s own lethal temperatures (data rows 1308 to 1310): 25.1 °C
  at most for young chinook, and at least 6.4 °C for young coho taken
  from 23 °C water, or 0.2 °C from 5 °C water, which fills the coho
  rearing lower limit. Notes on the rows that relay Brett and Konecki et
  al. 1995 say what the originals give, and four values credited to
  Brett are not in his paper. `research/coho_spawning.md` gives the Big
  Qualicum run dates from Fraser et al. 1983. `data-raw/public_sweep.py`
  and `CLAUDE.md` say what each mode of the sweep reads and how long it
  takes.

## knowledge 0.21.2

- The fish records are published as `knowledge/fdis/v3`
  ([\#219](https://github.com/NewGraphEnvironment/knowledge/issues/219)),
  the evidence the published habitat tuning was graded on, which the
  already-public thresholds name as their evidence. Its 16 tables carry
  a manifest and a provenance receipt, and each table’s rows match the
  earlier local write. Beside the visit tables, the set carries the
  electrofishing passes and the counts by age code. `v2` stays as
  published for the scripts frozen on it. The bucket’s FDIS README gains
  v3’s paragraph.

## knowledge 0.21.1

- The tuning’s parallel workers score with the code the run was started
  from, not with the installed package’s
  ([\#496](https://github.com/NewGraphEnvironment/knowledge/issues/496)).
  A change to the scorer’s two helper functions, tried from a checkout
  with more than one worker, was scored without it and nothing said so.
  No published number changes: at every commit holding both, the rules a
  run scored in its main process and again on its workers agree exactly
  (`data-raw/tune_worker_history_check.R`).

## knowledge 0.21.0

- `scripts/0280-literature-verify.R` checks the research files’ quotes
  alone with `ONLY=research`
  ([\#465](https://github.com/NewGraphEnvironment/knowledge/issues/465):
  [\#444](https://github.com/NewGraphEnvironment/knowledge/issues/444),
  [\#442](https://github.com/NewGraphEnvironment/knowledge/issues/442)),
  in seconds where a full run takes minutes. It reads the tables and
  resolves citation keys as a full run does, skips every other check,
  writes only the research log, and refuses with no `LOG` or with
  `QUOTED` set but empty; it replaces the stub-table recipe. Data row
  1027’s note now gives the coefficient of variation its page prints, 3
  to 6 %, where it read 36 %. Four coho works join the group library’s
  `species/coho`: Fraser, Perry and Lightly 1983, Brett 1952 and Pess et
  al. 2002 with their PDFs, which also join the `coho` and
  `habitat_modelling` stores, and Konecki et al. 1995 as its abstract.
  Fraser et al.’s Big Qualicum total of 1,036 degree-days is data row
  1307: it runs to the median date of fry migration past a counting
  site, not to emergence as Sandercock 1991 relays it, so it fills no
  to-emergence cell. The coho research files say so, cite McMahon’s
  rearing-flow row 1036, and say what each new work is.

## knowledge 0.20.6

- The tuning’s scorer drops a log fished area that takes one value
  within every watershed group, whatever those values are
  ([\#474](https://github.com/NewGraphEnvironment/knowledge/issues/474)).
  It took a term as constant only when removing the group averages left
  exactly zero, which rounding prevents for most values, so such a log
  area stayed in the fit with an arbitrary coefficient, and the check
  that stops a fold the prior cannot cover
  ([\#203](https://github.com/NewGraphEnvironment/knowledge/issues/203))
  did not see it. The scorer now compares what is left with the term’s
  size before. No published score or pick changes: no fold of the
  published run holds such a log area.

## knowledge 0.20.5

- The upper Fraser coho records hold our own 2025 eDNA, and the records
  behind three groups outside `link`’s coho range are read against their
  sources
  ([\#289](https://github.com/NewGraphEnvironment/knowledge/issues/289)).
  None of the 21 samples detected coho, and only two had a passed
  control, so the rest are called untested rather than negative. The
  1976 Ocock Lake record is now doubtful, because its own report lists
  no coho. `research/coho_upper_fraser.md` has the detail; the range
  itself is not changed.
- Our published NuSEDS records are compared with the Pacific Salmon
  Foundation’s cleaned version
  ([\#285](https://github.com/NewGraphEnvironment/knowledge/issues/285)).
  The Foundation changed no count in DFO’s own fields, and most of what
  it leaves out never had a number. `data/nuseds_psf_changes.csv` lists
  the 4,698 records it removed, moved or changed, each with the reason
  from its code, and 1,223 that differ for no stated reason, and
  `data/cu_du_decoder.csv` joins a conservation unit to a designatable
  unit. `research/nuseds_psf.md` is the write-up.

## knowledge 0.20.4

- The outcomes article says which half of a failing check failed, and
  gives westslope cutthroat trout rearing a cited life-history sentence
  ([\#455](https://github.com/NewGraphEnvironment/knowledge/issues/455),
  move 60 of
  [\#466](https://github.com/NewGraphEnvironment/knowledge/issues/466)).
  The helper behind it and `research/tuning/README.md`’s table,
  `.knw_report_outcomes()`, carries each tuned key’s checks, bar those
  only reported, with their values, limits and directions, so the
  article reads that bull trout rearing’s catch rate is higher inside
  the tuned habitat but higher outside it too, and grayling’s and
  westslope cutthroat trout’s lower outside but lower inside too. Two
  evidence rows (1305, 1306) quote Cope 2007’s upper Kootenay summary,
  which judges gentle reaches of 0 to 2 % to be the commonest stream
  type where young westslope cutthroat and bull trout rear, and 2 to 4 %
  reaches ideal for their juveniles.
- `data-raw/vignette_bib.R` no longer changes the Bayesian-practice
  article’s bibliography on every run
  ([\#454](https://github.com/NewGraphEnvironment/knowledge/issues/454)):
  the article’s `link` entry now gives 0.78.1, the version the tuning
  ran on, as the other articles do, and two runs leave every
  bibliography byte-identical.

## knowledge 0.20.3

- A commit that changes no row no longer puts the workbook parser’s site
  GeoPackages out of step with a rerun
  ([\#449](https://github.com/NewGraphEnvironment/knowledge/issues/449)).
  `0220` dated each one’s `gpkg_contents.last_change` from the last
  commit touching the script, its inputs or any file under `R/`, so such
  a commit left the committed files a date field apart from a rerun. It
  now writes one fixed date, the one the committed files already carry,
  so no stored file changes; the date no longer says which code built a
  file. `0225` is unchanged.

## knowledge 0.20.2

- The baselines register names `link` 0.107.0 on its three rows that
  still read `proposed`
  ([\#462](https://github.com/NewGraphEnvironment/knowledge/issues/462)):
  grayling rearing to 5.49 % and spawning from 3 m, and chinook rearing
  from a mean annual discharge of 0.5 m³/s, which `link`’s `default` has
  held since that release. `tests/testthat/test-baselines-register.R`
  now holds them to `link`’s `default` at that tag. The chinook rearing
  page (`research/tuning/chinook_rearing.md`) says `link` holds the
  floor and still sizes rearing by width, and the research files that
  called the three values proposed or gave the earlier values as
  `link`’s say so too, bar `research/chinook_stream_size.md`, which
  another change rewrites; the retune results stay as dated records.

## knowledge 0.20.1

- The evidence gate reads a number range or a minus sign broken across a
  line as the page prints it
  ([\#489](https://github.com/NewGraphEnvironment/knowledge/issues/489):
  [\#475](https://github.com/NewGraphEnvironment/knowledge/issues/475),
  [\#471](https://github.com/NewGraphEnvironment/knowledge/issues/471),
  [\#459](https://github.com/NewGraphEnvironment/knowledge/issues/459)).
  `pdftotext` drops a hyphen that ends a line, so a page printing “3-”
  and, on the next line, “6%” read as “36%”: a quote with the joined
  number passed `scripts/0280-literature-verify.R` and one with the
  range failed. The gate now puts the hyphen back where a number starts
  the next line. Data row 937 of `data/literature_evidence.csv` now
  reads “10 - 12.5 cm/s”, as its page does, its values unchanged. The
  gate also refuses an abstract-only row whose paper is still to
  download on the machine, and checks the seven passages
  `research/thermal_requirements.md` quotes on every run.

## knowledge 0.20.0

- A new article, [How the fish passage priorities in past reports are
  mapped](https://newgraphenvironment.github.io/knowledge/articles/planning-method.html),
  describes how the high and moderate priorities in past fish passage
  reports become the points of `data/rag_priorities.gpkg`, so that
  reports can port it as a methods section
  ([\#1](https://github.com/NewGraphEnvironment/knowledge/issues/1)). It
  counts what became of every row read from the reports, how each point
  was placed, and how far a matched crossing lies from the position its
  report printed: 6 of the 165 priority rows that can be checked sit on
  another crossing of the same number, 76 to 249 km away, and 155
  positions that state zone 9 in a form the reader does not take are
  read as zone 10, 94 of which sit on the map far from their site. Its
  counts are `inst/vignette-data/planning_method.rds`, written by
  `data-raw/vignette_planning.R` with no database and held to its two
  sources and the scripts it runs by
  `tests/testthat/test-vignette-planning.R`. The Articles menu gains a
  “Past reports” section, and the navbar test takes a section of one
  article. The 2014 fish passage prioritizing protocol, which the
  article cites, now carries its PDF in the group library.

## knowledge 0.19.0

- The upper Bulkley is held to its 1 m³/s September migration need
  ([\#448](https://github.com/NewGraphEnvironment/knowledge/issues/448),
  the segment piece of
  [\#227](https://github.com/NewGraphEnvironment/knowledge/issues/227)).
  `data-raw/segment_low_flow_flag.R` reads how often September’s mean
  flow runs under 1 m³/s at the Bulkley near Houston (08EE003; 20 of its
  45 Septembers, and 7 of the 13 from 1986 to 1998, the count Gottesfeld
  & Rabnett give), and classes each segment of the Bulkley mainstem
  above the Morice with a modelled flow (all but 2 of its 295) as under
  it in a normal, a typical or only a dry September, or clear, on both
  of wet’s flows as published and scaled to the gauge. Routed flow as
  published puts 74 of the reach’s 117 km under it in a normal September
  and reads 1.6 times the gauge there. The dry year comes from the
  gauge, not from basin size: among the BULK box’s gauges of 1,000 km²
  and more, lake outlets left out, a dry September keeps 25 to 77 % of
  normal, and 08EE003 is the lowest. The script stops unless it
  reproduces the window-mean figures (counts, normal, median and dry
  year) of the published chinook spawning rows of BULK’s 31 gauges in
  `data/window_low_flow_gauges.csv` on the same HYDAT release.
  `research/segment_low_flow.md` is the write-up, and its quotes join
  `0280`’s checked list. The other segments still carry only normal
  window flows; carrying a dry year to them is wet’s donor method.

## knowledge 0.18.1

- A store build or update reads its PDFs with the checked reader even
  when the command does not ask for it
  ([\#447](https://github.com/NewGraphEnvironment/knowledge/issues/447)).
  `scripts/0150-store.R` sets `UV_CONSTRAINT` to
  `scripts/uv_constraints.txt` where the caller has not, and says so:
  without it `ragnar` takes the newest `markitdown`, which from 0.1.6
  runs the words of two-column pages together, and nothing reports it. A
  value the caller set is left as it is, and the output says where no
  local file of it has a `markitdown` line. It stops before reading
  anything where an entry of it, `http(s)` URLs aside, is not a file at
  that path (no `~`, no `file:` URL), or, with it unset, where the
  checkout’s path holds a space and so cannot be named in it. A build
  that calls `cred` another way still needs the variable.

## knowledge 0.18.0

- The comparison runs on current fresh again
  ([\#355](https://github.com/NewGraphEnvironment/knowledge/issues/355),
  move 8 of
  [\#177](https://github.com/NewGraphEnvironment/knowledge/issues/177)).
  From fresh 0.54.0 `frs_habitat_predicates()` refuses a near-river
  table without `near_river_lfid`, so
  [`knw_compare_rules()`](https://newgraphenvironment.github.io/knowledge/reference/knw_compare_rules.md),
  and with it `0330`, stopped on chinook before comparing anything. The
  predicates now compile in one helper that passes it, the bin worker
  stops unless the walk’s table and its scratch copy of the streams both
  carry `linear_feature_id`, and `fresh` is suggested at 0.54.0 or
  later. `data-raw/compare_fresh_check.R` runs chinook rearing on two
  groups in one bin on fresh 0.61.2: both groups’ `default` and tuned km
  equal the published comparison’s, which ran on fresh 0.53.0.
- Three fixes to the tuning’s code, which reach the published tables at
  the next retune and promotion
  ([\#203](https://github.com/NewGraphEnvironment/knowledge/issues/203)).
  The curve reads a held-out visit whose data set or era no training
  fold holds at the zero contrast, as the scorer does, where it took the
  training folds’ commonest level, and counts those visits
  ([`knw_tune_curve()`](https://newgraphenvironment.github.io/knowledge/reference/knw_tune_curve.html)’s
  `unseen_level_visits`, written to the tuning summary as
  `curve_unseen_level_visits`). Under the prior, a fold the fit that
  absorbs the groups would hand to the dense fit, which takes no prior,
  now stops with the fold and the column named rather than being scored
  by another model. And the check called nested selection is nested:
  each fold’s rule is picked on the other four folds alone, every rule
  rescored there on fits trained without the fold, where before the pick
  read scores from fits trained on it. The score cache records the
  change, so a cache scored before it is rescored.
  `data-raw/tune_score_nested_check.R` measures what nesting costs on
  the seven fitted keys. Until the next chinook rearing promotion,
  `data-raw/parameter_sets_score.R` and
  `data-raw/chinook_window_tune.R`, whose controls hold a rescore to the
  published nested check, refuse and say why.
- The readers of a grade table hold it to the edge types its curve was
  fitted on
  ([\#72](https://github.com/NewGraphEnvironment/knowledge/issues/72)).
  `0330`, `0325` and `data-raw/vignette_chinook.R` checked the literal
  `ref_population = "stream_branch"`, which names the population and
  passes a grade whose reference rate was taken over other edge types;
  they now compare the table’s recorded `ref_edge` with the curve’s own.
  `0325 ONLY=thresholds`, which may run with no curve on disk, holds the
  records to each other and says so. `0322` is
  [\#67](https://github.com/NewGraphEnvironment/knowledge/issues/67)’s
  record and keeps its gate.
- A key that returns from `not_modelled`, as rainbow trout will once a
  `link` build models it again, is promoted with the run that fits it:
  its fitted files replace the retired summary and curve record, and its
  rows join the combined comparison
  ([\#148](https://github.com/NewGraphEnvironment/knowledge/issues/148),
  tested both ways).
- The near-a-river exception’s evidence is measured on every fitted key
  ([\#63](https://github.com/NewGraphEnvironment/knowledge/issues/63)).
  The tuning summary gains `exception_gap` and `exception_gap_se`, how
  far the best rule with no exception sits behind the best rule and that
  difference’s standard error, and
  [`knw_tune_curve()`](https://newgraphenvironment.github.io/knowledge/reference/knw_tune_curve.html)
  gains `dist`, to fit size alone on the same folds.
  `data-raw/exception_evidence_check.R` reads both on the published run
  into `data/tune/exception/`, and `research/exception_evidence.md`
  states the tie-break and the evidence beside it.

## knowledge 0.17.1

- `fraser`’s scanned reports are searchable
  ([\#437](https://github.com/NewGraphEnvironment/knowledge/issues/437),
  move 53 of
  [\#452](https://github.com/NewGraphEnvironment/knowledge/issues/452)):
  67 PDFs with no text layer were OCRed and replaced in the group
  library, and the store is updated and pushed with 322 documents (was
  255), every item record `ok`. They add 62 items no search of `fraser`
  reached, and `data/zotero_key_map.csv` and `data/corpus_tags.csv` gain
  their rows. Ten were OCRed without `--deskew`, with which each came
  out at 2 to 12 times the size (1,027 MB against 106 MB in all). One
  vector map (`GRMM2EGV`) gets no text and stays out.
- A store build or update stops on a PDF whose file has not downloaded
  ([\#440](https://github.com/NewGraphEnvironment/knowledge/issues/440),
  move 53 of
  [\#452](https://github.com/NewGraphEnvironment/knowledge/issues/452)).
  `scripts/0150-store.R` names every build-list PDF whose current file
  is not on the machine before cred reads any (`R/zot_check_files.R`). A
  stub left by a failed upload is named and passed,
  `ALLOW_MISSING_FILES=TRUE` passes the rest, and `ZOTERO_DIR` reads
  another Zotero data directory. Zotero writes an attachment’s hash only
  when the file is downloaded or uploaded, so the stub test reads
  `syncState` too.

## knowledge 0.17.0

- The tuning articles are organised as two hubs and their spokes
  ([\#291](https://github.com/NewGraphEnvironment/knowledge/issues/291),
  move 27 of
  [\#312](https://github.com/NewGraphEnvironment/knowledge/issues/312)).
  A new article, [What the tuning changed in each fish habitat
  definition](https://newgraphenvironment.github.io/knowledge/articles/tuning-outcomes.html),
  is the hub of what the tuning found: one table of the seven tuned
  species and stages against `link`’s definition at 0.78.1, then a short
  section per species on what changed and what weakens it. It reads
  `outcomes`, a new element of `inst/vignette-data/method.rds` built by
  the helper behind `research/tuning/README.md`’s table, so the two
  cannot differ. The methodology article is the hub of the method: it
  answers the questions that have an article of their own in a sentence
  or two and links each, and gains a section on Bayesian practice and a
  Terms section. The Articles menu has two sections, each hub first. The
  stream-splits article gains a table of where each of `link`’s networks
  cuts a stream, names the builds it compared and links `link`’s
  `default_parent` setup
  ([\#315](https://github.com/NewGraphEnvironment/knowledge/issues/315)).
  The settings labels and step texts are rewritten in plain words, and
  the terms the readability passes found are defined in the article that
  uses them
  ([\#299](https://github.com/NewGraphEnvironment/knowledge/issues/299));
  no setting’s value moves, but `inst/method/settings.csv`’s md5 does,
  so later evidence, grade, habitat-grade and threshold receipts carry
  new recipe ids.

## knowledge 0.16.0

- `knowledge/fdis/v3` can be published from the published evidence build
  as the run archive restores it
  ([\#365](https://github.com/NewGraphEnvironment/knowledge/issues/365)).
  The run archive keeps `0310`‘s other two tables,
  `bcfishobs_fdis_match.csv` and `access_check.csv`, in the evidence
  build’s folder outside its MANIFEST (the build keeps its id), held to
  the build’s ledger: the bcfishobs records per species and match class,
  and the link run on `access_check`. Those counts cannot tell builds
  apart, so for the published build, which predates evidence receipts,
  the two tables were taken from the directory where they were written
  0.6 s after its `visits_link`. `0336 EVIDENCE_ONLY=TRUE` adds them to
  a build already archived, under the build a restore of the records
  takes; a stored copy is never overwritten, and a restore of a build
  without them refuses copies in the target. `0299` names an evidence
  build from before receipts by its visit tables’ md5s, as a grade
  receipt does, only where every published grade record names that build
  and its ledger names no receipt. v3’s descriptions name the minimal
  network it is built on, and `0294` and `0296` read the natural-barrier
  column’s schema from the evidence build (the ledger that names the
  link run in its `access_check.csv`; `fresh_default_minimal` for the
  published build) rather than `fresh_default`, `0294` holding the
  database’s schema to that run.

## knowledge 0.15.2

- How low flow gets in each life-stage window is measured at gauges
  ([\#227](https://github.com/NewGraphEnvironment/knowledge/issues/227),
  move 26 of
  [\#310](https://github.com/NewGraphEnvironment/knowledge/issues/310)):
  `data-raw/window_low_flow.R` reads every complete window of
  `data/life_history_timing.csv` at the natural HYDAT gauges in the
  boxes wet pools for BULK, MORR, UFRA and COTR (208 gauges, 189 with
  approved daily flow), and writes each window-year’s mean, 7-day
  minimum and minimum (`data/window_low_flow_gauge_years.csv`) and, per
  gauge and window with 10 normal window-years, the median year and
  (with 20 window-years) the dry year, one in ten, against the 1981–2010
  normal (`data/window_low_flow_gauges.csv`).
  `research/window_low_flow.md` reads them: a dry year keeps 46 to 84 %
  of a window’s normal mean (the median over each box’s gauges), and
  small streams fall much further. Carrying it to segments is
  [\#448](https://github.com/NewGraphEnvironment/knowledge/issues/448).

## knowledge 0.15.1

- Store logs are written sanitized, and the four cred-built stores are
  rebuilt so every check reads `ok`
  ([\#430](https://github.com/NewGraphEnvironment/knowledge/issues/430):
  [\#419](https://github.com/NewGraphEnvironment/knowledge/issues/419),
  [\#420](https://github.com/NewGraphEnvironment/knowledge/issues/420)).
  `scripts/0150-store.R` and `data-raw/store_key_map.R` take
  `LOG=<path>` and write their own log: the home directory as `~`,
  duckdb’s tempdir notice dropped, and no log where a per-user path
  would survive. `coho`, `peace`, `bull_trout_grayling` and
  `habitat_modelling` are rebuilt and pushed, and every
  `0150 ACTION=check` row reads `ok`. Store builds and updates now need
  `UV_CONSTRAINT="$PWD/scripts/uv_constraints.txt"`: `markitdown` 0.1.6
  and later runs the words of two-column pages together
  (`research/pdf_reader.md`).

## knowledge 0.15.0

- Workbook fish seen and not caught are no longer counted as caught, and
  the site GeoPackages reproduce
  ([\#405](https://github.com/NewGraphEnvironment/knowledge/issues/405),
  carrying
  [\#402](https://github.com/NewGraphEnvironment/knowledge/issues/402)
  and
  [\#403](https://github.com/NewGraphEnvironment/knowledge/issues/403)).
  A Fish Data Submission form records fish only seen three ways: a Step
  2 total whose comment says they were seen (site 51767:8’s “Observed 7
  rainbow trout … Not captured or measured”), rows and fish recorded by
  snorkelling or visual observation, and fish a comment names beyond its
  row. The comments are read row by row into `data/fiss_seen_rows.csv`
  (98 rows, from the 104 a word search finds;
  `data-raw/fiss_seen_candidates.R`), never by a rule on their words,
  which miscounts.
  [`knw_fiss_nfc()`](https://newgraphenvironment.github.io/knowledge/reference/knw_fiss_nfc.html)
  gains `seen`: a seen fish is not caught and leaves `total_fish`,
  `fish_seen` marks the site, and a site whose only fish were seen is a
  no-fish site, so `data/nfc.gpkg` gains 18 sites, every one with
  `fish_seen` (`nfc_source` reads “seen”, or “submitted” where a no-fish
  entry was also made). `scripts/0250` keeps seen fish out of
  `data/fiss_evidence.csv` (21 observation rows leave it, none of them
  one the tuning scores, and 58778:3’s grayling reads 1 caught, not 2)
  and keeps them as `n_seen` in `data/fiss_site_species.csv` and the
  bcfishobs class tables. `scripts/0220` now refuses uncommitted changes
  to the code and tracked files it reads and pins each group
  GeoPackage’s date to the last commit touching them, so a rerun on
  unchanged workbooks writes the same bytes. `research/fdis_export.md`
  and `research/grayling_habitat.md` read the workbooks again.

## knowledge 0.14.1

- Coho life history is read in six research files quoted from the `coho`
  store
  ([\#287](https://github.com/NewGraphEnvironment/knowledge/issues/287),
  move 25 of
  [\#309](https://github.com/NewGraphEnvironment/knowledge/issues/309)):
  `research/coho_spawning.md`, `coho_incubation.md`, `coho_rearing.md`,
  `coho_overwintering.md`, `coho_smolts.md` and
  `coho_interior_fraser.md`, BC first, each claim a plain sentence and
  the passage that carries it with its page. `0280` checks their 245
  quotes (`QUOTED`), with the evidence and registry logs unchanged; five
  rounds of a meaning audit read every statement against its page. The
  NuSEDS corrections and our eDNA records
  ([\#285](https://github.com/NewGraphEnvironment/knowledge/issues/285),
  [\#289](https://github.com/NewGraphEnvironment/knowledge/issues/289))
  were left for another move.

## knowledge 0.14.0

- `fraser` is rebuilt through cred from `regions/fraser` and its nine
  extent collections
  ([\#374](https://github.com/NewGraphEnvironment/knowledge/issues/374)),
  so every document carries its Zotero item record and
  `0150 ACTION=check` reads it: 255 documents, 37,829 chunks, every one
  `ok`. `data/zotero_key_map.csv` is now read from that record and gives
  each document its report id and watershed group, the extent
  collections its item sits in (`fraser` for an item in `regions/fraser`
  and none of its extent collections), which `0154` reads;
  `data/corpus_tags.csv` is rewritten from the rebuilt store. Every
  harvest document with text has a rebuilt counterpart: the 25 whose
  report the group library held as another document (an appendix, field
  forms, a lake inventory) or as a scan with no text gained the
  harvest’s PDF from EcoCat first. The 60 items whose harvest documents
  were all textless scans leave the corpus tags until their scans are
  OCRed
  ([\#437](https://github.com/NewGraphEnvironment/knowledge/issues/437)).
  `0152`, `0156` and `0153 --from-store`, which read harvest names, are
  retired, and the harvest store is kept in the bucket’s private
  archive.

## knowledge 0.13.2

- Bull trout rearing and spawning get generated research pages, and the
  generator writes a true page for every key it fits
  ([\#413](https://github.com/NewGraphEnvironment/knowledge/issues/413)).
  A spawning page says its response is spawner evidence on visits that
  caught bull trout and maturity-coded one of its fish, never a catch; a
  withheld grade prints no graded km and says why; a group where
  `default` draws nothing is named and left out of the range; a pick
  without the near-a-river allowance prints `none` for its two parts.
  `research/bull_trout_tuned.md`, which described an earlier run, moves
  to its run’s archive and points to both pages.

## knowledge 0.13.1

- Twenty scanned reports join their stores as text
  ([\#395](https://github.com/NewGraphEnvironment/knowledge/issues/395):
  [\#385](https://github.com/NewGraphEnvironment/knowledge/issues/385),
  [\#397](https://github.com/NewGraphEnvironment/knowledge/issues/397)),
  the Peace reports’ group items carry the title, authors and date their
  report repositories publish
  ([\#417](https://github.com/NewGraphEnvironment/knowledge/issues/417)),
  and the Stream Inventory Sample Sites catalogue page keeps two
  references, one per year captured
  ([\#318](https://github.com/NewGraphEnvironment/knowledge/issues/318)).
  The scans are OCRed with `ocrmypdf --deskew` and replaced in the group
  library by `0275` `replace` rows (three for `habitat_modelling`, two
  of them also in `coho` and one also in `bull_trout_grayling`; 17 for
  `peace`), and the four stores are updated with their whole build lists
  and pushed: `coho` 53 to 55 documents, `bull_trout_grayling` 208 to
  209, `peace` 98 to 115 and `habitat_modelling` 511 to 514. The one
  quoted scan, Stanislawski 1997, verifies against the new file with
  `0280`’s counts unchanged, and one research quote is re-quoted around
  the OCR’s “lt” for “It”. The two 2024 catalogue items merge into one,
  which takes the snapshot of the other, and the 2020 item stays.

## knowledge 0.13.0

- The workbook catch and effort read again
  ([\#394](https://github.com/NewGraphEnvironment/knowledge/issues/394),
  carrying
  [\#381](https://github.com/NewGraphEnvironment/knowledge/issues/381),
  [\#386](https://github.com/NewGraphEnvironment/knowledge/issues/386),
  [\#387](https://github.com/NewGraphEnvironment/knowledge/issues/387),
  [\#391](https://github.com/NewGraphEnvironment/knowledge/issues/391)
  and
  [\#384](https://github.com/NewGraphEnvironment/knowledge/issues/384)).
  A Fish Data Submission form writes one row per species per pass,
  repeating the pass’s seconds, length and width, so
  [`knw_fiss_visits()`](https://newgraphenvironment.github.io/knowledge/reference/knw_fiss_visits.html)
  and
  [`knw_fiss_nfc()`](https://newgraphenvironment.github.io/knowledge/reference/knw_fiss_nfc.html)
  now read effort through one pass reader: each pass once, seconds and
  fished area summed over the passes, the length the longest pass’s (as
  for FDIS visits), and a site with none where a pass’s rows disagree on
  seconds, length or area. The site tables’ `total_ef_secs` and
  `total_ef_len_m` read electrofishing only, new `total_boat_ef_secs`
  and `total_boat_ef_len_m` boat electrofishing, and a site that records
  none reads blank, not 0; site 17042:72 reads 327 s, not 1,962. Report
  17042’s 144 totals estimated from a subsample (24,109 fish) are no
  longer counted as caught: `data/fiss_site_species.csv` and
  `data/fiss_bcfishobs_class.csv` keep them as `n_estimated`. `0250`
  reads Trout Perch, Peamouth and Lamprey as their codes, which merges
  three Lamprey units counted twice. In the evidence, 13 workbook rows
  stop scoring and 6 leave the tuning’s area range;
  `data/fiss_evidence.csv` and `data/gr_use_workbook.csv` do not move,
  and the evidence is rebuilt with the next retune
  (`data-raw/fiss_effort_area_check.R`). The classes read on a fresh
  bcfishobs load (the 2026-12-08 build,
  `data/fiss_bcfishobs_class_20261208.csv`) are the snapshot’s for every
  unit: 11.6 % of matchable units match no record, which is not the
  snapshot’s age. Site 51767:8’s observed-not-caught fish are
  [\#403](https://github.com/NewGraphEnvironment/knowledge/issues/403).

## knowledge 0.12.1

- EcoCat reports filed twice in the group library are merged, and the
  `pine` and `peace` stores are rebuilt through cred
  ([\#382](https://github.com/NewGraphEnvironment/knowledge/issues/382):
  [\#372](https://github.com/NewGraphEnvironment/knowledge/issues/372),
  [\#373](https://github.com/NewGraphEnvironment/knowledge/issues/373),
  [\#375](https://github.com/NewGraphEnvironment/knowledge/issues/375),
  [\#376](https://github.com/NewGraphEnvironment/knowledge/issues/376)).
  36 duplicate copies are merged into the 29 items kept
  (`data/zotero_attachment_verdicts.csv`), and a `merge-items` row of
  `0275` can now move named attachments of the dropped copy onto the
  kept item first. `fraser` drops the 11 copies whose text is their
  harvest-named twin’s (283 to 272 documents), no `fraser` document
  joins its item ambiguously, and `0153` finds no report ambiguous.
  `pine` (5 documents) and `peace` (98) are built from collections of
  their own, every document with text: Tredger & Wightman 1977 is OCRed,
  and New Graph’s five Peace and Parsnip reports are read from their own
  group items, the four whose repositories publish a PDF from that PDF.
  `data/zotero_key_map.csv` now covers `fraser` alone. Where a dropped
  key is cited in a report’s text, that report has an issue naming the
  swap; the 17 scans `peace` skips as no text are
  [\#397](https://github.com/NewGraphEnvironment/knowledge/issues/397).

## knowledge 0.12.0

- One research page per tuned key, generated from the tracked tables
  ([\#232](https://github.com/NewGraphEnvironment/knowledge/issues/232),
  carrying
  [\#211](https://github.com/NewGraphEnvironment/knowledge/issues/211),
  [\#90](https://github.com/NewGraphEnvironment/knowledge/issues/90) and
  [\#64](https://github.com/NewGraphEnvironment/knowledge/issues/64)):
  `data-raw/tuning_reports.R` writes
  `research/tuning/<species>_<stage>.md` in one template (a
  plain-language walk with a before/after table, then life history and
  prior, evidence, what the data supports, the recommended rule, what it
  draws and what is left open, then the specification) and
  `research/tuning/README.md`, the table across all 22 keys. Chinook
  rearing’s page is the first, from its hand-written block
  (`research/tuning/blocks/chinook_rearing.yml`), whose prose holds no
  typed digit outside a placeholder and whose expectations stop the
  generator when a claim they test no longer holds; a test holds every
  page to a fresh run. `inst/method/checks.csv` registers the eleven
  stability checks in the order every page prints them, with what each
  counts and the way it points, and adds no setting.
  `research/chinook_rearing_tuned.md` becomes a pointer;
  [\#54](https://github.com/NewGraphEnvironment/knowledge/issues/54)’s
  and
  [\#73](https://github.com/NewGraphEnvironment/knowledge/issues/73)’s
  record and its four figures move to
  `planning/archive/2026-10-issue-54-chinook-rearing-tuned/`. The
  figures of the generated pages follow in
  [\#398](https://github.com/NewGraphEnvironment/knowledge/issues/398).
- The README’s ecosystem table gains `peek`’s row.

## knowledge 0.11.2

- `research/parameter_sets.md` reads as one topic statement under the
  research-file check’s limits
  ([\#369](https://github.com/NewGraphEnvironment/knowledge/issues/369)):
  the rearing and spawning results lead, the three pre-registered rule
  blocks are unchanged, and no value is re-measured.

## knowledge 0.11.1

- Kokanee and sockeye items in the group library
  ([\#357](https://github.com/NewGraphEnvironment/knowledge/issues/357)):
  ten duplicate items are merged into eight
  (`data/zotero_attachment_verdicts.csv`: five dropped by `merge-items`
  rows, five by `patch` rows where no copy holds a PDF), and the seven
  scanned kokanee and sockeye documents (five reports and two map
  sheets) are replaced by their OCR (125 to 19,294 words each). The
  `sockeye_kokanee` store goes from 49 to 56 documents and
  `habitat_modelling` from 505 to 511, each pushed. Where a dropped key
  is cited in a report’s text, that report has an issue naming the swap.
  Of
  [\#318](https://github.com/NewGraphEnvironment/knowledge/issues/318)’s
  five catalogue captures, two are merged and three stay.

## knowledge 0.11.0

- The workbook effort read
  ([\#346](https://github.com/NewGraphEnvironment/knowledge/issues/346)).
  [`knw_fiss_visits()`](https://newgraphenvironment.github.io/knowledge/reference/knw_fiss_visits.html)
  took a Fish Data Submission workbook site’s effort only from Step 2
  rows coded `EF` and summed every row’s seconds, though a form repeats
  a pass’s seconds on each species row. It now reads every row the new
  [`knw_fiss_method()`](https://newgraphenvironment.github.io/knowledge/reference/knw_fiss_method.html)
  reads as electrofishing (`0250`’s own reading, moved into the
  package), counts each pass’s seconds once and sums them over passes,
  and leaves a site with no seconds where one pass records two. Boat
  electrofishing stays presence-only: its seconds over a large-river
  reach do not compare with a wadeable site’s. Over every Step 2 site,
  1,249 read seconds for the first time and 2,277 read fewer; in the
  evidence, 190 workbook rows over 182 sites newly score, all
  electrofishing (`data-raw/fiss_visits_effort_check.R`). The published
  evidence predates the read and is rebuilt with the next retune; no
  tuning reads the workbook tables, so no published number moves.
  `data/gr_use_workbook.csv` is rerun on it. The same sum in
  [`knw_fiss_nfc()`](https://newgraphenvironment.github.io/knowledge/reference/knw_fiss_nfc.md)’s
  site tables is
  [\#381](https://github.com/NewGraphEnvironment/knowledge/issues/381).
- The Fish Data Submission workbooks as a second source beside bcfishobs
  ([\#333](https://github.com/NewGraphEnvironment/knowledge/issues/333)).
  `0250` writes every workbook site × species × method, all species, to
  `data/fiss_site_species.csv`, and the new
  [`knw_bcfishobs_match_workbook()`](https://newgraphenvironment.github.io/knowledge/reference/knw_bcfishobs_match_workbook.html)
  matches each site × species to the bcfishobs records of its own EcoCat
  report (same species, same day, within 100 m) and classes it by their
  FDIS collection. Of 26,263 units, 12,422 match a record from an export
  collection, 10,204 match only records from other collections (mostly
  boat electrofishing and other methods the electrofishing export
  lacks), where the workbook adds its count to presence-only records,
  2,953 match no bcfishobs record (11.5 % of the matchable, 9.5 to 15 %
  across the tolerances logged) and 684 cannot be matched
  (`data-raw/workbook_bcfishobs_class.R`,
  `data/fiss_bcfishobs_class.csv`).
  [`knw_bcfishobs_match_workbook()`](https://newgraphenvironment.github.io/knowledge/reference/knw_bcfishobs_match_workbook.md)
  reads a `table` argument, so
  [\#384](https://github.com/NewGraphEnvironment/knowledge/issues/384)
  can reread the classes on a fresh bcfishobs load, and
  [`knw_bcfishobs_match()`](https://newgraphenvironment.github.io/knowledge/reference/knw_bcfishobs_match.html)
  gains one too.
- `research/grayling_habitat.md` reads as one topic statement under the
  research-file check’s limits
  ([\#359](https://github.com/NewGraphEnvironment/knowledge/issues/359)),
  with the workbook records read again on the fixed effort read.

## knowledge 0.10.3

- Bull trout and grayling life history split by topic
  ([\#344](https://github.com/NewGraphEnvironment/knowledge/issues/344),
  [\#264](https://github.com/NewGraphEnvironment/knowledge/issues/264),
  [\#292](https://github.com/NewGraphEnvironment/knowledge/issues/292)).
  `research/bull_trout_life_history.md` becomes four files and
  `research/grayling_life_history.md` six, each under the research-file
  check’s limits with every quote whole;
  `scripts/0280-literature-verify.R` checks the ten files, and
  `research/README.md` and `inst/NOTICE.md` point to them.

## knowledge 0.10.2

- Kokanee and sockeye literature store
  ([\#304](https://github.com/NewGraphEnvironment/knowledge/issues/304)).
  The group’s `species/sockeye_kokanee` collection grows from 10 to 63
  items (`data/sockeye_kokanee_{members,additions}.csv`, `0270`) and is
  built into a new `sockeye_kokanee` store, which also joins
  `habitat_modelling`’s build list (465 to 505 documents).
  `research/kokanee_sockeye.md` sets out how the two forms of O. nerka
  are told apart, its 26 quotes checked by `0280`, and offers `link` a
  counting rule for kokanee presence in `link`’s own fields: over the
  137 groups `link`’s presence review left pending at v0.95.1, it marks
  126 present and leaves 11 undecided
  (`data-raw/kokanee_presence_rules.R`, which first reproduces the five
  counts `link` states).

## knowledge 0.10.1

- Chinook’s baselines from the literature
  ([\#331](https://github.com/NewGraphEnvironment/knowledge/issues/331)).
  Chinook’s six rows join `inst/method/baselines.csv`: rearing streams
  with a mean annual discharge from 0.5 m³/s, the floor Woll (2015)
  gives for stream-type juvenile chinook, are proposed to `link`
  (NewGraphEnvironment/link#588) in place of 0.28 m³/s, an ocean-type
  California model’s; the other five values are kept, with their sources
  and standing (the spawning MAD, 0.46 m³/s, as borrowed: no source
  gives it). Every literature row the rows cite or name was read against
  its PDF, and 44 rows of `data/literature_evidence.csv` and 12 of
  `data/ip_model_registry.csv` were corrected in place (Woll’s chinook
  are stream-type and its habitat mapping is its Appendix B; Porter et
  al.’s rules were fitted on the Interior Freshwater Ecoregion; several
  bounds, regions and notes), with the research files that restated
  them. Retuned from the proposed start, the published chinook rearing
  rule does not move (`link`’s width start is equally far from every
  rule the records cannot rank, so the best-scoring one is picked), and
  the pick from the flow start moves from MAD 0.28 to 0.5 m³/s, nearer
  the best; spawning, read against bcfishpass’s known spawning reaches,
  changes nothing. `research/habitat_literature.md`, “Chinook’s
  baselines”, has the walk.

## knowledge 0.10.0

- Chinook spawning rules scored against bcfishpass’s known spawning
  reaches
  ([\#323](https://github.com/NewGraphEnvironment/knowledge/issues/323)).
  `data-raw/known_spawning_read.R` lays the known chinook reaches
  (`data/user_habitat_classification.csv` at bcfishpass `7bafb952`,
  re-read over HTTPS, never tracked) on link’s minimal network and
  writes per-group aggregates by source; `.set_rule_in()` renders
  bcfishpass’s spawning SQL (`stage = "spawn"`); and
  `data-raw/parameter_sets_spawn_score.R` scores the example sets,
  link’s `default` (regenerated with fresh, its predicate held to a
  pinned md5) and the 168 exception-free rules of the spawning grid by
  the share of known spawning each draws less the share of reachable
  stream length it draws, set in `research/parameter_sets.md` before any
  score. In the 116 groups holding known spawning where `example_cwf`,
  `example_fptwg`, `example_newgraph` and `default` can all draw,
  `default` draws 0.935 of the known spawning lines on the stream lines
  chinook can reach, on 0.184 of their length, far better than random;
  there `example_fptwg` and `example_cwf` score worse than it, and 17 of
  the grid’s 168 rules score better on the spawning lines (99 on the
  FISS points). Their aggregates fall under NOTICE’s unsettled terms,
  now held by
  [\#361](https://github.com/NewGraphEnvironment/knowledge/issues/361)
  ([\#76](https://github.com/NewGraphEnvironment/knowledge/issues/76)
  was deleted).

## knowledge 0.9.2

- Grayling from the Fish Data Submission workbooks
  ([\#281](https://github.com/NewGraphEnvironment/knowledge/issues/281)).
  `scripts/0250` keeps grayling as a presence species, with its counts
  and no size class (none is defined for grayling), so
  `data/fiss_evidence.csv` gains 388 grayling sites and 1,100 fish
  caught (the 1,544 measured electrofished grayling already in FDIS are
  dropped, as for every species); every other row is unchanged.
  `data-raw/grayling_workbook_use.R` counts them and places them on the
  published build: 300 of the 315 sites on a link segment lie in
  double-line rivers, 245 on rivers of 5 m³/s or more, and 10 reach the
  small and mid-sized streams `data/gr_use.csv` describes, none with an
  effort the tuning reads (it reads only rows coded `EF`,
  [\#346](https://github.com/NewGraphEnvironment/knowledge/issues/346)).
  They sit where FDIS’s grayling were caught and change nothing in the
  proposed grayling baseline
  ([\#280](https://github.com/NewGraphEnvironment/knowledge/issues/280)).
  `0250` keeps only sites where a kept species was caught, so these are
  grayling presences without the workbook visits that missed grayling,
  and they are counted in their own table, `data/gr_use_workbook.csv`,
  with no model; `research/grayling_habitat.md` reads them.

## knowledge 0.9.1

- `scripts/0150-store.R` reads Zotero through cred’s guarded copy of the
  database and its log (`crd_zot_snapshot()`, cred 0.12.0), so a store
  build sees what Zotero has synced and not yet checkpointed
  ([\#130](https://github.com/NewGraphEnvironment/knowledge/issues/130));
  its own copy of the guard and the warning about an unread log are
  gone. Every action needs cred 0.13.0, which records each document’s
  Zotero item beside its attachment path
  ([\#14](https://github.com/NewGraphEnvironment/knowledge/issues/14)),
  and a new `ACTION=check` compares that record with Zotero now
  (`crd_store_check()`). The ten stores built from Zotero were rebuilt
  so the record fills. A push’s log names no other repository
  ([\#290](https://github.com/NewGraphEnvironment/knowledge/issues/290)).
  `data-raw/zotero_copy_check.R` tests cred’s guard beside the scripts’
  own.

## knowledge 0.9.0

- FDIS counts by age code
  ([\#245](https://github.com/NewGraphEnvironment/knowledge/issues/245)).
  The export tallies each count by an age code, and often by length
  range too, and the visit and pass tables sum over both; `0230` now
  also keeps the age split, the counted number per visit
  (`catch_age.rds`) and per pass (`pass_catch_age.rds`), species and age
  code as recorded, through the new
  [`knw_fdis_age_catch()`](https://newgraphenvironment.github.io/knowledge/reference/knw_fdis_age_catch.html),
  and stops unless each sums to its sibling’s counted number.
  `PLACE=FALSE 0230` builds them with no database and `ONLY=passes 0240`
  writes them as CSV beside the passes. The tracked
  `data/fdis_age_codes.csv` reads each of the export’s 126 codes (whole
  years, a range, a set, an open bound, a life stage, unreadable or
  unknown; an ambiguous letter is never guessed), and `0230` refuses a
  code it lacks. All three join `knowledge/fdis/v3` before its first
  upload (`fdis_catch_age`, `fdis_pass_catch_age`, `fdis_age_codes`).
  `data-raw/fdis_age_size_check.R` sets the codes against `0240`’s size
  classes: 7.0 % of fish counted carry a code that reads as an age, and
  a size class is an age class only at the bottom (char under 80 mm are
  mostly age 0, and the classes above mix ages).
  `research/fdis_export.md` has the readings. The Fish Data Submission
  workbooks as a second source,
  [\#245](https://github.com/NewGraphEnvironment/knowledge/issues/245)’s
  other half, continue in
  [\#333](https://github.com/NewGraphEnvironment/knowledge/issues/333).

## knowledge 0.8.0

- The baselines register, `inst/method/baselines.csv`
  ([\#139](https://github.com/NewGraphEnvironment/knowledge/issues/139),
  [\#280](https://github.com/NewGraphEnvironment/knowledge/issues/280)):
  one row per species, stage and part of `link`’s `default` rule we
  stand behind, with the `link` version that holds it or `proposed`,
  what it rests on, whether it is a biological limit or a screening
  choice, and its standing. Grayling’s six rows are the first: rearing
  streams to 5.49 % rather than 3.49 % and spawning streams from 3 m
  wide rather than 4 m are proposed to `link`, and the other four values
  are kept. `tests/testthat/test-baselines-register.R` holds every row
  with a version to `link`’s `default` at that version’s tag and every
  cited source to the table it names. `scripts/0320-tune-run.R` takes
  `START=register` (DEV only) to read a key’s start from the register
  while keeping the published grid, through per-key entries in
  [`knw_tune_run()`](https://newgraphenvironment.github.io/knowledge/reference/knw_tune_run.md)’s
  `grid_args`; `data-raw/baseline_repick.R` gives the same picks from a
  saved table, and `data-raw/tune_table_compare.R` compares two tuning
  tables. Retuned from the proposed start on the published network, and
  picked again from
  [\#92](https://github.com/NewGraphEnvironment/knowledge/issues/92)’s
  saved full-network table, grayling rearing’s picks do not move
  (`research/grayling_habitat.md`).

## knowledge 0.7.1

- A failed Zotero upload no longer leaves an empty attachment
  ([\#286](https://github.com/NewGraphEnvironment/knowledge/issues/286)).
  `scripts/0153-reports-to-zotero.py`’s `upload()`, which `0270`, `0275`
  and `0276` share, reads back the attachment it made after any failure,
  a dropped connection or timeout included, and trashes it only where no
  file can have landed (it leaves it where the server may still commit
  one); `0270` trashes an empty attachment `upload()` left beside a
  stored PDF of the same name, so a rerun clears one an earlier failure
  left. A journal name taken from CrossRef is decoded as the title is,
  so `&amp;` no longer reaches a bibliography
  ([\#278](https://github.com/NewGraphEnvironment/knowledge/issues/278));
  the one group item that held it was patched through `0275`.
  `data-raw/zotero_upload_check.py` checks both on a fake of the group
  library, with no network.

## knowledge 0.7.0

- bcfishpass’s example parameter sets, scored on chinook rearing by the
  tests the tuned rules face
  ([\#276](https://github.com/NewGraphEnvironment/knowledge/issues/276)).
  `data-raw/parameter_sets_read.R` reads the sets at one pinned
  bcfishpass commit and reduces them to five rearing rules, four of
  which cover enough of the 45 groups chinook rearing is scored on to
  score; `data-raw/parameter_sets_score.R` scores each beside the
  published grid, after a control that gives the published run back
  exactly, by a verdict rule committed before any score. Every scored
  set trails the tuned rule, 210 to 262 units of held-out deviance
  behind the best and outside its one-SE region on every fold seed, at
  about link’s `default` (`example_newgraph`’s rule is `default`); each
  that reads MAD scores worse on fwapg’s MAD than on wet’s.
  `research/parameter_sets.md` has the readings, channel width against
  MAD group by group, and the spawning thresholds listed unscored
  ([\#323](https://github.com/NewGraphEnvironment/knowledge/issues/323)).
  Outputs are in `data/tune/parameter_sets/`, which nothing published
  reads.

- [`knw_tune_score()`](https://newgraphenvironment.github.io/knowledge/reference/knw_tune_score.md)
  also returns each group’s held-out deviance, `group_dev` (a group by
  rule matrix whose columns sum to `dev_heldout`), and each group’s
  no-rule deviance, `group_null`
  ([\#276](https://github.com/NewGraphEnvironment/knowledge/issues/276)),
  so a rule can be read on some of the groups or group by group without
  refitting. A score cache written before them reads back as it did.

## knowledge 0.6.1

- The Province’s Stream Inventory Sample Sites layer, set against the
  gradient every habitat rule reads
  ([\#317](https://github.com/NewGraphEnvironment/knowledge/issues/317)):
  the gradient track’s third field check, after
  [\#121](https://github.com/NewGraphEnvironment/knowledge/issues/121)’s
  FDIS sites and
  [\#235](https://github.com/NewGraphEnvironment/knowledge/issues/235)’s
  PSCIS crossings. `data-raw/sample_site_gradient_check.R` reads the
  layer’s 53,550 sites with a gradient, places each on the stream
  network as FDIS’s visits are placed
  ([\#91](https://github.com/NewGraphEnvironment/knowledge/issues/91)),
  and compares crews’ gradients with `link`‘s published gradient, the
  full segment and the Atlas line, with the FISS workbook sites beside
  them. On the 24,216 dated sites not matched to an FDIS visit the
  published gradient ranks crews’ readings at 0.668 (0.687 above 0), the
  level of the other two checks, and ahead of the Atlas line.
  `data-raw/sample_site_class_check.R` (no database) counts where the
  two readings put a site in different classes: on segments the model
  calls accessible the crew’s reading moves a site into or out of
  habitat at 12 to 25 % of sites for rearing and 22 to 30 % for
  spawning. Crews surveyed a median 100 m of a median 696 m published
  segment, and agreement barely moves with that share.
  `research/field_gradient.md` opens with a summary of all three field
  checks; `inst/NOTICE.md` names the layer under its OGL-BC terms. No
  package code changed.

## knowledge 0.6.0

- `scripts/0325-publish.R` describes the run it publishes and can
  publish the thresholds alone
  ([\#219](https://github.com/NewGraphEnvironment/knowledge/issues/219)).
  Every row of the thresholds and grade sets now carries `link_tokens`,
  `link`’s build in its own output tokens, read from the grade records
  (`cut-min acc-v5 grad-seg q-fwapg` for the minimal network the
  published run was tuned on). `config` stays `default`, the `link`
  bundle whose parameter names the values are given in. The notes and
  descriptions name the network, the `link` run and the tuning run from
  the same records, where they said `link`’s province-wide `default`
  run. `ONLY=thresholds` builds and publishes `knowledge/thresholds/v1`
  alone from tracked files: it holds each thresholds row to its key’s
  grade record instead of the grade table, and reads no database. Both
  modes hold the records to the evidence ledger’s flow load and tokens.
  [`knw_thresholds_table()`](https://newgraphenvironment.github.io/knowledge/reference/knw_thresholds_table.md)
  gains `link_tokens`, so `data/thresholds.csv` gains the column, and
  the chinook and methodology bundles were rebuilt on it (no other value
  moved; the methodology bundle takes `inst/method/settings.csv`’s
  current note on the parent flow). Nothing is uploaded yet:
  `knowledge/fdis/v3` and then `knowledge/thresholds/v1` go up on Al’s
  word.

## knowledge 0.5.2

- The dormant Zotero group libraries are merged into the central one,
  and four of the five are retired
  ([\#251](https://github.com/NewGraphEnvironment/knowledge/issues/251),
  [\#273](https://github.com/NewGraphEnvironment/knowledge/issues/273)).
  `scripts/0276-zotero-libraries-merge.py` copies each `merge` verdict
  of `data/zotero_library_triage.csv` into the central library by its
  library and item key, with its stored files (or those its row’s
  `files` names) and their content types and a note naming where it came
  from, and uploads the files a `present` item’s central copy lacks;
  `data/zotero_library_merges.csv` says where each goes. It carried 51
  works and 12 files; `0275` replaced 3 central files with better
  copies; 15 rows record that a satellite file need not be kept, being
  the same document as one the central library holds. The triage script
  counts a `same document:` row as held while its named central copy
  holds a file, prints whether each group is ready, and carries a
  retired group’s rows (`RETIRED`) once Zotero no longer holds it. The
  detection and temperature member lists take the merged keys, and the
  `statistics`, `temperature` and `habitat_modelling` stores were
  brought up to date. `0153`’s `upload()` takes a content type, which
  `0275` passes for a Word file. The personal library’s triage is
  [\#295](https://github.com/NewGraphEnvironment/knowledge/issues/295).
  No package code changed.

## knowledge 0.5.1

- The stream slope crews measured at assessed road crossings, set
  against the gradient every habitat rule reads
  ([\#235](https://github.com/NewGraphEnvironment/knowledge/issues/235)):
  the gradient track’s second field check after
  [\#121](https://github.com/NewGraphEnvironment/knowledge/issues/121)’s
  FDIS sites. `data-raw/pscis_gradient_check.R` places each PSCIS
  assessment as `link` 0.78.2 (the published build’s) places it, which
  `link` keeps in no output table (asked of `link` in
  NewGraphEnvironment/link#529), reads the segment above and below each
  crossing on the full network and each one’s minimal parent gradient,
  and compares them with
  [\#121](https://github.com/NewGraphEnvironment/knowledge/issues/121)’s
  statistics. On 10,583 crossings on the tuning’s stream branch the
  published gradient ranks the crews’ slopes at 0.58, and at 0.685 on
  the 9,811 whose slope is above 0 (the zeros gather at open-bottom
  structures and at crossings whose placement is not confirmed), about
  where FDIS sites stand (0.678); it is ahead of the whole Atlas line’s
  gradient and level with the full segment’s own. The slope is a
  clinometer reading on either side of the road over an unrecorded
  length (the 2011 field guide). `research/field_gradient.md` is the
  write-up; the per-crossing table stays in the ignored
  `data/pscis_gradient/`. No package code changed.

## knowledge 0.5.0

- The no-fish layer and its coverage, for report repos
  ([\#248](https://github.com/NewGraphEnvironment/knowledge/issues/248),
  [\#17](https://github.com/NewGraphEnvironment/knowledge/issues/17),
  [\#2](https://github.com/NewGraphEnvironment/knowledge/issues/2)). The
  new `scripts/0225-fiss-nfc-rollup.R` writes `data/nfc.gpkg`, the 660
  placeable no-fish sites of the five watershed groups `0220` has
  parsed, and `data/nfc_coverage.gpkg`, one Freshwater Atlas polygon per
  group with its counts, so a place with no point reads as not parsed,
  or parsed with none placed, never as fish present. Every row carries
  `knowledge_commit`, the commit that built the file, and since the repo
  is public a report repo reads a layer at a commit from its raw URL:
  nothing is uploaded, and the files’ terms stay open under
  [\#76](https://github.com/NewGraphEnvironment/knowledge/issues/76).
  `0220` now writes the workbooks’ Step 4 `average_gradient_percent` in
  percent (each site’s stored fraction × 100, through
  `.knw_fiss_gradient_pct()`) and fails its reconcile on a site value
  outside 0 to 1; in the 15 per-group site tables only that column
  moved, and `0250` reads the percent directly, so
  `data/fiss_evidence.csv` is unchanged.

## knowledge 0.4.54

- The methodology, chinook rearing and stream-splits articles define
  each term before they use it and call one thing by one name
  ([\#202](https://github.com/NewGraphEnvironment/knowledge/issues/202)):
  `link`’s current habitat definition goes by that name alone, a habitat
  definition has three parts, a threshold is a floor or a limit, and
  “watershed group”, “close call”, “minimal network” and “grade” are
  each defined in every article that uses them. A slope limit prints at
  one precision in all of them, and the two stability counts say what
  they count. The stream-splits article opens with its question and its
  answer for a user. The methodology bundle is rebuilt on the published
  run with the same words in its step names, settings labels and
  diagrams, which no longer say “rule”, and with package names in code
  font there too, monospace in the diagrams
  ([\#201](https://github.com/NewGraphEnvironment/knowledge/issues/201)).
  The settings register gains the comparison’s `structures` row, the
  `tuned_as` note says the comparison runs the door beside `default`
  alone unless `STRUCTURES=all`, and the `flow_parent_edges` note gives
  the published evidence build’s count, 26 visits
  ([\#115](https://github.com/NewGraphEnvironment/knowledge/issues/115)).
  `fdis_sites.csv` carries each visit’s fished span,
  `upstream_route_measure` and `flag_span_capped`
  ([\#23](https://github.com/NewGraphEnvironment/knowledge/issues/23)),
  so the published run’s evidence is archived under a new id: a checkout
  holding the earlier `fdis_sites.csv` moves it aside and restores with
  `PULL=TRUE scripts/0336-archive.R`. No published threshold or grade
  moved.

## knowledge 0.4.53

- Two fixes to code every run reads, with no published number moving
  ([\#271](https://github.com/NewGraphEnvironment/knowledge/issues/271)).
  [`knw_link_flow()`](https://newgraphenvironment.github.io/knowledge/reference/knw_link_flow.md)
  and
  [`knw_link_width()`](https://newgraphenvironment.github.io/knowledge/reference/knw_link_width.md)
  now `ANALYZE` the temporary table of segment ids they write, so the
  planner knows its size: on two ids the calls took 10 to 14 s and 28 to
  35 s and now take 2.5 s and 6 to 8 s on this database, with identical
  rows
  ([\#255](https://github.com/NewGraphEnvironment/knowledge/issues/255)).
  The score cache of
  [`knw_tune_run()`](https://newgraphenvironment.github.io/knowledge/reference/knw_tune_run.md)
  now records the stream-size, width and gradient columns and the walk’s
  flow source, so two readings sharing a `cache_dir` no longer read each
  other’s scores; a cache written before it, which names neither, is
  rescored at the next `0320` (about 50 minutes for every key), and a
  cache with no record at all is read back only for the Atlas gradient,
  `mad_pick` and `pick`
  ([\#260](https://github.com/NewGraphEnvironment/knowledge/issues/260)).

## knowledge 0.4.52

- A coho store, and the upper Fraser coho records judged by their source
  ([\#284](https://github.com/NewGraphEnvironment/knowledge/issues/284)).
  The group’s `species/coho` collection (`ZPUIT73I`) grew from 16 items
  to 61 through `0270` (`data/coho_members.csv`,
  `data/coho_additions.csv`): Sandercock 1991, DFO’s Interior Fraser
  coho assessments from 2000 to 2021, COSEWIC 2002, the 2026 SARA
  scenarios page, and the core coho freshwater habitat and life-history
  papers the group held under other collections. The `coho` store is
  built from it alone (53 documents), and `ZPUIT73I` joins
  `habitat_modelling`, brought up to date in place: `0150 ACTION=update`
  now needs cred 0.8.1, whose update leaves no freed space in the file,
  and the rule to rebuild a store after an update is retired.
  `data-raw/coho_upper_fraser_records.R` gathers every coho record in
  the Fraser upstream of the Quesnel River’s mouth from the Province’s
  observations, the FDIS evidence and NuSEDS (31 records), and
  `research/coho_upper_fraser.md` judges each by its own source: coho
  are confirmed by survey through the Nechako system and no further up
  the Fraser, and `link`’s coho range takes in BOWR and WILL on a
  doubtful 2004 entry and a 1995 compilation while leaving out NAZR,
  FRAN and STUL, which hold surveys. Its quotes are gated by `0280`, and
  `inst/NOTICE.md` names the Province’s observations in the records log.
  No package code changed.

## knowledge 0.4.51

- Grayling’s evidence for a baseline in `link`’s `default`
  ([\#140](https://github.com/NewGraphEnvironment/knowledge/issues/140)):
  115 Arctic grayling rows in `data/literature_evidence.csv` (data rows
  1190-1304; the table held 30, none on gradient, width or flow), each
  audited for meaning, with 14 originals the reviews relied on sourced
  into the group library and the `bull_trout_grayling` store rebuilt; a
  quoted life history, `research/grayling_life_history.md` (245 quotes,
  gated by `0280`); the catch rate by gradient, width and MAD class on
  the tuning’s own grayling rearing population
  (`data-raw/grayling_use.R`, `data/gr_use.csv`); and Hagen et
  al. 2026’s critical-habitat segments read on the Freshwater Atlas
  (`data-raw/grayling_segments.R`). `research/grayling_habitat.md` says
  what each shows about the six values: no source sets a gradient, width
  or flow value as a limit, the catch rate does not fall at 2.49 % or
  3.49 %, and it is lowest under 2 m and under 0.021 m³/s, where few
  visits caught any fish. No value is proposed here
  ([\#280](https://github.com/NewGraphEnvironment/knowledge/issues/280)).
  `inst/NOTICE.md` names the quoted research files and the EcoCat
  segments layer. No package code changed.

## knowledge 0.4.50

- The articles put a package or lower-case tool name in code font at
  every mention and link it at its first only
  ([\#258](https://github.com/NewGraphEnvironment/knowledge/issues/258)),
  so `link`, `fresh` and `wet` read as names and not as English words.
  The methodology article’s definition of a tuned threshold now says it
  starts as the value `link` uses now, which came from the literature
  and/or judgment, and changes only where the fish records support a
  different value. Two possessives that rendered as an opening quote are
  corrected, and a figure’s alt text is its caption without backticks.
  No package code changed.

## knowledge 0.4.49

- Chinook rearing tuned on late-summer flow beside MAD
  ([\#226](https://github.com/NewGraphEnvironment/knowledge/issues/226)):
  no window reading beats MAD on held-out watershed groups, by a verdict
  rule committed before any score, so the rule stays on MAD and nothing
  is graded, compared or published. New in the package:
  [`knw_link_flow_window()`](https://newgraphenvironment.github.io/knowledge/reference/knw_link_flow_window.md)
  (wet’s flow in a window of the year, on the segment MAD came from) and
  a window walk, `knw_link_walks(window = )`, which finds the first
  river downstream by its flow in a window. The window walk is its own
  file, `inst/sql/ch_dist_profile_window.sql`, so the published walk and
  its md5 did not move. `wet` is now in `Suggests`. The result, every
  check and the caveats are in `research/chinook_window_flow.md`.

## knowledge 0.4.48

- NuSEDS spawning windows for every watershed group and species with
  dated records
  ([\#240](https://github.com/NewGraphEnvironment/knowledge/issues/240)):
  `data-raw/timing_nuseds.R` reads the published `knowledge/nuseds/v1`
  set (its sha256 held to the manifest), takes `WSG=` and `SPECIES=`,
  and writes 6,112 windows over 480 group and species pairs in 126
  groups, each population’s beside its group’s, then sets every row of
  `data/life_history_timing.csv` beside its group’s window. A population
  on a watershed code that crosses several groups, a mainstem such as
  the Morice or the Bulkley, joins no group’s window and is listed apart
  under each, unless the new `data/nuseds_reach_groups.csv` names the
  group its reach lies in; it holds UFRA’s Fraser above Tete Jaune, so
  the published UFRA window is unchanged. The script writes no table
  row: BULK chinook spawning starts 14 days later than its row, and MORR
  chinook migration runs 41 days into spawning, for
  [\#241](https://github.com/NewGraphEnvironment/knowledge/issues/241)
  and
  [\#242](https://github.com/NewGraphEnvironment/knowledge/issues/242)
  to review (`research/nuseds_timing.md`). `0340`’s documented run
  writes its log outside the repo and copies it in after a run that
  succeeded, so `PUBLISH=TRUE` no longer refuses on its own log
  ([\#230](https://github.com/NewGraphEnvironment/knowledge/issues/230)).
  Backlog move 16
  ([\#244](https://github.com/NewGraphEnvironment/knowledge/issues/244))
  carried both. Nothing published moves.

## knowledge 0.4.47

- The Fish Data Submission workbook parser is tested package code
  ([\#7](https://github.com/NewGraphEnvironment/knowledge/issues/7)):
  [`knw_fiss_parse_step()`](https://newgraphenvironment.github.io/knowledge/reference/knw_fiss_parse_step.md),
  [`knw_fiss_read_step()`](https://newgraphenvironment.github.io/knowledge/reference/knw_fiss_read_step.md),
  [`knw_fiss_match_sheet()`](https://newgraphenvironment.github.io/knowledge/reference/knw_fiss_match_sheet.md),
  [`knw_fiss_select()`](https://newgraphenvironment.github.io/knowledge/reference/knw_fiss_select.md),
  [`knw_fiss_columns()`](https://newgraphenvironment.github.io/knowledge/reference/knw_fiss_columns.md),
  [`knw_fiss_utm_zone()`](https://newgraphenvironment.github.io/knowledge/reference/knw_fiss_utm_zone.md)
  and the Step 2 no-fish roll-up
  [`knw_fiss_nfc()`](https://newgraphenvironment.github.io/knowledge/reference/knw_fiss_nfc.md),
  tested on six synthetic workbooks in `inst/testdata/fiss/`, one per
  layout found across the five groups (`inst/NOTICE.md` says what they
  copy from the provincial template). `0220` is now a driver over them,
  and rerun on all five groups it wrote every output as before. Every
  V2.0 template banner from 2012 to 2022 shares one layout; the
  header-26 layout is the pre-2012 edition. PINE was re-fetched onto the
  keyed fetch-log schema, so its reconcile checks URL sets, its tables
  unchanged
  ([\#10](https://github.com/NewGraphEnvironment/knowledge/issues/10)).
  `0250` writes the workbook site gradient in percent, as
  `fdis_evidence.csv` does: the template’s cell is percent-formatted and
  stores 2.5 % as 0.025, so 31 values in `data/fiss_evidence.csv` moved
  ×100, and a raw value above 1 or a median ratio to the FWA gradient
  outside 0.25–4 now fails its reconcile
  ([\#34](https://github.com/NewGraphEnvironment/knowledge/issues/34)).
  Backlog move 7
  ([\#176](https://github.com/NewGraphEnvironment/knowledge/issues/176))
  carried this; its other two batches went to
  [\#248](https://github.com/NewGraphEnvironment/knowledge/issues/248)
  and
  [\#245](https://github.com/NewGraphEnvironment/knowledge/issues/245).

## knowledge 0.4.46

- The FDIS load keeps its electrofishing passes
  ([\#225](https://github.com/NewGraphEnvironment/knowledge/issues/225)):
  [`knw_fdis_passes()`](https://newgraphenvironment.github.io/knowledge/reference/knw_fdis_passes.md)
  writes one row per pass of a kept visit and one per pass and species
  code caught, by the visit table’s count rule applied per pass, with
  each pass marked as having caught a fish, recorded no fish caught, or
  no catch record; `0230` writes them after the repeat drop and stops if
  they disagree with the visit table, `0240` writes them as CSV, and the
  unpublished `knowledge/fdis/v3` gains `fdis_passes` and
  `fdis_pass_catch`. The evidence archive holds `fish.rds`, held to the
  run ledger’s `md5_fish`, and the published run’s evidence was archived
  again with it, so `0336 PULL=TRUE` restores it
  ([\#214](https://github.com/NewGraphEnvironment/knowledge/issues/214)).
  `PLACE=FALSE 0230` and `ONLY=passes 0240` rebuild what a restored
  build lacks without rewriting its placement, which a rerun on another
  database and fresh version does not reproduce
  ([\#246](https://github.com/NewGraphEnvironment/knowledge/issues/246)).
  [`knw_fdis_span()`](https://newgraphenvironment.github.io/knowledge/reference/knw_fdis_span.md)
  gives the stretch a visit fished: a bcfishobs record sits at its
  visit’s own point, so the location error is the fished span, a median
  100 m
  ([\#23](https://github.com/NewGraphEnvironment/knowledge/issues/23)).
  One discharge per FWA segment is fine enough to tune on: a point flow
  would change the class at each key’s minimum flow for 0.13 to 2.8 % of
  visits, against 2.4 to 7.9 % for the other flow source
  ([\#137](https://github.com/NewGraphEnvironment/knowledge/issues/137),
  `research/discharge_resolution.md`). Nothing published moves
  ([\#175](https://github.com/NewGraphEnvironment/knowledge/issues/175)).

## knowledge 0.4.45

- Where link’s access gradients come from, and what the sources say fish
  pass
  ([\#234](https://github.com/NewGraphEnvironment/knowledge/issues/234)):
  none of the classes is a measured passage limit, and only 15 % has
  been checked against fish records. A `fish_passage` store from the
  group’s new `Fisheries/Fish Passage/passage_limits` collection,
  evidence variables `leap_height` and `swim_speed`
  ([`knw_literature_read()`](https://newgraphenvironment.github.io/knowledge/reference/knw_literature_read.md)
  keeps them off model parameters), an access grid in `0280` over the
  species link models or has paused, and 36 evidence rows;
  `research/access_gradients.md`. Backlog move 9 split into the access
  ([\#132](https://github.com/NewGraphEnvironment/knowledge/issues/132))
  and gradient
  ([\#70](https://github.com/NewGraphEnvironment/knowledge/issues/70))
  tracks
  ([\#178](https://github.com/NewGraphEnvironment/knowledge/issues/178)).

## knowledge 0.4.44

- NuSEDS, DFO’s salmon escapement records, read in one place through
  crate
  ([`knw_nuseds_fetch()`](https://newgraphenvironment.github.io/knowledge/reference/knw_nuseds_fetch.md),
  [`knw_nuseds_records()`](https://newgraphenvironment.github.io/knowledge/reference/knw_nuseds_records.md)),
  each record saying what kind of evidence it is, and published as
  `knowledge/nuseds/v1`
  ([\#108](https://github.com/NewGraphEnvironment/knowledge/issues/108)).
  Chinook timing for the upper Fraser (UFRA, with Swift Creek) and the
  Cottonwood (COTR) from NuSEDS spawn dates and the literature
  ([\#96](https://github.com/NewGraphEnvironment/knowledge/issues/96),
  [\#31](https://github.com/NewGraphEnvironment/knowledge/issues/31)).
  Late-summer flow against MAD in chinook rearing passes the stop rule
  set before the run, so a tuning on window flow follows
  ([\#105](https://github.com/NewGraphEnvironment/knowledge/issues/105),
  [\#226](https://github.com/NewGraphEnvironment/knowledge/issues/226));
  window flow on every segment for every timing window
  ([\#42](https://github.com/NewGraphEnvironment/knowledge/issues/42)).
  `research/chinook_window_flow.md`.

## knowledge 0.4.43

- The README’s Ecosystem table is rendered from the shared ecosystem
  registry, between its `ecosystem.yml` markers, so each package’s role
  reads the same in every New Graph package README and links that
  package’s published site
  ([\#200](https://github.com/NewGraphEnvironment/knowledge/issues/200)).

## knowledge 0.4.42

- An internal article, “Checking the tuning of fish habitat definitions
  against Bayesian practice” (`vignettes/tuning-bayesian-practice.Rmd`,
  [\#204](https://github.com/NewGraphEnvironment/knowledge/issues/204)),
  reads the tuning against *Statistical Rethinking* and *Bayesian Data
  Analysis*: what it does as they teach, where it departs and why, and
  what is tested next
  ([\#203](https://github.com/NewGraphEnvironment/knowledge/issues/203),
  [\#186](https://github.com/NewGraphEnvironment/knowledge/issues/186),
  [\#70](https://github.com/NewGraphEnvironment/knowledge/issues/70)).
  pkgdown builds it at its own URL and leaves it out of the articles
  index and navbar; the methodology article links it from its comparison
  of two habitat definitions. Its group counts come from a new `scope`
  element of `method.rds`, which `data-raw/vignette_method.R` writes
  through the tuning’s own population code (the new internal
  `.tune_base()` and `.tune_population()` in `R/tune_run.R`) and stops
  unless it reproduces the summaries’ counts, so a promotion keeps it
  current. `data-raw/bayesian_alignment_check.R` checks its book quotes
  against the PDF pages. Nothing published moves.

## knowledge 0.4.41

- The published thresholds are now tuned on link’s minimal network
  (`fresh_default_minimal`, link 0.78.1), which does not cut streams at
  fish records, crossings or hand-mapped habitat, so the slope a fish
  habitat definition is scored on no longer depends on the catch
  ([\#120](https://github.com/NewGraphEnvironment/knowledge/issues/120)).
  Run `20261103_0838` replaces
  [\#145](https://github.com/NewGraphEnvironment/knowledge/issues/145)’s
  full-network run: bull trout rearing and spawning, chinook rearing (a
  9 % slope limit, was 13 %) and steelhead rearing move; coho, grayling
  and westslope cutthroat rearing keep their definitions; bull trout
  spawning now passes the grade gate. The thresholds table, the chinook
  and methodology articles’ data, their references and the README figure
  are rebuilt, and the three articles name the minimal network as the
  one tuned on and the full network as the comparison. link draws these
  definitions on its full network only through each segment’s minimal
  parent’s slope (link#463).

## knowledge 0.4.40

- `scripts/0330` draws no maps, and writes GeoPackages only with
  `GPKG=TRUE`
  ([\#81](https://github.com/NewGraphEnvironment/knowledge/issues/81),
  [\#173](https://github.com/NewGraphEnvironment/knowledge/issues/173)).
  `STAGE=floodplain` replaces `STAGE=maps` and writes the floodplain
  table alone, each row naming its tuning run, link commit and tuned
  rule; `STAGE=maps` refuses and names its replacements. `STAGE=gpkg`
  also takes the promoted run (`TUNE_DIR=data/tune`). Each GeoPackage
  carries each segment’s class (kept, lost, gained, neither), the
  waterbody it runs through and that waterbody’s area, a `run` table
  naming its key’s tuning run, and QGIS styles from the gq registry the
  maps read (`inst/gq/compare.csv`), which needs gq 0.22.0 (now
  `gq (>= 0.22.0)` in Suggests).
  [`knw_compare_map()`](https://newgraphenvironment.github.io/knowledge/reference/knw_compare_map.md)
  gains an opt-in scale bar, keymap, town and river names, basemap and
  logo, each in its own corner, and at its defaults draws as before;
  [`knw_compare_mapgl()`](https://newgraphenvironment.github.io/knowledge/reference/knw_compare_mapgl.md)
  gains `scale`
  ([\#77](https://github.com/NewGraphEnvironment/knowledge/issues/77)).
  The README figure and the chinook rearing article’s map now show where
  the Bulkley is, with towns from NRCan’s Canadian Geographical Names.
  [`knw_tune_promote()`](https://newgraphenvironment.github.io/knowledge/reference/knw_tune_promote.md)
  drops `fig_dir`, and 97 comparison figures that nothing showed are
  removed from `research/fig/`. The first by-key promotion after this
  must take every key `floodplain.csv` holds, because its columns
  changed. Nothing published moves.

## knowledge 0.4.39

- [`knw_link_place()`](https://newgraphenvironment.github.io/knowledge/reference/knw_link_place.md)
  sorts the species it places by name, so the species columns of the
  evidence build’s `visits_link.csv` and `workbook_sites.csv` come out
  in one order on any database
  ([\#197](https://github.com/NewGraphEnvironment/knowledge/issues/197)).
  Before, they followed each database’s catalog order, so two databases
  holding one build wrote the same values in different column orders,
  and `visits_link`’s md5, the first of every grade’s `evidence_md5`,
  differed between them. The published build lists both species groups
  unsorted, so the next evidence build moves those columns once. crate
  fingerprints a table by column name, so no receipt verdict moves.
  Nothing published moves.

## knowledge 0.4.38

- The articles are a tuning series: “Tuning fish habitat definitions
  with fish sampling records” (`tuning-method`), “Tuning habitat:
  chinook rearing” (`tuning-chinook-rearing`) and the stream-splits
  article (`tuning-stream-splits`, under “Checks on the method”), and
  the old article URLs redirect to them
  ([\#118](https://github.com/NewGraphEnvironment/knowledge/issues/118)).
  The articles, README, DESCRIPTION and the comparison map’s labels say
  “fish habitat definition” where they said “rule”, and the method and
  chinook articles open from the species’ life history
  ([\#156](https://github.com/NewGraphEnvironment/knowledge/issues/156)).
  Upstream fwapg is cited with no version, and New Graph’s fork wherever
  an article rests on its routed flows
  ([\#107](https://github.com/NewGraphEnvironment/knowledge/issues/107)).
  `test-vignette-data.R` holds the settings register to the method
  bundle on the columns the article prints rather than the file’s md5,
  so a moved `where` path no longer stales the bundle. The site build
  limits each R setup step and tries it a second time, so a stalled apt
  mirror costs minutes rather than the job’s timeout
  ([\#159](https://github.com/NewGraphEnvironment/knowledge/issues/159)).
  No change to what the package computes.

## knowledge 0.4.37

- The receipt declarations’ roundings now rest on a rebuild measured
  across two databases
  ([\#165](https://github.com/NewGraphEnvironment/knowledge/issues/165)).
  The published grade set’s graded km and grade sum widen to 1e-2, above
  the summing-order bound of 1.2e-3 over its 4.2 million graded
  segments. Every other rounding is unchanged, and each declaration now
  says what it rests on. No change to what is computed or published.

## knowledge 0.4.36

- [`knw_evidence_receipt_write()`](https://newgraphenvironment.github.io/knowledge/reference/knw_evidence_receipt_write.md)
  and
  [`knw_grade_receipt_write()`](https://newgraphenvironment.github.io/knowledge/reference/knw_grade_receipt_write.md)
  return the receipt read back from the file they wrote
  ([`crate::crt_receipt_read()`](https://newgraphenvironment.github.io/crate/reference/crt_receipt_read.html)).
  crate 0.16.0’s `crt_receipt_write()` returns the SHA-256 of the bytes
  it wrote rather than the receipt, and R CMD check failed at the
  examples and in 9 tests
  ([\#195](https://github.com/NewGraphEnvironment/knowledge/issues/195),
  [\#188](https://github.com/NewGraphEnvironment/knowledge/issues/188)).
  The read-back works with crate 0.15 and 0.16, so knowledge still
  imports crate (\>= 0.15.0). No change to what the package computes or
  publishes.

## knowledge 0.4.35

- [`knw_archive_plan()`](https://newgraphenvironment.github.io/knowledge/reference/knw_archive_plan.md)
  reads `fdis_sites.csv` from where `scripts/0240` writes it
  (`sites_dir`, default `data/fdis/derived`; `SITES_DIR` in
  `scripts/0336`) whatever the evidence directory, so a build under a
  tagged `EVIDENCE_DIR` archives with the default build’s commands
  ([\#136](https://github.com/NewGraphEnvironment/knowledge/issues/136)).
  The table is held to the run’s `sites.rds` before anything is
  archived: one row per site, the same sites, and every column the two
  share equal.
  [`knw_archive_pull()`](https://newgraphenvironment.github.io/knowledge/reference/knw_archive_pull.md)
  refuses any target already present with other bytes before it writes
  anything; before, it restored the visit tables first. Archived
  evidence ids do not move. A promotion (`scripts/0335`) plans the
  archive first, so it now refuses an `fdis_sites.csv` that does not
  match `sites.rds` before moving anything.
- The live placement test skips, naming the reason, when `fresh_default`
  lacks its tables or holds no BULK bull trout rearing segment, instead
  of erroring
  ([\#142](https://github.com/NewGraphEnvironment/knowledge/issues/142)).

## knowledge 0.4.34

- knowledge now imports crate (\>= 0.15.0). crate 0.15.0 moved its
  receipt register to a versioned path
  (`receipt/register/v<version>/register.csv`), and the receipt test
  read the old one, so R CMD check failed on every run
  ([\#182](https://github.com/NewGraphEnvironment/knowledge/issues/182)).
  The test reads the register at the version crate judges a comparison
  under (`crt_receipt_compare()$register`) and stops by name when crate
  installs none for it. No change to what the package computes or
  publishes.

## knowledge 0.4.33

- The evidence build and the published visit tables now carry provenance
  receipts
  ([\#160](https://github.com/NewGraphEnvironment/knowledge/issues/160)).
  `scripts/0310` writes `evidence_receipt.json` beside its tables
  ([`knw_evidence_receipt_write()`](https://newgraphenvironment.github.io/knowledge/reference/knw_evidence_receipt_write.md)),
  held to `inst/receipt/evidence.yaml`: every table exact but
  `access_check`‘s km, rounded to 1e-6 km, which a database summing in
  another order moves in the last place. A grade receipt names the
  evidence as one input, the build’s receipt’s `recipe_id` (or its visit
  tables’ md5s for a build from before receipts), so an equivalent
  evidence rebuild is the same input to every grade, and `0320` regrades
  a kept table whose receipt names other evidence. `scripts/0299`
  publishes through
  [`knw_publish()`](https://newgraphenvironment.github.io/knowledge/reference/knw_publish.md),
  and v3 carries a receipt naming the evidence build
  (`inst/receipt/fdis.yaml`). The archive keeps the evidence receipt
  with its build, outside its MANIFEST. Two evidence builds of the
  published build on one database compared `equivalent`. Nothing
  published moves.

## knowledge 0.4.32

- [`knw_link_flow()`](https://newgraphenvironment.github.io/knowledge/reference/knw_link_flow.md)‘s
  parent flow and
  [`knw_link_regulated()`](https://newgraphenvironment.github.io/knowledge/reference/knw_link_regulated.md)’s
  dam snap give an equidistant tie to the lower `linear_feature_id`, so
  two databases holding one build read them identically
  ([\#161](https://github.com/NewGraphEnvironment/knowledge/issues/161)).
  Grading reads the parent flow live, so the next grading moves the size
  of about 630 tied segments on any build; the next evidence build moves
  the flow on the tied visits and the two tied dams’ placement. Nothing
  published moves until the next retune.

## knowledge 0.4.31

- Each grade table and each published set now carries a provenance
  receipt in crate’s shared shape
  ([\#154](https://github.com/NewGraphEnvironment/knowledge/issues/154)),
  so a rebuild can be compared with the archived copy and answered
  identical, equivalent within a declared rounding, or different.
  `scripts/0320` writes `<key>_grades_receipt.json` beside each grade
  table and its record
  ([`knw_grade_receipt_write()`](https://newgraphenvironment.github.io/knowledge/reference/knw_grade_receipt_write.md)),
  and `knw_publish(receipt =)` writes `receipt.json` beside each set’s
  manifest from `scripts/0325`. What each output is judged on, and its
  roundings, are declared in `inst/receipt/<output>.yaml`
  ([`knw_receipt_keys()`](https://newgraphenvironment.github.io/knowledge/reference/knw_receipt_keys.md));
  they are provisional until
  [\#158](https://github.com/NewGraphEnvironment/knowledge/issues/158)’s
  measurements revise them. Promotion and the archive check and carry a
  grade receipt, and a resumed `0320` regrades a kept table whose
  receipt does not name its record. knowledge now imports crate (\>=
  0.13.0). Nothing published moves: the first receipts arrive with the
  next retune.

## knowledge 0.4.30

- `DESCRIPTION` carries knowledge’s concept DOI
  (`Config/DOI: 10.5281/zenodo.23990335`), minted when Zenodo archived
  v0.4.29, so `citation("knowledge")` and each article’s software
  citation print it
  ([\#155](https://github.com/NewGraphEnvironment/knowledge/issues/155)).

## knowledge 0.4.29

- A new article, “Splitting streams at fish records shifts the steepest
  slope mapped as habitat” (`vignettes/stream_splits.Rmd`,
  [\#149](https://github.com/NewGraphEnvironment/knowledge/issues/149)),
  shows on our own records how where link cuts a stream changes the
  slope a fish habitat definition is tested on: chinook rearing’s
  steepest slope is 13 % on link’s full network and 9 % on its minimal
  network, which leaves out the cuts at fish records, crossings and
  hand-mapped habitat. Its data come from `data-raw/cut_points_stage.R`,
  `data-raw/vignette_cut_points.R` and
  `data-raw/vignette_cut_points_places.R`, and the methodology article
  gains a short section that answers the question and links it. All
  three articles now cite `link`, `fresh` and `wet` from their own
  [`citation()`](https://rdrr.io/r/utils/citation.html), with their
  concept DOIs (`data-raw/vignette_bib.R`). Nothing published moves.

## knowledge 0.4.28

- Chinook rearing is scored, graded and compared on every setup that
  exists, on one flow load, range and evidence, so the network and the
  gradient are the only differences
  ([\#120](https://github.com/NewGraphEnvironment/knowledge/issues/120)).
  [`knw_parent_read()`](https://newgraphenvironment.github.io/knowledge/reference/knw_parent_read.md)
  reads link’s `streams_parent` and holds it to both builds, and
  `scripts/0310` joins it with `PARENT=TRUE`.
  `knw_link_segments(gradient =)`, grading,
  [`knw_compare_rules()`](https://newgraphenvironment.github.io/knowledge/reference/knw_compare_rules.md)
  and the archive take a gradient source (the segment’s own, its minimal
  parent’s, or its Atlas line’s). `scripts/0320` makes a graded setup
  with `SETUP=1`, and promotion refuses any run tuned on another
  gradient than the segment’s own. The full network reading the parent’s
  gradient picks the minimal network’s rule (a 9 % limit) exactly. The
  published 13 % lies outside that region, and applying the minimal rule
  on the full network loses 1,042 of 87,606 km through the near-river
  exception’s distance, which the parent table does not carry
  (`research/minimal_network_tuning.md`). Nothing published moves.

## knowledge 0.4.27

- Every species is retuned, graded and compared on link’s new provincial
  `default` build, and that run is promoted into the published tables
  ([\#145](https://github.com/NewGraphEnvironment/knowledge/issues/145)).
  The build models neither rainbow trout nor kokanee, so
  `knw_tune_run(modelled =)` writes `not_modelled` for a species with no
  access value in the evidence, and rainbow trout rearing’s published
  rule is retired. Against the previous run, bull trout spawning,
  chinook rearing (11 to 13 %) and grayling rearing move outside its
  region, and bull trout rearing’s move is a reshuffle among near-equal
  rules (`research/habitat_thresholds_tuned.md`).
  [`knw_build_record()`](https://newgraphenvironment.github.io/knowledge/reference/knw_build_record.md)
  and `0300` read only the rows of link’s run log that belong to the
  build, since a provincial run leaves the previous run’s rows in place,
  and `0300` takes `SETTLE_TAG=` for a build compared before it is
  promoted. Both articles follow the new run.

## knowledge 0.4.26

- The chinook rearing article leads with the answer and the Bulkley map,
  then one before/after table, a figure of why a nearby river matters
  (the fitted chance of a catch by distance to a river, per stream
  flow), how sure the choice is, and how it was done in a table that
  links the methods article
  ([\#143](https://github.com/NewGraphEnvironment/knowledge/issues/143)).
  The methods article opens with what bcfishpass’s map was for and what
  tuning adds, and now holds the one-SE and cross-validation citations.
  Several statements are now exact where the old prose was loose: the
  Bulkley map’s three causes of change, a coded site out of reach is
  dropped, and each site and group count names its population. No code
  change.

## knowledge 0.4.25

- [`knw_tune_anchor()`](https://newgraphenvironment.github.io/knowledge/reference/knw_tune_anchor.md)
  sets each tuned key’s pick, from link’s `default` and from its flow
  version, beside the rule the data score best: how far behind it sits,
  in deviance and SE, and how many parts (size test, gradient,
  exception) apart
  ([\#141](https://github.com/NewGraphEnvironment/knowledge/issues/141)).
  It also measures each pick against the best rule a pick may be (in the
  region, with no exception under `d_floor`), since a best a pick may
  not be can never be picked. `scripts/0320` writes these columns into
  every summary and `pick_report.csv`, and
  `data-raw/tune_anchor_check.R` reads saved tables. On the published
  tables the starting point steers grayling, steelhead and coho rearing,
  and on the minimal network bull trout rearing too
  (`research/baseline_anchoring.md`, with grayling rearing’s “before”
  for
  [\#140](https://github.com/NewGraphEnvironment/knowledge/issues/140)).

## knowledge 0.4.24

- Every species was tuned on link’s provincial minimal network
  ([\#120](https://github.com/NewGraphEnvironment/knowledge/issues/120)).
  That network rejects none of the published rules: each stays within
  one standard error of the best rule. Where a pick moves, it moves
  because the pick is the rule closest to link’s `default`, so each
  tuned rule is only as good as its starting point; recording what each
  baseline rests on is
  [\#139](https://github.com/NewGraphEnvironment/knowledge/issues/139),
  and grayling’s first
  ([\#140](https://github.com/NewGraphEnvironment/knowledge/issues/140)).
  The results are `research/minimal_network_tuning.md`, and the
  candidate run’s tables are archived (`data/archive_index.csv`), not
  promoted. No code change.

## knowledge 0.4.23

- The tuning runs on a second link build beside the published one
  ([\#120](https://github.com/NewGraphEnvironment/knowledge/issues/120)).
  `0310` writes a build of another schema into its own `EVIDENCE_DIR`,
  with a tagged ledger, and refuses the default directory to it; `0300`
  takes `SCHEMA` and `POLL_MIN`, and `0310` takes `SETTLE=` and
  `PARENT_DIR`, joining each visit’s minimal-network parent through the
  new
  [`knw_parent_join()`](https://newgraphenvironment.github.io/knowledge/reference/knw_parent_join.md).
  `0320` takes `DEV_DIR`, `GRADIENT=parent_gradient` and test floors
  (`MIN_WSG`, `FOLDS`), which
  [`knw_tune_promote()`](https://newgraphenvironment.github.io/knowledge/reference/knw_tune_promote.md)
  refuses; `knw_link_access_check(by_group = TRUE)` gives the check per
  group.
  [`knw_build_record()`](https://newgraphenvironment.github.io/knowledge/reference/knw_build_record.md)
  reads link’s output tokens from `<schema>.log`, where link writes
  them, so a tokened build no longer records none. The four-group test
  on link’s minimal network is `research/minimal_network_tuning.md`.

## knowledge 0.4.22

- `inst/NOTICE.md` gives the PSCIS snapshots under `data/<wsg>/` their
  own section: incidental working copies of an “Access Only” catalogue
  layer, not a distribution of PSCIS
  ([\#76](https://github.com/NewGraphEnvironment/knowledge/issues/76)).
  EcoCat, bcfishpass and the modelled flows stay under “Terms not yet
  settled”. No code change.

## knowledge 0.4.21

- The repository is public
  ([\#56](https://github.com/NewGraphEnvironment/knowledge/issues/56)).
  The README’s Learn more links point at the published site: the chinook
  rearing article, the methodology article (newly linked), the function
  reference and the news page. No code change.

## knowledge 0.4.20

- A published article bundle can be rebuilt on any machine
  ([\#119](https://github.com/NewGraphEnvironment/knowledge/issues/119)).
  `scripts/0320` writes a tracked record beside each grade table
  (`<key>_grades_record.csv`, read with
  [`knw_grade_record_read()`](https://newgraphenvironment.github.io/knowledge/reference/knw_grade_record_write.md)),
  which the bundles pin instead of the gigabyte tables, and
  [`knw_tune_promote()`](https://newgraphenvironment.github.io/knowledge/reference/knw_tune_promote.md)
  refuses a key whose record is missing or describes another table. A
  run’s grade tables, records, curves and segments, and its evidence
  build once, are kept in a private, versioned archive
  ([`knw_archive_plan()`](https://newgraphenvironment.github.io/knowledge/reference/knw_archive_plan.md),
  [`knw_archive_put()`](https://newgraphenvironment.github.io/knowledge/reference/knw_archive_put.md),
  `scripts/0336-archive.R`), indexed by version id in
  `data/archive_index.csv`; `PULL=TRUE`
  ([`knw_archive_pull()`](https://newgraphenvironment.github.io/knowledge/reference/knw_archive_pull.md))
  restores the run a checkout’s records name, md5-checked, and
  `scripts/0335` archives each promotion.
  [`knw_build_record()`](https://newgraphenvironment.github.io/knowledge/reference/knw_build_record.md)
  reads link’s output-vocabulary tokens. The methodology article’s
  limits carry the measured site gradient against link’s segment
  gradient
  ([\#121](https://github.com/NewGraphEnvironment/knowledge/issues/121)),
  computed by
  [`knw_site_gradient_visits()`](https://newgraphenvironment.github.io/knowledge/reference/knw_site_gradient_visits.md)
  and
  [`knw_gradient_flips()`](https://newgraphenvironment.github.io/knowledge/reference/knw_site_gradient_visits.md).

## knowledge 0.4.19

- R CMD check runs on every pull request and push to `main` through New
  Graph Environment’s shared workflows (NewGraphEnvironment/flows), so a
  broken example, test or documentation page shows on the pull request
  ([\#98](https://github.com/NewGraphEnvironment/knowledge/issues/98),
  [\#99](https://github.com/NewGraphEnvironment/knowledge/issues/99)).
  Its first runs cleared one warning and two notes:
  [`knw_tune_smoke()`](https://newgraphenvironment.github.io/knowledge/reference/knw_tune_smoke.md)
  documents `folds`, the fixed-effects fit calls
  [`stats::.lm.fit()`](https://rdrr.io/r/stats/lmfit.html), and seven
  examples are wrapped under R CMD check’s Rd line width. No change in
  behaviour.

## knowledge 0.4.18

- [`knw_compare_rules()`](https://newgraphenvironment.github.io/knowledge/reference/knw_compare_rules.md)
  logs which rules’ predicates read the near-river table and returns
  `bin_minutes`, each worker’s timed minutes with and without
  `default`’s own (and without the walk where no other predicate reads
  that table), so a run projects what reading `default`’s flags instead
  of regenerating them would save
  ([\#101](https://github.com/NewGraphEnvironment/knowledge/issues/101)).
  On
  [\#112](https://github.com/NewGraphEnvironment/knowledge/issues/112)’s
  runs `default` took 51 to 74 % of a two-rule key’s classify, overlay
  and connect worker minutes. The cache is parked until link’s reworked
  stream layers are built (`research/database_builds.md`).

## knowledge 0.4.17

- `scripts/0330-compare.R` compares link’s `default` and the reported
  structure (`door`) alone unless `STRUCTURES=all`
  ([\#112](https://github.com/NewGraphEnvironment/knowledge/issues/112)):
  the rules it no longer regenerates took 29 to 33 % of the worker
  minutes on three keys. A reported-only run matches the every-structure
  run’s `default` and `door` rows
  (`data-raw/compare_structures_check.R`).
  `knw_compare_rules(structures = "reported")` resolves the structure,
  refuses one outside the species x rule’s own set, and returns each
  rule’s minutes (`worker_minutes`). The chinook article no longer
  quotes the `free` structure.

## knowledge 0.4.16

- Retuning no longer touches the tracked tables or the articles until
  the operator promotes a run
  ([\#111](https://github.com/NewGraphEnvironment/knowledge/issues/111)).
  `DEV=1 0320` is the check after a change upstream: minutes, no
  database, ending in a pick report
  ([`knw_tune_pick_report()`](https://newgraphenvironment.github.io/knowledge/reference/knw_tune_pick_report.md))
  of each key’s pick beside the published one. A full `0320` and
  `0330 TUNE_DIR=` write ignored candidate runs, and
  `scripts/0335-promote.R`
  ([`knw_tune_promote()`](https://newgraphenvironment.github.io/knowledge/reference/knw_tune_promote.md))
  moves one in, whole or by key, archiving what it replaces so a
  promotion can be undone, then reruns `0325` and the article bundles.
  Before anything moves it refuses a set that `0325` or the bundles
  would refuse. Summaries record their run and evidence ledger, which
  the readers take through
  [`knw_run_ledger()`](https://newgraphenvironment.github.io/knowledge/reference/knw_run_ledger.md)
  rather than the newest ledger on disk.

## knowledge 0.4.15

- A database-bound run checks its connection’s round trip before any
  work
  ([\#110](https://github.com/NewGraphEnvironment/knowledge/issues/110)).
  [`knw_db_latency_check()`](https://newgraphenvironment.github.io/knowledge/reference/knw_db_latency.md)
  stops `0310`, a grading `0320` and every stage of `0330` over a 20 ms
  round trip, with the round trip and what a remote link cost
  [\#92](https://github.com/NewGraphEnvironment/knowledge/issues/92)’s
  comparison, unless `REMOTE=TRUE`; every run logs the round trip and
  whether the override acted, and a refused run writes its log to its
  own file. `0330` also logs each key’s minutes by stage, which
  [`knw_compare_rules()`](https://newgraphenvironment.github.io/knowledge/reference/knw_compare_rules.md)
  returns as `timing`.

## knowledge 0.4.14

- Habitat rules and curves are tuned on the gradient of the link segment
  a site sits on (`segment_gradient`), the gradient link applies a rule
  to and the grade reads, instead of the whole Freshwater Atlas line’s;
  `knw_tune_run(cols = )` names the columns, and every grade table,
  summary and curve records the gradient it was fitted on
  (`curve_grad`), which `0320`, `0325`, `0330` and the article scripts
  compare
  ([\#92](https://github.com/NewGraphEnvironment/knowledge/issues/92)).
  `GRADIENT=fwa_gradient 0320` scores the Atlas line’s gradient as a
  sensitivity. Every key is retuned on
  [\#91](https://github.com/NewGraphEnvironment/knowledge/issues/91)’s
  evidence and both articles redrawn. link cuts a segment at a fish
  record, so 86 % of sites with fish start a segment of their own
  against 10 % without, and the results are on link 0.66.0’s segments,
  before link changed where it cuts streams.

## knowledge 0.4.13

- FDIS site visits are placed on the stream their own 1:50k watershed
  code names where one lies within 500 m
  ([`knw_fdis_place()`](https://newgraphenvironment.github.io/knowledge/reference/knw_fdis_place.md)),
  otherwise on the nearest stream within 200 m, with
  [`fresh::frs_point_snap()`](https://newgraphenvironment.github.io/fresh/reference/frs_point_snap.html)
  in place of `fwa_indexpoint()`
  ([\#91](https://github.com/NewGraphEnvironment/knowledge/issues/91)).
  The limits were set by measurement. The evidence keeps 45,529 visits
  against 40,552. `0310` takes `SCHEMA` and caches its walks. The tune
  tables and the articles still describe the
  [\#73](https://github.com/NewGraphEnvironment/knowledge/issues/73) run
  until
  [\#92](https://github.com/NewGraphEnvironment/knowledge/issues/92)’s
  retune.

## knowledge 0.4.12

- The methodology article, “Choosing habitat thresholds from where fish
  were caught”, now runs from what a threshold is straight to the flow
  chart and the eleven steps; how rules are told apart and where the
  fish sampling records are lost follow the worked snap example, before
  the limits.

## knowledge 0.4.11

- A retune is fast enough to iterate on the database’s host
  ([\#87](https://github.com/NewGraphEnvironment/knowledge/issues/87)).
  Grading walks 500 segments per query (`knw_link_walks(batch =)`) and
  keeps every walk in `knw.walk_cache` (`cache =`), keyed on the flow
  load
  ([`knw_discharge_load()`](https://newgraphenvironment.github.io/knowledge/reference/knw_discharge_load.md))
  and the walk’s code
  ([`knw_walk_md5()`](https://newgraphenvironment.github.io/knowledge/reference/knw_walk_md5.md)),
  so one key regrades in about 4 min with its walks cached, and a cold
  regrade of every key took 53 min, against 191.
  `knw_compare_rules(workers =)` spreads a key’s watershed groups over
  several connections, so one key recompares in 4.5 to 37 min (BT
  rearing 33, against 143); the full recompare is still about 2.9 h,
  bound by the database’s cores
  ([\#101](https://github.com/NewGraphEnvironment/knowledge/issues/101)).
  Every grade table records its `walk_md5`, which `0320`, `0325`, `0330`
  and `data-raw/vignette_chinook.R` compare, and `0320` and `0330`
  refuse a schema built by another run at connect
  ([`knw_build_record()`](https://newgraphenvironment.github.io/knowledge/reference/knw_build_record.md)).
  [`knw_discharge_load()`](https://newgraphenvironment.github.io/knowledge/reference/knw_discharge_load.md)
  refuses a flow comment that does not name the historical load the walk
  reads. `research/database_builds.md` covers what a run reads and what
  a second database needs.

## knowledge 0.4.10

- A methodology article, “Choosing habitat thresholds from where fish
  were caught” (`vignettes/habitat_thresholds.Rmd`), walks the pipeline
  from the FDIS records to the published thresholds in plain language:
  what a threshold and a tuned threshold are, how rules are scored and
  chosen (the standard error, and 1 against 1.96 SE), each of the eleven
  steps with its code and settings, where the fish sampling records are
  lost, and every setting that shapes a result, with where it came from
  and whether it has been tested
  ([\#93](https://github.com/NewGraphEnvironment/knowledge/issues/93)).
  The settings are `inst/method/settings.csv`, each naming where its
  value is held, and `test-settings-register.R` fails when the register
  and the code disagree. The chinook article now says how sites reach
  the network, where segment flows come from and which gradient was
  scored, and cites PCIC’s VIC-GL, Raven and the fwapg fork
  ([\#89](https://github.com/NewGraphEnvironment/knowledge/issues/89)).

## knowledge 0.4.9

- Every species’ threshold is retuned on rebuilt evidence
  ([\#73](https://github.com/NewGraphEnvironment/knowledge/issues/73)):
  FDIS visits on wet’s 2026-10-19 flows, the walk to a river ending at a
  double-line river’s bank with every hop’s gap counted (fresh 0.42.0’s
  rule), a gradient ladder to 30 % for every species, and a second pick
  read from link’s flow version of `default`. The scorer was reorganised
  after two defects surfaced on this evidence: the held-out intercept
  search now minimises the deviance directly, and
  [`knw_tune_smoke()`](https://newgraphenvironment.github.io/knowledge/reference/knw_tune_smoke.md)
  gates every key with a minutes-long run before a grid is scored
  ([\#84](https://github.com/NewGraphEnvironment/knowledge/issues/84)).
  The fit absorbs the watershed-group intercepts and carries a normal
  prior (SD 2.5) on the data-set and era terms
  ([\#83](https://github.com/NewGraphEnvironment/knowledge/issues/83)),
  which made rainbow trout feasible again. The fitted curve takes the
  same prior, and grades are published only for a key whose curve
  predicts held-out groups better than no rule on the curve’s own
  visits: bull trout rearing, chinook, grayling and rainbow are graded;
  bull trout spawning, coho, steelhead and westslope cutthroat carry a
  rule and no grade.
  [`knw_compare_rules()`](https://newgraphenvironment.github.io/knowledge/reference/knw_compare_rules.md)
  sets each tuned rule beside `default` on link’s segments under its
  through-wetland structures, with a GeoPackage per key; the thresholds
  table gains `near_river_scope` and `evidence_md5`; every table a later
  run reads back records the gate, the evidence and the pick, and every
  reader refuses a mismatch. The chinook article and its data are
  regenerated on the new tables, and the eight research files are
  rewritten.

## knowledge 0.4.8

- The tuning’s “within one standard error of the best” is stated as what
  it is, a parsimony rule of thumb fixed before the run, with its
  sources, and the same choice at 1.96 standard errors is published
  beside it
  ([\#79](https://github.com/NewGraphEnvironment/knowledge/issues/79)).
  [`knw_tune_repick()`](https://newgraphenvironment.github.io/knowledge/reference/knw_tune_repick.md)
  replays the pick from a saved tune table at any width, and
  `data/thresholds.csv` gains `rule_196` and `holds_196` (still
  `knowledge/thresholds/v1`, not uploaded). At 1.96, five of eight
  species × stages keep `default`, though for four of them the stricter
  bar takes in most or all of the rules; chinook keeps its 0.75 m³/s
  flow floor at `default`’s 5.49 % with no near-a-river allowance. The
  chinook rearing article is shorter and plainer, with its sources
  checked against the papers, a bibliography that
  `data-raw/vignette_bib.R` writes from Zotero with the run’s software
  versions, the line-graph figure marking close calls at both bars, a
  chinook 1.96 table, and on the website an interactive Bulkley map on
  Esri’s World Topographic Map
  ([`knw_compare_mapgl()`](https://newgraphenvironment.github.io/knowledge/reference/knw_compare_mapgl.md)).
  The README credits fwapg, bcfishobs and bcfishpass to Simon Norris.
- `inst/CITATION` reads a Zenodo concept DOI from DESCRIPTION’s
  `Config/DOI` when the package has one. It has none yet, so the
  citation is unchanged.

## knowledge 0.4.7

- The README is rewritten to the README convention
  ([\#75](https://github.com/NewGraphEnvironment/knowledge/issues/75)).
  It says what knowledge is and the thresholds it tunes for link’s
  habitat models, maps chinook rearing in the Bulkley under link’s
  `default` rule and the tuned rule (`data-raw/readme_figure.R`), shows
  how to install the package and reach the published FDIS data, and
  reads `data/thresholds.csv` in a short example. DESCRIPTION’s title
  and description say the same. The package gains a hex sticker, a
  citation (`citation("knowledge")`, and `CITATION.cff` kept current by
  a workflow) and `inst/NOTICE.md`, which names each outside data source
  with its terms; the terms of the PSCIS layers and the EcoCat- and
  bcfishpass-derived files are open in
  [\#76](https://github.com/NewGraphEnvironment/knowledge/issues/76).
  [`knw_compare_map()`](https://newgraphenvironment.github.io/knowledge/reference/knw_compare_map.md)’s
  `title` is documented as what it does: it names the interactive page
  and the message when nothing is drawn, and the static map draws none.

## knowledge 0.4.6

- The grade reads every segment at its own distance to a river
  ([\#65](https://github.com/NewGraphEnvironment/knowledge/issues/65)).
  [`knw_grade_species()`](https://newgraphenvironment.github.io/knowledge/reference/knw_grade_species.md)
  used to walk only the segments the rule’s exception could admit and
  read the rest at the 50 km distance cap, which on the joint size and
  distance curve understates any segment near a river: every key was
  affected, and six of the eight walked nothing at all. It now walks
  every accessible segment with a gradient to the pick’s exception river
  (10 m³/s where it has none) and records `dist_status`. The reference
  rate that reads 1 is now taken over the stream branch, the edge types
  the curve was fitted on. Over every accessible segment, river-polygon
  segments would make up most of the top 5 % for chinook, coho,
  steelhead and cutthroat and raise their reference 1.4 to 4 times
  (chinook 0.14 to 0.52); for bull trout, grayling and rainbow the two
  references are within 7 %.
  [`knw_grade()`](https://newgraphenvironment.github.io/knowledge/reference/knw_grade.md)
  gains `ref_rows` and
  [`knw_grade_species()`](https://newgraphenvironment.github.io/knowledge/reference/knw_grade_species.md)
  gains `ref_edge` for this; its `edge_stream`, which limited the walk
  to the stream branch and which no caller set, goes with the walk’s old
  limits. `habitat_grade/v1`, never uploaded, is regraded before its
  first publication, and gains `stream_branch`: off the stream branch,
  on lines through lakes, wetlands and double-line rivers and on other
  connectors, the grade extrapolates the curve past its visits, and
  those lines hold 21–79 % of each key’s km graded 0.8 or more. The
  thresholds, `default`‘s km and the width rules’ km do not move; the
  flow-ruled tuned rules move by under 0.3 % because wet republished the
  segment flows the same day (NewGraphEnvironment/wet#103), and retuning
  on those flows is
  [\#73](https://github.com/NewGraphEnvironment/knowledge/issues/73).

## knowledge 0.4.5

- [`knw_tune_run()`](https://newgraphenvironment.github.io/knowledge/reference/knw_tune_run.md)
  gains `grid_args`, passed to
  [`knw_tune_grid()`](https://newgraphenvironment.github.io/knowledge/reference/knw_tune_grid.md),
  and reads a cached score back only for the grid it was scored on
  ([\#67](https://github.com/NewGraphEnvironment/knowledge/issues/67)).
  `scripts/0322` scored chinook rearing on gradient limits up to 30 %:
  the best rule moves from 9 % to 15 %, and every limit from 7 to 30 %
  has rules in the region, but choosing among the longer ladder loses to
  `default` under nested selection. `CH_rear_v1` keeps 9 %; extending
  the ladder for every species is
  [\#68](https://github.com/NewGraphEnvironment/knowledge/issues/68).
  The chinook rearing article says so.

## knowledge 0.4.4

- A pkgdown article, `vignette("chinook_rearing")`, explains in plain
  language how the chinook rearing threshold was chosen from the
  province’s electrofishing records and what it changes on link’s
  segments, with a Bulkley map, a zoom and three labelled example
  segments
  ([\#62](https://github.com/NewGraphEnvironment/knowledge/issues/62)).
  Its data are written by `data-raw/vignette_chinook.R` to
  `inst/vignette-data/`, and a test fails when a tracked source moves
  on.
  [`knw_compare_map()`](https://newgraphenvironment.github.io/knowledge/reference/knw_compare_map.md)
  gains `ncol`, `panels`, `mark`, `lwd`, `legend` and `labels`; its
  default output is unchanged. The package now declares R \>= 4.1.0.

## knowledge 0.4.3

- One evidence build, one tuning run and one comparison across species
  and life stages, as package functions on link’s province-wide
  `default` run
  ([\#57](https://github.com/NewGraphEnvironment/knowledge/issues/57)):
  `knw_fdis_visits()`,
  [`knw_link_place()`](https://newgraphenvironment.github.io/knowledge/reference/knw_link_place.md),
  [`knw_link_flow()`](https://newgraphenvironment.github.io/knowledge/reference/knw_link_flow.md),
  [`knw_link_width()`](https://newgraphenvironment.github.io/knowledge/reference/knw_link_width.md),
  [`knw_link_walks()`](https://newgraphenvironment.github.io/knowledge/reference/knw_link_walks.md),
  [`knw_link_barrier_dnstr()`](https://newgraphenvironment.github.io/knowledge/reference/knw_link_barrier_dnstr.md),
  [`knw_bcfishobs_match()`](https://newgraphenvironment.github.io/knowledge/reference/knw_bcfishobs_match.md)
  and
  [`knw_link_access_check()`](https://newgraphenvironment.github.io/knowledge/reference/knw_link_access_check.md)
  build the evidence;
  [`knw_tune_grid()`](https://newgraphenvironment.github.io/knowledge/reference/knw_tune_grid.md),
  [`knw_tune_score()`](https://newgraphenvironment.github.io/knowledge/reference/knw_tune_score.md),
  [`knw_tune_curve()`](https://newgraphenvironment.github.io/knowledge/reference/knw_tune_curve.md),
  [`knw_grade()`](https://newgraphenvironment.github.io/knowledge/reference/knw_grade.md)
  and
  [`knw_tune_run()`](https://newgraphenvironment.github.io/knowledge/reference/knw_tune_run.md)
  score every rule of each species and stage on held-out watershed
  groups, pick, fit the joint curve and grade every segment;
  [`knw_thresholds_table()`](https://newgraphenvironment.github.io/knowledge/reference/knw_thresholds_table.md)
  and
  [`knw_publish()`](https://newgraphenvironment.github.io/knowledge/reference/knw_publish.md)
  write the thresholds and grade tables;
  [`knw_compare_rules()`](https://newgraphenvironment.github.io/knowledge/reference/knw_compare_rules.md),
  [`knw_floodplain_ha()`](https://newgraphenvironment.github.io/knowledge/reference/knw_floodplain_ha.md)
  and
  [`knw_compare_map()`](https://newgraphenvironment.github.io/knowledge/reference/knw_compare_map.md)
  show what a rule changes on link’s segments (km, graded km, floodplain
  hectares, maps). Scripts `0300`–`0330` run them.
- Eight species × stage fit. `default` is outside the one-SE region for
  every species but grayling; chinook’s size floor settles at 0.75 m³/s;
  bull trout spawning fits but is weak. `data/thresholds.csv` and
  `data/thresholds_groups.csv` carry the result in link’s parameter
  names; `0290`, `0294` and `0296` write their tables from the new
  build, and `0291`–`0298` read the published v2 visit tables
  (`0299 PULL=TRUE VERSION=v2`). Results:
  `research/habitat_thresholds_tuned.md` and one file per species.

## knowledge 0.4.2

- The README points at the published FDIS visit tables’ second release,
  `knowledge/fdis/v2/`, which keeps one copy of a survey loaded under
  several collection ids and carries the crosswalk from v1’s
  `site_visit` ids
  ([\#35](https://github.com/NewGraphEnvironment/knowledge/issues/35)).

## knowledge 0.4.1

- The package now sits at the repository root and installs with
  `pak::pak("NewGraphEnvironment/knowledge")`. `DESCRIPTION` gains `URL`
  (the new pkgdown site and the repository) and `BugReports`, and the
  [`knw_pscis_pull()`](https://newgraphenvironment.github.io/knowledge/reference/knw_pscis_pull.md)
  example connects through the standard `PG*` environment variables.

## knowledge 0.4.0

- New evidence variable `instream_flow`: a flow need, the water a life
  stage needs while it is in the stream, kept apart from `discharge`,
  which is stream size (usually the MAD an intrinsic-potential model
  filters on). It takes `m3/s`, `cfs`, `percent MAD`, a `percentile` or
  a `percent exceedance`, and a `metric` naming the flow statistic it is
  held to (`instantaneous`, `daily_mean`, `7day_low`, `monthly_mean`,
  `monthly_median`, `unstated`). It carries no `parameter` or
  `model_id`, and the `*_mad_*` parameters now sit on `discharge` rows
  only. A `7day_low` row needs a note giving its return period.
- `depth` and `velocity` read in the unit the source wrote: `cm` and
  `ft` for depth, `cm/s` and `ft/s` for velocity, as well as `m` and
  `m/s`. A channel’s bankfull depth is stream size and reads as
  `m bankfull`.
- Rows that changed variable or unit, so a filter on the old values
  returns fewer rows: data row 121 (a migration low flow, now
  `instream_flow` and coded `SALMON`), rows 250, 257 and 264 (bankfull
  depths, now `m bankfull`), and rows 497 and 498 (redd velocities, now
  `cm/s` as quoted).

## knowledge 0.3.1

- New evidence variable `groundwater`: upwelling, hyporheic exchange and
  springs. It takes no unit, so a `groundwater` row is a statement with
  no value, until a source gives an upwelling measure.

## knowledge 0.3.0

- [`knw_literature_read()`](https://newgraphenvironment.github.io/knowledge/reference/knw_literature_read.md)
  requires a `metric` column, after `unit`: which statistic a
  temperature value is (daily maximum, MWMT, 7DADM, MWAT, 7DEC, a
  weekly, monthly, August, summer or annual mean, a constant laboratory
  exposure, or `unstated`), or which window a degree-day total
  accumulates over (`growing_season`, `to_hatch`, `to_emergence`,
  `annual`). A table without the column is refused. A temperature-family
  value needs a metric that fits its variable; a `none` row may name the
  one it searched for; every other row leaves it blank.
- New evidence variables `degree_days` (`degC-day`) and
  `air_temperature` (`degC`). Air temperature is its own variable
  because intrinsic-potential models use it as a proxy for water
  temperature. A cited `degree_days` row needs a `note` giving its base
  temperature.
- A `none` row may carry `bound`, naming the limit that was searched
  for.
- New `kind` `lab`: a laboratory or hatchery measurement (a lethal
  limit, CTmax, survival or growth at held temperatures, a development
  time in degree-days), which is not expert opinion.
- A `qual` row is refused a value: it is a statement, and a value on it
  would be counted as evidence it is not.

## knowledge 0.2.1

- [`knw_literature_vocab()`](https://newgraphenvironment.github.io/knowledge/reference/knw_literature_vocab.md)
  adds `elevation` to the `variable` vocabulary, in `m` or `ft`, so a
  source that fits an elevation term (a watershed-scale occurrence
  coefficient, say) can be recorded. Other units are refused.

## knowledge 0.2.0

- [`knw_ip_read()`](https://newgraphenvironment.github.io/knowledge/reference/knw_ip_read.md)
  and
  [`knw_ip_vocab()`](https://newgraphenvironment.github.io/knowledge/reference/knw_ip_vocab.md)
  read and validate the intrinsic-potential model registry: one row per
  model, species and life stage, recording how the model sizes streams
  (`flow_metric`, `flow_source`, `flow_inputs`, `flow_surrogate`), its
  valley-confinement variable and whether it was validated against fish,
  each claim with a verbatim quote.
- [`knw_literature_read()`](https://newgraphenvironment.github.io/knowledge/reference/knw_literature_read.md)
  requires a `model_id` column (its value may be blank), linking a
  threshold to the registry model that uses it. A table without the
  column is refused.
- `parameter` is now a controlled vocabulary (the habitat-model
  parameter names, in
  [`knw_literature_vocab()`](https://newgraphenvironment.github.io/knowledge/reference/knw_literature_vocab.md)),
  so a misspelt or invented parameter is refused rather than silently
  matching nothing.
- New evidence variables `valley_width_index` (`ratio`) and
  `drainage_area` (`km2`, `mi2`); `cfs` for discharge and `ft` for
  channel width are read as the source wrote them.

## knowledge 0.1.0

- First version: PSCIS pulls by watershed group, GNIS collision checks,
  size classes, and readers for the life-history timing and literature
  evidence tables.
