**If we do it:** the review map says what fish records show for westslope cutthroat and bull trout on the large rivers it draws, and `link` decides whether cutthroat's upper flow limit stays. **If we never do:** the map goes on saying that cutthroat on the Elk River "was not checked" and nothing of bull trout, and `default` and `default_tuned` keep a limit the records contradict on one river.

## What the records show

From NewGraphEnvironment/knowledge#564, written up in [`research/large_rivers.md`](https://github.com/NewGraphEnvironment/knowledge/blob/main/research/large_rivers.md) once its pull request merges.

- **Westslope cutthroat.** Caught on 9 of the 28 electrofishing visits counted on the Elk River where it carries 45 to 55 m³/s: 5 of 21 in the pond above Elko Dam, and 4 of 7 at three places on the open river. 19 of the 20 fish measured were 109 mm or shorter. None were caught on the other 71 visits to unregulated rivers above 40 m³/s; 62 of those are in groups where no counted visit below a natural barrier caught cutthroat, or hardly any did, and 9 on the Kootenay could have shown them.
- **Bull trout.** Fish in their first year were caught on two visits to the Elk where it carries 45 and 32 m³/s, and a few of 70 to 132 mm on the Pine. Reports put most of the young in smaller streams. There is one visit each to the Morice and the Fraser in the Seton group, and none to the lower Bulkley.

## Problem

1. `inst/extdata/review_tiles_v1.yaml` ends its limit on large rivers with "Westslope cutthroat on the Elk River was not checked.", and `inst/extdata/review_segment_v1.yaml` says cutthroat was not part of that count. Neither names bull trout.
2. `rear_mad_max` for `WCT` is 40 in `default` and `default_tuned`, and open in `default_tuned_review` (link 0.121.0). It came from bcfishpass's example parameter file; knowledge's evidence table has no source for it.

## Proposed solution

- [ ] Replace both statements about cutthroat with: "Young westslope cutthroat are caught along the margins of the Elk River where it carries 45 to 55 m³/s, at four places, one of them the pond above Elko Dam; the records hardly test other rivers that size. Bull trout in their first year have been caught on the Elk River, but reports put most of their young in smaller streams." The map shows it at the next tiles
- [ ] Decide whether cutthroat's 40 m³/s stays in `default` and `default_tuned`. The records contradict it on the Elk River and hardly test it elsewhere: one river is under the bar #690's three limits were read against (10 visits, 5 rivers and 3 groups with a catch)

Relates to #690
Relates to NewGraphEnvironment/knowledge#564
