# Audit 331 C: rows 21, 23, 24, 25, 28, 29, 31, 57, 58, 61, 120, 217, 223, 237, 239

Every quote was found verbatim, ignoring whitespace, ligatures and line-break hyphens, on the page the row gives. Pages were checked against the form-feed splits: Busch by PDF page, the others by printed page. Montgomery pp. 380 and 381 are PDF pp. 4–5. Roberge's p. 71 is PDF p. 86, and the page number is printed at the top. Sheer 2009 p. 13 is PDF p. 20, p. 14 is PDF p. 21, p. 16 is PDF p. 23, p. 33 is PDF p. 40 and p. 47 is PDF p. 54. Sheer & Steel's p. 1657 is PDF p. 4.

Totals: 10 correct and 5 errors (rows 23, 28, 58, 237 and 239). Rows 237 and 239 share one note sentence.

## Row 21 (Busch 2011, gradient max 7, hsi): correct
PDF p. 5: "We give channel gradients between 4% and 7% a very low suitability score (0.05; Hall et al., 2007)." The note's Table I summary is right (PDF p. 4): "Channel gradient (%) <2 1 / 4–7 0.05 / >7 0", and the text says 2–4 % is "of intermediate but decreasing suitability". No "3%" appears anywhere in Busch.

## Row 23 (Busch 2011, gradient max 7, max_obs): error
- **life_history_form** says `ocean_type`, and **region** says `Lower Columbia River (OR, WA)`.
- The source sentence is a literature claim about Chinook generally. It names no run and no region. Its citations span western Washington (Montgomery), the Willamette and Lower Columbia (Sheer & Steel), and the Interior Columbia (Cooney et al. 2007, "Viability criteria for application to Interior Columbia basin salmonid ESUs", which covers spring/summer, stream-type fish).
- Source (PDF p. 5): "Chinook salmon have been found spawning in reaches up to 7% gradient (Montgomery et al., 1999; Sheer and Steel, 2006; Cooney et al., 2007), indicating that pockets of potential habitat can occur in high gradient reaches."
- Fix: leave life_history_form blank and widen the region (Pacific Northwest, from the cited studies). Note also that Sheer & Steel's 7 % is a "general" preference range, not an observation (row 61).
- The quote, page and cited_source are correct.

## Row 24 (Busch 2011, width min 4 m bankfull, hsi): correct
PDF p. 4: "The habitat suitability curve for bankfull channel width ... Large channels (>20 m) are given a suitability score of one ... Channels ≤4 m wide are assumed unsuitable for spawners". Table I gives "<4 → 0, >20 → 1". No "3.7" appears in Busch 2011.

Side finding: the template's 3.7 m attributed to Busch is Sheer 2009's Busch waterfall height (p. 13: "documented waterfalls >3.7 m"), not a width.

## Row 25 (Busch 2011, width range 3–5 m, dist, Western Washington): correct
PDF p. 4: "field data from western Washington suggest that fall Chinook spawning is infrequent in reaches less than 3 to 5 m wide (Montgomery et al., 1999; Washington Department of Fish and Wildlife, 2000; Washington Department of Fish and Wildlife, 2001; Beechie et al., 2006b; Steel et al., 2007)". The cited sources, region and the fall (ocean_type) form all match.

## Row 28 (Montgomery 1999, gradient max 1, dist, Clearwater): error
- **note** says: "100 % of chinook-zone stream length lay in the low-gradient range (p. 381)".
- In a row about <1 %, this reads as 100 % below 1 %. The 100 % is the share in the predicted range, <0.03, which the paper calls "low-gradient (<3%)" (p. 380).
- p. 381, Table 2, Clearwater chinook zone: "<0.01: 14; 0.01–0.03: <1; >0.03: 0; % of fish distributed in predicted range: 100".
- Text (p. 381): "Almost all of the 15% of the total channel length in the chinook zone is composed of channels with gradients <0.01 (Table 2) ... In total, 100 and 95%, respectively, of the stream length in the chinook and coho zones occurred in the slope range typical for the channel types that the bed scour hypothesis predicts would be hospitable".
- Fix: "Almost all chinook-zone length is <1 % (14 of 15 % of network length) and 100 % is <3 % (Table 2, p. 381)."
- The quote, page 380, region (p. 380: "Clearwater River basin") and "Fall-spawning" ("large, fall-spawning chinook") are correct.

## Row 29 (Montgomery 1999, gradient max 3, expert): correct
p. 380: "steep (i.e., >0.03) reaches in rain-dominated systems should not support fall-spawning salmonids (Table 1)". Table 1 gives Fall, rain-dominated steep channels as "Precluded" for both burial depths. The note is right.

Remark: the hypothesis is stated for the Pacific Northwest's rain-dominated systems generally and was tested in Washington and Oregon (Applegate) basins. "Western Washington" is narrower than the source but not false.

## Row 31 (Roberge 2002, gradient max 1, dist, Skagit): correct
p. 71: "Chinook salmon redds in the Skagit River were observed exclusively in channels dominated by pool-riffle habitat with < 1% slope ... (Montgomery et al. 1999)". Table 60 is on p. 72 (Spawning, "Stream Gradient <1%").

The note's "overstates" is true. Montgomery (p. 381/382 text): "only one chinook redd was observed in step–pool channels surveyed on the Skagit River".

