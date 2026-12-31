# data-raw

Scripts that write the package's bundled data and figures. `vignette_chinook.R` writes the data
for `vignettes/tuning-chinook-rearing.Rmd`: it runs once against the saved tuning and comparison tables and
the local database, and writes small files under `inst/vignette-data/`, so the article builds
anywhere, with no database, under `R CMD check` and pkgdown. Rerun it from the repo root after any
`scripts/0320`, `0322`, `0325` or `0330` rerun, and `tests/testthat/test-vignette-data.R` fails until you do.

`vignette_context.R` writes what places the Bulkley map for a stranger (#77): the map group's outline, British
Columbia for the keymap, its towns (Natural Resources Canada's geographical names) and its rivers' names, into
`inst/vignette-data/bulk_context.rds`. `readme_figure.R` draws the README's map into `man/figures/` from the same
bundled data, over Esri's topographic map blended with its shaded relief (fetched as it runs), and
`make_hexsticker.R` the hex sticker; rerun the first two after `vignette_chinook.R`.

`tuning_reports.R` writes `research/tuning/`: one research page per tuned key with a block in
`research/tuning/blocks/`, and the table across every key, from the tracked tables alone (#232). Rerun it after a
promotion (`scripts/0335`), or after editing a block; `tests/testthat/test-tuning-report.R` fails until the committed
pages equal a fresh run.

`public_sweep.py` is the check that nothing public carries a client or project identifier, a host, a database host or
port, a credential path or a private repository's name (#56, moved here by #411). `python3 -I data-raw/public_sweep.py tree`
scans the tracked files; `github` reads issue and PR text through `gh`, `commits` a branch's commit messages through
`git log`, `all` runs those three, and `history` (apart from `all`) reads the earlier revisions GitHub keeps. A mode it
does not know exits 1 with a message. It prints a line per hit and exits 1 on any. In the tree scan a measured false
positive is an allowance in `ALLOWED`: a (file, text) pair. A file name or URL allowance covers that one token, so a prefix
on an allowed slug still shows; a text allowance (a model object's name, one record id) covers every occurrence of that
text in its file. The other modes read no `ALLOWED`: issue, PR and commit text must not spell an allowed token, so say
such a hit in words. `github` accepts one retitle entry instead, which GitHub offers no edit of (`ALLOW_RENAME`, keyed
on the timeline event and the matched text; #463). The project-name pattern itself passes over the backlog sweep's
branch name (`backlog-sweep-` and a year, except just after a lower-case letter and a hyphen), in every mode.

Four scripts are checks, not data: each proves that a faster or different path returns what the reference path
returns, and writes its verdict to `scripts/logs/habitat/`. `walk_bank_check.R` holds the walk's bank rule to fresh's
`frs_near_river()` on one group (#73). `walk_batch_check.R` holds the batched walk to the one-query-per-start walk on
a grade's own starts in one group, and the walk cache's rows to a fresh walk (#87). `compare_parallel_check.R` holds
the comparison with its groups on several workers to the one-connection loop, on two keys (#87).
`compare_structures_check.R` holds the comparison under the reported structure alone to the every-structure run's
rows for `default` and that structure, and times the rules both ways, on three keys (#112). `walk_batch_check.R` and
`compare_parallel_check.R` take
their references with `REF=1` from the code as it stood before #87 and refuse to run that mode on newer code; run
the last three on the database's host.

`site_gradient_check.R` is a measurement rather than a check of one path against another: it compares the gradient
crews measured at FDIS sites with link's segment gradient and the Atlas line's, and counts how often a site lies on
the other side of a published limit (#121; `research/fdis_export.md`). It needs no database, refuses evidence that is
not the build `data/thresholds.csv` names unless `EVIDENCE_CHECK=FALSE`, and takes it from `EVIDENCE_DIR`.

`tune_anchor_check.R` is a measurement too: it reads every saved tuning table in `TUNE_DIR` and sets each key's pick
from link's `default` and from its flow version beside the best-scoring rule, with how far behind and how many parts
apart (`knw_tune_anchor()`; #141, `research/baseline_anchoring.md`). It needs no database and rescores nothing.

`coho_upper_fraser_records.R` lists every coho record upstream of the Quesnel River's mouth from four sources: the
Province's observations, the FDIS evidence, NuSEDS and our own 2025 eDNA samples, whose lab table (`EDNA`) is not public
(#284, #289; `research/coho_upper_fraser.md`). It needs a database with bcfishobs and the Freshwater Atlas, and stops when
a count moves. `nuseds_psf_compare.R` sets each NuSEDS record beside the Pacific Salmon Foundation's version of it and joins
conservation units to designatable units (#285; `research/nuseds_psf.md`); it needs no database.

`grayling_use.R` and `grayling_segments.R` are the capture half of grayling's baseline evidence (#140,
`research/grayling_habitat.md`). The first writes `data/gr_use.csv`: grayling detection by gradient, channel width
and MAD class on the tuning's own GR rearing population, `0291`'s effort-corrected model with stream-bootstrap
intervals; it needs no database and refuses evidence that is not the published build. The second reads Hagen et al.
2026's critical-habitat segments (an EcoCat layer kept in the ignored `data/hagen_segments/`) against the Freshwater
Atlas on the database and logs, by life stage, the gradient, MAD and width those segments span, aggregates only.

`large_river_use.R` and `large_river_records.R` ask whether young chinook, coho, steelhead, westslope cutthroat and bull trout
are caught on large rivers, against the upper flow limits `link` set for rearing where there is one (#549, #564,
`research/large_rivers.md`). The first writes
`data/large_river_use.csv` from the published evidence, with no database: catches by river size on the tuning's own
population with river polygons kept, and, for chinook and coho, the catch rate above the limit against below it, with
stream-bootstrap intervals. Its random draws run in species order, so a new species goes at the end of `limits`. Its log lists,
for cutthroat and bull trout, each river above 10 m³/s in the review map's groups that a visit in the evidence gives a flow for, with the fish lengths. The second reads
the Province's fish observations on the Bulkley, Morice, Elk and Pine main stems from the database (`look` says which species on
which river), leaves out stocked fish and records from creeks, and logs, by life stage, how many lie above each limit.

`fiss_visits_effort_check.R` sets the workbook effort read beside the read before #346's fix to `knw_fiss_visits()`
(taken from git): the sites and species rows that score by group and method, and their seconds. It stops unless
#346's two example sites read as the issue measured them, every row that newly scores is electrofishing, no site read before reads
more seconds, and the total equals a site × pass sum written out without the package. Tracked inputs only, no
database; it logs to `scripts/logs/fdis/`.

`workbook_bcfishobs_class.R` classes each workbook site × species of `data/fiss_site_species.csv` against the
bcfishobs records of its EcoCat report through `knw_bcfishobs_match_workbook()` (#333): matched to a record from an
export collection, matched only to records from other collections, matched to no record, or unmatchable. It logs the
classes by year, species and method, against `0250`'s FDIS judgement, and under each tolerance it was chosen from, and
writes `data/fiss_bcfishobs_class.csv`. It needs the published build's `sites.rds` and the database's bcfishobs;
`TABLE=bcfishobs_<yyyymmdd>.observations` reads a fresh load instead and writes `data/fiss_bcfishobs_class_<yyyymmdd>.csv`,
never the default table (#384). It also reads the units `0250` judges FDIS surveys that match no record: whether the
table holds a record of their report there that day under another species. It stops unless the classes hold every
unit, fish and estimated total of its input and agree with `0250`'s FDIS judgement within a band set before the first
run.

`fiss_effort_area_check.R` holds move 38's reads of the forms (#381, #386, #387, #391) to the tables they write. With
`STAGE=baseline`, after `0220` and `0250` rerun on the code before the fixes, the rerun reproduces the tracked tables at
`BASE` (CSVs byte for byte bar the two reconcile rows naming the database, GeoPackages by content); by default, after the
fixed scripts, each tracked table against `BASE` stops on any column outside its expected moves, the site tables'
effort equals a distinct-pass reading of the forms written without the package, site 17042:72 reads 327 s, and report
17042's 144 estimated totals are kept as `n_estimated`. No database; it logs to `scripts/logs/fdis/`.

`fiss_seen_candidates.R` finds the Step 2 rows whose comment may say fish were seen and not caught (#403): a wide
case-insensitive word search over every comment of each report's owner group, written to `scripts/logs/fdis/` keyed as
`data/fiss_seen_rows.csv` keys a row, with the rows found by their observation method marked. The list itself is read
row by row from those candidates, one line per form row read, and is tracked; the search only says which rows to read.

`fiss_seen_check.R` holds move 43's changes (#402, #403) to the tables they write. With `STAGE=baseline`, after `0220`,
`0225` and `0250` rerun on the code before the fixes, the rerun reproduces the tracked tables at `BASE` (CSVs byte for
byte bar the reconcile row naming the database, GeoPackages by content); by default, after the fixed scripts, each
tracked table against `BASE` stops on any column outside its expected moves. No database; it logs to
`scripts/logs/fdis/`.

`minimal_network_check.R` sets two evidence builds of the same groups beside each other, one on link's full network and
one on its minimal network (#120; `research/minimal_network_tuning.md`): the visits placed,
the walks and outcomes, access per group, each visit's minimal parent, and with `STORED=TRUE` link's stored habitat km
per group from the database. `segment_gradient_check.R` takes `EVIDENCE_DIR` as well, and tags its log by it.

`cut_points_stage.R`, `vignette_cut_points.R` and `vignette_cut_points_places.R` write the data for the cut-points
article (`vignettes/tuning-stream-splits.Rmd`; #149). The first runs on the database's host: it copies the
evidence of three networks, chinook rearing's four setup runs and the geometry of the streams the article draws into
the ignored `data/stage/cut_points/`, each file held to its run, with a manifest. The second reads only that stage and
logs written once, holds the premise, the setups and the other species' counts to the logs that report them and the
transfer's totals to the setups' km, chooses the examples by rules fixed in the
script, and writes `inst/vignette-data/cut_points.rds`. The third names the stream each place's stream flows into and
the nearest town (Freshwater Atlas, BC Geographical Names), pinned to that bundle's md5.

`vignette_planning.R` writes `inst/vignette-data/planning_method.rds`, the counts the planning-method article
(`vignettes/planning-method.Rmd`; #1) quotes, from `data/priority_farmed_all.csv` and both layers of
`data/rag_priorities.gpkg`, with no database: what became of each transcribed row, how each point was placed, and how
far a matched crossing lies from the position its row printed. It takes `0162`'s own `parse_utm()`, `rank_priority()`
and `is_crossing_domain()` from that script's text, holds counts only (no crossing, stream or position), and refuses to
run while it, `0161`, `0162` or a source is uncommitted. `tests/testthat/test-vignette-planning.R` fails when any of
those five files' md5 moves. The bundle describes the code as it is and the tables as they were last written, so a
change to `0161` or `0162` means rerunning them first (`0162` with a database, which its clip and stream snap need),
then this script.


`store_key_map.R` writes `data/zotero_key_map.csv` (#338, #374): one row per document of `fraser`, read from cred's
item record (`cred_items`; the store must hold its documents and the record one to one), with its Zotero group item,
citation key and report id, and its watershed group: the extent collections its item sits in (0153's), joined by `;`
for an item in several, or `fraser` for one in `regions/fraser` and none of its extent collections. `0154` reads the report ids and groups from
it, so it runs with no Zotero. It reads Zotero through cred's `crd_zot_snapshot()` and the store read-only (`RAG_DIR=`
to read it from another checkout, `STORES=` for other cred-built stores, `OUT=` to write elsewhere), refuses to run with
its own code uncommitted, and is rerun after any build or update of `fraser`, before `0154`.

`store_rebuild_compare.R` set `fraser` rebuilt through cred beside the harvest store it replaced, document by document,
before the push (#374): each harvest document paired with the rebuilt documents of its item by 5-word shingle overlap,
the pairs under 0.5, the harvest documents and items with no rebuilt counterpart, the rebuilt documents by class, and
the build list's PDFs cred skipped for want of text. It reads the harvest copy, the key map as written from it and
the rebuilt store, so it runs only at a commit whose map is the harvest store's; its output is
`scripts/logs/rag/20261215_0150_374_compare_fraser.txt`.
