# Findings — Tune the habitat definitions and review them on a map (#301)

## Issue context

Other repositories' issue references are written as words here (`link` issue N).

**If we do it:** the tuned fish habitat definitions for bull trout, chinook, coho, grayling, sockeye and westslope cutthroat are drawn on the network link draws, as GeoParquet and PMTiles that a review map reads, first for a few target watershed groups. We can explore them, show them to the people we work with, and learn from what they see. Each species and stage says whether its rule was tuned on fish records or is still link's `default`, and why. When we judge the outputs ready, they are drawn province-wide and a fixed version is released. **If we never do:** the tuned definitions stay in this repo's tables and articles, viewing the habitat they draw needs QGIS, a database and a clone, and errors in them surface only when someone happens to look.

Umbrella for the work. Each member is one piece, planned and run to its PR on its own; this issue holds the order and closes when the last member does. It folds in #220 (fish records, then thresholds, then grades), whose order it keeps.

## Roadmap

1. **Publish for review, on target watershed groups.** The fish records and the thresholds publish as public, versioned sets, as they do now: they are small, and link reads the thresholds by version. The habitat layers and the grades are drawn for a few target groups first, chosen when that member is reached, because we can only look at so much at once, and producing and storing province-wide layers for every review round is more than review needs. They are written to a working path each build overwrites; the bucket keeps a replaced copy for 30 days (`link` issue 334), so a recent mistake can still be recovered.
2. **Review.** A review map reads the layers, for us and for the people we share it with. What we and they notice (errors, omissions, oversights) is weighed, filed as issues where it holds up and retuned where needed, and each new build publishes over the working path. The target groups can change or grow as the work asks. The open tuning work lands here as new versions, not as gates on the first map: grayling's baseline (#280, #281), westslope cutthroat (`link` issue 322, inside `link` issue 480), and the baseline review (#139).
3. **Release, when we judge the outputs ready.** The definitions drawn province-wide, the grades published as a versioned set, and a fixed copy of the layers kept at a versioned path outside the 30-day cycle. The call is ours, on the evidence and our professional judgment; review informs it and does not hold it.

## What is published

