# Code-check round 3, #448 (branch review)

## Checklist read

- code-check-python.md: in full.
- code-check-r.md, by heading (4 read of 136): "`system2(stdout = TRUE)` warns on a non-zero exit instead of
  raising, so a `tryCatch(error =)` around it never fires"; "A `data-raw/` script must load the source tree, not the
  installed package"; "Postgres row order is never fixed unless the query fixes it, so a pick, a float sum and a
  presence check can each depend on it"; "`$` on a list partial-matches, so a longer sibling key answers for a missing
  one". 132 not read.
- code-check-spatial.md, by heading (3 read of 101): "FWA `upstream_route_measure` misses the next segment's start";
  "A Freshwater Atlas main stem's downstream end lies on the receiving river's centreline, not at the confluence";
  "FWA main flow is not edge type 1000 alone". 98 not read.
- code-check-shell.md: none read (no shell in the diff; the two `system2("git", ...)` calls are covered by the R
  heading). 77 not read.
- code-check.md: the prose of all fourteen H3s under `## Mechanisms`, table rows skipped; nothing under "Rules that
  stand alone" or later.

## The mechanism behind rounds 1 and 2

Each guard and each sentence is a restatement written from the artifact its author had in hand, and is then
checked against that same artifact rather than against what the code (or the cited source) actually reads:

- **Run record.** The wet tokens are read from the manifests (the ledger) and the post-read check re-reads the
  manifests again; nothing after the reads looks at the objects the reads fetched. The verify-before step is the only
  contact with the served bytes. Two hand lists happen to agree today: `read_parts()`'s filter and the parts
  `wet_segment_parts()` picks (all 43 historical parts, since no `segment_monthly` part code is a four-letter group),
  and the clean-tree path list and the tracked files the script reads.
- **Prose.** Sentences compress the log, the tables and wet's `research/monthly_error.md`; each compression carries
  the writer's frame (a scope word, "manifests unchanged") instead of the source's, which is the "Compression runs both
  ways" shape. Round 1 and 2's prose findings, and finding 2 below, are all one quantifier or scope wider than the
  source.

## Every input the script reads, against what the run record and log name

| input (script line) | token that stands for it | covered? |
|---|---|---|
| the script itself; `R/` through `sys.source("R/run_ledger.R")` (51) and `load_all()` (54) | `knowledge_commit` = HEAD, refused when `git status --porcelain` lists the script or `R/` (70-75) | yes (untracked files show: `status.showUntrackedFiles` is unset here) |
| `data/window_low_flow_run.csv` (80): normal, min_normal, min_p10, min_frac, hydat_release | clean-tree list + commit; the constants also written to the run record | yes |
| `data/window_low_flow_gauges.csv` (177, 330): stations, lon/lat, areas, snap and lake flags, known answer rows, the six medians | clean-tree list + commit | yes |
| `HYDAT` env / `tidyhydat::hy_default_db()` (87); daily flows via `wet_station_daily(hydat =)` (221, reads `DLY_FLOWS` of that file) | `hydat_release` from the same file's VERSION table, held to the run227 release (89-93) | yes (the file's own release stamp; path deliberately not recorded) |
| installed wet's code (every `wet::`/`wet:::` call) | `wet_version`, `wet_commit` (`RemoteSha`, 40 hex, 95-99) | yes; a `local::` install writes no `RemoteSha` (checked on two locally installed packages here), so it is refused |
| option `wet.catalog_url` (inside `wet::wet_catalog()`, 104) | `wet_catalog` = `attr(catalog, "manifest")` | yes |
| option `wet.traits_catalog_url` (105) | `wet_traits_catalog` | yes |
| monthly manifest JSON (104) | URL, `built`, digest of the 43 parts' key+md5 | yes for the manifest |
| traits manifest JSON (105) | URL, `built`, digest of the BULK part's key+md5 | yes for the manifest |
| the 43 `segment_monthly` parquet objects read by duckdb (362) | the digest (manifest md5 strings), tied to the served object by a HEAD ETag/size check **before** the reads only (115-119); after the reads only the manifests are re-read (364-367) | **partly: finding 1** |
| the BULK `segment_traits` parquet object (201) | as above | **partly: finding 1** |
| database (reach 131-174, snap 185) | none; bounded by the reach stops, `reach_segments`/`reach_km` and snap = tracked | accepted tradeoff |
| duckdb's httpfs extension (`INSTALL httpfs`, inside wet) | none | toolchain context, not identity |
| constants in the script (blue lines, need, wet doc sha, km range) | commit | yes |
| `LOG` env (52) | output only | n/a |

