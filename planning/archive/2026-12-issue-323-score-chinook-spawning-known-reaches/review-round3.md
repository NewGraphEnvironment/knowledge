# Code-check round 3 (#323, branch against origin/main 3f725956)

## Checklist read

- code-check-python.md: in full (no Python in the diff).
- code-check-r.md: 8 headings read (`system2(stdout = TRUE)` warns on a non-zero exit; `on.exit()` at a script's top
  level never fires; A `data-raw/` script must load the source tree; Postgres row order is never fixed; `match()`
  treats NA as a matchable VALUE; `ifelse()` with an all-NA test; `$` on a list partial-matches; `unlist()` prefixes
  a `split()` group's name); the rest not read.
- code-check-shell.md: none read beyond the index (the diff's shell use is `system2("git", ...)`, covered by the R
  heading above).
- code-check-spatial.md: none read beyond the index this round (round 2 read the FWA measure and point-on-edge
  headings; no spatial code changed since).
- code-check.md: the prose of all 14 H3s under `## Mechanisms` (table rows and evidence blocks skipped); the other
  headings not read.

index, diff and changed files read from file

## The mechanism

Rounds 1 and 2 found the same thing three times: a sentence that states the verdict of one cell of the score table
(one branch x reading x group set x rule family) with the cell's qualifiers dropped, so it reads as true of the whole
table. The fixes kept re-finding it because each fix narrowed the sentence it was handed to the cell it was checked
against, and the next reading over (FISS points, river polygons, the own-group set) was never computed. The same
mechanism has a second form, which this round adds: a quantifier over a population ("every scored set", "every rule")
whose population is narrower than the word, and a guarded definition the code implements for the cells where it
was checked (no ties) and not for the cells where it was not (ties). code-check.md "A guard's scope, escape hatches,
and remedies": terminate by enumerating every claim, across each subject it can name.

## Enumeration: every claim in the candidate set, measured

All figures from `data/tune/parameter_sets/ch_spawn_{scores,nested,run,known,presence,by_group}.csv`,
`ch_sets.csv`, `ch_set_methods.csv` read with R at HEAD `47c3fdb8`, and the code; the known-habitat file itself
re-read over HTTPS at the pin (md5 `b58398a3…`, the pinned value) for NOTICE's claim. Common = the 116 common groups.

| where | claim | verdict |
|---|---|---|
| header | spawning readings and verdict rule committed at `43cec8f2` before any score | holds: `43cec8f2` is an ancestor of `e2d9a80d`, the commit that added `ch_spawn_scores.csv`; run's `verdict_rule_commit` = `43cec8f2` |
| header | log and table names; a new minimal build stales the spawning tables | holds (files exist; run names `link_run`) |
| Status | `default` draws known spawning on stream lines far better than random | holds on both scored readings (+0.752 SE 0.020; +0.586 SE 0.033) |
| Status | there `example_fptwg` and `example_cwf` score worse than it | holds on `lines_all` and `points_fiss` (fptwg −0.0051 SE 0.0046, −0.027 SE 0.014; cwf −0.041 SE 0.017, −0.065 SE 0.025) |
| Status | some grid rules score better | holds (17 lines, 99 FISS) |
| Spawning lead-in | `example_ccira` has none; gradients 3 % (cwf, psf_fraser), 4 % (fptwg, testing), 4.49 % (newgraph, default); width over 4 m / MAD over 0.46 / order 8 | holds (`ch_sets.csv`) |
| Spawning lead-in | 1,893 reaches marked spawning in 125 groups, 22 not spawning | holds (`ch_spawn_presence.csv` sums 1,893 and 22; 125 groups) |
| Readings | edges 1000, 1100, 2000, 2300; connectors 1400, 1410, 1450 | holds (`.ks_branch()` defaults, scorer `edge_stream`) |
| Readings | link's method file reads channel width in every group | holds (link row: 188 listed, 188 cw, 0 MAD) |
| Readings | 9 MAD floors 0.1 to 1 incl. 0.46; 5 width floors 1 to 4; 12 gradient maxima 3 to 30 % incl. 4.49 | holds (rule names: 9 + 5 sizes, 12 gradients) |
| Readings | gated by `accessible` and `access_ch > 0` | holds (`knw_link_segments()`; the known-reach query uses the same predicate) |
| Readings | two thirds of the known spawning length lies on river polygons | holds (4,401 of 6,508 km, 0.68) |
| Readings | ≥ 84 of 125 reads cwf, fptwg, newgraph; psf_fraser below but ≥ 20; testing 7 | holds (117, 117, 117; 54; 7 groups listed and bcfishpass-present) |
| Readings | PSF expert and PSE points, 32 together | holds (32 PSF point rows) |
| Verdict rule | 2,000 resamples, seed 323 | holds (`ch_spawn_run.csv`) |
| Verdict rule | frontier: "the rules no other rule matches or beats on both" | **wrong where rules tie**: the code keeps a tied rule on the frontier (finding 3) |
| Verdict rule | 22 reaches marked not spawning | holds |
| What came back, bold | `default` draws almost all the known chinook spawning on stream lines | holds on `lines_all` (0.935); **on FISS points 0.770** (finding 2) |
| What came back, bold | under a fifth of the stream length | holds (0.184) |
| What came back | "In the 116 groups every scored set can draw in" | **wrong**: `example_psf_fraser` is a scored set (`spawn_scored` TRUE) and draws in 53 of the 116 (finding 1) |
| What came back | 1,432 of 1,531 km (0.935) on 23,644 of 128,778 km (0.184), +0.752 SE 0.020, far better than random | holds (1,432.39 / 1,531.29; 23,644.4 / 128,777.6; 0.75181, 0.01989) |
| What came back | on stream lines fptwg and cwf worse; 17 of 168 on the lines and 99 on the FISS points better | holds |
| stream table | every printed value, six rows (capture, footprint, score, SE, diff, SE, FISS capture, diff, SE) | holds to the printed decimals (e.g. `mad>=0.46\|g<=0.3` 0.938/0.163/+0.775/0.017/+0.023/0.018/0.909/+0.160/0.029) |
| stream table | `example_cwf` MAD in 55 groups | holds (55 of the 116 common groups MAD) |
| The sets | newgraph = default but for 87 km exactly 4 m; 0.27 km known spawning and no FISS point; better by a sliver | holds (87.0 km; 0.274 km; FISS 204 = 204; +0.0005 SE 0.0002 "better") |
| The sets | fptwg worse; its stricter gradient gives up more known spawning than length | holds (fptwg vs newgraph, the gradient difference alone: capture −0.0154, footprint −0.0099) |
| The sets | 1,270 km at 4 to 4.49 %, 1.56 times the background rate, SE 0.47 | holds (`ch_spawn_nested.csv`: 1,270.1, 1.564, 0.472) |
| The sets | cwf worse still; two differences not parted | holds (−0.041) |
| ladder table | stream/lines 17 (17, 0), 62, 89; stream/FISS 99 (83, 16), 21, 48; river/lines 28 (18, 10), 14, 126; river/FISS 0, 168, 0 | holds, each row 168 |
| ladder | `mad>=0.46` at 20 % or more draws 0.909 of FISS points vs 0.770, on less length | holds (0.9094 at 0.2, 0.25, 0.3; footprint 0.163 < 0.184) |
| ladder | 4.49 → 30 % adds 0.032 of length and 0.045 of known spawning | holds (0.0316; 0.0455) on `lines_all` |
| ladder | frontier 65 rules on the lines | holds (stream, `lines_all`; no ties among the 168 there) |
| River | every rule 0.90 to 0.97 of the length, 0.98 to 0.999 of 4,352 km, +0.03 to +0.08 | holds over all 172 rules on the common groups (0.897–0.967; 0.980–0.999; 4,351.8; +0.031 to +0.083), `lines_all` |
| River | cwf ahead of default (+0.036, SE 0.009) | holds on `lines_all` (level on FISS points, a reading the bullet does not name) |
| River | 12 distinct ladder readings | holds (12 on both group sets; each shared by 14 rules) |
| psf_fraser | 53 groups; 0.848 on 0.075, +0.773 SE 0.029; default 0.959 on 0.149, +0.810; −0.037 SE 0.019 | holds |
| not spawning | 29.5 km stream lines, default 3.4, cwf 1.0; 21.3 km river polygons drawn by every rule | holds (29.48; 3.38; 1.03; 21.335 = min = max over all rules, both group sets) |
| Caveats | 22 reaches; 4,401 of 6,508 km; median 278 m in the 125 groups | holds |
| Specification | spawning bullets (what each script reads, refuses and writes) | holds against the code |
| NEWS.md | 116 groups every scored set can draw in | **wrong** as above (finding 1) |
| NEWS.md | 0.935 on 0.184, far better than random; fptwg and cwf worse | holds |
| NEWS.md | "17 of the grid's 168 rules score better" | holds on `lines_all` only; **99 on FISS points** (finding 2) |
| NEWS.md | #361 holds the terms; #76 deleted | holds (#361 open; #76 returns HTTP 410 deleted) |
| CLAUDE.md | the sets, `default` by fresh, 168 exception-free ladder rules; which script writes which table; aggregates only; on the database's host; minimal build stales the spawning tables | holds |
| CLAUDE.md | unsettled terms are #361, #76 deleted | holds |
| inst/NOTICE.md | aggregates only, never the reaches | holds (`ch_spawn_known.csv` and `ch_spawn_by_group.csv` carry km and counts by group) |
| inst/NOTICE.md | most of its chinook length is PSF's spawning lines | holds (PSF lines 6,553.8 of 6,789.4 km of all chinook rows as filed) |

## Findings

- **[severity: fragile]** research/parameter_sets.md:322-323 and NEWS.md:3: "In the 116 groups every scored set can
  draw in". `example_psf_fraser` is a scored set (`ch_sets.csv` `spawn_scored` TRUE, scored on its own groups) and
  draws in only 53 of those 116 groups. The 116 are the groups where the three sets scored on the common groups
  (`example_cwf`, `example_fptwg`, `example_newgraph`) and link's `default` can all draw. The quantifier is wider than
  its population. The fix is "every set scored on the common groups", or "the 116 common groups".
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** NEWS.md:3 ("17 of the grid's 168 rules score better") and research/parameter_sets.md:321
  (bold: "draws almost all the known chinook spawning on stream lines"). Each states the `lines_all` cell with its
  reading dropped. This is the mechanism of rounds 1 and 2. On the second scored reading, the FISS spawning points on
  stream lines (common groups), **99** of the 168 grid rules score better than `default` (83 MAD, 16 width), and
  `default` draws **0.770** of the points, which is not "almost all". The research paragraph under the bold sentence
  gives both readings; the bold sentence and NEWS, read alone, give one. The fix is to name the reading: "of the known
  spawning lines", "17 … on the spawning lines (99 on the FISS points)".
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** data-raw/parameter_sets_spawn_score.R:344-349 against research/parameter_sets.md:305-306
  (inside the guarded "### The spawning verdict rule"). The committed rule defines the frontier as "the rules no
  other rule matches or beats on both". The code marks a rule off the frontier only when another rule matches or
  beats it on both **and beats it on one**, so a rule that ties another on both stays on. On stream lines no two
  ladder rules tie (168 distinct capture/footprint pairs on `lines_all` and on `points_fiss`), so the 65 the text
  quotes are what either definition gives. On river polygons the ladder makes 12 distinct readings, each shared by 14
  rules. There the published `frontier` column is TRUE for all 168 rules on `lines_all` and `lines_psf` (98 and 14 on
  the point readings), and the log prints "ladder frontier: 168 rules". By the committed definition each of those
  rules is matched on both by 13 others, so none is on the frontier. The prose quotes no river frontier, so no
  published sentence is wrong. But the tracked column and log contradict the rule as committed, and the rule's text
  is locked by the first-committed guard. Either note in the results that tied rules are kept, or mark ties in the
  column.
  - **Rule:** code-check.md "Verification that reads its own output" (the detect and explain steps must use the same
    predicate); also "A guard's scope, escape hatches, and remedies"

Code reviewed otherwise and clean, so not reported: `.ks_union`, `.ks_overlap`, `.ks_point_seg`, `.ks_branch`,
`.ks_uhc_read` (the cross-tab sums to 1,949 chinook rows: 1,893 spawning, 22 not); `.set_rule_in(stage = "spawn")`
against the SQL as `ch_sets.csv` states it; the rendering-reason directions; the ladder-default identity guard; the
bootstrap, which is paired within each group set and reproducible from one seed in a fixed order; `system2` status
reads in both scripts; the `_refused` error handler; `parameter_sets_read.R`'s spawn columns (rule ids S1 to S5
distinct where thresholds tie, so `method_spawn` is indexed by set; psf_fraser's 54 matches the count measured
here). The presence table's `ch` values at the pin are `t` and blank, which `ch_on()` reads. The changed files carry
no host, path, port, service or client reference.
