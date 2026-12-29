## Outcome

Issue #549, a member of #301: are chinook, coho and steelhead young caught on rivers above the upper flow limits `link` set for
their rearing (100, 40 and 60 m³/s mean annual discharge)? The records support clearing the limits for chinook and coho. Our
electrofishing visits do not settle steelhead; two reports describe their young in the Bulkley and Morice main stems. `link`
cleared all three limits (0.120.0) while this ran, so the page says whether the records back that and what a retune would need to
score a limit. The write-up is `research/large_rivers.md`. No published threshold, pick or grade changed.

What the work taught: read what a record is before counting it by where it was placed. The Province's steelhead fry on the Morice
were stocked, and creeks' records sit on the river's line. And a shortcut in a fit needs its own check: the full-data fit was held
to `glm()` while the resamples, started another way, were not.

## Measurement

- Unregulated visits above the limit, and those with the species: chinook 61 of 172, on 9 rivers in 8 groups; coho 95 of 224, on
  15 in 13; steelhead 0 of 177, where one of 13 groups caught steelhead at any river size.
- Catch rate above the limit against below it, within groups: chinook 1.6 times (0.76 to 35), coho 1.1 times (0.65 to 2.5).
- **Wrong turn, the intervals.** The first resamples started at the full data's fit and some stopped short of the maximum: up to 18
  of 200 chinook resamples lost, others false. The fit was rebuilt to end only at the maximum; over 480 resamples none had a worse
  deviance than `glm()`'s, and over 2,397 more an independent search gained nothing. Chinook's 100–200 m³/s interval went from 0
  with no upper end to 0.17 to 42. No ratio, count or verdict moved.
- **Wrong turn, the Province's records.** "Eleven steelhead fry on the Morice" were 11 releases of stocked fish, and 29 records on
  the Bulkley above the limits belonged to creeks. The paragraph was reworded three times, then cut to what one 1999 survey recorded.
- Review: five rounds, six reviewers, 32 findings; ended by an enumeration of 150 sentences and 32 columns or codes, then of the 33
  statements and lines its fixes changed. Round 5's three wording fixes were checked against the database and not reviewed again.

## Evidence

`scripts/logs/habitat/20261228_large_river_*`

## Owed

- `link`'s map text takes this finding at its next tiles (`research/review_grades.md` points at it since `main`, with #550, was merged into this branch)

Closed by: the pull request for branch 301-large-river-flow-limits
