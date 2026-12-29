# Tuning on the visits link's access lets in

**Verified:** 2026-12-29 · **Issues:** #131 (this), #132 (the access track), #558 (the gate for every species), #491 (the next retune) · **Produced by:**
`data-raw/access_gate_build.R` (`population`, `totals`, `slope`, `lifts`, `checks` and `wct_gate.csv` in
`data/tune/access_gate/`, log `scripts/logs/habitat/20261229_access_gate_build.txt`) and `data-raw/access_gate_tune.R` (the
`wct_*` tables and a directory per reading, log `scripts/logs/habitat/20261229_access_gate_tune.txt`), on the published
evidence (link run `20261102_203300-60ab009d`, link 0.78.1) · **Status:** measured; no published number changes, and no
published run uses the gate

**The answer.** The tuning leaves out electrofishing visits above a falls or a steep reach that would stop the species.
`link` does not: where enough fish records or confirmed habitat lie above such a barrier, it opens the water above it and
applies the habitat definition there. Letting those visits in, each on other surveys' records and never on its own, nearly
doubles the cutthroat catches the tuning can use (577 to 1,121) and takes the watershed groups that can score a definition
from 6 to 13. The published cutthroat definition holds up: with twice the catches it is still one of the close calls, in
every reading we made. The records still do not settle how steep cutthroat rearing water can be.

| westslope cutthroat rearing | today | with the gate |
|---|---:|---:|
| visits | 1,809 | 2,978 |
| visits that caught cutthroat | 577 | 1,121 |
| groups with both a catch and a miss (10 are needed for power) | 6 | 13 |
| definition picked | flow of 0.03 m³/s or more, up to 25 % slope (published) | width of 1.5 m or more, up to 30 % slope |
| is the published definition a close call? | yes, the best | yes, 0.5 standard errors behind the best |
| is `link`'s `default` (1.5 m, 8.49 %) a close call? | no, 1.4 behind | no, 1.1 behind |

