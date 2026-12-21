# How the fish passage priorities in past reports are mapped

The priority map holds 256 rows that past fish passage reports recorded
as high or moderate priority for work at a road crossing, in eight of
the nine watershed groups we read (a watershed group is the Province’s
unit of land draining to one river or lake). We did not assess these
crossings ourselves. We read each report’s tables and placed a row on
the crossing it matches in the Province’s inventory of assessed
crossings, or, where it matches none, at the position the report
printed, or else on the stream it named; most rows have no point. Where
we can compare a matched crossing with the position its report printed,
the two agree for most rows; for 27 of the 472 we can compare, the
report’s crossing number led to another crossing of the same number,
more than 20 km away. A point placed on a stream says which stream, not
where on it.

## What is a priority on the map?

Fish passage work in British Columbia runs in phases. Crews first assess
the culverts where roads cross fish streams with a field protocol of the
Ministry of Environment (MoE), scoring each from the culvert’s length,
its slope, the drop at its outlet, how deep it sits in the streambed and
its width against the stream’s, so that it reads as passable, a
potential barrier or a barrier ([MoE 2011,
16](#ref-moe2011Fieldassessment)). Each assessment comes with a report
that names the assessors’ recommended priority sites, and a later visit
to those sites concludes how much fixing each crossing is worth: high,
moderate, low or nil ([Fish Passage Technical Working Group 2014,
13–14](#ref-fishpassagetechnicalworkinggroup2014FishPassage)).

A priority here is one row of such a report’s crossing table that the
report recorded as high or moderate. Of the 256 on the map, 183 are high
and 73 moderate. Each is the report’s judgement, carried as the report
gave it with only its wording made common. It is not a new assessment,
and not a ranking of ours. Some reports also rate rows of their other
tables high or moderate; only a crossing table’s rows are priorities
here, so we leave those off the priority layer.

The map is a GeoPackage,
[`data/rag_priorities.gpkg`](https://github.com/NewGraphEnvironment/knowledge/blob/main/data/rag_priorities.gpkg)
in this package’s repository, in WGS 84 longitude and latitude. Its
layer `rag_priorities` holds the priority rows and `rag_sites_all` every
placed row, low and no-fix priorities and rows with no priority
included. Each point carries the fields read from its row, its report’s
EcoCat number, the crossing it matched and how it was placed.

## Which reports did we read?

We read reports filed in EcoCat, the Province’s catalogue of
environmental reports, for nine watershed groups of the upper Fraser
River basin, in the central interior around Prince George: Bowron,
Cottonwood River, Francois Lake, Lower Chilako River, McGregor River,
Nechako River, Tabor River, Upper Fraser River and Willow River. We
found the reports four ways: from the links the Province’s fish
observation, sampling and obstacle records carry to the reports behind
them; from the reports the Province’s crossing records name, either
directly or through the assessment project a crossing was submitted
under; by searching EcoCat for stream names no other region shares; and
by searching for topic phrases such as “fish passage” with the group’s
name. A search by name or phrase finds reports from all over the
province, so we kept a hit only when its title or catalogue entry placed
it in the group.

From what we found, we read the reports that have priority, crossing or
habitat tables, and 163 of them gave rows. We read one PDF of each, the
first the catalogue lists, which is not always the main report where a
report holds several files. Of these reports, eight were read under two
to four groups, once for each, so the 163 reports are 175 readings.

## How does a report’s table become rows?

A language model (Anthropic’s Claude, one report at a time) read the
text of each report, found its priority, crossing and habitat tables,
and copied each row: the report’s own number for the crossing or site,
the crossing’s provincial number where the report prints it, the stream,
the priority, the barrier result and score, the habitat value, the
position as printed and the recommendation. It was told to copy and not
to infer, and to write a priority in a few common words (high, moderate,
low, no fix) where a report worded it otherwise. The 175 readings gave
6,257 rows. Because some reports were read more than once, a row is not
a site, and we count rows throughout.

Most rows come not from crossing tables but from reports whose tables
list habitat sites or stream reaches, which the language model was told
to label habitat inventories. Many are reconnaissance fish and habitat
inventories, surveys of fish and habitat stream by stream at a scale of
1:20,000, and such an inventory numbers its sites within its own project
([BC Fisheries Information Services Branch 2001, sec.
4.2.2](#ref-bcfisheriesinformationservicesbranch2001Reconnaissance1)). A
site number in a habitat inventory is the survey’s own, not a crossing’s
number, so we never try to match those rows to a crossing. Rows from
other habitat and riparian assessments are tried.

### One report across three groups

One report shows why we match each row and not each report. Its
assessors inspected 787 culverts in the Willow, Tabor and Bowron
watersheds and recommended 15 priority sites for replacement or removal,
five in each ([Hooft 2015, 1](#ref-hooft2015Fishpassage)), listed by the
assessors’ own crossing numbers ([Hooft 2015,
7](#ref-hooft2015Fishpassage)). We read the report under the Bowron
group. Had we matched it only against the Bowron group’s crossings, its
ten sites in the Tabor and Willow watersheds would have found no match,
or a wrong one. We match every row we try against the crossings of all
nine groups, so each of its 15 rows matched a crossing by its own number
and took that crossing’s group: five in Bowron, five in Tabor River and
five in Willow River.

A row’s group on the map is the group of the crossing it matched, or,
for a row with no crossing, the group its report was read under. By this
rule 65 of the 601 matched rows sit in another group than the one their
report was read under.

## How is a row matched to a surveyed crossing?

The Province’s crossing inventory, the Provincial Stream Crossing
Information System (PSCIS), records the crossings crews have assessed.
It gives each a number of its own when the assessment is submitted, and
keeps the assessors’ own reference for it beside that number ([Province
of British Columbia 2017, 19,
32](#ref-provinceofbritishcolumbia2017PSCISUser)). We call a crossing in
it a surveyed crossing. A report usually prints only the assessors’
reference. We try three matches in turn, against the surveyed crossings
in all nine groups:

1.  **The provincial number**, where the report prints it. It names one
    crossing.
2.  **The report’s own number**, against the assessors’ references. If
    the group the report was read under holds that reference, we take
    that group’s crossing. If not, and exactly one other group holds it,
    we take that group’s. If several other groups hold it, we leave the
    row unmatched: short numbers such as 2 repeat across groups. A group
    can hold one reference on more than one crossing, and then we take
    the first in the inventory’s listing, which may be the wrong one.
3.  **The report’s number by its leading letters and its last number**,
    so that a reference written two ways meets: a project name with or
    without the survey year, as in “CREEK-12” and “CREEK_2008_12”, reads
    as the name and 12.

| What became of the row                                           |  Rows |
|:-----------------------------------------------------------------|------:|
| Matched by the provincial number                                 |   140 |
| Matched by the report’s own number                               |   438 |
| Matched by the report’s number by its letters and last number    |    23 |
| Tried, not matched: table labelled a fish passage crossing table |   293 |
| Tried, not matched: table labelled otherwise                     |   841 |
| Not tried: habitat inventory                                     | 4,522 |

What became of each of the 6,257 rows read from the reports. {.table
.table
style="width: auto !important; margin-left: auto; margin-right: auto;"}

Of the 1,735 rows we tried, 601 matched a crossing. Each reading’s rows
carry one label for the table they came from, the language model’s own
words. Of the 1,134 rows that did not match, 841 come from tables whose
label we do not count as a fish passage crossing table, such as road
deactivation prescriptions, habitat assessments and sediment hazard
inventories, some of which list crossings for other reasons, and 293
from tables whose label we do.

## How is each row placed on the map?

Each row is placed by the first of these that applies:

- **The surveyed crossing it matched**, at the position the inventory
  records.
- **The position the report printed**, where it is in a form we read: a
  UTM easting and northing.
- **The stream the report named**, as a point halfway along that
  stream’s line in the Freshwater Atlas, the Province’s stream map,
  within the row’s group (halfway along the first part of the line where
  the stream’s line is in several parts). A row that names its stream
  only as a tributary of another stream can only be placed on the stream
  it joins.

A row with none of these has no point. A point more than about a
kilometre outside the nine groups is dropped. This never happens to a
point on a matched crossing, since every surveyed crossing we match
against lies inside the groups.

| How the row was placed | Every placed row | Priority rows | Map points under the priority rows |
|:---|---:|---:|---:|
| On the surveyed crossing | 601 | 191 | 151 |
| At the report’s printed position | 500 | 35 | 35 |
| Halfway along the named stream | 466 | 12 | 7 |
| On the stream a named tributary joins | 34 | 18 | 5 |

How each placed row was placed, of the 6,257 rows read; 4,656 rows have
no point. A point can carry rows placed two ways, so the last column
sums to more than the 196 points under all the priority rows. {.table
.table
style="width: auto !important; margin-left: auto; margin-right: auto;"}

Of the 267 rows recorded as high or moderate in a crossing table, 256
are placed and 11 have no point. The 191 priority rows on a surveyed
crossing sit on 151 crossings, because 40 of those crossings are each
named in two reports. Rows on one crossing or one stream share a point,
so all 256 priority rows sit on 196 points. When two reports rate one
crossing, each keeps its own row on that point, with its own priority.
McGregor River holds 201 of the 256 priority rows.

## How far can a point be trusted?

A point on a surveyed crossing is where the inventory records the
crossing. Where the report also printed a position we read, we can
compare the two: 472 matched rows. (We leave out 15 matched rows whose
report prints the northing before the easting; they are placed on their
crossing.) Of the 472, 445 lie within 100 m of each other and 27 more
than 20 km apart, none in between. Every one of the 27 was matched by
the report’s own number, in four reports, and none by a provincial
number. Such a match is by the number alone, and where another crossing
carries the same number the row lands on it. Of the 191 priority rows on
a surveyed crossing, 165 can be compared this way, and six of them, from
two reports, sit on the wrong crossing, 76 to 249 km from where their
report put them. We have not moved or removed them. The other 26 cannot
be checked this way, among them all 15 of the report across three
groups, which prints no position for them.

A point at the report’s printed position is as good as the report’s
position and our reading of it. Of the 2,370 rows whose position holds a
number of four or more digits, as a UTM coordinate does, we read 1,119
as a UTM position. The other 1,251 hold a UTM position in a form we do
not read, a latitude and longitude written as packed digits, or, on a
few, another number such as a road kilometre. Another 47 rows print a
position in degrees and minutes alone, and we never read latitude and
longitude. A row whose position we do not read is placed by its crossing
or its stream, or not at all. Of the positions we read, 487 belong to
matched rows, which are placed on their crossing; of the other 632, 500
are placed at the printed position and the other 132 are not on the map.
We read every position on the WGS 84 datum in UTM zone 10. Of the
positions we read, 164 state that zone in a form we read; the other 955
state their zone in a form we do not, 800 of them zone 10 and 155 zone
9. Of those 155, 94 sit on the layer of every placed row far east of
their site, and the other 61 are not on the map. None of them is a
priority row.

A point halfway along a named stream says which stream the report named,
not where on it the crossing is, and where a group holds two streams of
that name it can sit on either.

## What does the map miss?

- It holds only the reports we chose for their tables, from what four
  kinds of search found, and one PDF of each.
- A language model copied the rows, and we have not checked them, or a
  sample of them, against the reports.
- A match by the report’s own number is not checked against the stream
  or the printed position, so a row can sit on another crossing of the
  same number.
- Positions are read in a few printed forms only, and a zone printed in
  another form is taken as zone 10.
- 4,656 of the 6,257 rows have no point.
- It does not say whether a crossing has been fixed since its report.
- It covers nine watershed groups. Francois Lake has 2,498 rows and none
  on the priority map: 2,366 of its rows come from habitat inventories.

## References

BC Fisheries Information Services Branch. 2001. *Reconnaissance (1:20
000) Fish and Fish Habitat Inventory: Standards and Procedures*. Version
2.0. Resources Inventory Committee.
<https://www2.gov.bc.ca/assets/gov/environment/natural-resource-stewardship/nr-laws-policy/risc/recce2c.pdf>.

Fish Passage Technical Working Group. 2014. *Fish Passage Strategic
Approach: Protocol for Prioritizing Sites for Fish Passage Remediation*.
<https://www2.gov.bc.ca/assets/gov/environment/plants-animals-and-ecosystems/fish-fish-habitat/fish-passage/strategic20approach20july202014.pdf>.

Hooft, Jason. 2015. *Fish Passage Assessments: Prince George Forest
District: Willow, Tabor and Bowron Watersheds – 787 Locations*. North
River Consulting Ltd.
<https://a100.gov.bc.ca/pub/acat/public/viewReport.do?reportId=50797>.

MoE. 2011. *Field Assessment for Determining Fish Passage Status of
Closed Bottom Structures*. BC Ministry of Environment (MoE).
<https://www2.gov.bc.ca/assets/gov/environment/natural-resource-stewardship/land-based-investment/forests-for-tomorrow/field-assessment-for-determining-fish-passage-status-of-cbs.pdf>.

Province of British Columbia. 2017. *PSCIS User Guide - Provincial
Stream Crossing Information System - Version 2*.
<https://www2.gov.bc.ca/assets/gov/environment/natural-resource-stewardship/land-based-investment/forests-for-tomorrow/pscis-user-guide-v2.pdf>.