The six species, from the promoted run (`20261103_0838`, link's minimal network, promoted 2026-11-13 in #120), as `data/thresholds.csv` holds them:

| species | rearing | spawning |
|---|---|---|
| bull trout (BT) | tuned: MAD ≥ 0.35 m³/s, gradient ≤ 10.49 % | tuned: width ≥ 2 m, gradient ≤ 25 %, near-river exception 1 m³/s within 500 m |
| chinook (CH) | tuned: MAD ≥ 0.75 m³/s, gradient ≤ 9 %, 3 m³/s within 1,000 m | no response: link's `default` |
| coho (CO) | tuned: MAD ≥ 0.1 m³/s, gradient ≤ 5.49 %, 3 m³/s within 2,000 m | no response: link's `default` |
| grayling (GR) | tuned: width ≥ 1.5 m, gradient ≤ 5.49 % | no response: link's `default` |
| sockeye (SK) | no stream rule (lake rearing): link's `default` | no response: link's `default` |
| westslope cutthroat (WCT) | underpowered (6 groups): link's `default` | no response: link's `default` |

So 5 of the 12 species × stage keys carry a tuned rule. Electrofishing does not sample spawning, so spawning is tuned for bull trout only.

The outputs, all in the `fresh-bc` bucket:

| output | where | read by | stage |
|---|---|---|---|
| fish records, `knowledge/fdis/v3` (#219) | `knowledge/`, versioned | anyone (the prefix is public) | 1 |
| thresholds, `knowledge/thresholds/v1` (#219), which link's `default_tuned` reads | `knowledge/`, versioned | anyone | 1 |
| grades: each segment's expected use per species and stage | a private path, overwritten per build | us and the review map, inside the habitat GeoParquet | 1 |
| habitat GeoParquet: one row per segment × species × stage, geometry cut from the Freshwater Atlas at the segment's measures, with the tuned and `default` flags, the grade and the key's status (tuned, underpowered, no response, no stream rule) | link's `habitat/`, overwritten per build | us and the review map | 1 |
| PMTiles of the GeoParquet | link's `habitat/`, overwritten per build | the review map | 1 |
| grades, `knowledge/habitat_grade/v1` | `knowledge/`, versioned | anyone | 3 |
| the released layers | a versioned path outside the 30-day cycle | anyone | 3 |

## Members

| issue | piece | waits on |
|---|---|---|
| #219 | `0325` names the minimal network and publishes the thresholds alone; then upload `knowledge/fdis/v3` and `knowledge/thresholds/v1`, each on Al's word. Code merged in PR #319; `knowledge/thresholds/v1` uploaded 2026-12-04 and checked against its manifest; `knowledge/fdis/v3` remains (16 tables since PR #336), and waits on #365 | #365 merged |
| #339 | The archive's batch of 2026-11-29 stores the `fdis_sites.csv` with #231's site span (`081ef5be…`), and #219 records a fresh `PULL=TRUE` restore that gave it (2026-12-04); every ask met; closes with the 2026-12-04 backlog pass's PR, on the owner's word | - |
| #365 | `0299` publishes v3 from the restored published evidence: names a build from before receipts by its visit tables' md5s, the run archive stores `bcfishobs_fdis_match` and `access_check`, and #219's recipe runs `0290`, `0294` and `0296` | - |
| #276 | Score bcfishpass's example parameter sets on chinook, so the review can say how the tuned rule compares. Done in PR #325 (knowledge 0.7.0): every set trails the tuned chinook rearing rule, 210 to 262 units of held-out deviance behind the best, at about link's `default`; spawning was scored in #323 (PR #362, knowledge 0.10.0) against bcfishpass's known spawning reaches (`research/parameter_sets.md`, "Spawning") | - |
| `link` issue 480 | `default_tuned` reads `knowledge/thresholds/v1` (`link` issues 346, 322 for WCT and 343 for GR) | #219 merged; owner: #139's decision of which method sets link's flow numbers |
| `link` issue 540 | Build `default_tuned`'s thresholds on the parent gradient for the target groups (chosen when reached), with the full and minimal builds, downstream groups and `streams_parent` those groups need, and its habitat export. link's runs at the current version stop at recompute today (`link` issue 531) | `link` issue 480 merged; `link` issue 531 merged |
| #302 | Regrade every key on the tuned build for the target groups, written to a private path link's GeoParquet reads, not to `knowledge/` | `link` issue 540 merged |
| `link` issue 332 | The habitat GeoParquet for the target groups: link's export cut from the Freshwater Atlas at its measures, with the thresholds' status and the grades, to a private working path each build overwrites | #302 merged |
| `link` issue 335 | PMTiles of the GeoParquet, per build, to the same working path | `link` issue 332 merged |
| `link` issue 490 | Stage 3: province-wide `default_parent` build: link's full network, read through the minimal network's slope. Run in link's backlog move 17 (`link` issue 502) | - |
| #303 | Stage 3: `0310` and `DEV=1 0320` on link's new provincial builds; each key's pick beside the published one, so the release is drawn from picks read on the build that draws it. A retune or promotion is on Al's word | `link` issue 490 merged |

Rows 1 and 2 do not wait on each other. `link` issue 490 runs on link's own backlog whenever it is reached; the review does not wait on it.

## To file when reached

- Stage 3, the release: the tuned build and regrade province-wide, `knowledge/habitat_grade/v1`, the GeoParquet and PMTiles at a versioned path outside the 30-day cycle, what "ready" means (the issues we choose to settle first, the rest deferred by name), and whether the release gets a DOI.

## Decided (2026-11-29)

- **Publish, then release.** The work publishes for review first; a release follows when we judge the outputs ready.
- **Target watershed groups first.** Review starts on a few groups, chosen when the tuned build is reached; province-wide layers wait for the release.
- **Link's network draws the layers:** `default_tuned`'s thresholds on the parent gradient. It keeps #220's order: grades only once they sit on the network link draws.
- **link writes the GeoParquet and the PMTiles** (`link` issue 332, `link` issue 335). Habitat and segments are link's to publish (decided in `floodplains` issue 123), and one writer keeps one contract.
- **Grayling publishes on its current pick**, and a new version follows #280.
- **The seven keys with no tuned rule show on the review map** as link's `default`, each labelled with its status (underpowered, no response, no stream rule): review is where a reader says whether a `default` is good enough.
- **PMTiles for the web map, GeoParquet for the data.** PMTiles serves every zoom from one file in the bucket by HTTP range requests: no server, a viewer fetches only the tiles in view, and a private file is read through signed URLs. gq's `gq_mapgl_style()` turns the style registry into MapLibre paint, so the map draws in the same styles as QGIS. Measured 2026-11-28 on chinook rearing's segments where the tuned or the `default` rule draws rearing (410,012 segments in 125 groups, full-resolution lines, 12 columns, GDAL 3.13, from the #92-era comparison GeoPackage):

  | format | size | write | to draw one group (BULK) | to draw the province |
  |---|---|---|---|---|
  | GeoPackage (source) | 184 MB | | | |
  | GeoParquet (ZSTD, bbox column, sorted by group) | 74 MB | 3 s | a reader prunes row groups by group; a browser needs DuckDB-Wasm | the whole file: no generalised geometry |
  | FlatGeobuf (spatial index) | 176 MB | 1 s | about 7.9 MB fetched by range request | the whole file: no overviews |
  | PMTiles, zoom 5 to 13, all 12 columns | 205 MB | 247 s | a few tiles per view | a few tiles per view |
  | PMTiles, zoom 5 to 12, 3 columns | 74 MB | 114 s | a few tiles per view | a few tiles per view |

  A QGIS tile server was set aside: our QGIS Server web map measured 9.0 s for one whole-watershed GetMap of its heaviest theme (2026-11-28), and it needs a host running. GDAL warned that some low-zoom tiles passed 500 kB and were drawn at lower resolution; on target groups the tiles are far smaller, and tippecanoe's feature dropping is the answer if it shows province-wide.

## Not here

- The review map's hosting for the people we work with, and how their comments are collected: shared infrastructure for review across our work (floodplains, study designs and others), tracked outside this repo.
- Retuning and promotion stay with the tuning and the backlog; the baseline review is #139's track.










## Phase 1 measurements (2026-12-23)

- #301's answer line "1 link?s PMTiles member closed on: a" is decision 1, option (a); the "?" is an apostrophe lost in
  transit. Recorded under the plan's decisions.
- Bucket: an unsigned GET of `knowledge/fdis/v3/manifest.json` answered 403, and v2's answered 200, so no v3 is there.
- crate 0.26.0 was already installed; its NEWS since 0.25.0 adds one optional column to link's habitat segment schema
  and nothing to the receipt. `test-receipt.R` with `NOT_CRAN=true`: 0 failed, 0 errors, 0 skipped.
- Database: the default database holds `fresh_default_minimal` with 4,987,761 segments, run `20261102_203300-60ab009d`,
  and wet's 2026-10-24 historical load; one active session (the probe's own).
- Run worktree detached at `origin/main` `12f0bc26`. `PULL=TRUE 0336` restored or kept 30 files. md5s:
  `visits_link` `c746c582…`, `visits_species` `6a2e28f1…`, `walks` `2e0f0f41…` (each grade record's `evidence_md5`),
  `fdis_sites.csv` `081ef5be…`, `bcfishobs_fdis_match.csv` `e39563a1…`, `access_check.csv` `29371f22…`,
  `fish.rds` `8cf27351…`.
- `PLACE=FALSE 0230`: the 26 extract files match `MANIFEST.md5`; 61,388 passes, 73,567 pass × species rows; `fish.rds`
  kept (contents equal). `ONLY=passes 0240` wrote the four pass and age CSVs only.
- `0290`, `0294` and `0296` ran clean; their ledgers (`scripts/logs/habitat/20261223_*_build_ledger.csv`) are
  byte-identical to the 2026-12-05 run's (`command cmp`), including `0294`'s 132 ambiguous placements.

## Phase 2: v3 written locally (2026-12-23, the reference the upload is checked against)

`0299` (local, `VERSION=v3`) wrote all 16 tables through `knw_publish()`'s column-by-column check, 15:46:53 to
15:57:35 UTC (most of it the receipt's table fingerprints). Every row count equals the 2026-12-05 write (#365's archived
`findings.md`). Manifest: `id` `knowledge/fdis/v3`, `supersedes` `knowledge/fdis/v2`, `published_from_commit` `12f0bc2`
(a commit on `main`), each table with its schema, columns and source CSV's sha256.

| table | rows | bytes | sha256 |
|---|---|---|---|
| fdis_sites | 51,587 | 3,168,044 | `813aecda2a6949538329d5ef7fd0d6c8190082e890503c6f1c84be02c81b0832` |
| fdis_repeat_surveys | 1,517 | 23,679 | `7ae28f1d9cd70aadfa399182b97d48e0905355d545fdb50dccf06cb87c30bce4` |
| visits_link | 45,529 | 6,460,102 | `148f344ceb10cec64123cd562a9d5b3cf38edd2e4160d0fa3464803c79c96c00` |
| visits_species | 500,819 | 514,519 | `06d83b655ef6385e811e5b0742cad9d2c1b0cd87af02dd5413a7e921591e1d0c` |
| walks | 775,488 | 6,026,130 | `01d115ff8cda18b50a7fd8b7198556b5804f56513904d3db6a39517c1319c53c` |
| bcfishobs_fdis_match | 212,680 | 4,162,869 | `7d60d5aa686dff2a08b2f655374a391c1207641d1503ac9f36f50f6ad4543303` |
| access_check | 2,193 | 31,425 | `1dca4ecff46616e3dcf6886ad13e8bf8f41679ccf4832914adf1011c0fcb50b9` |
| bt_use_visits | 29,399 | 1,395,037 | `a0dc8533729c596dc70c1b6ab20b7ee368211ac54d9db0a25ebebeaf2a348f01` |
| ch_mad_visits | 24,908 | 1,586,364 | `229f0c650e5e3b1d44f05d8134753a6837f6691c0c73f762d66c399e6bfd6cf8` |
| ch_rule_visits | 24,908 | 2,242,055 | `1ef1f8686ee9d0a5a3d96f0d179dc12d2350016fa0f428e076f0673b03017870` |
| ch_rule_walks | 439,509 | 2,069,887 | `df17e03f9f3e64407d6bcaa930a34146182880a56f4fc9bb1ff5703c2a7eaccb` |
| fdis_passes | 61,388 | 1,057,643 | `7f94bbba6dea00c41c12f94fa396891d66ea7dca6a29b0bb5268cdd11903c2d6` |
| fdis_pass_catch | 73,567 | 697,297 | `5c41b92b72443565c35e180dc116ca37d3d7cb402239ad9fa2037249345a11f7` |
| fdis_catch_age | 66,015 | 433,880 | `898e4edd1531edfbfc275dd8bbf200aa59ccf6c159f77cacb7e0f4e37fdfb4f0` |
| fdis_pass_catch_age | 75,273 | 718,502 | `a5ff8bcfc9503b2056d0e6432da6377c9ffe838b9bfe665c82c1e7f60cee2ff3` |
| fdis_age_codes | 126 | 4,098 | `57a38d9d6f05aca3a45fb65084d36376d3d79f8dc6de4ee479fc8003ed22af7e` |

Receipt (`receipt.json`): output `fdis`; `inputs.evidence.version_id`
`c746c582…;6a2e28f1…;2e0f0f41…` (the visit tables' md5s, a build from before receipts); `inputs.fdis_export.sha256`
`caf35eb3…` (`data/fdis/MANIFEST.md5`); `recipe_id` `466aada7…`. On 2026-12-05 it was `857e6150…`: the recipe carries the
commit it was built at, so a write at another commit has another `recipe_id`.

README: the bucket's `fdis/README.md` (synced to `data/fdis/README.md`) and `data/fdis_README.md` differ only in "Built
from it": the tracked copy describes `<version>/`, adds the `v3` paragraph written for this upload (passes, age tables,
null age codes) and names `v2` and `v1` as the earlier releases. The provenance note above it, when and from where the
extract was received, is the same. `PUBLISH=TRUE` uploads the tracked copy, as designed, so the bucket note gains the v3
paragraph; this branch does not edit it.

## Phase 3: v3 uploaded and verified (2026-12-23)

- `PUBLISH=TRUE 0299` from the run worktree at `12f0bc2`, clean, 15:58:28 to 16:07:16 UTC: "uploaded 16 tables,
  receipt.json and manifest.json to s3://fresh-bc/knowledge/fdis/v3/", then the bucket's `fdis/README.md`.
- Checked against Phase 2's table above, not the rewritten local manifest: an unsigned GET of
  `knowledge/fdis/v3/manifest.json` answered 200, and its 16 tables' sha256, bytes and rows all equal the record (0
  differ); `published_from_commit` `12f0bc2`, `built` `2026-12-23T16:00:39Z`. `receipt.json` answered 200. The bucket's
  `fdis/README.md` is byte-identical to `data/fdis_README.md`.
- `PULL=TRUE NO_SIGN=TRUE VERSION=v3 0299` in a scratch worktree, AWS variables unset: rc 0, all 16 tables restored
  with their sha256 and row counts checked against the bucket's manifest.
- The detection package's pass reader (its pull request 77, merged before this) got a comment giving v3's manifest
  address; no open issue there waited on the upload.
- Both worktrees removed with `git worktree remove`.
