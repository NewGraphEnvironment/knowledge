# Bull trout migration, spawning time and water temperature: what the documents say

**Verified:** 2026-12-06 · **Produced by:** the `bull_trout` store, searched with expectations written first
(`scripts/logs/rag/20261116_query_bull_trout_198.log`); each passage read on its page of the group library's PDF;
every quote checked by `scripts/0280-literature-verify.R`, which lists this file in `QUOTED` · **Status:** complete
for its topic; gaps at the end.

Each claim is a plain sentence followed by the passage that carries it, quoted verbatim with its citation key and
page; pages are the printed ones, except the executive summary of the Metolius report, where the page is the PDF's.
Where a source reports another study, the sentence names it, and every claim says where it was measured: a BC
drainage, or Montana, Oregon, Washington or Alberta. Numbers already in `data/literature_evidence.csv` are cited by
data row (row N is file line N + 1), not restated.

Bull trout life history is read in four files: `bull_trout_forms.md` (forms and where the units are listed),
`bull_trout_migration.md` (spawning runs and water temperature), `bull_trout_redds.md` (redd sites and eggs) and
`bull_trout_juveniles.md` (fry and juveniles). They are not a source for habitat thresholds: spawning gradient and
channel size are `bt_spawning.md` and `habitat_literature.md`, and the tuned rules are `tuning/bull_trout_rearing.md` and `tuning/bull_trout_spawning.md`.

## In brief

- **Spawning runs in summer, spawning in late summer and fall.** Migratory adults leave the river or lake between
  spring and midsummer, earlier when the run is long. They spawn from August to October, and the spent fish, females
  first, leave the spawning streams soon after; tagged fish were back in their rivers or lakes by early November in
  the upper Kootenay and by the end of November in the Salmo (BC), and by the end of December in Oregon. Falling water
  temperature is the likely cue, though not a precise one. Hagen and Weber judge that most BC migratory spawners spawn
  every year and some every other year; in BC tagging studies, 41 to 80 % of tagged spawners came back the next year,
  by measures that differ between studies.
- **Cold water throughout.** The temperature limits are evidence rows, read in `thermal_requirements.md`.

## When do they migrate and spawn?

**The spawning season.** Bull trout spawn in late summer and fall: September to October in McPhail and
Baxter's summary, and mid-August to mid-October in Hagen and Weber, who cite the same review for it. McPhail and Baxter note that the timing changes little
with latitude.

> "The bull trout spawns in the fall (September to October) in flowing water." (mcphail_baxter1996reviewbull, p. i)

> "Curiously, the actual time of spawning varies little with latitude, and both northern and southern populations spawn at about the same time" (mcphail_baxter1996reviewbull, p. 6)

> "Bull trout spawning generally takes place between mid-August and mid-October (McPhail and Baxter 1996), although spawning as early as July has been observed in Oregon (Ratliff 1992)." (hagen_weber2019Limitingfactors, p. 22)

**The run in BC.** In the upper Kootenay, radio-tagged fluvial and adfluvial fish started their run in late spring,
entered the tributaries in July, and spawned in September and early October.

> "Generally, bull trout began their pre-spawning migration from their over-wintering locations in the Kootenay River and/or Lake Koocanusa between mid-May and mid-June during ascending and peak discharge levels" (westover_heidt2004UpperKootenay, p. 18)

> "and entered their spawning tributary streams throughout July corresponding with decreasing discharge rates and with water temperatures in the Kootenay River approaching seasonal highs ... Spawning occurred throughout September and early October." (westover_heidt2004UpperKootenay, p. 19)

In the Duncan River (BC), radio-tagged adfluvial fish from Kootenay Lake moved to the spawning destination over the
summer, stayed there, then left quickly.

> "Migrations into the upper Duncan River system involved immigration to a spawning destination (mean = 51 days; from 8 July to 29 August), residence at the destination (mean = 32 days), and a rapid emigration back to the Duncan Reservoir (mean = 9 days; from 28 September to 8 October)." (obrien1999Duncanbull, p. i)

