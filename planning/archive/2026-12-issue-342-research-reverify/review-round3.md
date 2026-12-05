# Review round 3 (#342): enumeration of the research diff against its sources

Diff: `git diff $(git merge-base origin/main HEAD)...HEAD -- research` (README, bt_spawning, habitat_literature, habitat_weights, ip_models). Read 2026-12-05 UTC.
Row convention: data row N = Python index N-1. Old-table comparisons use `data/literature_evidence.csv` at commit `18f4b326` (2026-10-02, 510 rows) and `10846305` (2026-10-01) against HEAD.

## Enumeration

| # | file: claim added or changed | source | verdict |
|---|---|---|---|
| 1 | README habitat_literature row: evidence table "now holds 17 species codes" | `literature_evidence.csv`: 17 distinct `species_code` | holds |
| 2 | README ip_models row: "wet gives a flow to all but 374,598 segments" | `modelled_discharge.md` l.39 (routed 3,154,131, balance 1,378,712, neither 374,598) | holds |
| 3 | README habitat_weights row: build of 2026-10-02, frozen; rule superseded by `bull_trout_tuned.md` | `20261002_bt_use_build_ledger.csv`; `scripts/README.md` l.154 frozen; `bull_trout_tuned.md` | holds |
| 4 | README bt_spawning row: figures on the 2026-10-02 build, frozen | bt_spawning's own header says the visit table is 2026-10-17 (the 10-02 build less #35 copies) | holds (loose wording, the header is exact) |
| 5 | bt_spawning header: Verified 2026-12-05 (#326); figures last computed 2026-10-17 | log `20261017_bt_spawn_evidence.txt` | holds |
| 6 | bt_spawning: visit table of 2026-10-17, md5 `1ba8a2b9…` | first line of `20261017_bt_spawn_evidence.txt` (`1ba8a2b986a0…`) | holds |
| 7 | bt_spawning: 0290 build of 2026-10-02, link 0.55.0, 55 `fresh_default` groups and 8 held-out | ledger rows `link_version 0.55.0`, `multi_match_fresh_default_55wsg`, `multi_match_score284_default_8wsg`; 0290 header ("no held-out schema" since #57) | holds |
| 8 | bt_spawning: not on the minimal network (2026-11-13) nor on the evidence build `0290` now writes from (ledger `20261022_bt_use_build_ledger.csv`) | ledger 20261022 (visits_in 40,552, kept 25,447); CLAUDE.md promotion date | holds |
| 9 | bt_spawning: `0291`-`0293` frozen on pre-#57 tables, `PULL=TRUE VERSION=v2` | 0290 header; scripts/README l.154 | holds |
| 10 | bt_spawning: `0293` reads `bt_use_visits.csv`, needs a database, overwrites its table | 0293 header (INPUT lists fwapg database; OUTPUT `data/bt_spawn_evidence.csv`, `write_csv(res, path_out)`) | holds |
| 11 | bt_spawning: literature rows 490-510 and rows 70-71, 73, 78, 79, 86, 189 gated by `20261201_literature_verify.csv` | log has 1,304 rows, all verified or `none_row` | holds as a gate claim; the list is not the set the prose rests on (finding 2) |
| 12 | bt_spawning: since 2026-10-02 only notes, units (two velocity rows), a citation key, two rows' `region` moved, in data rows 78, 493, 497-499, 501-503, 505 | old/new diff of rows 70-86, 189, 490-510: changed fields are exactly: 78 key; 493 note; 497 value, unit, key, note; 498 value_max, unit, key; 499 key; 501, 502 region; 503 note; 505 note (the new `metric` column aside) | holds |
| 13 | bt_spawning: none of those moves changes a statement below | body has no velocity, temperature-note or region statement | holds |
| 14 | bt_spawning: rows 70 and 71 are `none` rows, did not move | quote_source empty, unchanged | holds |
| 15 | bt_spawning: groundwater rows 675-686, same gate; 0280 gates rows not prose | log; `QUOTED_DEFAULT` | holds |
| 16 | bt_spawning Status: #57 and #73 tuned a BT spawning rule; recommended width >= 2 m, gradient <= 13 % | `bull_trout_tuned.md` l.48, l.226-231 | holds |
| 17 | bt_spawning: that rule "read there as a weak row" | `bull_trout_tuned.md` l.48 ("why to read it as weak") | holds |
| 18 | bt_spawning: "behind no rule at all in nested selection" | `bull_trout_tuned.md` l.242 (404.0 against 401.4 for no rule) | holds |
| 19 | bt_spawning: rise of spawner evidence with gradient stays between groups | `bull_trout_tuned.md` l.221-223, l.273 | holds |
| 20 | bt_spawning: "the redd layer is not yet on the network, and nothing here depends on it" | own table l.84: Track 3 "not yet in hand"; the gradient question's answer is Track 3 | partly wrong (finding 3) |
| 21 | bt_spawning: "Nothing is proposed for link" | `bull_trout_tuned.md` proposes the 13 % rule but reads it as weak; this file's own conclusion | holds |
| 22 | habitat_literature header: re-read against 1,304 rows | row count | holds |
| 23 | habitat_literature: 2026-12-01 run found a quote for every row that has one (1,244) and passed the other 60 `none` | log statuses: 337 + 783 + 117 + 7 = 1,244; 60 `none_row` | holds |
| 24 | habitat_literature: not rerun; no quote, value, page or key changed since it ran | diff `85e3bf33..HEAD` on the table: 7 rows, `note` only (701, 705, 712, 714, 715, 718, 1181) | holds |
| 25 | habitat_literature Scope: counts CH 296, BT 183, CO 171, ST 163, GR 145, RB 88, WCT 64 | table counts | holds |
| 26 | habitat_literature Scope: variables temperature, flow, depth, velocity, fish length, groundwater, timing, passage | variable list has all (`leap_height`, `swim_speed` = passage) | holds |
| 27 | habitat_literature Scope: files named exist (`thermal_requirements`, `flow_requirements`, `access_gradients`, `bull_trout_life_history`, `grayling_life_history`, `coho_upper_fraser`, `*_tuned`) | `ls research/` | holds |
| 28 | habitat_literature: "0280 quote-checks this file's text only for `QUOTED_DEFAULT`, which does not include it" | `0280` l.75-76 | holds |
| 29 | habitat_literature: Cannings & Ptolemy 1998 up to 30 %; guidebook fish seen well above 20 % | data rows 1156, 1160; `access_gradients.md` | holds |
| 30 | habitat_literature: Washington's 20 % is its own limit on where bull trout are expected to use | data row 1163 (quote and note) | holds |
| 31 | habitat_literature: first two are observations, not passage tests | rows 1156, 1160 notes | holds |
| 32 | habitat_literature: Hagen et al. 2020 p. 49, redds in sections as small as 2 m wetted, small share of redds | data row 496 | holds |
| 33 | habitat_literature: Isaak 2015 trimmed at about 1 m wetted, summer-flow threshold, BT and cutthroat together | data rows 107, 122 | holds |
| 34 | habitat_weights header and provenance: 2026-10-02 build, 55 + 8 groups, link 0.55.0, ledgers 10-17 and 10-22 identical, 25,447 of 40,552 | ledgers; `diff` of the two is empty | holds |
| 35 | habitat_weights: rows 482-489 unchanged since 2026-10-02 | diff: only the new `metric` column | holds |
| 36 | habitat_weights table cell: 28 on code-0 segments (10-02 ledger), 36 on the evidence build's | ledgers `bt_present_on_access_bt_0` 28 and 36 | holds |
| 37 | habitat_weights: published build is provincial, so none of this coverage is the published network's | CLAUDE.md; copy at l.160 ("63 WSGs") is in the same frame | holds |
| 38 | ip_models header: 81 registry rows, 324 `model_id`-tagged evidence rows | registry 81 rows; 324 tagged | holds |
| 39 | ip_models: 2026-12-01 run found all 117 registry quotes, passed all 1,304 | `20261201_literature_verify_ip_registry.csv`: 117 `verified_text` (81 flow + 36 validation) | holds |
| 40 | ip_models: registry unchanged since 2026-10-01 | `git log` on `ip_model_registry.csv`: last commit 2026-10-01 | holds |
| 41 | ip_models: 17 tagged rows recoded without a new quote: temperature rows to `air_temperature` | 14 rows (242, 245, 282-284, 288, 302, 303, 306, 309, 316, 317, 324, 325) variable `temperature` -> `air_temperature` | holds (14) |
| 42 | ip_models: "three `sloat2017` widths to `m bankfull`" | rows 250, 257, 264: variable `depth`, unit `m` -> `m bankfull` | WRONG (finding 1); the total 14 + 3 = 17 holds |
| 43 | ip_models: fwapg MAD covers 104 of 246 groups, counted 2026-10-01, not recounted | no source in this tree; dated and flagged as not recounted | unverifiable, scoped as such |
| 44 | ip_models: wet's flow from "one of two sources", all but 374,598, "almost all with no watershed-lookup row" | `modelled_discharge.md` l.27-40 (369,217 of 374,598 have no lookup row) | holds |
| 45 | ip_models: gap closed for the tuning, which reads wet's | CLAUDE.md (tuning reads `discharge.fwa_v1_segment_monthly`, wet's) | holds |
| 46 | ip_models: "Seven models threshold directly on channel width (five on a modelled width, two `unstated`) besides Rebellato's" | registry `flow_metric = channel_width`: cooney_holzer2006, busch2011, sloat2017, woll2017, porter2008 (`modelled`); busch_nwfsc, bartz2006 (`unstated`) = 7; Rebellato's is `flow_surrogate = channel_width` with metric `mean_annual_flow` | holds |
| 47 | ip_models: MAD from a process-based hydrologic model or, for `wet_balance`, a gauge-fitted water balance | `modelled_discharge.md` l.28-33 (315 HYDAT gauges) | holds |
| 48 | ip_models: `chinook_stream_size.md` and `chinook_rearing_tuned.md` make the width-against-MAD measurement for chinook rearing | both files exist; `chinook_stream_size.md` is the MAD/width study | holds (not re-read in full) |
| 49 | ip_models: "what wet publishes ... is `modelled_discharge.md`" | file covers wet | holds |

## Copies elsewhere in `research/`

- 374,598: only `modelled_discharge.md`, `ip_models.md`, README; consistent.
- 104 of 246, "Five models", "only modelled MAD": only `ip_models.md`; the old "Five models" sentence is replaced, no stale copy.
- Rows 482-489, 490-510: `habitat_weights.md` l.80 and bt_spawning; consistent with the table.
- 28 / 36 BT catches on code-0 segments: only `habitat_weights.md`.
- 55 + 8 groups: `habitat_weights.md` l.160 says "63 WSGs (fresh_default's 55 plus the 8 step-5 held-out)"; consistent.
- "evidence table is CH and BT": no stale statement remains in `habitat_literature.md` beyond the Scope paragraph that now qualifies it.
- `bt_spawning.md` l.84 "were not yet in hand" is the older wording of the Track 3 status that finding 3 concerns.

No host names, local paths, private repos or client identifiers were added (grep of the diff's added lines for paths, host names, private repo names: none).

## Findings

### 1. `ip_models.md` header: "three `sloat2017` widths" are depths
The recoded rows are data rows 250, 257 and 264. Their `variable` is `depth` and their unit moved from `m` to `m bankfull`. No `sloat2017` width row changed (its width rows already read `m bankfull`). The count 17 (14 temperature rows plus 3 depth rows) is right; the noun is wrong.
**Fix:** "three `sloat2017` depths to `m bankfull`".
**Rule:** a sentence about a changed set names the field the source changed (here `variable = depth`), not the neighbouring variable that the section is about (widths).

### 2. `bt_spawning.md` provenance lists rows that are not the rows the prose rests on
The new literature bullet lists rows 490-510 and 70-71, 73, 78, 79, 86, 189 and says that since 2026-10-02 only notes, units, a key and region text moved "in them". The prose's 0.6-4 % claim (Cope & Morris 0.6-1.0 %, O'Brien 1.3, 1.9, 4 %, Bustard & Schell 1-4 %) rests on rows 80-85 and 188, and the width paragraph on row 496 (listed) and 87-88. Rows 80-85 and 188 are unchanged since 2026-10-02 (checked), so no statement is wrong today, but the list and the "only ... moved in them" claim are scoped to a copied subset of the cited set (rows 80-85 and 188 are absent, so the reader cannot tell they were checked).
**Fix:** add rows 74-77, 80-85, 87-88 and 188 to the list, or say the list is the rows the prose cites by number and that the O'Brien, Cope & Morris and Bustard & Schell rows (80-85, 188) did not change.
**Rule:** a "rows checked" list is enumerated from the rows the prose cites (by number or by author), not from the rows the earlier version of the list held.

### 3. `bt_spawning.md` Status: "the redd layer is not yet on the network, and nothing here depends on it"
The file's own table (l.84) says the Track 3 question ("does BT spawning use fall past `spawn_gradient_max`") is answered only by redd locations and its status is pending because "the Williston critical spawning segments were not yet in hand". "Not in hand" (not acquired) became "not yet on the network", a different state that no source states. And the file's pending question does depend on the layer; what does not depend on it is the conclusion drawn from electrofishing evidence. The old sentence (a machine could not be reached) was also stale, so the replacement should say what is known: the layer was not in hand when the work was done and the gradient question stays open.
**Fix:** "Track 3 is pending: the Williston critical spawning segments were not in hand, so whether spawning uses gradients past `spawn_gradient_max` stays open; the conclusion below rests on electrofishing records and the literature and does not depend on it."
**Rule:** a status sentence restates its source's state (not in hand) and does not substitute a state the source never names (not on the network); "nothing depends on it" is checked against the file's own table of open questions.

## Checklist read

- Every added or changed line of the five files was numbered (49 rows above) and checked against a named source.
- Sources read: `data/literature_evidence.csv` (HEAD, and 2026-10-01 and 2026-10-02 versions), `data/ip_model_registry.csv`, `scripts/logs/habitat/20261201_literature_verify*.csv`, the 2026-10-02, 10-17 and 10-22 BT ledgers, `20261017_bt_spawn_evidence.txt`, `research/modelled_discharge.md`, `bull_trout_tuned.md`, `access_gradients.md`, `scripts/0280`, `0290`, `0293`.
- Copies of each changed fact grepped across `research/`.
- Public-text check: clean.
- One item unverifiable here (104 of 246 groups, dated and flagged "not recounted"). Row 48's two cited files were confirmed to exist but not re-read in full.
