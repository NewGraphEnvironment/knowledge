# Code check, round 4: #305 backlog sweep, the terminal enumeration (branch diff a7a0320c...8bb95611)

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all 14 H3s under `## Mechanisms` (table rows and evidence blocks skipped). No other
  heading applies: the diff is planning markdown only.
- `code-check-r.md`, `code-check-shell.md`, `code-check-spatial.md`: no heading read (all unread); the diff holds no
  R, shell or spatial code. The parser run below is soul's, not this diff's.

## What was run

- `backlog_moves.sh list`, `next`, `free`, `lanes` on `planning/backlog.md` at 8bb95611: rc 0 each; `next` is
  `/planning-init #272`, `free` is #272 (lane K) and #308 (lane O); no stderr about a missing waits-on move.
  `unplaced` over the live open list returns #311 and #305 (both accepted).
- Every member issue of batches 29 (#292) and 31 to 40 and every umbrella (#306 to #310, #312, #313) read with its
  comments through `gh issue view --json body,comments`.
- Precedent PRs' file lists: #189 and #298 (Zotero writes and triage), #192, #221, #237, #283, #288 (stores and quoted
  research files), #229, #257, #297 (flow and field-check analyses), #300 and #208 (article wording and bundles), #250
  and #229 (NuSEDS), #293 (move 20's first PR).
- Code read for each batch's named functions and their callers (`0270` `ensure()`, `plain()`, `crossref_item()`;
  every `upload()` caller; `0150`'s cred checks, `snapshot()` and push branch; `0154`'s key-map join; `0250`'s
  species filter; `0310`'s recipe hash of the code table); cred's `NEWS.md` and `crd_store_push()` (R/store.R) for
  0.9.0, 0.12.0 and 0.13.0; cred's release dates.
- `lanes` re-run on a `git archive` copy with batch 37's Touches gaining `CLAUDE.md` (finding 1).
- Public-text scan of every added line and the seven umbrella bodies for host, repo, client and credential terms:
  nothing beyond the `~`-relative resume block round 2 accepted.

## Step 1: files each batch's work must change

Verdict per file: **on** (on the Touches line), or **missing** with whether it hides a clash `waits on` does not
order. "Ordered" includes transitive order (a waits on b, b waits on c: `free` cannot offer a before c is ticked).