In the Salmo River (BC), a fluvial population, radio-tagged fish reached the spawning areas earlier in one year than
the other, which Baxter puts down to lower summer discharge.

> "In 1999, bull trout entered spawning areas as early as the first week of August, while in 2000 entry into spawning areas had begun as early as the first week of July. The difference in timing was likely due to reduced discharge in the summer of 2000." (baxter2001AspectsBiology, p. ii)

> "The spawning period in 1999 (timing while fish were in their spawning areas) for bull trout in the watershed was between the beginning of August and end of September, with spawning likely peaking around the middle of September." (baxter2001AspectsBiology, p. 11)

In the Williston Reservoir watershed (BC, Peace), Hagen and Weber tie the start of the run to the distance travelled,
citing O'Brien and Zimmerman 2001 and Hagen and Strohm 2019 for the short runs, and give the upper Peace spawning
window.

> "The timing of movements of adult Bull Trout to spawning areas also appears to be influenced by the distance to be traveled." (hagen_weber2019Limitingfactors, p. 21)

> "Bull Trout spawners returning to the Davis River in the Finlay Reach watershed and Attichika Creek in the upper Finlay River watershed, which have a shorter migration distances to spawning areas, leave the lake environment primarily in July" (hagen_weber2019Limitingfactors, p. 21)

> "In the upper Peace Basin, spawning for fluvial and adfluvial stocks appears to occur between late-August and mid-September" (hagen_weber2019Limitingfactors, p. 22, OCR)

The BC management plan says long runs start earliest:

> "When migrations are long or difficult, they may be initiated as early as May (Hagen 2003), even though Bull Trout spawning generally takes place between mid-August and mid-October" (b_c_ministryofwaterlandandresourcestewardship2023ManagementPlan, p. 17)

**The run elsewhere.** In the Flathead (Montana), adfluvial fish travelling far upstream left the lake in spring,
entered the tributaries mostly in August, and spawned in September and early October.

> "Bull trout maturing in Flathead Lake began their spawning migration into the river system during April and moved slowly upstream, arriving in the North and Middle forks during late June and July." (fraley_shepard1989LifeHistory, p. 135)

> "adult bull trout entered tributary streams at night from July through September; the majority entered in August." (fraley_shepard1989LifeHistory, p. 137)

> "Most bull trout spawned during September and early October in the Flathead River system" (fraley_shepard1989LifeHistory, p. 137)

In the Metolius River (Oregon), adfluvial fish:

> "Adult bull trout arrived at the traps on Jack and Jefferson creeks beginning in late July and continued through the first week of October." (DistributionlifehistoryabundanceharvesthabitatlimitingfactorsbulltroutMetoliusRiverLakeBillyChinookOregon198394, p. 17)

> "Most spawning activity occurred between 15 August and 1 October, although spawning was observed as early as 13 July (Ratliff 1992) and as late as mid-October." (DistributionlifehistoryabundanceharvesthabitatlimitingfactorsbulltroutMetoliusRiverLakeBillyChinookOregon198394, p. 17)

**The cue.** The sources name falling temperature as the likely cue, with day length and flow as possible partners.
McPhail and Baxter:

> "Like all char, bull trout are fall spawners, and water temperature may be the proximate cue that initiates redd building and spawning behaviour." (mcphail_baxter1996reviewbull, p. 6)

> "This suggests that, although there may be a threshold temperature, some other factor (perhaps the rate of change in day length) is also involved in the initiation of spawning." (mcphail_baxter1996reviewbull, p. 6)

In the Flathead (Montana), Fraley and Shepard tie the initiation of spawning largely to water temperature:

> "in the Flathead appeared to be related largely to water temperature, although photoperiod and streamflow probably also played a part" (fraley_shepard1989LifeHistory, p. 137)

Rieman and McIntyre, citing Shepard and others 1984b (Flathead):

