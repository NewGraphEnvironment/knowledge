"""Correct notes in place and append #544's rows. argv: RICH_KEY DR_KEY RM_KEY"""
import csv, io, sys
RICH, DR, RM = sys.argv[1:4]
P = "data/literature_evidence.csv"
s = open(P, newline="", encoding="utf-8").read()
rows = list(csv.reader(io.StringIO(s))); H = rows[0]
assert len(rows) - 1 == 1310, len(rows)
def sub(old, new):
    global s
    assert s.count(old) == 1, (s.count(old), old)
    s = s.replace(old, new)
# corrections (#544), each probed in the PDF
sub("Network trim from juvenile occurrence, applied to BT and cutthroat trout together. Closest literature number to the current 10.49 %.",
    "A cut in the stream network, from where BT and cutthroat trout were recorded together, not a test of where juvenile BT stop. Appendix S1 Fig. 1 plots the juvenile sites (data row 487).")
i99 = "found bull trout in reaches with gradients up to 23 percent"
line = [l for l in s.split("\n") if i99 in l]; assert len(line) == 1
assert line[0].count("Not in link#284.") == 1
s = s.replace(line[0], line[0].replace("Not in link#284.", "Relayed by Trotter, who gives no life stage or size. Not in link#284."))
sub("Juvenile occurrence within cold-water patches.",
    "Occurrence of any bull trout in reaches within occupied cold-water patches, not of juveniles alone. The original is data row 1317.")
line = [l for l in s.split("\n") if "it is often believed that bull trout select larger habitats" in l]; assert len(line) == 1
assert line[0].count("Dunham and Rieman 1999") == 1
s = s.replace(line[0], line[0].replace("Dunham and Rieman 1999", "Dunham and Rieman 1999; Zurstadt 2000"))
sub("Mean August (summer) flow, not mean annual discharge", "Average summer flow from a hydrologic model (p. 2542), not mean annual discharge")
sub("The only fitted graded effect of gradient on BT occurrence in the store.",
    "Fitted effects of reach gradient on BT occurrence are data rows 1313 (Bitterroot, Montana) and 1325 (Glacier National Park).")
sub("is about 0.63 at 6 %, 0.84 at 9 % and 0.95 at 12 % reach slope.",
    "is about 0.63 at 6 %, 0.84 at 9 %, 0.95 at 12 % and 0.98 at 15 % reach slope, where the figure ends: so about 2 % of juvenile BT sites are steeper than the 15 % cut, against the <1 % the paper gives for the species' records (data row 95).")
sub("and a macroreach model in which gradient was a candidate and not selected (Porter 2008 Table 3.15).",
    "and a macroreach model in which gradient was a candidate and not selected (Porter 2008 Table 3.15). Since #544, two studies this search did not read fit presence and absence on reach gradient (data rows 1313 and 1325).")
old124 = "Same search as spawn_mad_min. The only bull trout flow cut-off found is Isaak et al. 2015's summer flow <0.0057 m3/s (row above), which is not mean annual discharge."
sub(old124, "Same search as spawn_mad_min, and #544's (2026-12-28): the bull_trout and habitat_modelling stores, the text of the 173 PDFs in species/bull_trout (three passages give a tributary's or a model's mean annual discharge, none a limit), and web searches for a bull trout rearing limit in mean annual discharge. The only bull trout flow cut-off found is Isaak et al. 2015's summer flow <0.0057 m3/s (data row 122), which is not mean annual discharge.")
def row(**k):
    r = {c: "" for c in H}; r.update(species_code="BT", life_stage="rearing", quote_source="text", scale="reach"); k["citation" + "_key"] = k.pop("cite"); r.update(k)
    assert set(r) == set(H), set(r) - set(H); return [r[c] for c in H]
