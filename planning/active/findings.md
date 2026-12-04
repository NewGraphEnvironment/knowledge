# Findings — Backlog move 23: two new literature stores, kokanee and sockeye, beaver and floodplain (#307)

## Issue context

**If we do it:** kokanee and sockeye, beaver dams and floodplain function each have a searchable store, and `research/kokanee_sockeye.md` offers link a sourced counting rule for kokanee presence. **If we never do:** link's kokanee work stays held, and each memo on beaver or floodplains re-finds its literature.

Backlog move 23 in `planning/backlog.md` (batch 33). Run `/planning-init <this issue>`.

When the plan finds that a batch, or one of its members, is more than one PR's work, it carries the first piece and files each other piece as its own issue naming move 23, for the next `/backlog-sweep` to place in another move.

## 33. Two new literature stores

**Why here:** `0270`, `0150` build and push in one sitting, on the item writes, push log and store keys move 22 fixes; link's open kokanee issue is held on #304's counting rule.

**Touches:** `scripts/0150-store.R`, a new `data/kokanee_sockeye_members.csv`, a new `data/kokanee_sockeye_additions.csv`, a new `data/beaver_members.csv`, a new `data/beaver_additions.csv`, a new `data/floodplain_members.csv`, a new `data/floodplain_additions.csv`, a new `research/kokanee_sockeye.md`, `research/README.md`, `scripts/README.md`, `CLAUDE.md`

**Gate:** collection names and parents, one store per collection, each scope and build list, the counting rule offered to link, and whether #275's search across both stores is `/lit-search`'s or `0150 ACTION=query`'s.

| issue | title |
|---|---|
| #304 | Literature review and source store: telling kokanee from sockeye in BC presence records |
| #275 | Beaver and floodplain literature: two stores, beaver and floodplain |

The issue has one comment, the in-flight claim; it asks for nothing.

## The members, in brief (read 2026-12-04; neither has a comment)

- **#304.** link would mark kokanee present in about 135 watershed groups, up from 4. In 37 of them the kokanee
  records sit in sockeye nursery lakes that anadromous fish can reach, 10 with no record above a barrier, and juvenile
  sockeye and kokanee are hard to tell apart in the field. It asks for a Zotero collection and a store on five topics
  (how surveys tell the two apart; kokanee above barriers sockeye cannot pass; co-occurrence in nursery lakes; native
  against introduced or stocked populations; McPhail 2007 and the provincial range layers as baselines) and for
  `research/kokanee_sockeye.md`, written from the store, with a counting rule link can adopt.
- **#275.** Two stores, `beaver` and `floodplain`, one per Zotero collection, built the way `statistics` was; a search
  across both runs the query on each and merges by score. Scope and build list settled at the gate. Starting points:
  Lokteff, Roper and Wheaton 2013; Pollock et al. 2014; Bouwes et al. 2016; Kemp et al. 2012; a regional report
  search for beaver and salmon in the Bulkley and Morice. Each item checked by DOI before filing; free copies
  searched before a work counts as paywalled.

## Zotero group, measured 2026-12-04

From a guarded copy (cred 0.17.0, `crd_zot_snapshot()`), group 4733734, 2,538 live items.

| collection | key | parent | live members |
|---|---|---|---|
| `sockeye_kokanee` | `RFMHD7P5` | `species` (`9U54XAND`) | 10 |
| `salmon` | `W4425VK5` | `species` | 6 |
| `beaver` | `DJUVBQF2` | `wildlife` (`J7CIHWDH`) | 29 (24 with a PDF, 2 with no key, 2 standalone) |
| `floodplains` | `HKC863YG` | `GIS` (`PDDHJYKU`) | 1 |
| `riparian` | `GXAG7859` | `aquatic` | 29 |
| `process_based_restoration` | `XRZNRMYV` | `aquatic` | 10 |

`RFMHD7P5`'s members: `HSSCTPFA` (activity and behaviour in spawning sockeye), `6GXE6L6W` (COSEWIC 2017, Fraser
sockeye), `6SJIELKT` (age-0 kokanee and predators, a Colorado reservoir), `9L2YJ3MB` (Brett 1971), `JQT2A9EM` (Price
et al. 2019, no PDF), `9YDV6GSD` (Smith et al. 1987, the sockeye symposium), `6TCMRUBX` (Mysis and kokanee),
`3Q2BQTXV` (a Skeena sockeye bibliography, a web page), and two standalone PDFs with no parent (`K4MCXZR7`,
`ZIG4UXLQ`).