> "Shepard and others (1984b) associated spawning with falling temperatures between 5 and 9" (rieman_mcintyre1993Demographichabitat, p. 2)

For BC, Hagen and Weber doubt that a temperature threshold predicts the date well:

> "Water temperatures of 9ºC have been associated with the onset of spawning (McPhail and Murray 1979; Fraley and Shepard 1989), although this does not appear to be a precise predictor of spawning timing at many locations" (hagen_weber2019Limitingfactors, p. 22)

**Every year, or every other?** Not all adults spawn every year. In the Flathead (Montana):

> "Not all mature bull trout spawned annually." (fraley_shepard1989LifeHistory, p. 135)

> "It appeared that 38 to 69 percent ... left the lake each spring and summer to spawn." (fraley_shepard1989LifeHistory, p. 135)

McPhail and Baxter, citing Allan 1980 for the Clearwater River (Alberta):

> "Not all mature bull trout spawn every year. Allan (1980) found that only 27% of the adult bull trout tagged in the Clearwater River, Alberta, returned to spawn the next year" (mcphail_baxter1996reviewbull, p. 15)

In BC, the telemetry studies found many fish spawning in successive years and some in alternate years. They count
different things: return to the White River, repeat spawning in the Salmo, and return to Duncan Dam standing in for a
spawning attempt.

> "Of the seventeen radio tagged bull trout that spawned in the White River during their first year, seven (41%) returned to the White River as repeat spawners in year two and three (17.6%) were alternate year spawners." (westover_heidt2004UpperKootenay, p. 21)

> "eight of the ten bull trout tagged in 1999 repeat spawned in 2000." (baxter2001AspectsBiology, p. 64)

> "I used movement to the dam as a surrogate for repeat spawning attempt (Table 12). In total, 46.8 % of tagged bull trout returned to the Dam the year following their radio-tagging (29 of 62)." (obrien1999Duncanbull, p. 88)

Hagen and Weber sum up BC migratory populations as mostly every-year spawners with some alternate-year ones:

> "It appears common that populations of large-bodied, migratory Bull Trout spawners in British Columbia contain a mix of both every-year and alternate-year spawning strategies with the majority of fish employing an every-year strategy" (hagen_weber2019Limitingfactors, p. 23)

In the Metolius (Oregon), most fish appeared to spawn each year; this sentence is in the executive summary:

> "Most bull trout appeared to return to the same stream and spawn each year." (DistributionlifehistoryabundanceharvesthabitatlimitingfactorsbulltroutMetoliusRiverLakeBillyChinookOregon198394, p. 5)

In the far north, COSEWIC (citing Mochnacz 2002) reports longer intervals in the Northwest Territories:

> "Spawning may occur at 2 to 3 year intervals in the Northwest Territories from all life history types" (post_etal2012COSEWICassessment, p. 30)

**Back downstream.** Spent adults leave soon after spawning, females first. In the Flathead (Montana):

> "After spawning, females left the tributaries and returned to the lake sooner than males." (fraley_shepard1989LifeHistory, p. 133)

In the Wigwam River (BC), McPhail and Baxter, citing Oliver 1979:

> "In the Wigwam River, females returned downstream shortly after spawning; whereas, males remained on the spawning grounds until late fall" (mcphail_baxter1996reviewbull, p. 7)

In the Williston watershed (BC), Hagen and Weber, citing O'Brien and Zimmerman 2001 and others:

> "Female Bull Trout leave for downstream lacustrine or fluvial habitats shortly after spawning, but a small number of fish (especially males) may remain at spawning sites in the upper Peace Basin until late September or early October" (hagen_weber2019Limitingfactors, p. 23)

