# Review round 1 (#342)

## Checklist read
Reviewed as claims-against-sources: each sentence the diff writes or changes was checked against the rows, logs, registry and sibling research files it names (rows by index N-1, 2026-10-02 and 2026-10-01 revisions of the evidence table compared column by column with HEAD, the 2026-12-01 gate log counted, the registry and the two ledgers read). No host, path, private-repo or client identifier was added; the heading "Bull trout: what the literature does and does not give" is intact (habitat_literature.md:57); the sentence `access_gradients.md:107` quotes ("BT has no cited source anywhere in bcfishpass") is unchanged.

Verified and correct: 1,304 rows, 17 species codes and the per-species counts (CH 296, BT 183, CO 171, ST 163, GR 145, RB 88, WCT 64); 1,244 quoted + 60 `none` rows in the 20261201 gate; 117 registry quotes and 81 registry rows; 324 tagged rows; registry unchanged since 2026-10-01; 17 recoded tagged rows (14 `temperature`->`air_temperature`, 3 sloat2017 units to `m bankfull`); only notes changed after the gate (rows 701, 705, 712, 714, 715, 718, 1181); 7 models on width (5 modelled, 2 unstated); the 2026-10-02/17/22 ledger numbers (55 + 8 groups, link 0.55.0, 28 vs 36 code-0 catches, 19,691, 25,447 of 40,552, 17 and 22 ledgers identical); md5 `1ba8a2b9`; rows 496, 107/122 (Hagen 2020 p. 49, Isaak 2015); bull_trout_tuned figures (13 %, 404.0 vs 401.4).

## Findings

1. **bt_spawning.md header, "Since 2026-10-02 only notes, units and the spelling of a citation key moved in them (data rows 70, 71, 78, 493, 497-499, 501-503 and 505)".** Two errors against the table's 2026-10-02 revision (18f4b326):
   - Rows 70 and 71 did not move in any column; they are unchanged. They should not be in the list of moved rows (the sentence goes on to call them `none` rows, which is true).
   - Rows 501 and 502 changed in `region` (wording), which is none of notes, units or key spelling, so "only notes, units and the spelling of a citation key" is not true as written. (Row 78: key spelling, correct; 497/498: unit rescale m/s to cm/s plus key, correct; 493, 503, 505: note, correct; 499: key, correct.)
   **Rule:** One fact derived twice (a row list written from memory of the change rather than from a diff).

2. **habitat_literature.md, added sentence in "BT has no cited source": "The sources that put bull trout in steeper reaches than that (Cannings & Ptolemy 1998 up to 30 %, the provincial guidebook and Washington's manual at 20 %)".** "That" is the 25 % access value. 20 % is below 25 %, so the guidebook and Washington's manual at 20 % do not put bull trout in steeper reaches than 25 % by their number. Per `access_gradients.md:67` and rows 1160, 1163: the guidebook says only "well in excess of 20 %" (no figure above 25), and Washington uses 20 % and recognises passing to 33 %. Only Cannings & Ptolemy (30 %, row 1156) and Washington's 33 % passing (row 1163) exceed 25 %. The sentence mixes the limit each source uses with where it says fish are.
   **Rule:** A proxy is not the property.

3. **README.md (`ip_models.md` row: "now that wet gives every segment a flow") and ip_models.md ("wet's published flow has since given every FWA segment a flow from one of two sources ... so the gap is closed for the tuning").** `modelled_discharge.md` (lines ~38-42) says neither source reaches 374,598 segments (almost all with no row in `fwa_streams_watersheds_lut`). "Every segment/every FWA segment" contradicts that file. It holds for the segments link tunes on only if those 374,598 are outside them, which the diff does not show; say "almost every segment" or name the exception. (modelled_discharge.md line 20 itself says "every FWA segment" for what wet publishes, so that file is also internally inconsistent; the diff's sentence copies the stronger form.)
   **Rule:** A guard's scope, escape hatches, and remedies (a quantifier, "every", not walked to the per-member count).

No other real errors found.