## Row 57 (Sheer 2009 / Agrawal, rear gradient max 8, hsi): correct
- p. 13: "Spence/Agrawal: Maximum gradient = 8%, but very low IP value > 3.5%". Sheer lists "Rearing (Spence/Agrawal, ...)" on p. 13.
- Agrawal's own text: "predict IP for rearing habitat of ... fall-run Chinook salmon"; Figure 1 holds the "Suitability curves ... for juveniles".
- Remark 1: the region "Northern California" is narrower than row 120's "Southern Oregon / Northern California coast". Sheer p. 12 says "(Southern Oregon Northern California ESU)", and Agrawal's area runs from Cape Blanco, OR to Monterey Bay, CA. Align the two rows.
- Remark 2: the scale is `reach` here and `segment` on row 120 and on Agrawal's own rows.

## Row 58 (Sheer 2009 / Cooney & Holzer, spawn width min 5.7): error
- **note** says "conflicts with Cooney & Holzer's own 3.6 m wetted / 3.7 m BF lower limits".
- Cooney & Holzer give 3.6 m wetted width for Chinook and 3.8 m bankfull for steelhead. The text never gives 3.7 m bankfull as a lower limit.
- Cooney & Holzer text: "we set lower limits relative to spawning/rearing potential of 3.6 m (wetted width) for Chinook and 3.8 m (bankfull width) for steelhead".
- The 3.7 m appears only as Table 3's class bound, "BF < 3.7 m ... None". Sheer reproduces that table on p. 15.
- Fix: "conflicts with Cooney & Holzer's 3.6 m wetted-width lower limit for Chinook (3.8 m bankfull is steelhead's; Sheer's Table 3, p. 15, scores BF < 3.7 m as None)."
- The quote is correct (p. 13: "Reach level data also was limited to reaches wider than 5.7 m."). So are stream_type and Interior Columbia (Table 3: "Interior Columbia basin Spring and Spring/Summer Chinook salmon spawning and initial rearing").

## Row 61 (Sheer & Steel 2006, gradient max 7, pref): correct
p. 1657: "Spawning gradient preference ranges were delineated for Chinook salmon and steelhead. Preference ranges are defined as follows: Chinook salmon, 0–7% gradient (general) and 1–2% gradient (prime physical range); ... (WDFW 2000; Steel and Sheer 2003)."

## Row 120 (Sheer 2009 / Agrawal, rear MAD min 0.28 m3/s): correct
- p. 13: "Spence/Agrawal: Maximum gradient = 8%, but very low IP value > 3.5%; minimum mean annual discharge = 0.28 m3/s." This is in the Summary of Chinook Salmon Models, under "Rearing (Spence/Agrawal, ...)". The p. 14 figure caption repeats it.
- On fall-run and juvenile: yes. Agrawal: "Juvenile Fall-run Chinook salmon ... Ocean-type juveniles, which are typical of fall-run populations", and "we do not assess intrinsic potential for ... spring-run Chinook salmon".
- On the region: Sheer p. 12 says "Agrawal et al. (2005)/Spence (Southern Oregon Northern California ESU)". Sheer's Table A1 (p. 33) lists two Agrawal projects, "Cape Blanco, OR to Punta Gorda, CA" and "Punta Gorda, CA to Monterey Bay, CA".
- Remark: the "(SONCC ESU)" in the note follows Sheer's wording, but Agrawal's Chinook ESU is "California Coastal Chinook salmon (CC-Chinook)" (ONCC is coho only). Consider: "Cape Blanco, OR to Monterey Bay, CA (Sheer: SONC ESU)".
- 0.28 appears nowhere in Agrawal's text layer; the curves there are figures only, so the note is right.

## Rows 217 and 223 (Sheer 2009 / Busch unpublished, width min 2 m, spawning and rearing): correct
- p. 14 caption: "b) gradient when reach width is between 2 and 25 m". p. 13: "Busch et al.: gradient > 16%, documented waterfalls >3.7 m, and bankfull width <2 m" (under "Specified natural barriers"), and "Spawning and rearing habitat (Miewald, Gallagher, Busch, Cooney and Holzer)". Also p. 13: "to reasonably represent spawning / rearing for fall Chinook".
- Table A1 (p. 33), contact SB: "Lower Columbia-IP CHN(s/f)" and "Willamette-IP CHN (s)". So the note's "spring and fall runs" is correct.
- Answer to the question: the 2 m is the model's lower width, a natural barrier and the curve's range. Sheer ties it to no stage. It applies to spawning and rearing only in that Busch's model covers both, so it is an extent limit, not a stage-specific habitat threshold.
- Remark: Busch et al. 2011's published fall-Chinook model uses <4 m instead (rows 24 and 25).

## Row 237 (Sheer 2009 / Bartz 2006, spawn width min 5 m bankfull): error
- The note says "reaches outside them have no adult capacity". Sheer does not say this. It gives capacity equations for three classes only, and says nothing of the other reaches.
- p. 16, Table 5: "Equations used to estimate potential adult capacity under current conditions for three stream width-gradient classes."
- Fix: "Sheer gives capacity equations for these three classes only."
- The rest is correct. The quote is in Table 5 ("5-25 m, <1% Capacity = (stream length) × (adults•redd-1) × (redds•km-1)"). The table concerns spawning: its terms are redds, "% spawnable area" and adults. Bankfull is right ("Bankfull width, gradient"). p. 47: "Puget Sound a. Dominant form is subyearling stocks".

## Row 239 (Sheer 2009 / Bartz 2006, spawn gradient max 4): error
- Same note sentence as row 237: "reaches outside them have no adult capacity" is not stated. Apply the same fix.
- Answer to the question: yes, 4 % is the steepest gradient in Table 5 ("5-25 m, 1–4%"; ">25 m, ≤4%"). Yes, it is a spawning table: potential adult capacity, from redds per km, adults per redd and % spawnable area.
- Quote, page 16 and value are correct.