How fast: in the upper Kootenay (BC) the tagged fish were back by early November, and in the Duncan the return took
days (the O'Brien quote above). In the Salmo (BC), fluvial fish were back by the end of November:

> "After spawning, most radio tagged bull trout returned immediately to the Kootenay River, and by early November tagged fish were back in their over-wintering habitats" (westover_heidt2004UpperKootenay, p. 19)

> "Post-spawning migrations to overwintering habitat had generally occurred by the end of November, and it appeared that post-spawning mortality was 0% as all fish had moved significant distances downstream to overwintering areas in both years." (baxter2001AspectsBiology, p. 64)

In the Metolius (Oregon), the return varied between fish (the report gives the telemetry as Thiesfeld et al. 1996's):

> "Some post-spawning bull trout moved downstream rapidly (Figure 6), while others showed a protracted downstream migration" (DistributionlifehistoryabundanceharvesthabitatlimitingfactorsbulltroutMetoliusRiverLakeBillyChinookOregon198394, p. 20, OCR)

> "All radio-tagged bull trout migrated back to Lake Billy Chinook by 31 December." (DistributionlifehistoryabundanceharvesthabitatlimitingfactorsbulltroutMetoliusRiverLakeBillyChinookOregon198394, p. 18)

## How cold?

Bull trout are a cold-water species. McPhail and Baxter say it of adults; the BC plan says it of rearing:

> "One thing, however, is clear: the bull trout is a coldwater species." (mcphail_baxter1996reviewbull, p. 12)

> "Bull Trout are adapted to cold water and swift flowing rearing environments" (b_c_ministryofwaterlandandresourcestewardship2023ManagementPlan, p. 16)

The numbers are evidence rows, read in `thermal_requirements.md` (Temperature limits; Degree-days); this file does not
restate them.
- Spawning onset as water cools: data rows 149 and 546 (BC reviews), 153 and 508 (Flathead) and 492 (Metolius).
- Temperatures at spawning sites: rows 161 and 549 (Morice River, BC).
- Spawning stopping in cold water: row 535 (Line Creek, BC).
- Incubation: rows 150 and 510; degree-days to hatch, row 534.
- Other spawning temperatures, from US reviews and the Metolius: rows 493, 503, 504, 509, 540 and 542.
- Migration: row 158.
- Upper limits stored under rearing: rows 151, 152, 155–157, 159, 160, 537–539, 541, 543, 547, 548, 550–552 and 674.
  The evidence table stores a bull trout limit that names no life stage under rearing (`thermal_requirements.md`
  says so), and several of these are such limits: 538 is not stage-specific, 541, 547, 548 and 552 name no stage, and
  551 is drawn against spawning and migration sites. Row 674 is the onset of stress in the laboratory.
- Preferred temperatures for juveniles and adults together: rows 544 and 545.
- Elevation as a proxy for temperature, with no value: row 484.
- Laboratory growth optimum and upper lethal temperature: rows 154 and 536 (Selong et al.).
- Thermal units from egg deposition to the onset of winter: row 1117 (Mochnacz, an inference from laboratory studies).

## What the documents read here do not settle

- **The spawning cue in BC.** No BC source read measures spawning onset beside day length. The photoperiod idea comes
  from the reviews and the Flathead study, and Hagen and Weber doubt that a temperature threshold predicts the date.
- **Skip spawning by form.** No source read gives alternate-year rates for residents, or compares fluvial and
  adfluvial rates in one system. The BC rates come from small tagged samples that count different things.
- **Resident spawning dates.** No source read dates resident spawning apart from the migrants'.
- **Read and not quoted:** mochnacz2021Thermalecology, beyond row 1117.
- **What the store cannot see.** The scans with no text and the reports missing from the collection are listed in
  `bull_trout_forms.md`.

## How the quotes are checked

`scripts/0280-literature-verify.R` lists this file in `QUOTED` and checks each quote as it checks the evidence
table's: the citation key resolves to one item in the group library, and the passage's words occur in that item's PDF
text, or in an OCR of the page images where the citation says `OCR`. The file is read as GitHub renders it
(cmark-gfm). The gate proves the words are in the source; the meaning of each sentence around them was audited by
hand.
