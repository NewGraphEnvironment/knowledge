# Review round 4 (#342): enumeration of the research diff

## Checklist read
Convention: data row N = file line N+1 = Python index N-1. Sources checked: data/literature_evidence.csv (1,304 rows),
data/ip_model_registry.csv (81 rows), 20261201 verify logs (3 files), 0290 ledgers 20261002/17/22, 0293 log,
data/habitat_weight_bt_rear.csv, 0280 script, bull_trout_tuned.md, access_gradients.md, modelled_discharge.md,
git history of the evidence csv (rows compared column by column against 10-01, 10-02 and 10-07 commits).

## Enumeration (holds unless noted)
README (4 cells)
1. habitat_literature row: 17 species codes, "more variables" - holds (17 codes counted).
2. ip_models row: all but 374,598 segments - holds (modelled_discharge.md l.39).
3. habitat_weights row: 2026-10-02 build, frozen; superseded by bull_trout_tuned - holds.
4. bt_spawning row: figures on 2026-10-02 build, frozen - holds (visit table is that build less #35 copies).

bt_spawning.md
5. Verified/#326 line; figures last computed 2026-10-17 - holds (log dated 20261017).
6. md5 1ba8a2b9 - holds (log header). link 0.55.0, 55 groups + 8 held-out - holds (ledger, habitat_weights l.160).
7. Not on minimal network / evidence build ledger 20261022 - holds. 0291-0293 frozen, 0293 reads bt_use_visits.csv, needs database (dbConnect l.273), overwrites its table (write_csv l.223) - holds.
8. Rows 490-510, 70-71, 73, 78, 79, 80-85, 86-88, 188-189 BT spawning rows - holds (all BT spawning/qual rows; 70-71 kind none).
9. "Since 2026-10-02 only notes, units (two velocity rows), citation key spelling, two region texts moved in data rows 78, 493, 497-499, 501-503, 505" - holds: diff vs 18f4b326 gives exactly 78 key; 493 note; 497 value/unit/key/note; 498 value/unit/key; 499 key; 501,502 region; 503, 505 note. 497/498 m/s to cm/s confirmed. Rows 70, 71 unchanged - holds.
10. Groundwater rows 675-686 - holds (BT groundwater rows).
11. Status: #57 and #73 tuned BT spawning; rule width >= 2 m, gradient <= 13 %; weak row; nested selection 404.0 vs no rule 401.4 (behind no rule); rise between groups - holds (bull_trout_tuned l.48, 242, 273).
12. Unchanged body sentences touched by round 3 (depths/rows list, Track 3 wording) - hold.

habitat_literature.md
13. 1,304 rows - holds. 2026-12-01 run - holds.
14. "found a quote in its PDF for every row that has one (1,244 rows)" - WRONG in part, see finding 1.
15. 60 none rows passed - holds (none_row 60).
16. Not rerun; no quote/value/page/key changed since it ran - holds (last csv commit 2026-11-26).
17. Scope paragraph counts: CH 296, BT 183, CO 171, ST 163, GR 145, RB 88, WCT 64 - hold; variable list - holds; files named exist.
18. QUOTED_DEFAULT does not include habitat_literature.md - holds (0280 l.75).
19. Cannings & Ptolemy up to 30 % (row 1156); guidebook well above 20 % (1160); Washington 20 % own limit for spawning and rearing use (1163); first two are observations - hold.
20. Hagen 2020 p. 49 redds as small as 2 m wetted, small share (row 496) - holds. Isaak 2015 ~1 m wetted, summer flow, BT and cutthroat (rows 107, 122) - holds.

habitat_weights.md
21. Build 2026-10-02, link 0.55.0, 55 + 8 - holds. 25,447 of 40,552, ledgers 10-17 and 10-22 identical - holds (cmp).
22. 28 on code-0 (10-02 ledger), 36 on 10-22 - holds.
23. Coverage sentence (published build provincial) - holds.
24. Literature rows 482-489 unchanged since 10-02 - holds (diff empty for 482-489).

ip_models.md
25. 81 registry rows, 324 tagged rows - hold. 117 registry quotes found - holds (117 verified_text). All 1,304 rows passed - holds.
26. Registry unchanged since 10-01 - holds (one commit after 10-01 register? last registry commit 10-01).
27. 17 tagged rows recoded: 14 to air_temperature, 3 sloat2017 depths to m bankfull - holds exactly.
28. 104 of 246 groups "counted 2026-10-01" - carried, unverifiable here, labelled as not recounted.
29. wet: all but 374,598, almost all (369,217) with no lookup row - holds.
30. Seven models threshold on width besides Rebellato; five modelled, two unstated - holds (registry flow_source: cooney_holzer, busch2011, woll2017, porter2008, sloat2017 modelled; busch_nwfsc, bartz2006 unstated).
31. wet_balance gauge-fitted water balance - holds (modelled_discharge.md).
32. Cross-references chinook_stream_size.md, chinook_rearing_tuned.md - exist.

## Findings

### 1. "found a quote in its PDF" covers 7 rows that were checked against an abstract
`habitat_literature.md` header: the 2026-12-01 run "found a quote in its PDF for every row that has one (1,244
rows)". In `20261201_literature_verify.csv` the 1,244 are 783 verified_text, 337 verified_table, 117 verified_ocr and
7 verified_abstract; the 7 abstract rows are compared with the Zotero item's abstract, not a PDF (0280 contract, and
CLAUDE.md: `quote_source = abstract`, no page).
**Rule:** Describe a set the gate defines by the gate's own categories, not by its largest member; write "found a quote in its PDF or, for 7 abstract-only rows, in the item's abstract".

No other real errors found. No private identifiers (hosts, ports, paths, private repos) were added in the diff.
