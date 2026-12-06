# Audit 331 A: Rebellato et al. 2024, Cooney & Holzer 2006, search rows 67 and 69

Sources read: kt/txt/*.txt and *.layout.txt; Rebellato PDF p. 6 viewed as an image. Page numbers are printed pages.

**Verdicts: 15 correct, 0 errors.** There are two consistency points and some claims I could not check (end of file).

## Rebellato Table 1 (rows 1, 4, 5, 117, 118)

The quote `Chinook 0-3 0.46-322.5 4 0-5 0.28-100 1.5` is verbatim once whitespace is collapsed. It is the Chinook row of Table 1 on printed p. 6, which is PDF p. 6. In the page image the citations sit in these columns:
- Spawning gradient: "(Busch et al. 2013, Cooney and Holzer 2006)".
- Spawning MAD: "(Bjornn and Reiser 1991, Neuman and Newcombe 1977, Woll et al. 2017, Roberge et al. 2002, Raleigh and Miller 1986)".
- Rearing gradient: "(Woll et al. 2017, Porter et al. 2008)".
- Rearing MAD: "(Agrawal et al. 2005)".
- Neither width column (4 and 1.5) carries a citation.

The column order given in each note matches the table.

### Row 1: correct
- **Fields:** CH spawning, gradient, max 3 %. `cited_source` matches the table.
- **Note on Busch** (2011 online first; the same paper as RRA 29(3) 2013, Rebellato ref [10]):
  - Table I: "<2 1 / 4–7 0.05 / >7 0".
  - Text: "channels from 0% to 2% gradient will form pool–riffle/forced pool–riffle habitat ideal for spawning salmon (suitability score = 1). A gradient of 4% marks the upper boundary ... (0.05)".
  - So "scores 1 to 2 %, declining to 0.05 at 4 % and 0 above 7 %" is true.
- **Note on C&H:**
  - p. C-8 excludes ">5%" in the text.
  - Table C-1 (p. C-16) rates "> 7.0 None None None".
  - Both claims are true.

### Row 4: correct
- **Fields:** CH rearing, gradient, max 5 %. `cited_source` matches the table.
- **Woll 2017, Table 17, p. 85:** "1 Gradient 3-7%; Upstream gradient never exceeds 2% / 0 Not Suitable Gradient >7%". The table does not print the word "low": 3-7 % is score 1 of 0-4 ("4 High suitability"). The note's "rates 3-7 % low" is a fair gloss, but "scores 1 (of 4)" would be exact.
- **Porter 2008, p. 66:** the CHINOOK rules split at "Gradient < 3.25%" and "Gradient >= 3.25%", with no upper gradient limit. True.
- **Woll 2015, Table 3:** "No potential: Streams upstream of barriers; streams > 5% gradient; streams < 0.5 cubic meters per second (cms) mean annual flow values" (juvenile Chinook, summer; Table 4 has the same for winter). True.

### Row 5: correct
- **Fields:** CH rearing, channel_width, min 1.5 m.
- The rearing MAD carries "(Agrawal et al. 2005)" and the width column has no citation, which the page image confirms. The note is true.

### Row 117: correct
- **Fields:** spawning MAD 0.46-322.5 m3/s, `bound = range`, under `spawn_mad_min`. This is the same coding as the CO, ST and SK rows 329, 337 and 345. `cited_source` matches the table.
- **Woll 2017, Table 16, p. 83:** "0 Not Suitable 2 mm > Substrate > 128 mm; Channel size < 4m; Reaches upstream of barriers". The table has no flow term, so the note's claim is true.
- **Roberge 2002:** the text has no MAD, no 0.46 and no 322. Its chinook habitat mentions are depth, velocity and substrate, e.g. "in fairly fast flowing water < 1.0 m". The claim of no discharge threshold is consistent with this.
- **Not checkable:** Bjornn & Reiser 1991, Neuman & Newcombe 1977 and Raleigh 1986 have no text in kt/.
- **Note vs `cited_source`:** the note says "Raleigh et al. 1986", while `cited_source` and Rebellato's ref list say "Raleigh, R. F. & W. J. Miller. (1986)". Make the two agree, or confirm the author list from the report itself.

### Row 118: correct
- **Fields:** rearing MAD min 0.28 m3/s; the 100 is row 119. `cited_source` Agrawal et al. 2005 matches the table.
- **Sheer et al. 2009,** Chinook models section (PDF p. 19): "Spence/Agrawal: Maximum gradient = 8%, but very low IP value > 3.5%; minimum mean annual discharge = 0.28 m3/s." The note's "minimum traces to Agrawal 2005 (see the Sheer et al. 2009 row)" is true.

## Cooney & Holzer 2006 (rows 11, 12, 13, 15, 16, 17, 401, 403)

### Row 11: correct
- The quote is verbatim on p. C-8, in "Determining Upstream and Downstream Extents". The full sentence is: "Stream reaches with gradients above 5% were also excluded as spawning/rearing areas for yearling Chinook salmon populations based on expert opinion and on a review of index reach data sets for ICB streams."
- "Yearling" (stream-type) supports `stream_type`. `kind = expert` is fair.
- The note's "200 m reaches" comes from the Table C-1 caption, "Gradient: percent change over 200 m reach". "Also based on a review of index reach data sets" is true.

### Row 12: correct
- Same quote and page as row 11; "spawning/rearing" covers rearing.
- **Note:** "The only 5 % rearing figure found in a cited primary source" holds only if "cited" means cited by Rebellato. Woll 2015 also excludes juvenile Chinook at ">5% gradient" (Table 3 and Table 4), but Rebellato does not cite Woll 2015. Sheer 2009, which Rebellato cites in its text, gives Agrawal's Chinook figures as "very low IP > 3.5%" and a maximum of 8 %, not 5 %. Suggested wording: "cited by Rebellato".

### Row 13: correct
- The quote matches the p. C-16 layout, where "BF 3.7 to 25 m" is printed on its own line above "4.0 - 7.0 Negligible Low Low", followed by "> 7.0 None None None".
- **Note:** "BF 25-50 m channels are None above 0.5 %" is true: "0.5 - 10.0 None None None; ≥ 10 None None None". The caption is "spawning and initial rearing".

### Row 15: correct
- The quote matches the p. C-16 layout: "≥0 None None None" on one line, then "BF < 3.7 m" on the next. The note's description of the layout is true.
- 3.7 m bankfull, `bound = min` and `kind = hsi` are right.
- **Not checkable:** "the template's 3.7 m" refers to something outside these sources.

### Row 16: correct
- The quote is verbatim on p. C-10: "Based on previous analyses, we set lower limits relative to spawning/rearing potential of 3.6 m (wetted width) for Chinook and 3.8 m (bankfull width) for steelhead."
- **Note:**
  - p. C-9: "For spring Chinook, we used two data sets ... USFWS redd mapping efforts in the Middle Fork Salmon River, and Grande Ronde redd count index reaches ... we used the 95th percentile low value for bankfull and wetted width to delineate our upstream extent."
  - p. C-8 also says: "index reaches with documented redd counts and mapped distributions".
  - The note is true. "Redd-count index reaches" simplifies the two data sets.

### Row 17: correct
- Same quote as row 16.
- p. C-9: "Use of smaller tributaries for juvenile rearing has been documented (e.g., Nez Perce tribal comment letter)". The note is true.

### Row 401: correct
- Same quote as row 13. 4-7 % is "Negligible Low Low" (confined/moderate/wide) and >7 % is "None None None", as the note says.
- The caption "spawning and initial rearing" supports a rearing row.

### Row 403: correct
- Same quote as row 15. "None" in all three valley classes is true.
- p. C-15: "those failing to meet our minimum width criteria (which were assigned a 'none' rating). Neither the 'none' or 'negligible' classification contributed habitat". That supports "suitability 0".
- "3.6 m wetted (C-10)" is true.

## Search rows

### Row 67: correct
- **Porter 2008:** no 5 % statement anywhere. The searches were for "5%", "5 %", "five percent" and "5.0". The Chinook rearing rules split only at 3.25 %.
- **Woll 2017:** the only "5%" is escapement ("representing 5% of the escapement"), and ">5" is a stream order in Table 1. Chinook rearing in Table 17 uses 3-7 % and >7 %.
- **Where 5 % does appear:**
  - C&H p. C-8 (the expert exclusion).
  - Woll 2015, Tables 3 and 4 (juvenile Chinook ">5% gradient", no potential).
  - Sheer 2009, only for coho: "Spence/Agrawal: Maximum gradient = 7%, but very low IP value >5%". It is not Chinook.
- **Not checkable:** "the template attribute[s] to them".

### Row 69: correct
- No 1.5 m rearing width appears in any of the listed texts. I searched Rebellato, C&H, Busch, Porter 2008, Woll 2015, Woll 2017, Partridge & Platts and Sheer 2009 for "1.5 m", "1.5m", "5 ft" and "150 cm", and every bare "1.5". None of the hits is a width:
  - Rebellato: table cells and a "multiplied by 1.5" area factor.
  - C&H: a gradient class (0.5-1.5, 1.5-4.0) and a figure axis.
  - Woll 2015: "Lakes > 1.5 km2" and a log(width) axis tick.
  - Woll 2017: depth in feet (1.45 ft and the like) and an axis tick.
  - Partridge & Platts: a streambank rating of 1.5.
  - Sheer 2009: C&H's gradient classes.
- The page image confirms that Rebellato Table 1 leaves 1.5 uncited.

## Consistency (not meaning errors)
- **Region:** rows 1, 4 and 5 say `region = BC`; rows 117 and 118 (the same table and row) say `British Columbia`. Across the whole table, British Columbia is used 78 times and BC 30.
- **Row 117:** the note's "Raleigh et al. 1986" differs from the row's `cited_source`, "Raleigh and Miller 1986".

## Not checkable with the files here
- Bjornn & Reiser 1991, Neuman & Newcombe 1977 and Raleigh 1986 (row 117).
- Agrawal 2005 directly (rows 118 and 67); I checked it only through Sheer 2009.
- "The template" (rows 15 and 67).
