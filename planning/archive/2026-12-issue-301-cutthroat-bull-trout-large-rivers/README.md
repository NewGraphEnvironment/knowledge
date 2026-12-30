## Outcome

`research/large_rivers.md` now covers westslope cutthroat and bull trout on the rivers the review map draws, beside chinook, coho and
steelhead (#564, a piece of #301). Young cutthroat were caught on the Elk River at four places where it carries 45 to 55 m³/s, one of them
the pond above Elko Dam. That contradicts, on one river, the 40 m³/s at which `link` stops cutthroat rearing outside the review map; other
rivers that size hardly test it. Bull trout have no limit: fish in their first year were caught on the Elk at 32 to 45 m³/s and a few of 70
to 132 mm on the Pine, and reports put most of the young in smaller streams. No threshold, pick or grade changed. What `link` does with it is
NewGraphEnvironment/link#717.

The lesson is in the review. Five rounds found one mechanism: a sentence that names a wider set than its number was counted on, first by the
fished-area filter, then by the visits the evidence build drops, then by regulated rivers. What ended it was a construction in the script, which
takes every visit the export places on the map's rivers and gives each one reason it is counted or not, and then a walk of every sentence
that states a count or a set.

## Measurement

- Cutthroat above 40 m³/s, unregulated: 9 catches on 99 visits, all on the Elk (9 of 28). On its open river 4 of 7 visits, in the pond 5 of 21.
- Bull trout above 100 m³/s, unregulated: 45 catches on 173 visits, 43 of them on the Iskut.
- Every placed visit on the map's rivers above 10 m³/s: 374, of which 211 are counted for bull trout and 51 for cutthroat. On the Pine 20 of
  81 caught bull trout, 18 of the 20 on visits with no usable area.
- The 100 rows of `data/large_river_use.csv` for chinook, coho and steelhead are unchanged; 52 rows are new.
- Turned out wrong on the way: "no cutthroat at any river size" in three groups, "11 of the Pine's 50 visits", bull trout of "110 to 132 mm"
  on the Pine, and 91 km of the Elk above 40 m³/s (85, without the line that crosses the reservoir).
- Review: five rounds, 14, 4, 8, 7 and 4 findings. 732 tests, 0 failed.

## Evidence

`scripts/logs/habitat/20261230_large_river_*`; the page is `research/large_rivers.md`.

## Owed

- `link`'s map text takes the two sentences at its next tiles

Closed by: the pull request for branch 301-cutthroat-bull-trout-large-rivers