## Every prose sentence with a number or quantifier the diff wrote or changed

`research/segment_low_flow.md`

| line | claim | evidence | verdict |
|---|---|---|---|
| 6-8 | knowledge 4f4801b, wet 0.13.7 at 593877b, catalogue 2026-12-05, tree 2026-12-04, HYDAT 2026-10-19; rerun byte-identical tables and record | run csv; the two logs differ only in start/finish lines | holds |
| 10-11 | 20 of 45; 7 of 13 | log | holds |
| 12 | typical 1.12, dry 0.42 m³/s | 1.64659 × 0.6832 = 1.125; × 0.2547 = 0.419 | holds |
| 12-14 | 117 km; 74 km normal, 32 km more typical, lowest 11 km between the Morice and Buck Creek dry only | reach csv 116.598, 73.54, 32.018, 10.632; parquet: dry-only stretch 0 to 10.632 km, area drops 567.3 km² at 10.632 km | holds |
| 14-16 | routed 1.6 × gauge; scaled, every segment above Buck Creek with a flow (105.6 km) under in a normal September | log 1.60; routed gauge_scaled 105.559 normal, 10.632 dry (all below 10.632 km), 0.407 no flow | holds (routed) |
| 16-17 | BULK box ≥1,000 km², lake outlets left out, dry September 25 to 77 %, 08EE003 lowest | log September table 25.47 to 76.73; eight gauges listed, 08EE003 = 25.47 | holds |
| 29-31 | 1981 0.39, 1984 5.00, 1991 0.37, 1996 6.07; 7 under 1, 8 at or under 1.1, 1989 = 1.1007 | log; recomputed from the 2026-10-19 HYDAT: 1989 1.10067, 1994 1.09820 | holds |
| 40-41 | 2,319 km², 1.1 km above the Morice, 45 Septembers 1931-2024 with 80 % of days, 19 in 1981-2010 | log, run csv | holds |
| 43-47 | table 45/20, 19/8, 13/7 | log | holds |
| 49-51 | normal 1.65, median 68 %, p10 25.5 % (27.0 %); 63 % of days, driest tenth every day | log (0.63, 90th percentile 1.00) | holds |
| 55-56 | 295 segments, 117 km, 102 river, 9 lake, 6 wetland; two flows on 293 | log | holds |
| 61-62 | 68 %, 25.5 % | log | holds |
| 64-65 | two segments (0.4 km, one lake) no flow in either source | parquet: 17080016 river 0.076 km, 17094384 lake 0.332 km, NA in both sources | holds |
| 67-72 | the four rows | reach csv `all` rows, gauge readings | holds |
| 75-77 | Buck Creek 567 km² joining 10.6 km up; typical stretch to about 43 km | parquet: area drop 567.3 at 10.632; typical ends 42.726 km | holds |
| 77-80 | scaled: below Buck Creek reads as the gauge; above it normal on routed, at least typical on the balance | gauge_scaled: balance typical 20.708 + normal 84.85 above 10.632 | holds on the gauge ratios, the section's definition (on the size ratios the scaled balance has 19 km above Buck Creek dry only, but that reading is introduced in the next section) |
| 80-82 | river lines 58.8 / 32.0 / 10.6 | reach csv river rows | holds |
| 82-83 | 15 km lake+wetland, 14.7 km normal in every reading but balance published; 0.5 km lake dry only; 0.3 km no flow | reach csv lake/wetland rows (8.733 + 5.977; 0.488; 0.332) | holds |
| 87-89 | 8 gauges, 25-77 % (median 60 %); chinook spawning 27-85 % (median 71 %); 08EE003 lowest in both | log tables; tracked csv: 08EE003 chinook spawning p10 27.46, lowest of the eight | holds |
| 90-92 | 0.99 vs 0.42; 1.48 vs 0.58 | 1.64659 × 0.6008; 2.09854 × 0.7071 = 1.484, × 0.2746 = 0.576 | holds |
| 93-94 | 42.7 km, none, 23.4 km, 19.0 km | log | holds |
| 98-99 | 1.60, 5.11; 19 normal Septembers, model 30 years | log | holds |
| 100-102 | "Province-wide ... median 17 % high in July and August, high in every size class (11 to 33 %), and its lowest September 21 % above the observed one; ... no September mean error" | wet 593877b `research/monthly_error.md` lines 9, 36 (province, 283 shared gauges) and line 101 (Fraser benchmark: 87 shared Fraser gauges) | **17 % and 11-33 % hold; 21 % is Fraser-only: finding 2** |
| 103-105 | balance as published the only gauge-ratio reading leaving any clear (42.7 km) | reach csv: clear 0, 0, 42.65, 0 on the gauge readings | holds |
| 110-112 | 0 m; contiguous; 105 to 130 km | log, script | holds |
| 113-116 | 31 gauges; only 08EE003 on the reach; constants | log | holds |
| 117-119 | all 31; counts, normal and both percents at published rounding | script 259-263 (n_years, last_year, n_normal, normal_mean, median, p10) | holds |
| 123-125 | every part read (43 + BULK) held to size and md5 before; "both manifests must be unchanged after them" | script 115-119, 364-367 | **first half holds; "manifests unchanged" is wider than the code: finding 3** |

