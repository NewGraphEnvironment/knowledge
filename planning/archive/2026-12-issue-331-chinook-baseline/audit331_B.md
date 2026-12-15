# Audit #331, batch B

Page numbers below are printed pages; for Woll 2015, Woll 2017, Porter, Beamer and Gregersen the printed number is also the PDF page (Porter: printed 66/67 = PDF 68/69; Partridge & Platts: printed 3/6/9 = PDF 9/12/15).

## Shared finding for Woll 2015 (rows 40, 412, 416, 417): life_history_form

The rows leave life_history_form blank, but the report states the Mat-Su chinook life history. In the Chinook salmon section, rearing paragraph, p. 35:

> "Within the Mat-Su Basin, nearly all of the salmon exhibit a stream-type life history pattern, spending a year rearing in freshwater before outmigrating to the ocean (Alaska Department of Fish and Game 1981, 1982, 1984; Barrett 1985; Delaney et al. 1981; Thompson et al. 1986)."

The section is about Chinook and the sentence cites Chinook studies, so `stream_type` is supported. The Cooney & Holzer rows set the same field for a stream-type population. Changing it has a knock-on: 0280 links evidence to the registry on model_id x species x stage x form ("A blank form matches only a blank form"), so every woll2015 CH evidence row (40, 41, 412–419) and registry rows 56–58 (woll2015 CH rearing, overwintering, access) must change together.

## Shared finding for Woll 2015: how MAF is obtained, and metric

- The flow is a modelled mean annual flow. In Appendix B, "Mapping Freshwater Habitat Characteristics in the Mat-Su Basin", p. 8 (PDF 95): "Mean annual flow was calculated according to a regional regression equation developed for southcentral Alaska (Parks & Madison 1985): Q = (10-1.33)(FA0.96)*(P1.11) Where Q is mean annual flow in cubic feet per second, FA is flow accumulation in square miles, and P is mean annual precipitation in inches per year."
- That appendix is headed **Appendix B**. Appendix A is "Ranking Methodologies" (adult watershed rankings). The main text's Methods (p. 29) wrongly calls it "Appendix A: Mapping Freshwater Habitat Characteristics in the Mat-Su Basin", and the note follows that mislabel.
- Leaving `metric` blank is correct. Every rear_mad_min, rear_mad_max and spawn_mad_min row in the table has a blank metric (24, 3 and 18 rows). `knw_literature_vocab()` says that of the two flow variables "only `instream_flow` takes a `metric`", and that every other row leaves `metric` blank. The discharge variable is itself the MAD.

## Row 40: correct
- p. 39, Table 3, "No potential": "Streams upstream of barriers; streams > 5% gradient; streams < 0.5 cubic meters per second (cms) mean annual flow values". The quote is verbatim.
- rear_gradient_max, bound max, value 5, kind hsi: correct.
- The note's Table 4 claim is true (p. 40: >5 % is "No potential"; "Streams with gradients > 1.5%" is "Negligible").
- The note's "Possibly ... Rebellato's 0-5 %" is conjecture, and the note hedges it. Rebellato's Table 1 cites only Woll et al. **2017** (with Porter 2008) for the CH rearing 0–5, and Rebellato's reference list holds no Woll 2015.
- life_history_form: see the shared finding above.

## Row 412: error (note)
- The quote is verbatim on p. 39 (Table 3). Stage rearing (summer), rear_mad_min, bound min, 0.5 m3/s, kind hsi: correct. A blank metric is correct (see the shared finding).
- **note**: it says "Appendix A p. 8". The source puts the regression in **Appendix B** p. 8 (PDF 95); the passage is quoted under the shared finding. Fix: "Appendix B p. 8 (the main text, p. 29, mislabels it Appendix A)".
- Minor point: "suitability 0" is an inference. The report gives "No potential" no number; its figures code only negligible to high as 1–4 (Fig. 12 caption: "1 symbolizes negligible intrinsic potential ... 4 symbolizes high"). Acceptable as written.
- life_history_form: see the shared finding above.

## Row 416: correct
- p. 40, Table 4 ("Chinook salmon winter rearing habitat intrinsic potential ranking criteria"), "No potential": "Streams upstream of barriers; streams > 5% gradient; streams < 0.5 cms mean annual flow values". The quote is verbatim, with the ranking label prefixed (table).
- Stage overwintering, rear_gradient_max, max 5, kind hsi: correct.
- life_history_form: see the shared finding above.