Title counts across the group: "kokanee" 26 items (21 with a PDF), "sockeye" 27 (22), "beaver" 35 (31), "floodplain"
24 (19). Nothing tracked in this repository names `sockeye_kokanee` or `DJUVBQF2` outside an archive;
`data/zotero_library_merges.csv` names `RFMHD7P5` by key.

## link's file

`data-raw/logs/presence_check_501/measures.csv` in link's repository (public), one row per group and species: 140
rows for `KO` and 120 for `SK` on link's default branch on 2026-12-04. Columns: `watershed_group_code`,
`species_code`, `n_counting`, `n_sites`, `n_waterbodies`, `n_years`, `n_code_other_group`, `barriers_known`,
`n_above_barrier`, `above_kinds`, `min_class_above`, `max_class_above`, `n_ko_no_lake`, `n_lake_records`,
`n_known_sockeye_lake`, `n_main_stem`, `n_hist_zone`, `elev_min`, `elev_max`, `drainages`, `region`, `subregion`,
`flag`, `present_raw`. The same directory holds `cells.csv`, `groups.csv`, `disagreements.csv`, `recall.csv` and a
`README.md`. link's issue states its counts at link 0.95.1; link's newest tag on 2026-12-04 was v0.105.0, and the
file is byte-identical at both tags (md5 `234bf7d848428d2fde292946b9cac88d`).

Reproduced from the file's `KO` rows on 2026-12-04 (the definitions the plan's Phase 5 script asserts):

| count | definition |
|---|---|
| 140 | `KO` rows: 137 with `flag` `absent_recorded`, 3 with no flag |
| 137 | `flag == "absent_recorded"` |
| 37 | of the 137, `n_known_sockeye_lake > 0` |
| 10 | of the 37, `n_above_barrier == 0` |
| 132 | of the 137, `n_lake_records > 0` or `n_sites >= 2`; left: DRIR, MCGR, OSPK, PARA, STUR |
| 15 | of the 137, `n_above_barrier > 0` and `n_ko_no_lake > 0` |

link's review table is at `inst/extdata/configs/default/wsg_species_presence_review.csv` (the path link's issue
writes, without `inst/extdata/`, does not exist) and differs between the two tags. link's notice has no row for the
measures file; it lists the Province's fish observations as read at run time and not redistributed.

## What the scripts do, as the plan review found and the planner confirmed

- `0270`'s `find_collection()` returns a collection on an exact name match under `--parent`, creates one only when
  the name is nowhere in the group, and exits when the name sits under another parent.
- `0270` files every DOI row as `journalArticle`, applies `override` only to a row with a DOI, tags each item it
  creates with the collection's name, reads a local `pdf` relative to the repo root and a `zotero:` row from Zotero's
  local storage, and on a dry run returns at `would create` before reading any PDF.
- `0150` prints a dropped list only when it replaces an existing store.
- `0280` calls `link::lnk_config("default")` and `pkgload::load_all()`; a research quote passes only as
  `verified_text` or `verified_ocr`; a stray quotation mark fails; a fragment needs four word tokens
  (`RESEARCH_FRAG`); `LOG=` moves its log.
- `data/fdis_species_codes.csv`, rows `KO` and `SK`: "Juvenile kokanee and sockeye cannot be told apart in the
  field", each blocking the other's absence claim.

## Phase 1 (resume on 2026-12-04)

`members_check.sh --batch 33 --skip 275`: `FREE #304`, exit 0.

`RFMHD7P5` re-measured from a guarded copy (cred 0.17.0 `crd_zot_snapshot()`, m4's synced Zotero, 2026-12-04): the
counts under "What exploration found" hold.

| `RFMHD7P5` | before (2026-12-04) |
|---|---|
| live items | 10 (8 regular items, 2 standalone PDFs) |
| with a Better BibTeX key | 8 |
| with a PDF on disk | 9 (all but `JQT2A9EM`) |
| MB on disk | 27.2 |

## Errors Encountered

| Error | Resolution |
|-------|------------|
