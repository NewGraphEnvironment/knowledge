# Findings — Say what six watershed groups do and do not show for westslope cutthroat rearing (#557)

## Issue context

**If we do it:** a reader of the articles learns what the westslope cutthroat rearing evidence does show (they use streams steeper than `link`'s `default` allows) and what it leaves open (where the upper slope limit sits). **If we never do:** the articles go on saying the choice is not to be trusted, which reads as if nothing was learned from 577 catches.

## Problem

Three places turn "the exact limit is not pinned down" into "do not trust this":

- `vignettes/tuning-outcomes.Rmd`, "The answer": rests on six watershed groups, "too few to trust the choice".
- `vignettes/tuning-outcomes.Rmd`, "Westslope cutthroat trout rearing": fewer than the ten "the tuning asks for before it trusts a choice".
- `vignettes/tuning-method.Rmd`: "has a definition chosen but not trusted".

The ten is `power_wsg = 10L` in `knw_tune_run()`, a working cutoff set at a plan review (#57), with no calculation behind it. The articles state it as if it were a measure of trust.

## What the records show

The published run's visits (`WCT_rear`, evidence `c746c582`): 1,238 visits in the six groups where the species was both caught and missed, 577 with a catch. By the slope of the stream segment:

| slope | visits | with cutthroat | share |
|---|---|---|---|
| 0 to 3 % | 470 | 279 | 59 % |
| 3 to 5.49 % | 208 | 96 | 46 % |
| 5.49 to 8.49 % | 243 | 93 | 38 % |
| 8.49 to 15 % | 269 | 97 | 36 % |
| 15 to 20 % | 43 | 11 | 26 % |
| 20 to 25 % | 3 | 1 | |
| over 25 % | 2 | 0 | |

- **Shown:** cutthroat were caught on 109 of the 317 visits above `default`'s 8.49 % limit, in all six groups.
- **Not shown:** where the limit belongs. The tuned 25 % beats 20 % by 1.1 deviance (1,391.7 against 1,392.9) on the three visits between them, one with a catch, and `link` treats 20 % as a barrier to the species. The nested check still does not beat `default`.

## Proposed solution

- [ ] Reword the three passages: say what six groups support, then what they do not, and call the ten a working cutoff.
- [ ] Give the catch by slope as a small table or figure, computed from the run's own data, not typed.
- [ ] Say that 25 % is not told apart from 20 %, and that `link` reads 20 % as a barrier.
- [ ] Keep the four checks that point against the choice, stated plainly.
- [ ] Keep `power_wsg` and the `underpowered` status as they are: this is wording only, and no rule changes.

#131 measures the same species with fish above natural barriers counted. If its result lands first, use its numbers.

Relates to #131, #57


## Exploration, 2026-12-29

- **The issue's slope table reproduces** from the published evidence (`visits_link` `c746c582`, `visits_species`
  `6a2e28f1`) through `.tune_base()` and `.tune_population()`: 1,809 visits and 577 catches in 14 groups; 1,238 visits and
  577 catches in the six with both outcomes; every class count as the issue has it. 3 seconds, no database.
- **By group, at or under 8.49 % against above it** (visits, share with a catch):

  | group | at or under | above |
  |---|---|---|
  | BULL | 61, 77 % | 28, 82 % |
  | ELKR | 445, 68 % | 69, 36 % |
  | KETL | 138, 2 % | 49, 2 % (1 visit) |
  | KOTL | 123, 34 % | 102, 39 % |
  | KOTR | 92, 35 % | 49, 35 % |
  | SMAR | 62, 65 % | 20, 15 % |

  Caught above the limit in all six, but one of them on a single visit. The pooled fall with slope is two groups'.
- **The slope limits at the pick's flow floor** (held-out score; gap behind the best, SE): 13 % 1,394.5 (2.75, 9.74, a close
  call); 15 % 1,402.1 (10.4, 8.87, not); 20 % 1,392.9 (1.14, 1.06, not, by 0.08); 25 % 1,391.7 (the pick); 30 % 1,394.0
  (2.24, 1.12, not). 1,046, 1,049 and 1,051 visits let in at 20, 25 and 30 %, so all three visits between 20 and 25 % pass
  the flow floor.
- **`link`'s access limit for the species is 20 %** (`access_gradient_max`, `parameters_fresh.csv`), at v0.78.1 and on its
  `main`.
- **The nested check.** The published run: choice 1,452.0, `default` 1,428.8, none 1,431.3 (did not beat). That check was
  not nested; the fix is in the code since 0.18.0, and the rescoring of 2026-12-20 on the same evidence, same pick, gives
  1,419.3 against 1,428.8 (beats, by 9.5, most of it from ELKR's fold; three of five folds still lose). Bull trout spawning
  goes the other way: 420.1 against 428.5 published, 428.8 against 428.5 corrected. The other five keys keep their
  verdict. The published tables wait for the retune (#203, #491), and #491's body does not name the two flips.
- **The ten** entered at the plan review of #57 (finding 29: "≥ 5 groups is thin", answered by the label), with no
  calculation. `settings.csv` gives its source as `convention`.
- **Overlap.** #131 is parked and its plan touches no article, `inst/method/` file or published table; it and this
  branch share only `CLAUDE.md` and `NEWS.md`. The two open pull requests touch neither article nor the bundle.
- **The bundle script** needs the database for its worked examples only, ran in under a minute before, and refuses
  uncommitted changes to itself, `R/` or `inst/method/`.

## Added after the Plan review, 2026-12-29 (each probed)

- Of the 109 steep catches, 56 have a slope measured at the site, and 33 of those are over 8.49 %, in four of the six groups.
- With each group's gentle-slope rate applied to where the steep visits are, the expected share is 42 %, against 51 % at or
  under the limit and 34 % above it: about half the fall is which groups were sampled. Without ELKR and SMAR: 30 % and 36 %.
- The 104 close calls (of 7,224 definitions) by slope limit: 4 % 8, 13 % 32, 15 % 7, 20 % 21, 25 % 24, 30 % 12.
- `link` lifts a barrier for this species on one record upstream (`observation_threshold` 1).
- `tuning-method.Rmd`, `#bayes`, and `tuning-bayesian-practice.Rmd` already tell readers that the published check on the
  choosing did not fully hold its test data out.
- #131's session was building on 2026-12-29; its slope table exists there, uncommitted.

## Added while building, 2026-12-30 (UTC)

- Five of the 1,238 scored visits sit at the foot of a natural barrier, 0 to 5 m below the start of their segment, which starts at
  the barrier: two at 8.49 to 15 %, two at 20 to 25 % (the class's only catch among them), one over 25 %. No barrier lies below
  them, so the tuning rightly counts them, but each reads the slope and access of the water above it. Round 1's fix called them
  "above a barrier the tuning had missed", which was wrong; round 3 caught it, and the article makes no claim about them.
- The 317 visits over 8.49 % are the ones the tuning scores. The same six groups hold 1,195 stream-line visits over it, 206 with
  a catch; 870 of them are above a natural barrier.
- By slope limit the close calls are 4 % and 13 to 30 %: none of the 3,010 definitions at 5.49 to 11 % is one.
- Only records of westslope cutthroat lift a barrier for it (`observation_species` in `link`'s parameters).
- Rainbow trout rearing has records in far more than ten groups and no tuned definition, since `link` did not model it: "enough
  records" alone does not say which species and stages were tuned.