## Row 417: correct
- Same cell, p. 40. rear_mad_min, min 0.5 m3/s, kind hsi, blank metric: correct.
- The note does not repeat the Appendix error.
- life_history_form: see the shared finding above.

## Row 36 (Woll 2017): correct
- p. 84, Table 16 (Chinook spawning), suitability "0 Not Suitable": "2 mm > Substrate > 128 mm; Channel size < 4m; Reaches upstream of barriers". The quote is verbatim.
- spawn_channel_width_min, min 4, unit m, kind hsi: correct. "Channel size" is the modelled channel width (p. 36: "w = 1.710 Q 0.471 was found to significantly predict channel width (m)", from AFFI field widths), with no bankfull or wetted stated, so plain `m` is right.
- "Woll gives no spawning gradient criterion": true of the model. Table 16 and its lead-in (p. 83) use substrate, confinement, channel size and barriers. The p. 84 results prose mentions "the right combination of stream gradient, substrate size and unconfined channels", but there is no gradient criterion.
- "Likely origin of the 4 m bcfishpass width" is a hedged claim about bcfishpass and cannot be checked in this source.
- life_history_form blank: correct. Woll 2017 never states stream- or ocean-type. A search for stream-type, ocean-type, yearling and smolt found nothing; the Chinook rearing section (pp. 16–17) describes habitats only.

## Row 37 (Woll 2017): correct
- p. 85, Table 17. The two cells, score 1 "Gradient 3-7%; Upstream gradient never exceeds 2%" and score 0 "Not Suitable Gradient >7%; Reaches upstream of barriers", are verbatim and adjacent in the text layer.
- rear_gradient_max, max 7, hsi: correct. The note's scores are right: the scale runs 0–4, and Table 17 has no 5 % break.
- Rebellato Table 1 does cite "(Woll et al. 2017, Porter et al. 2008)" for the CH rearing gradient "0-5".
- life_history_form blank: correct (as for row 36).

## Row 42 (Porter 2008): error (region; note minor)
- The quote is verbatim on p. 67 (Chinook algorithm, rule 4). Value 3.25 with a blank bound (interior split) and no upper limit: correct. The p. 66 quote, "are not statistically significant", is correct. There is no 5 % threshold anywhere; a grep for 5 %, 0.05 and 5 percent finds only table numbers.
- **region**: it says "Thompson EDU, BC interior". The CART splits were fitted on Interior Freshwater Ecoregion FDIS data, not Thompson EDU data, pp. 15–16: "as we determined that sample size for the Thompson EDU would be insufficient ... we instead extracted a larger FDIS dataset encompassing sampling within the entire Interior Freshwater Ecoregion for analyses ... included 81 sites at which juvenile Chinook salmon had been collected". The Thompson EDU is only where the categories were mapped. Fix: "Interior Freshwater Ecoregion, BC (applied to the Thompson EDU)". The same holds for rows 43, 44 and 468–478, which are outside this batch.
- **note**: "higher capacity at >=3.25 %" holds only at bankfull widths <2.6 m (HIGH vs MODERATE) and ≥15 m (MODERATE vs LOW). At 2.6–15 m both sides are MODERATE (p. 67, rules 2 and 3: "If Gradient < 3.25% and Bankfull Width <15m Then MODERATE"; "If Gradient >= 3.25% and Bankfull Width >=2.6m Then MODERATE"). Fix: "equal or higher".
- kind is `dist` here, while rows 468–470 code the same rules as `hsi`. Either reading is defensible; flagged only for consistency.

## Row 43 (Porter 2008): error (region)
- The quote is verbatim on p. 67 (rule 3). Value 2.6 m bankfull with a blank bound: correct. The note ("HIGH class" for <2.6 m, so no minimum width) is true.
- **region**: the same error as row 42.

## Row 50 (Partridge & Platts 1978): correct (one caveat)
- p. 9: "As channel gradients increased above 4 percent, chinook salmon numbers declined and were not found in channels exceeding 10 percent gradient." The quote is verbatim.
- max_obs, max 10 %, reach, South Fork Salmon River, Idaho: correct. The note ("Summer chinook juveniles in tributaries") is true (p. 1, "rearing summer chinook salmon").
- Caveat on life_history_form `stream_type`: the source never says stream- or ocean-type (no yearling, smolt or overwinter text). It is true of SFSR summer chinook from outside knowledge (the Snake River spring/summer ESU), but it is not the source's statement. The same applies to rows 52 and 53.