**What we recommend.** Tune on the gate for every species at a retune, as its own decision (#558). Do not change the
cutthroat definition on these readings.

**What this is not.** It is not a new cutthroat definition: the pick of 1.5 m and 30 % does not hold up when 16 steep visits are left out (below). It says nothing
about whether `link`'s access gradients are right, which is #132's question.

## What to expect of cutthroat above barriers

The literature table (`data/literature_evidence.csv`) has no row on westslope cutthroat living above natural barriers, and
its one search for a gradient that stops them found none (row 1188). On rearing it has one author's judgement that reaches
of 0 to 2 % are the commonest stream type where the young rear and 2 to 4 % ones ideal (rows 1305 and 1306, Cope 2007). So
the expectation is weak: use should be highest on gentle water, and nothing says where it ends. The records themselves show
fish above barriers: 589 visits above one caught cutthroat, more than the 577 the tuning uses.

## Why a visit is judged without its own records

`link` opens the water above a barrier where fish were recorded, and nearly every visit above a barrier that caught cutthroat is one of those records (585 of 589). Read as it
stands, that access would let a catch decide whether a visit is in the sample: a lone visit above a falls would be in if it
caught fish and out if it did not, and fish would look commoner above barriers than they are.

So each visit is judged on everyone else's records. It counts when every barrier below it that `link` opens would still be open with the
visit's own survey left out. A visit that caught fish and an empty one beside it then enter on the same terms. A visit's
survey is every record with its FDIS collection number, plus any record of the same date within 200 m on the same stream, and
is found without looking at what the visit caught. We chose the whole survey, not the day, because neighbouring sites on one
outing are close to one observation. For cutthroat the day would give the same visits; bull trout would gain two rearing visits and one spawning visit.

The rule is even-handed for any one visit, and still costs more catches than misses. Of the 20 cutthroat visits it removes from
those `link`'s access lets in, 18 caught fish: where one survey alone found fish above a barrier, its catches have nothing else to
stand on.

## What the gate lets in, by species

| rearing (and bull trout spawning) | visits today | with the gate | caught today | with the gate | groups with both, today | with the gate |
|---|---:|---:|---:|---:|---:|---:|
| bull trout | 11,805 | 17,205 | 1,282 | 2,122 | 76 | 97 |
| bull trout spawning (spawner evidence) | 604 | 924 | 111 | 179 | 22 | 36 |
| westslope cutthroat | 1,809 | 2,978 | 577 | 1,121 | 6 | 13 |
| Arctic grayling | 1,580 | 2,605 | 229 | 239 | 27 | 30 |
| coho | 6,184 | 6,510 | 1,211 | 1,223 | 63 | 62 |
| chinook | 7,823 | 8,353 | 235 | 240 | 45 | 46 |
| steelhead | 5,663 | 6,115 | 90 | 90 | 11 | 11 |

It matters most for bull trout and cutthroat, whose catches rise by two thirds and nearly double. For salmon, steelhead and grayling it adds mostly empty visits: 501
for steelhead, none with a catch, and 1,025 for grayling, 10 with one. Those are places `link` says the species can reach, so an
empty visit there is evidence, but a retune should show what they do to each pick. Only cutthroat was tuned here.

**The gate also leaves out some visits that count today:** 11 for cutthroat, 49 for bull trout, 72 for coho (9 with coho). Nearly all
sit at the foot of a barrier. `link` starts a segment at the barrier, the visit is placed on that segment, and so it takes the access
of the water above. Before the gate is used for every species, the visits at a barrier's foot should read the water below.

## What it does to cutthroat

A definition is scored by how well it sorts catches from misses in watershed groups it was not fitted to. A *close call* is
any definition within one standard error of the best: the records cannot tell it from the best. The pick is the close call
that departs least from `link`'s `default`, so it can jump between definitions that score alike. Read the close calls, not only
the pick. Scores of two readings cover different visits and are never compared.

| reading | visits, caught | groups with both | pick | close calls, and their slope limits | published definition behind the best | `default` behind the best |
|---|---|---:|---|---|---:|---:|
| today's visits | 1,809, 577 | 6 | 0.03 m³/s, 25 % | 104, 4 to 30 % | best | 1.4 SE, out |
| the gate | 2,978, 1,121 | 13 | 1.5 m, 30 % | 104, 4 to 30 % | 0.5 SE, in | 1.1 SE, out |
| the gate, in today's 6 groups | 2,000, 1,058 | 6 | 0.03 m³/s, 8.49 % | 152, 3 to 30 % | 0.7 SE, in | 1.1 SE, out |
| the gate, without above-barrier ground over 20 % | 2,962, 1,108 | 12 | 0.03 m³/s, 8.49 % | 35, 4 to 30 % | 0.6 SE, in | 1.3 SE, out |

- **The published definition is a close call in all four.** Seven definitions are, of 7,224, and their slope limits are 4, 13 and 25 %.
- **`default` is outside in all four,** by 1.1 to 1.4 standard errors, which is not far. `link`'s flow version of it
  (0.03 m³/s, 8.49 %) was outside on today's visits and is inside in the three gated readings.
- **The gate's pick, 1.5 m and 30 %, is not supported.** It leaves the close calls when 16 visits are left out: those above
  a barrier on ground steeper than 20 %, 13 of them with fish, 10 of the 16 in the Kootenay Lake group (KOTL). It is also out in
  today's six groups and on two of the gate's four other splits. Leaving the 16 out redraws the splits as well, because Duncan
  Lake (DUNC) keeps no catch without its two. A 30 % limit with the 0.03 m³/s flow floor stays a close call in all three
  gated readings, so the records do not rule 30 % out; they do not single it out either.
- **More groups did not steady the pick.** Two of the other four splits pick the gate's definition again, against four of four today,
  and choosing a definition from the records did worse on unseen groups than keeping `default` (3,003.9 against 2,996.2, and better on
  none of the five splits).

**Catch by slope** falls and then rises again above barriers, and falls more steadily below them (all 16 groups):

| slope | below every barrier: visits, caught | above an opened barrier: visits, caught |
|---|---:|---:|
| 0 to 3 % | 592, 47 % | 458, 62 % |
| 3 to 5.49 % | 300, 32 % | 213, 44 % |
| 5.49 to 8.49 % | 391, 24 % | 209, 35 % |
| 8.49 to 11 % | 272, 25 % | 121, 20 % |
| 11 to 15 % | 179, 17 % | 128, 30 % |
| 15 to 20 % | 61, 18 % | 36, 47 % |
| over 20 % | 2, 0 % | 16, 81 % |

The groups differ in how much of each they hold, so read each column for its shape and do not compare the two (`slope.csv` has them by group). The Elk River
group (ELKR) alone holds 1,079 of the gate's 2,978 visits and 693 of its 1,121 catches.

### Every check, and the way it points

"Toward" is toward moving off `link`'s `default`, in the second row off `link`'s flow version of it, and in the last three rows, toward having a usable fit. The two rows of counts with no
word point neither way. The checks
are the register's (`inst/method/checks.csv`); the two that need `link`'s segments were not run, since nothing was graded.

| check | today | the gate | gate, 6 groups | gate, not steepest |
|---|---|---|---|---|
| `default` outside the close calls | toward | toward | toward | toward |
| `link`'s flow version outside them | toward | away | away | away |
| choosing beats `default` on unseen groups | toward (2 of 5 splits) | away (0 of 5) | toward (2 of 5) | toward (3 of 5) |
| the pick is a close call on other splits more often than `default` | toward (4 of 4) | toward (2 of 4) | toward (4 of 4) | toward (2 of 4) |
| the same definition picked on other splits | 4 of 4 | 2 of 4 | 4 of 4 | 2 of 4 |
| the same definition picked when groups are redrawn | 34 % | 9 % | 26 % | 35 % |
| the fitted curve beats no definition | away | toward (by 6.8) | away | away |
| ten groups with both outcomes | away | toward | away | toward |
| the trial run's gates | pass | pass | pass | pass |

Cutthroat grades are withheld today because the curve predicts unseen groups worse than no definition. With the gate the curve is
narrowly better, but only in the reading whose pick we do not support, and on the visits that carry a stream width alone.

## How the readings were to be read, set before they were made

Set before the tables, and after a planning probe that had already shown two things about westslope cutthroat: how many
visits the gate lets in (1,809 visits and 577 catches under today's drop, 2,978 and 1,121 behind the gate), and how often
they were caught by slope above barriers (high on the few visits steeper than 20 %). (Added 2026-12-29, after the run: the
probe had also shown the groups with both outcomes going from 6 to 13.) So this rule was not written blind to
the population, only to the scores.

1. **The gate is judged on its reasoning, never on the definition it picks.** The reasons are that link applies a habitat
   definition wherever its access is open, lifts included, and that a visit is let in by other surveys' records, never by
   its own. A pick that moves toward or away from what we expect is not evidence for or against the gate.
2. **Each reading is read within its own visits.** Two populations' held-out deviances are sums over different visits and
   are never compared. What is compared is where each definition sits in its own reading: the pick, the definitions the
   data cannot tell from it, `default`'s place, and each stability check with the way it points.
3. **A steeper slope limit has to rest on more than the steepest ground above barriers.** A visit on steep ground is let in
   mostly where fish are known above it, while a gentle visit below every barrier is always in, so steep ground can read
   well for that reason alone. A slope limit that moves only because of above-barrier visits steeper than 20 % is reported
   as unsupported.
4. **More visits and more watershed groups are told apart.** The gate also runs in only the groups scored today.
5. **A key with fewer than ten groups holding both outcomes stays `underpowered`,** whatever it picks.
6. **Nothing published changes,** whatever the readings show. A change to the published method is its own issue, and a
   retune starts on the owner's word.

## Specification

- **The gate** is `knw_access_gate()`, on what `knw_link_lifts()` reads. A visit is kept when `access_<sp>` is above 0 and every lifted
  natural barrier downstream still meets one of its rules (`observation_threshold` distinct records under one `lift_rule`)
  without the visit's own records, or rests on confirmed habitat. `why` is `open`, `lifted_independent`,
  `lifted_own_only`, `blocked` or `no_evidence`. Surveys FDIS holds under several collection numbers
  (`data/fdis_repeat_surveys.csv`) count as one, which moves no visit on this build. `in_range` and the blocked absences stay as
  they were. `knw_tune_run(gate = )` takes the table in place of the `barrier_dnstr_<sp>` filter; `NULL`, the default, is every published run.
- **The lifts are `link`'s own.** The published build predates `link`'s table of what each lift rests on, so
  `link::lnk_barrier_overrides()` at 0.121.0 made it, on inputs prepared by the build's own commit (193cb8aa): the same
  observation table, lift parameters, control and habitat tables. Every lift equals the published build's, both ways, on
  the barriers below any visit (740 for cutthroat, 733 for bull trout). Five sit exactly a metre apart, rounded the other way at a
  half metre, and `link`'s access joins within a metre.
- **The records are the build's.** A record counts only where the evidence build's own copy holds it at the same place (53 of 6,551
  cutthroat records do not, 21 of 11,379 bull trout ones, in the logged run; the database's table moved a little between runs). The
  database has since lost 29 cutthroat records the evidence holds and none of bull trout's, and no lift can count those. That copy has no Dolly Varden, whose records also lift bull trout's
  barriers, so its 13,093 are taken as the database has them now.
- **Access agrees with the barriers left** on every visit of all nine species (`checks.csv`). That
  counts `link`'s barriers with no watershed codes, which today's filter misses (#491). The barriers are looked up where access is read: a visit at a barrier's foot is judged a metre above its segment's
  start, with that barrier below it, so its own record cannot open the segment for it either. 3 cutthroat and 8 bull trout visits
  at a foot are let in.
- **The control:** today's filter gives the published populations of all seven fitted keys, and the first reading gives the
  published cutthroat run back, 7,224 definitions' scores to six decimals, with the nested check as rescored in #203.
- **Cutthroat lifts:** 111 of 740 rest on one record, and 35 on stocked fish alone, below 14 of the visits let in, all empty. Many salmon and
  steelhead lifts (174 of 223, and 93 of 143) rest on confirmed habitat alone, which no visit's own record can undo.

## Limits

- The gate is as good as `link`'s lifts: for cutthroat and bull trout one record opens a barrier, so a wrong one lets its
  neighbours in. The other species need five.
- A visit above a barrier with no other survey's fish, and no confirmed habitat, above it stays out, with its own fish.
- The flows, network and evidence are the published run's. A retune on newer builds (#491) moves those too.
- The fourth reading changes the splits as well as the visits (above).

