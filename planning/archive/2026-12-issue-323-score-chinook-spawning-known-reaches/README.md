## Outcome

Chinook spawning was the one stage no habitat definition had been scored on, because the electrofishing visits carry
no chinook spawner evidence. #323 scored bcfishpass's example spawning sets, link's `default` (regenerated with fresh,
its compiled predicate pinned by md5) and the 168 exception-free rules of the spawning grid against bcfishpass's known
spawning reaches laid on link's minimal network, by the share of known spawning each rule draws less the share of
reachable stream length it draws, stream lines and river polygons read apart, with a bootstrap over groups; the
readings and verdict rule were committed (`43cec8f2`) before any score. On stream lines in the 116 common groups
`default` draws 0.935 of the reachable known spawning lines on 0.184 of the reachable length (+0.752, SE 0.020);
`example_fptwg` and `example_cwf` score worse, `example_newgraph` is `default` but for streams exactly 4 m wide, and
17 grid rules score better on the spawning lines (99 on the FISS points); on river polygons every rule draws nearly
all the length and the rules hardly differ. The write-up is `research/parameter_sets.md` ("Spawning"). The terms of
the bcfishpass-derived aggregates moved to #361, which replaces the deleted #76. Learned: a presence-mostly response
supports only a capture-against-footprint reading, and two thirds of the known length lies on river polygons, so a
pooled reading would have been a river-polygon reading; and in review, every sentence that stated one cell of the
results (branch, reading, group set, rule family) as if it held for all of them was found wrong, round after round,
until each claim named its cell.

## Measurement

- Known reaches (bcfishpass `7bafb952`, md5 `b58398a3`, identical to link `193cb8aa`'s copy): 6,508 km of spawning
  lines after merging (6,570 km as filed), 4,401 km on river polygons, 1,565 km on stream lines; 999 FISS points.
  Neither the FISS points (bcfishobs observations made 100 m stubs) nor the PSF lines (FISS, reports, maps, expert
  workshops by PSF's account) were drawn on a habitat model, so the headline is on all sources.
- Scoring: 2,441,211 segments in 125 groups, 680,327 reachable; 2.2 min on the database's host. Rendering check:
  3,999 segments where `example_newgraph` and `default` disagree, 3,840 in groups bcfishpass leaves out and 159 at a
  width of exactly 4 m, each in the direction its reason works.
- Stream lines, common groups: `default` +0.752 (SE 0.020); `example_fptwg` −0.005 (SE 0.005) and `example_cwf`
  −0.041 (SE 0.017) against it; the best-scoring ladder rule `mad>=0.46|g<=0.3` +0.023 (SE 0.018). The 1,270 km
  between 4 and 4.49 % hold known spawning at 1.56 times the background rate (SE 0.47).
- Wrong turns: a first draft of the results said MAD rules beat `default`, true only of its converse and only on one
  branch and reading; the frontier code treated ties against the committed rule; verdicts were written on readings
  the rule only reports. Each was found in review and fixed; every rerun moved the tables only where the fix said.

## Evidence

`scripts/logs/habitat/20261205_known_spawning_read.txt`, `scripts/logs/habitat/20261205_parameter_sets_spawn_score.txt`;
tables `data/tune/parameter_sets/ch_spawn_*.csv`; review rounds `review-round*.md` and `review-verdict.md` here.

Closed by: the pull request for branch 323-score-chinook-spawning-rules-against-bcf