`research/window_low_flow.md` (diff lines)

| claim | evidence | verdict |
|---|---|---|
| header: the size table's range from the #448 log | log prints it | holds |
| BULK chinook spawning large gauges 27 to 85 % | log 27.46-84.65 | holds |
| range column: 0.5-64, 32-87, 27-85, 0.6-66, 27-74, 26-74 | log | holds |
| 08EE003 27 % vs small median 26 % | tracked 27.46; log 26.05 | holds |
| 74 of 117 km normal, 106 km typical, 1.6 × gauge | 73.54; 73.54 + 32.018 = 105.56; 1.60 | holds (but see finding 4) |
| 1.48 vs 0.58 | as above | holds |
| "Only the upper Bulkley's mainstem is held to a low flow ... no other segment carries one" | script scope | holds |

`NEWS.md`: 20 of 45, 7 of 13; all but 2 of 295; 74 of 117 km, 1.6 ×; 25 to 77 %, lake outlets left out, 08EE003
lowest; counts, normal, median and dry year of the chinook spawning rows of BULK's 31 gauges, same HYDAT release:
all hold (log, reach csv, script 254-263). It now quotes modelled-flow figures: finding 4.

`CLAUDE.md`: "September at every gauge `window_low_flow_gauges.csv` lists under BULK" (31 = 31), "never a flow per
segment" (reach csv has none): hold.

`scripts/README.md`: "every BULK gauge", "window-mean figures of the tracked chinook spawning rows of BULK's
gauges": hold (the tracked table carries no 1981-2010 p10 column; `first_year` is not compared and is not a
window-mean figure).

`research/README.md`: 20 of 45; 7 of 13 in 1986 to 1998: hold.

`inst/NOTICE.md`: HYDAT paragraph's files and the Atlas sentence hold; the modelled-flows bullet omits two files:
finding 4.