| batch | file | verdict |
|---|---|---|
| 29 (#292 edit) | `research/grayling_life_history.md`, `research/README.md`, `CLAUDE.md` | on |
| 29 | `data-raw/bayesian_alignment_check.R`, `tests/testthat/test-tune_repick.R` | missing (round 3); the check script is on no other move, the test on move 8, which waits on 27, which waits on 20: no hidden clash |
| 29 | `research/grayling_habitat.md` (cites `grayling_life_history.md`) | missing; on no other move: no clash |
| 29 | `inst/method/settings.csv`, `scripts/0230-fdis-load.R` and other citers of `fdis_export.md` (#266) | missing if a fold moves a heading they name; settings.csv is on moves 13 and 27 (both wait on 20), `0230` on move 18 (waits on 20): ordered |
| 29 | four members already closed by PR #293 | see finding 2 |
| 31 | `0270` (`ensure()`, `crossref_item()`), `0153` (`upload()`), `0275` and `0276` (its only other callers), `scripts/README.md` | on; `data-raw/zotero_library_triage.py` and `0276` import `0270` only for `db()`, `get_json`, `item_json`, `group_copy`, none of which #286 or #278 change |
| 31 | `CLAUDE.md` | not needed (no line describes the failed-upload or `&amp;` behaviour); move 22 holds it through batch 32 anyway |
| 32 | `scripts/0150-store.R`, `data-raw/zotero_copy_check.R`, `research/zotero_database.md`, `scripts/README.md`, `CLAUDE.md`, `data/zotero_key_map.csv` | on (every file naming `0150`'s `snapshot()` copy, its `-wal` warning or cred#45) |
| 32 | `research/README.md` (row for `zotero_database.md`) | missing only if the row's wording moves; holders 13, 20, 23, 25, 26 are each ordered with 22 (26 through 23): no hidden clash |
| 32 | `scripts/0154-corpus-tag.R`, `data/corpus_tags.csv` | not needed: `0154` joins `basename(origin)` to the key map's `file`, so extending the map's rows for renamed documents needs no code change (round 3's conditional clash with move 11 stands only if the map is replaced) |
| 33 | `0150`, the six new collection CSVs, new `research/kokanee_sockeye.md`, `research/README.md`, `scripts/README.md`, `CLAUDE.md` | on (matches PRs #192, #237, #288) |
| 33 | `scripts/0280-literature-verify.R`, `inst/NOTICE.md` (if the kokanee file is quoted); `data/literature_evidence.csv`, `data/zotero_attachment_verdicts.csv` (as PR #237) | missing, conditional; holders 24 (23 waits 22 waits 24), 25, 26, 28 (each waits on 23): ordered |
| 34 | `data/literature_evidence.csv`, `research/zotero_database.md` | on; the 42 failures are all evidence rows (20261127 logs: research and IP-registry logs fail none), nothing pins the CSV's md5 |
| 35 | new `research/coho_life_history.md`, `0280`, `inst/NOTICE.md`, `research/README.md`, `data/coho_additions.csv` | on |
| 35 | `CLAUDE.md`, `scripts/README.md` (PR #221 edited both) | missing from the batch, on the move through batch 36: no hidden clash |
| 35 | `data/coho_members.csv`, `data/zotero_attachment_verdicts.csv` and `0275` (the two scans #287 says need OCR, as #217 did) | missing, conditional on the gate; verdicts on move 28 (waits on 25), `0275` on 22 and 28: ordered |
| 36 | the listed files | on |
| 36 | `inst/receipt/nuseds.yaml`, `man/knw_nuseds_records.Rd`, `tests/testthat/test-receipt.R` (on a v2 set, as PR #229 changed them), `research/README.md` | missing; the first three are on no other move, `research/README.md` is on the move through batch 35: no hidden clash |
| 37 | new `data-raw/window_low_flow.R`, `data/window_low_flow_gauges.csv`, `research/window_low_flow.md`, `research/README.md`, `inst/NOTICE.md` | on |
| 37 | `CLAUDE.md` | **missing, hides unordered clashes 26-27 and 26-28** (finding 1) |
| 37 | `data-raw/README.md` | missing (PR #283 indexed its scripts there, PR #297 did not); on no other move: no clash |
| 38 | the listed files | on |
| 38 | `README.md` ("Learn more" lists the three tuning articles, lines 70-74) | missing; on no open move: no clash |
| 38 | the existing `vignettes/tuning-*.bib` (rewritten by `vignette_bib.R` when citations move between articles); `scripts/0335-promote.R` (if the outcomes hub has a bundle a promotion reruns) | missing, conditional; `.bib` files on no open move, `0335` on move 13 (27 waits on 13): ordered |
| 39 | the listed files, `research/bayesian_alignment.md` included | on |
| 39 | `CLAUDE.md` (PR #300 edited it), `vignettes/tuning-bayesian-practice.Rmd` | missing from the batch, on the move through batch 38: no hidden clash. PR #300's `research/fdis_export.md` edit was the site span, not wording: not needed |
| 40 | the listed ten files | on |
| 40 | `data/<collection>_members.csv` (PR #298 changed two as merges joined collections) | missing, conditional; the only open holders are move 23's new files, and 28 waits on 23: ordered |
| 40 | `scripts/0270-habitat-collection-build.py` (if personal reads need its helpers) | missing, conditional; on move 22 (28 waits on 22): ordered |

## Step 2: each changed sentence that states a fact

| claim (backlog.md line) | verdict |
|---|---|
| Verified line, 71 open issues, 23 unnamed (34-35) | held: 71 open numbered below 306 (#305 among them); 20 named nowhere in the base file plus #1, #81, #227 left open in ticked batches |
| `0280`'s 2026-11-27 log fails the 42 rows (36) | held: 42 `quote_not_found` in `20261127_literature_verify.csv`; the research and IP-registry logs fail none |
| `0150` checks cred 0.5.0 before build or update, none before push (36-37, 508) | held: `0150-store.R:199` in the build/update branch (update also 0.8.1, `:225`), push branch `:279-285` checks nothing |
| a push below cred 0.9.0 prints every entry; 0.9.0 prints only the pushed store's (37, 40, 507) | held: cred NEWS 0.9.0 (dry run); `crd_store_push()`'s live path prints only store names and returns the manifest invisibly, and `0150` does not print it |
| `0270` sets `publicationTitle` as deposited (38) | held: `0270:402` |
| `0250` keeps no grayling (38) | held: GR has no `species_group` in `data/fdis_species_codes.csv:60` |
| every task of #81 landed in PR #212; #81 closed as done (39, 42, 657-659) | held on the code (`0330` header; the five PNGs in `research/fig/` each cited once); #81 is open, closed by this PR on the owner's yes (accepted) |
| cred 0.12.0 and 0.13.0 released 2026-11-29; WAL-aware read with an exported guarded copy; item record and `crd_store_check()` (39-40, 505-509) | held: tags 2026-11-29T16:18Z and 16:27Z; NEWS names `crd_zot_snapshot()` (#45) and the item record (#53) |
| #223 closed 2026-11-21 (42, 656) | held: 2026-11-21T20:07Z |
| baselines track: #280 next, then #281; #140 done in PR #283 (89) | held: #140 closed by PR #283 (merged 2026-11-26); #139's members table |
| publish track: #301 folded in #220; #219, #276, #302, #303, #76 in #301's order (91-92) | held: #220 closed 2026-11-29; #301's Members table in that order |
| batch 29's members and gates (80, 140, 463-468) | **false** (finding 2) |
| batch 31: `0275` and `0276` compare `upload()`'s return to `"uploaded"`/`"exists"` (494-496) | held (round 2) |
| batch 33: link's open kokanee issue (524-525) | held: link#516 open |
| batch 34: `0280` exits 1 on every run (538-539) | held: logs of 2026-11-26 and 11-27 both fail |
| batch 35: bull trout's and grayling's files are quoted (550-551) | held: `QUOTED_DEFAULT` (`0280:75`); NOTICE's quotes row exists (`inst/NOTICE.md:67-71`) |
| batch 37: wet's monthly error done, donor departures at four streams, an open wet issue on routed PCIC's monthly shape (578-579) | held: wet#6 closed 2026-11-18, wet#118 open, wet#67 open |
| batch 38: #1 left out of move 17 (590-591) | held: #1's History |
| batch 39: found by move 12's second blind pass (605) | held: #299's body |
| single #277: #281 edits the same table; an edit is a new evidence recipe (644-647) | held: #281 gives grayling a `species_group` in `data/fdis_species_codes.csv`; `0310:203` hashes the file into the recipe |
| batch 34's "move 20's quoted folds need it", with move 20 not waiting on 24 (541-542, 145) | held as a soft dependency: the quoted folds are move 20's last PR, and their check reads the research log, which passes; not an ordering error |

## Step 3: each CLASH pair `lanes` prints

28 pairs; every one ordered by a direct `waits on`:

| pair | files | verdict |
|---|---|---|
| 8 27 | `tuning-method.Rmd`, `pipeline.csv` | ordered: 8 waits on 27 (the owner's answer, `progress.md`) |
| 13 20, 13 22, 13 23 | README, CLAUDE.md | ordered: 13 waits on 20, 22, 23 |
| 13 25, 13 26, 13 27, 13 28 | README, settings.csv, CLAUDE.md | ordered: each waits on 13 |
| 18 20 | `research/fdis_export.md` | ordered: 18 waits on 20 |
| 20 22, 20 23, 20 25, 20 26, 20 27, 20 28 | README, `bayesian_alignment.md`, CLAUDE.md | ordered: each waits on 20 |
| 22 23, 22 25, 22 27, 22 28 | `0150`, `0153`, `0275`, `0276`, scripts README, CLAUDE.md | ordered: each waits on 22 |
| 22 24 | `research/zotero_database.md` | ordered: 22 waits on 24 |
| 23 25, 23 26, 23 27, 23 28 | README, scripts README, CLAUDE.md | ordered: each waits on 23 |
| 25 26, 25 27, 25 28 | NOTICE, README, scripts README, CLAUDE.md | ordered: each waits on 25 |
| 27 28 | CLAUDE.md | ordered: 28 waits on 27 |

Cycles: none. The waits-on graph's edges run 8→{12,19,27}, 11→10, 13→{10,12,20,22,23}, 18→{17,20}, 22→{20,24},
23→{20,22}, 25→{13,20,22,23,24}, 26→{13,20,23,25}, 27→{13,20,22,23,25}, 28→{13,20,22,23,25,27}; no move reachable from
20, 22, 23 or 24 reaches back, and nothing waits on 8, 26 or 28.

## Step 4: umbrella bodies against the file

Parsed every backticked path of each umbrella's batch section and its members table against the file's batch section
and Order row:

| umbrella | batch | Touches | members |
|---|---|---|---|
| #306 | 31 | match | #286, #278: match |
| #306 | 32 | match | #130, #290, #14: match |
| #307 | 33 | match | #304, #275: match |
| #308 | 34 | match | #282: match |
| #309 | 35 | match | #287: match |
| #309 | 36 | match | #289, #285: match |
| #310 | 37 | match (both miss `CLAUDE.md`, finding 1) | #227: match |
| #312 | 38 | match | #291, #1: match |
| #312 | 39 | match | #299: match |
| #313 | 40 | match | #295: match |

Moves rows' issue counts (5, 2, 1, 3, 1, 3, 1) equal their batches' member counts.

## Findings

- **[severity: fragile]** `planning/backlog.md:583-584` (batch 37's Touches) and #310's body: the line omits
  `CLAUDE.md`, and the omission hides two unordered lane clashes. Batch 37 adds a tracked table at the root of
  `data/` (`data/window_low_flow_gauges.csv`), and every merged PR that added one edited `CLAUDE.md`'s layout list,
  which names each analysis table with its script and research file: PR #283 (`gr_use.csv`), #296 (`nfc.gpkg`,
  `nfc_coverage.gpkg`), #298 (`zotero_library_merges.csv`), #229 (the NuSEDS and window-flow files). On a copy with
  `CLAUDE.md` added, `lanes` turns `FREE 26 27` and `FREE 26 28` into `CLASH ...: CLAUDE.md` (and `FREE 22 26`
  into a clash already ordered through 23 and 25). Neither is ordered: 27 waits on 13, 20, 22, 23, 25 and 28 on
  those and 27, never 26, so once move 25 merges `free` offers 26 and 27 together, both editing `CLAUDE.md`. Add
  `CLAUDE.md` to the line and #310's body, and by the ordering rule give 27 (and so 28) a wait on 26.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** `planning/backlog.md:80`, `:140` and `:463-468` (move 20's row, Order row 29 and batch
  29's section, all rewritten by this branch to add #292): they present batch 29 as untouched, with nine members and
  two open gates, but PR #293 merged on 2026-11-28 (its merge d08746f7 is an ancestor of a7a0320c, the commit the
  2026-11-30 Verified line says every premise was checked against) and closed #261, #265, #268 and #269, and #272's
  body records both gates as decided that day (#261's anchor moved, not retired; three PRs, #263/#266/#267 next,
  #264 and #292 last). A session planning move 20's next PR from the file re-asks two settled gates and counts five
  folds as nine; the Touches line's four finished files are over-inclusion and print no `CLASH`, so the order is
  unaffected. State the first PR as merged (as move 4's row does for its split), mark the four members closed, and
  drop the settled gates.
  - **Rule:** none

index, diff and changed files read from file
