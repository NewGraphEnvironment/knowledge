# Code check, round 4: branch diff of #466 (move 60; #454, #455)

## Checklist read

- code-check-python.md: in full (the diff has no Python; nothing applies).
- code-check-r.md, by heading: "Moving prose into a code chunk hides it from tools that scan the document",
  "`[[` on a named ATOMIC vector with an absent key is an error, not `NULL`", "Tests that silently do not run",
  "Regenerated binaries churn git even when nothing changed", "`data.frame()` recycles a scalar against a zero-length
  column" (5 read). The rest (about 175) not read: their index lines name tools or shapes the diff does not use, and
  this round's remit is the terminal enumeration of the prose and the evidence rows.
- code-check-shell.md: no heading read (the diff has no shell code).
- code-check-spatial.md: no heading read (the diff has no spatial code).
- code-check.md: the prose of all fourteen H3s under `## Mechanisms`, `|` table rows and evidence blocks skipped.

## Method

Every tracked line the branch wrote or changed was taken from the diff hunks (`git diff origin/main...HEAD`, 30 files,
HEAD 8fd238b8), clause by clause. Each fact those clauses change was then searched for by the fact, not the branch's
words: "westslope"/"WCT" near gradient, slope, literature, row or life history across `research/`, `vignettes/`,
`CLAUDE.md`, `planning/backlog.md`, `data-raw/`, `R/`, `inst/method/`; every statement of what `outcomes` carries
(`checks_away`, "pointing away", "names of each key's checks"); every `0.78.2` outside the archive; every
"not both higher" / "lower outside" / `fdis_inside` wording outside the outcomes article. Sources of truth: Cope 2007's
page text read by printed page (pp. i, ii, iii, 35, 39, 40, 41, 42, 43), the code, the rebuilt
`inst/vignette-data/method.rds` (readRDS), `inst/method/checks.csv`, `data/literature_evidence.csv` read with
`read.csv`. Probes run read-only: `test-tuning-report.R` (228 expectations, 0 failed, 0 error) and
`test-vignette-data.R` with `NOT_CRAN=true` (352, 0 failed, 0 error, 2 skipped: the grade-table and staged-input
blocks, whose inputs this worktree lacks); every slot of `method.rds` compared with origin/main's (only `outcomes` and
`meta` differ; `outcomes` minus `checks` is `identical()`; `meta` moved only `written` and `commit`); the public sweep
in `tree` and `commits` modes.

## Findings

- **[severity: fragile]** planning/active/review-round2.md:59 — `python3 -I data-raw/public_sweep.py tree` exits 1 on
  HEAD with one hit, class `local_path`, on this line: it names the home-directory path pattern in backticks while
  saying no such path appears in the diff. It is a false positive (no path is named), but the sweep is the repo's public
  check, and `planning/active/` is held to exactly that class (`PARTIAL` in the script). The file came in with round 2
  and was not swept since. `/planning-archive` moves it under `planning/archive/`, which the tree scan exempts, so the
  hit clears there; until then any tree sweep of this branch fails. Either archive before the sweep runs, or reword the
  line to "no home-directory path appears anywhere in the diff". The `commits` mode is clean.
  - **Rule:** none

No other row of the enumeration is wrong. Round 3's four findings are each fixed in every copy: the research file
names rows 1305 and 1306 and what they are; the bundle script's OUTPUT header bars the `reported` checks; the test
comment no longer says the article quotes each check's values; `findings.md` Part A puts "incidental" on p. i and
carries no "only".

## Enumeration

78 rows; 1 wrong (row 78). Rows marked (r1), (r2), (r3) were changed by that round's fix.