G = dict(variable="gradient", parameter="rear_gradient_max", unit="percent")
Q = dict(variable="gradient", parameter="rear_gradient_max", kind="qual")
W = dict(variable="channel_width", parameter="rear_channel_width_min")
BOISE = "Boise River basin, Idaho"; BIT = "Bitterroot River drainage, Montana"
RICHQ = "Bull trout were detected in streams ranging from 0.9 to 31.5 km in length (median, 5.6 km), from 1.0 to 6.8 m in wetted width (median, 3.1 m), from 1.0% to 15.6% in channel gradient (median, 5.6%)"
HQ = "Bull trout rearing in Idaho, for example, is generally limited to stream reaches of >2 m width and <10% gradient"
DQ = "Bull trout occurrence was negatively associated with gradient and was positively associated with elevation and stream width"
new = [
 row(**W, bound="range", value_min="1.5", value_max="53", unit="m", kind="dist", region="Morice (Gosnell Creek, Thautil River), BC",
     cite="bustard_schell2002ConservingMorice", page="106", quote="Channel widths ranged from 1.5 m to 53 m wide.",
     note="The sentence after data row 190's quote: the same 33 locations where bull trout reared. The narrowest channel among them, not a limit tested against narrower ones; the text does not say whether narrower channels were sampled. Width type not stated beyond 'channel'."),
 row(**G, bound="range", value_min="1.0", value_max="15.6", kind="dist", region=BIT, cite=RICH, page="1058", quote=RICHQ,
     note="The 67 of 112 first- to fourth-order streams where bull trout were detected, one lowermost study reach per stream; median 5.6 %. Any bull trout, not juveniles alone. Fig. 3 plots streams sampled to about 20 %, with bull trout in one of the four steeper than 15 %."),
 row(**Q, region=BIT, cite=RICH, page="1058",
     quote="A 5-percentage-point increase in channel gradient was associated with at least a 92%",
     note="Presence and absence in 112 streams, logistic regression with width, woody debris and brook trout. The scaled odds ratio for 5 percentage points is 0.20 (95 % CI 0.08 to 0.52, Table 2); the sentence's 'at least a 92% (1/0.52) decrease' is the CI's upper end inverted, and an odds ratio of 0.52 is a 48 % fall in the odds. A graded effect, not a limit."),
 row(**W, bound="range", value_min="1.0", value_max="6.8", unit="m wetted", kind="dist", region=BIT, cite=RICH, page="1058", quote=RICHQ,
     note="The same 67 streams as data row 1312; median 3.1 m. Any bull trout, not juveniles alone. Not a limit: see the next row for the narrow streams."),
 row(**W, value_min="2", unit="m wetted", kind="dist", region=BIT, cite=RICH, page="1058", quote_source="ocr",
     quote="Smaller streams (<2 m wide) were less likely to contain bull trout unless woody debris was abundant",
     note="Bound left blank: less likely, not absent (bull trout were detected from 1.0 m, data row 1314). A 1 m wider stream raised the odds of presence (scaled odds ratio 3.29, 95 % CI 1.50 to 7.23, Table 2). The text layer reads '<' as ',', so the quote is checked against OCR."),
 row(**Q, region=BOISE, cite=DR, page="648", quote="Occurrence of bull trout in stream reaches was not related to stream gradient",
     note="72 reaches within occupied patches. Fig. 8 (p. 651), read from a render, shows bull trout present in reaches to about 16 % gradient. Hagen 2008 cites this paper for a 10 % limit (data row 1321), which it does not state. Any bull trout, not juveniles alone."),
 row(**W, bound="min", value_min="2", unit="m wetted", kind="dist", region=BOISE, cite=DR, page="651", quote_source="ocr",
     quote="Bull trout were found only in streams >2 m in width, even with free access to many smaller habitats within occupied patches",
     note="The original behind data row 105. Wetted width at late-summer base flow, averaged over a reach (p. 646). Any bull trout, not juveniles alone. The text layer reads '>' as '.', so the quote is checked against OCR."),
 row(**G, bound="range", value_max="14", kind="dist", region=BOISE, cite=RM, page="292",
     quote="mean gradients ranged from less than 1% to nearly 14% ... We found bull trout throughout the range of gradients",
     note="Mean gradient of the reaches sampled (within occupied patches, 29 of 48 held bull trout, p. 291); 'nearly 14%' is the steepest sampled, not a limit. Gradient was not significant in any reach-scale analysis. Hagen 2008 cites this paper for a 10 % limit (data row 1321), which it does not state. Bull trout of any size (p. 289)."),
 row(**W, bound="min", value_min="2", unit="m wetted", kind="dist", region=BOISE, cite=RM, page="292",
     quote="We found bull trout in the widest reaches we sampled but none in reaches less than 2 m wide",
     note="Reaches sampled from 1.0 m to about 14 m mean width. The authors read it as 'very small streams may be unsuitable' (p. 292). Bull trout of any size (p. 289). The next row is their own exception."),
 row(**W, value_min="1.5", unit="m wetted", kind="dist", region=BOISE, cite=RM, page="292", quote_source="ocr",
     quote="Bull trout previously had been observed in a 1.5-m-wide reach, according to unpublished data",
     note="One earlier record narrower than any reach that held bull trout in the 1993 sample (data row 1319). An observation, not a limit, so the bound is blank; that the width is wetted is taken from the study's own measure. The text layer splits the number, so the quote is checked against OCR."),
 row(**G, bound="max", value_max="10", kind="expert", region="Idaho (cited in a BC report)", cite="hagen2008Impactsdam", page="17", quote=HQ,
     cited_source="Rieman and McIntyre 1995; Dunham and Rieman 1999",
     note="A summary the two originals do not bear out: neither gives a 10 % limit, both found no relation with gradient, and both report bull trout on steeper reaches (data rows 1316 and 1318). Also on p. 8. Used to judge which inundated reaches in the upper Columbia could have been rearing habitat."),
 row(**W, bound="min", value_min="2", unit="m", kind="expert", region="Idaho (cited in a BC report)", cite="hagen2008Impactsdam", page="17", quote=HQ,
     cited_source="Rieman and McIntyre 1995; Dunham and Rieman 1999",
     note="The originals' 2 m (data rows 1317 and 1319). Page 8 says wetted width; this sentence gives no type."),
 row(**G, life_history_form="adfluvial", bound="max", value_max="7", kind="dist", region="Arrow Lakes Reservoir tributaries, BC", cite="hagen2008Impactsdam", page="17",
     quote="adfluvial bull trout production occurs in stream sections of 7% gradient or less and of stream order 4-6", cited_source="Decker and Hagen 2007; FWCP data on file",
     note="Where adfluvial bull trout are produced (spawning and rearing together) in one dam unit, introduced by 'it appears that'. Stream-resident populations are named apart, by stream order only."),
 row(**G, bound="max", value_max="20", kind="expert", region="Washington", cite="washingtondepartmentoffishandwildlife2019Fishpassage", page="10-7",
     quote="Resident trout and bull trout/Dolly Varden are expected to utilize habitat up 20% for both rearing and spawning. While it is recognized that they may pass through gradients as high as 33%, for the purposes of this manual a 20% gradient threshold is considered the upper limit of spawning and rearing habitat",
     note="The rearing half of data row 1163's passage. The manual's own limit, with no study cited for it; it covers resident trout and Dolly Varden too. Also on p. 2-7."),
 row(**Q, life_history_form="adfluvial", region="North Fork Flathead River, Glacier National Park, Montana", cite="dangelo_muhlfeld2011FactorsInfluencing", page="17", quote=DQ,
     note="Logistic regression on 79 reaches, bull trout detected in 10 (p. 14), all juveniles (45 to 224 mm total length). Gradient's coefficient is -4.602 (SE 1.922) in the best model (Table 10, p. 48); its scale is not stated. A graded effect, not a limit."),
 row(life_history_form="adfluvial", **W, kind="qual", region="North Fork Flathead River, Glacier National Park, Montana", cite="dangelo_muhlfeld2011FactorsInfluencing", page="17", quote=DQ,
     note="The same model as the row above; width's coefficient is 3.006 (SE 2.000), and a model without it was as plausible. Where bull trout were present their density fell with width (10 reaches, 19 fish), so size reads both ways here. No limit given."),
 row(**G, bound="optimum", value_min="2", value_max="6", kind="dist", region="Prairie Creek watershed, Northwest Territories", cite="mochnacz2021Thermalecology", page="157",
     quote="Juvenile occupancy was highest in third and second order streams with mean August stream temperatures between approximately 4°C and 8°C, thermal sensitivity between 0.25 and 0.58, stream gradients between 2% and 6%, and contributing areas between 100 ha and 3000 ha",
     note="98 of 411 sites held juveniles. Where occupancy was highest, not a limit: sites were sampled from 0.7 to 13.8 % (Table 4.1, p. 176), in streams already cut at 15 % (p. 146), and gradient was not in the best model (p. 158). Chapter 2 gives 3 to 7 % for the 2014-2015 sites (p. 47). The contributing areas are 1 to 30 km2; no width or flow is given."),
 row(**G, bound="optimum", value_min="0.5", value_max="2", kind="pref", region="Upper Kootenay River tributaries (East Kootenay), BC", cite="cope2007UpperKootenay", page="34",
     quote="juvenile bull trout in these watersheds prefer slightly higher gradient reaches (i.e. 0.5 - 2%)",
     note="13 index sites in the Wigwam, White and Skookumchuck Rivers, none steeper than about 2 % (Fig. 11, p. 33), where juvenile density rose with gradient (r2 0.75, p 0.0001). So 2 % is the top of what was sampled, not a limit. Also on p. ii."),
 row(**G, bound="optimum", value_min="2", value_max="4", kind="expert", region="Upper Kootenay River tributaries (East Kootenay), BC", cite="cope2007UpperKootenay", page="43",
     quote="B3 channel types, with gradients of two to four percent, and very coarse substrate dominated by cobble and boulder material ... appear to be ideal habitat for bull trout and Westslope cutthroat trout juveniles",
     note="The bull trout half of data row 1306. The 2 to 4 % is the B3 channel type's gradient class, not measured site gradients, and 'ideal' is the author's judgement."),
]
assert len(new) == 19
if not s.endswith("\n"): s += "\n"
b = io.StringIO(); csv.writer(b, lineterminator="\n").writerows(new); s += b.getvalue()
open(P, "w", newline="", encoding="utf-8").write(s)
r = list(csv.reader(io.StringIO(s))); print(len(r) - 1); assert all(len(x) == len(H) for x in r)
