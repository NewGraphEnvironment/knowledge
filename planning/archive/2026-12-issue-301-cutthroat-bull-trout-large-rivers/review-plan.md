# Plan review of #301, cutthroat and bull trout on large rivers (2026-12-29)

Blockers raised: 2
Owner forks: 1

A read-only Plan agent reviewed the draft against the issue, the code and the evidence. The counts in findings 1, 2, 3, 4, 6 and 10
were rerun in R from the same evidence files before folding, and all came back the same.

1. **Blocker, folded.** The bull trout ratio above 100 m³/s was one river's evidence: 43 of 45 catches are on the Iskut, and the
   floor on streams counts streams visited, not streams with a catch. Bull trout get counts only, and the comparison phase is gone.
2. **Blocker, folded.** A split at 100 m³/s could not speak to the map: its groups hold no unregulated bull trout visit above 100.
   The map's rivers by name, with fish sizes, are now the main reading. Ten bull trout of 59 to 72 mm were measured on the Elk.
3. **Gap, folded.** 203 empty Kettle visits above 40 m³/s are left out for a recorded area of 1 m². The log and the page say so.
4. **Gap, folded.** The test for young cutthroat on the Elk was set after its counts were seen. It is now a description.
5. **Gap, folded.** Cutthroat had two readings and no word on which one drives the recommendation. The outcome is written down.
6. **Gap, folded.** The open decision left out what would change the owner's answer. Reworded, with what can be undone.
7. **Gap, folded.** A blank limit column would have hidden where bull trout was split. It is no longer split.
8. **Gap, folded.** The groups left out in turn are one list for all species. It stays, for chinook and coho alone.
9. **Ordering, folded.** The retune on more visits is #558, since #131 closes with PR #559. Read in both: confirmed.
10. **Gap, folded.** The Bridge's visits span 42 to 101 m³/s, and the large regulated sample was missing. Both corrected.
11. **Gap, folded.** `inst/NOTICE.md`, two more report stores and the Pine were missing, and the records script has its species and
    rivers typed in. Read in the script and the notice: confirmed.
12. **Assumption, folded.** "Young is under 150 mm" had no source. Sizes are shown in three classes.
13. **Assumption, folded.** Pulling `knowledge/fdis/v3` also rewrites the evidence tables. Only the age table is taken.
14. **Acceptance, folded.** Phases 3 and 4 gain checks, and the committed rows are compared by species. Phases 1 and 5 are issue
    text, checked by reading them back.
15. **Scope, folded.** One pull request, smaller without the comparison. The merges it will meet are named.

The owner fork is open decision 1 (scope): whether to do this check at all.

## Files the plan names

```
data-raw/large_river_use.R
data-raw/large_river_records.R
data-raw/README.md
data-raw/public_sweep.py
data/large_river_use.csv
data/literature_evidence.csv
data/thresholds.csv
R/tune_run.R
scripts/0280-literature-verify.R
scripts/0299-fdis-publish.R
research/large_rivers.md
research/review_grades.md
research/README.md
inst/NOTICE.md
CLAUDE.md
NEWS.md
```