| # | where | claim | verdict |
|---|---|---|---|
| 1 | NEWS b1 | the outcomes article says which half of a failing check failed | holds: `fdis_inside` halves named for BT, GR, WCT rearing, each guarded |
| 2 | NEWS b1 | gives WCT rearing a cited life-history sentence (#455, move 60 of #466) | holds: Rmd `#westslope-cutthroat` opens with it, `[@cope2007UpperKootenay, p. 43]` |
| 3 | NEWS b1 (r1) | `.knw_report_outcomes()` carries each tuned key's checks, bar those only reported, with values, limits, directions | holds: `e[!e$reported, c("check","value","limit","direction")]`; bundle 9 of 11 per tuned key, without `seeds_exact`, `boot_exact` |
| 4 | NEWS b1 | BT rearing's catch rate higher inside but higher outside too | holds: 0.2143 > 0.1690; 0.0796 > 0.0626 |
| 5 | NEWS b1 | GR's and WCT's lower outside but lower inside too | holds: GR 0.0379 < 0.0467, 0.1474 < 0.1540; WCT 0.1984 < 0.2413, 0.3077 < 0.3152 |
| 6 | NEWS b1 | two evidence rows (1305, 1306) quote Cope 2007's upper Kootenay summary | holds: data rows 1305-1306 (`read.csv` row index), title "...: 2000-2005 Summary" (p. iii) |
| 7 | NEWS b1 (r2) | which judges 0 to 2 % reaches the commonest stream type where young WCT and BT rear | holds: "appear to be the dominant stream type for spawning, incubation and juvenile rearing" (p. ii; p. 43 "fry and juveniles") |
| 8 | NEWS b1 (r2) | and 2 to 4 % reaches ideal for their juveniles | holds: "appear to be ideal habitat for bull trout and Westslope cutthroat trout juveniles" (p. 43, p. iii) |
| 9 | NEWS b2 | vignette_bib.R no longer changes the Bayesian-practice bib on every run | holds: committed bib equals the script's output (findings Part D; script unchanged, version from `meta$versions`) |
| 10 | NEWS b2 | its `link` entry now gives 0.78.1, the tuning's version, as the other articles do | holds: all five bibs `version = {0.78.1}`; chinook bundle `meta$versions[["link"]]` 0.78.1 |
| 11 | NEWS b2 | two runs leave every bibliography byte-identical | holds on the record (findings Part D); not rerun, needs Zotero |
| 12 | CLAUDE.md register (r1) | an edit to its prose does not stale `method.rds` | holds: outcomes holds check names, `value`, `limit`, `direction` only; checks.csv not pinned |
| 13 | CLAUDE.md register (r1) | one that moves a check's value, limit or verdict does | holds: `test-vignette-data.R:199` holds outcomes `identical()` to a fresh helper run |
| 14 | CLAUDE.md register | outcomes carries each key's checks pointing away | holds: `checks_away` |
| 15 | CLAUDE.md register (r1) | and the value, limit and direction of every check not `reported` (#455) | holds (row 3) |
| 16 | CLAUDE.md register | and pins the tables they read | holds: `f_outcomes` md5s, unchanged by the branch |
| 17 | CLAUDE.md outcomes bullet (r1) | one row per key with a summary and its checks' values (bar the `reported` ones) | holds |
| 18 | CLAUDE.md outcomes bullet | so a sentence can say which half of a check pointed away (#455) | holds: `ck()` over `fdis_inside` |
| 19 | CLAUDE.md outcomes bullet (unchanged, copy) | each life-history sentence cited to a literature row read against its PDF | holds for WCT: rows 1305-1306, 0280 `verified_text` PDF pages 3 and 50 |
| 20 | R/tuning_report.R | untuned key: NA after `rule_tuned`, `NULL` in `checks` | holds: `checks = I(list(NULL))`; bundle 15 untuned keys all `NULL` |
| 21 | R/tuning_report.R | for a tuned key, a data frame of every check not `reported`, in the register's order | holds: bundle order matches checks.csv `order` with 5 and 6 dropped |
| 22 | R/tuning_report.R | `value`, `limit` (list cells) and `direction` as `.knw_checks_eval()` gives | holds: `R/checks_register.R:196` |
| 23 | R/tuning_report.R | so the outcomes article can say which part of a check pointed away | holds |
| 24 | vignette_method.R INPUT (r1) | a note edit does not stale; a changed verdict, value or limit does, through the tables and outcomes' checks column | holds |
| 25 | vignette_method.R OUTPUT (r3) | outcomes with each tuned key's checks bar the `reported` ones, their values, limits, directions in `checks` | holds (row 3) |
| 26 | vignette_method.R:568-569 (copy) | checks' verdicts read from the tables they name, whose md5s the bundle pins | holds |
| 27 | test comment (r3) | the outcomes article words a check by its values (which half of fdis_inside pointed away) | holds: only `fdis_inside` is read, through `higher_in`/`lower_out` |
| 28 | test comment | the helper carries, per tuned key, every non-reported check with value, limit, direction; NULL untuned | holds; test passes |
| 29 | test comment | checks_away/checks_not_run names are those the values say point away or went unrun | holds: `R/tuning_report.R:843-844`, direction FALSE / NA among non-reported |
| 30 | Rmd comment | `ck()`: a check's value or limit as the register evaluates it; `half` names a part | holds |
| 31 | Rmd comment | fdis_inside's halves: inside above default's, outside below | holds: what `higher_in`/`lower_out` test; checks.csv row 10 value = tuned, limit = `default` |
| 32 | Rmd BT | rearing catch rate higher inside the tuned habitat than inside `link`'s, but higher outside too, where it should be lower | holds (row 4); guarded `higher_in`, `!lower_out` |
| 33 | Rmd GR | lower outside the tuned habitat than outside `link`'s, but lower inside too, where it should be higher | holds (row 5); guarded |
| 34 | Rmd WCT (r1) | in the upper Kootenay, a monitoring program for young bull trout | holds: Wigwam, Skookumchuck, White (p. i); "Juvenile Bull Trout and Fish Habitat Monitoring Program" (p. iii) |
| 35 | Rmd WCT (r1) | judged 0 to 2 % reaches the commonest stream type where WCT and BT rear | holds: p. 43, "zero to two percent ... appear to be the dominant stream type ... rearing ... fry and juveniles" |
| 36 | Rmd WCT | moderately steep reaches of 2 to 4 % ideal for their juveniles, p. 43 | holds: p. 43 |
| 37 | Rmd WCT | catch rate lower outside the tuned habitat than outside `link`'s but lower inside too | holds (row 5); guarded |
| 38 | Rmd WCT | tuned slope limit much steeper than the reaches the program describes | holds: 25 % against at most 4 %; guard `>= 2 * 0.04` |
| 39 | Rmd guard comment | "much steeper": at least twice their top | holds |
| 40 | Rmd WCT (unchanged, copy) | four more checks point against it | holds: `checks_away` minus `power` = nested, curve_gate, fdis_inside, bcfishobs_lift |
| 41 | row 1305 fields | WCT, rearing, gradient, `rear_gradient_max`, `range` 0-2 percent, `expert`, page ii, text, reach | holds: p. ii |
| 42 | row 1305 region | Upper Kootenay River tributaries (East Kootenay), BC | holds: p. i, p. 39 |
| 43 | row 1305 quote | the C3/C4 sentence | holds: verbatim on p. ii; 0280 `verified_text` PDF page 3 |
| 44 | row 1305 note | executive summary | holds: Executive Summary heads p. i, runs to p. iii |
| 45 | row 1305 note (r1) | 'appear to be' is the author's judgement, so `expert`, as the B3 statement beside it (next row) | holds: B3 statement opens p. iii |
| 46 | row 1305 note | eleven of the 13 index sites were Rosgen C3 or C4 | holds: p. ii |
| 47 | row 1305 note | p. 39 counts ten C reaches and one evolving from F4 to C4 | holds: p. 39 |
| 48 | row 1305 note | the 0 to 2 % is the C type's class ("less than 2%", p. 39), not measured site gradients | holds: Table 15 slopes 0.21-1.51 % (p. 40) |
| 49 | row 1305 note (r2) | WCT were incidental captures (p. i) | holds: p. i (and p. 41) |
| 50 | row 1305 note (r2) | sites chosen for bull trout fry, so 5 of 13 gave no WCT density estimate (p. 35) | holds: "primarily due to site selection for bull trout fry ... 38% (n=5)" |
| 51 | row 1305 note | conclusions restate it in words, for fry and juveniles (p. 43) | holds: p. 43 sits in "4 Summary and Conclusions" (from p. 41) |
| 52 | row 1305 note | the 2 to 4 % B3 reaches are the next row | holds |
| 53 | row 1306 fields | `optimum` 2-4 percent, `expert`, page 43, text, reach | holds |
| 54 | row 1306 quote | the B3 sentence with ellipsis | holds: p. 43 (the ellipsis skips the Tepper parenthesis); 0280 PDF page 50 |
| 55 | row 1306 note | conclusions; the executive summary says it with digits (p. iii) | holds: "2 - 4 %" |
| 56 | row 1306 note | two of the 13 index sites were B stream types (p. 39) | holds |
| 57 | row 1306 note | the 2 to 4 % is the B3 type's class, not measured site gradients | holds: Table 15 slopes 1.79 (B3) and 0.77 % (B3c) |
| 58 | row 1306 note (r2) | 'ideal habitat' is the author's judgement; the one WCT density relation given is pool area (p = 0.05) | holds: p. 35, repeated pp. ii and 42; no other WCT regression |
| 59 | row 1306 note | density estimated at 8 of the 13 sites; sites chosen for bull trout fry (p. 35) | holds |
| 60 | research WCT header (r3) | the literature paragraph re-read 2026-12-21, #455 | holds: dated as findings Part A |
| 61 | research WCT :14-16 (r3) | temperature 25, velocity 5, degree-days 3, two gradient rows, one flow search; no width, discharge or order row | holds: WCT rearing rows by variable 25, 5, 3, 2, 1 (36) |
| 62 | research WCT :17-20 (r3) | rows 1305-1306 give the program's judgement: 0 to 2 % commonest where young WCT and BT rear, 2 to 4 % ideal | holds (rows 7-8) |
| 63 | research WCT :19-20 (r3) | the percentages are the Rosgen types' gradient classes at 13 sites chosen for bull trout fry, not a limit | holds: p. 39 classes; p. 35 site selection |
| 64 | research WCT :146 (copy) | nothing in the literature rows places a limit | holds: the rows describe dominant and ideal types |
| 65 | research/habitat_literature.md:14 (copy) | WCT 64 rows | holds as dated ("re-read against the 1,304 rows"); now 66 |
| 66 | planning/backlog.md:210 (copy) | none of the 34 WCT rearing rows is a gradient, width or discharge row | holds as dated: "each premise checked against origin/main 786f5290" |
| 67 | planning/backlog.md:215, 1679, 1681, 1692 (copies) | Bayesian bib at 0.78.2; outcomes carries names, not values | holds as the move's own statement of the problem, dated 2026-12-18; ticked at merge |
| 68 | findings Exploration :44-47 | Bayesian bib 0.78.2; four others 0.78.1 from `meta$versions`; `[@link]` once in "What does the tuning do?" | holds as dated (2026-12-20); `[@link]` count 1, section confirmed |
| 69 | findings Exploration :52-55 | 1,304 rows; no WCT rearing gradient row | holds as dated exploration of the pre-branch table |
| 70 | findings Exploration :57-58 | three "not both higher" sentences at lines 160, 226, 263 | holds at fcacff7 and origin/main |
| 71 | findings Part A (r3) | C3/C4 p. ii and B3 p. 43 (p. iii in digits) quoted as stated | holds |
| 72 | findings Part A (r3) | Table 15 slopes 0.21-1.51 % at C sites, 1.79 and 0.77 % at the two B3 sites, p. 40 | holds (one is B3c, a B3 subtype by p. 39) |
| 73 | findings Part A (r3) | incidental (p. i); no estimate at 5 of 13 (p. 35); one WCT density relation, pool area (p = 0.05, p. 35); both `expert` | holds |
| 74 | findings Part A | p. 43 says "zero to two percent"; rows verified on PDF pages 3 and 50 | holds: p. 43 text; 0280 log |
| 75 | findings Part D | FDIS entry gained a url in the chinook, method and stream-splits bibs | holds: the only three bibs with an FDIS entry |
| 76 | task_plan gate frame :13-15 | nothing below decided by the owner; the two content forks the owner answered are the last two bullets | holds: the second sentence carves out the last two bullets |
| 77 | task_plan gate | GR won 1 of 5 folds, WCT 0 of 5; `power` limit two-part; curve_gate, bcfishobs_lift single-valued | holds: bundle `nested` (score, folds_won) 1 and 0 of 5; `power` limit (10, 5) |
| 78 | planning/active/review-round2.md:59 | (sweep) | **wrong**: `public_sweep.py tree` exits 1 on it (finding 1) |

Also checked, not counted: the three regenerated pages change only their `R/tuning_report.R` pin, `3b087461...`, its
current md5; `checks.csv`'s md5 in them is `ed487a6e...`, unchanged; the Cope bib entry matches the report's suggested
citation (p. iii) and its EcoCat report id matches the attachment's file name; no other article or research file uses
`fdis_inside` wording; no research block or page states a WCT literature absence.

index, diff and changed files read from file