Script design note (round-1 item 4), lines 18-21: "at 08EE003 the size class's median dry year is 60 % of normal
where the gauge's own is 25 % (... the two class 43 km ... differently)": holds (0.6008, 25.47, 42.650). "Within a
size class the gauges' dry year runs from about a quarter to most of normal": true of the two larger classes (26.5-75,
25.5-77 in September), not of the under-100 km² class (0 to 67 %): finding 5.

## Findings

- **[severity: fragile]** data-raw/segment_low_flow_flag.R:364-367 (round 2's fix, item 1) — the post-read check
  re-reads both manifests and compares `wet_catalog_digest()`, which is an md5 of the manifests' own `key md5`
  strings; it never looks at the objects duckdb fetched. The only check on the served bytes is
  `wet_catalog_verify()` (HEAD: ETag and size) at lines 115-119, before the reads. A part overwritten at its key
  after that HEAD and before the read at line 201 or 362, with the new manifest landing after line 364 (or never, for
  an in-place repair), is read while the run record names the old digest and every check passes. The parts' keys
  carry no build id (`part-100.parquet` etc.), so a republish overwrites in place. Run `wet:::wet_catalog_verify()`
  on both `parts` frames again after the reads (43 + 1 HEADs) and stop on any `!ok`; that ties the recorded digest to
  the objects as they were at both ends of the reads.
  - **Rule:** code-check.md "A proxy is not the property" ; code-check.md "Verification that reads its own output"

- **[severity: bug]** research/segment_low_flow.md:100-102 and data-raw/segment_low_flow_flag.R:392-395 (the log
  line, round-2 item 2 pinned its commit but kept its wording; also in both committed logs) — "Province-wide, wet's
  `research/monthly_error.md` gives routed flow ... its lowest September 21 % above the observed one". At the pinned
  commit 593877b that figure is in the Fraser benchmark section (line 101), computed at the 87 shared Fraser gauges
  (08J/K/L/M), because routed lowest years exist only from fwapg#42's Fraser per-year files; its own answer line 14
  says "at 37 % of the Fraser gauges". The 17 % and 11-33 % figures are province-wide (lines 9, 36). The Bulkley is in
  the Skeena, so the sentence applies a Fraser-only result to another basin as a province-wide one. Scope the 21 %
  to the Fraser gauges in the script's log string and the research file, and rerun the log.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** research/segment_low_flow.md:123-125 (round-2 item 8, the new "wet's products" bullet) —
  "both manifests must be unchanged after them". The code (364-367) compares only the digest of the parts read: a
  manifest republished with a new `built`, other datasets' parts or new sources passes, and the run record keeps the
  first read's `built`. Say what is held ("the parts read must list the same md5s after them"), or compare the whole
  manifest.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** inst/NOTICE.md, "Terms not yet settled", Modelled flows bullet — it lists
  `data/segment_low_flow_reach.csv`, the log and `research/segment_low_flow.md` as carrying figures from wet's flows
  on Atlas segments, but this diff also writes such figures into `research/window_low_flow.md` ("routed flow as
  published puts 74 of the reach's 117 km ... and 106 km in a typical one, and it reads 1.6 times the gauge") and
  `NEWS.md` (74 of 117 km; 1.6 times), which the pkgdown site publishes. The open-terms inventory (#361) is a hand
  list and misses both. Add them, or reword those two sentences to point at the write-up without the figures.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** data-raw/segment_low_flow_flag.R:18-19 (round-1 item 4's note) — "Within a size class the
  gauges' dry year runs from about a quarter to most of normal": the log's September table puts the under-100 km²
  class at 0.00 to 66.60 % (chinook spawning 0.46 to 64.43), so it holds for the two larger classes only. Scope it to
  the class 08EE003 falls in (1,000 km² and more: 25 to 77 %).
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

(The diff file was checked byte-identical to `git diff $(git merge-base origin/main HEAD)...HEAD`; the changed files
were read from the worktree at HEAD 725e777.)

index, diff and changed files read from file
