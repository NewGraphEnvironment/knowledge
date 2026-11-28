## Checklist read

I applied the four checks in the brief (claims against the origin/main originals, citers of cut headings and figures, the `rule_block()` guard, public-repo hygiene), not the soul code-check checklist.

What I did:
- Extracted every numeric token in each folded file and looked up each one that is not in the original. All trace to the original, or are the recomputed `Verified` dates.
- Read the new chinook_window_flow.md, minimal_network_tuning.md and rainbow_rearing_tuned.md against their originals, and diffed database_builds.md against its original.
- Grepped for citers of the four files. The ones named in the brief all resolve:
  - habitat_thresholds_tuned.md: the heading "The full network on the same flows and range" exists, as do 3.4 % vs 3.0 %, 1,042 km and link#462.
  - CLAUDE.md lines 189-196: "Phase 1", "Phase 2" and "no window beats MAD" are all still in the file.
  - CLAUDE.md line 724: database_builds.md still has "A second database" with the load recipe.
- `rule_block()` on `git show 267fcd06:research/chinook_window_flow.md` and on the current file returns identical lines (`identical()` is TRUE, 32 lines, no set differences).
  - `267fcd06` is still the first commit whose diff adds "### The verdict rule" (`git log -S` returns it).
  - The block ends at "### What came back", the next level-2/3 heading.
  - No other code or test in chinook_window_tune.R, chinook_window_flow.R, chinook_window_evidence.R or tests/ names the removed "## Phase 2:" heading. The tune script's header names "The four readings" and "The verdict rule", and both headings exist.
  - chinook_window_flow.R's own guard uses `git log -1` on the file and no content check, so it is unaffected.
- The added lines contain no host name, home path, private repo name or private link. The only external links are the public pkgdown article and public repos (link and wet).

Findings are low severity and none blocks the merge.

## Findings

**[low]** research/database_builds.md:141-142 — the sentence on how `0330` projects the saving lost its meaning in trimming. It now reads "`0330` logs each worker's minutes with and without `default`'s own and projects the saving from the slowest worker's." The original said it "projects the saving as the slowest worker's minutes less the slowest worker's without them (not necessarily the same worker)". The new sentence no longer says what the projection is, and it drops the point that the two slowest workers may differ. **Rule:** none

**[low]** research/database_builds.md:251-252 — "(and `visits_link`'s md5, and with it every grade table's `evidence_md5`, changes in any case with the columns and parent flows added since)". The original says the next build also differs because of the `segment_fwa_gradient` column #120 added and "the parent flows #161's fix moves". Parent flows were moved by #161's fix, not added, so "added since" is wrong for them. The original's closing sentence is also gone: "From that build on, two databases holding one build write these tables' columns in one order." **Rule:** none

**[low]** research/minimal_network_tuning.md:158 — "All of the 1,042 km fails the flow floor and passes on the minimal network only by the near-river exception" lost the original's next sentence, "0.4 km is the connectivity stage". That sentence qualified "All", so the quantifier now overstates by 0.4 km. The same applies to "through the near-river exception's distance" at line 240 (the original said "all through"). **Rule:** none

**[low]** research/minimal_network_tuning.md:283-290 — "What four groups cannot show" dropped the original bullet "Access at a dam in a neighbouring group" (link built each proof group without its downstream neighbours, so access through another group's dams may be incomplete; both networks were built alike). This is a real caveat on the four-group result, and research/README.md still advertises the section as "what four groups cannot show". Restore the bullet or accept the cut explicitly. **Rule:** none

**[low]** research/rainbow_rearing_tuned.md:57-58 — the Blackwater study now reads "recommends a minimum monthly flow of 0.130 m³/s for juveniles in Middle Davidson Creek (rows 987, 986)". The original also said "and finds 0.268 m³/s gives the most habitat". Row 986 is still cited, but the value it supports is gone, so the row pair now has only half its claim. **Rule:** none

**[low]** research/rainbow_rearing_tuned.md:59-60 — the original expectation was "a width floor at the low end of Porter's window (about 2 m, ...) or below it". The fold has "near the low end" and drops "or below it". It also drops "`default`'s width ≥ 1.5 m is at the low end on width and tighter than Porter's tree on gradient". That is a small shift in a stated expectation. **Rule:** none

**[low]** research/chinook_window_flow.md:262-263 — "only 16 chinook visits moved, a difference always going to be hard to score" is ungrammatical. The original read "A difference that small was always going to be hard to score". **Rule:** none

**[low]** data-raw/README.md:43 — the `minimal_network_check.R` entry cites minimal_network_tuning.md for "the columns that differ". The fold no longer has the "36 of 227 columns differ" detail from the original placement row. The pointer is now slightly stale, so either drop the phrase or restore the detail. **Rule:** none