## Row 52 (Partridge & Platts 1978): error (bound)
- p. 6: "Only three streams (Curtis, Buckhorn, and Lick Creeks) were found to have chinook salmon more than 1 mile (1.6 km) upstream from the mouth. These are all major tributar-ies, with stream widths averaging more than 18 feet (5.5 m)". The quote is verbatim (the line-end hyphen is joined).
- p. 3: "Stream width refers to surface water widths measured perpendicular to the flow". So `m wetted` and the note are correct.
- **bound**: it says `min`, but 5.5 m is the average width of the three tributaries with chinook beyond 1 mile, not a smallest width used or a limit. Chinook were in 12 of 23 tributaries, most of them only in the lowest 400 m (p. 4). p. 4: "In Tyndall, Trail, Dollar, Blackmare, and Fitsum Creeks, some of the larger streams in the study area, chinook salmon were found only in the first 440 yd (400 m) of stream. If stream size had been a dominant factor it would be expected that chinook salmon would rear further up these streams than they did." By the convention, min/max is a limit or a zero-suitability edge. Fix: a blank bound. Rows 52 and 53 are the only `dist`/`min` width rows in the table besides 105 and 189.

## Row 53 (Partridge & Platts 1978): error (bound)
- The quote is verbatim on p. 9. 9.1 m wetted, kind dist: correct, and the note is true.
- **bound**: it says `min`, but the source puts 71 % of fish above 9.1 m, so 29 % were in narrower reaches. It is a share, not a limit. Fix: a blank bound.

## Row 45 (Beamer et al. 2013): correct
- p. 51: "We found channels steeper than 6.5% to not have juvenile Chinook salmon present." The quote is verbatim. It is restated on p. 45 ("Channels steeper than 6.5% did not have juvenile Chinook salmon present (Figure 10, bottom panel)") and in the abstract on p. 5.
- max_obs, max 6.5 %: correct. The note's "<1 % to 38 %" matches the abstract, p. 5: "had channel slopes ranging between <1% to 38% for the electrofished reaches".
- `ocean_type` is supported, p. 7: fry migrants "are one of several important juvenile life history types possible for ocean type Chinook salmon".

## Row 46 (Gregersen 2019): correct (note gap)
- p. 25: "Chinook were found using habitats with a gradient up to 3.5% (Olson Creek)". The quote is verbatim.
- max_obs, max 3.5, Lower Green River: correct. `ocean_type` is supported by the source's subyearling and fry outmigrants (p. 7, "52% of the total Chinook subyearling outmigration").
- Note gap: the value is the steepest reach the study sampled, so it is censored rather than a limit. p. A-3: "The sampling reach within Olson Creek featured the highest gradient sampled at 3.54%." Suggest adding this to the note.

## Row 47 (Gregersen 2019): error (cited_source, region, bound)
- p. 25: "Tabor et al. (2018) suggests that streams used by juvenile Chinook for non-natal rearing tend to be less than 2% gradient". The quote is verbatim, and kind dist is right.
- **cited_source**: it says "Tabor et al. 2018", but the reference list holds no Tabor et al. 2018. Its only Tabor 2018 is "Tabor, R.A. and Z.J. Moore. 2018. Restoration monitoring of Mapes and Taylor Creeks, two nonnatal Lake Washington tributaries for juvenile Chinook salmon." The same page names it "Tabor and Moore (2018)". Fix: "Tabor & Moore 2018".
- **region**: it says "Lower Green River, Washington". The 2 % claim is Tabor & Moore's, from Lake Washington tributaries. p. 25: "Tabor et al. (2011) and Tabor and Moore (2018), which found Chinook rearing in non-natal tributaries to Lake Washington". Other cited_source rows take the cited study's region (e.g. rows 32 and 54). Fix: "Lake Washington basin, Washington".
- **bound**: it says `max`, but "tend to be less than 2%" is a central tendency, not a limit. The same sentence's preceding clause, on the same page, reports chinook using 3.5 %. Fix: a blank bound.
