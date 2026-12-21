# Code check, round 3: branch diff of #466 (move 60; #454, #455)

## Checklist read

- code-check-python.md: in full (no Python in the diff; nothing applies).
- code-check-r.md, by heading: none read in full this round. The diff's R (one list column, its test, article guards)
  was probed by three helper rounds and two branch rounds against the R headings that name its shapes; this round's
  remit was the prose and the evidence rows, so the rest (about 175) were not read.
- code-check-shell.md: no heading read (the diff has no shell code).
- code-check-spatial.md: no heading read (the diff has no spatial code).
- code-check.md: the prose of all fourteen H3s under `## Mechanisms`, table rows and evidence blocks skipped (read in
  full for "A proxy is not the property", "A guard's scope, escape hatches, and remedies" and "Written data outlives
  the fix"); under "Rules that stand alone", "Documentation Staleness" (index line).

## Mechanism

Each fact this branch states was written once, at drafting, from one reading of its source (the first reading of
Cope 2007 in `findings.md` Part A; the first wording of the helper's coverage in phase F), then copied into several
places. Each round fixed the copies its finding named and left the others: round 1 qualified "every check" in CLAUDE.md
and NEWS but not the bundle script's OUTPUT header; round 2 withdrew "only pool area significant" and the p. 35 cite
for "incidental" from the row notes but not from `findings.md`, where both were first written. And a copy outside the
diff, a research file's statement of the very absence this branch fills, was never enumerated as a copy, because the
search was for the branch's own words rather than for the fact it changed.

## Findings

- **[severity: fragile]** research/westslope_cutthroat_rearing_tuned.md:13-16 — "For westslope cutthroat rearing the
  library holds temperature (25 rows), velocity (5 rows), degree-day entries ... **no gradient, channel-width,
  discharge or stream-order row**". This branch adds exactly that: data rows 1305 and 1306 are `WCT`, `rearing`,
  `gradient` (Cope 2007). After the merge the research file's "What to expect" section, which the species' tuned
  record opens with, states as present fact an absence the evidence table no longer has, and it is the section a
  reader of the outcomes article's new WCT sentence would follow to the research. The header's "Verified: 2026-10-24"
  does not qualify the sentence (no "as of" in it), and `planning.md` says a finding revises the statement it changes.
  Revise the sentence to name the two rows and what they are (the Rosgen C and B3 types' gradient classes, judged by
  the author, from a bull trout fry program), or date it. Line 142 ("nothing in the literature rows places a limit")
  still holds: the rows describe the dominant and ideal stream types, not a limit of use.
  - **Rule:** code-check.md "Written data outlives the fix" ("When a derived value changes, enumerate every artifact
    quoting it")

- **[severity: fragile]** data-raw/vignette_method.R:49-50, OUTPUT header — "outcomes (#291: ... with each tuned key's
  checks and their values, limits and directions in its `checks` column, #455)". The column holds 9 of the register's
  11 checks: `.knw_report_outcomes()` keeps `e[!e$reported, ]`, so `seeds_exact` and `boot_exact`, which have values
  and limits in `.knw_checks_eval()`, are not there (rebuilt bundle: every tuned key's frame has 9 rows, without those
  two). Round 1 found this same wording in CLAUDE.md ("every check") and NEWS ("each tuned key's checks with their
  values"), and both were qualified ("not `reported`", "bar those only reported"), as were the R header comment, the
  CLAUDE.md outcomes bullet and the test comment; this copy kept the unqualified form. A reader of the bundle script
  expecting a reported check's value in `outcomes$checks` meets a missing row (the article's `ck()` stops on it).
  Add "bar the `reported` ones" as the siblings have it.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" ("A remedy repeated across sibling messages
    is one claim written many times ... fixing instances is what keeps that class alive")

- **[severity: fragile]** tests/testthat/test-tuning-report.R:472, new test's comment — "the outcomes article quotes
  each check's values (#455)". The article prints no check value: `ck()` is called only for `fdis_inside`, through
  `higher_in()` and `lower_out()`, whose results choose the wording and feed the guards
  (`vignettes/tuning-outcomes.Rmd`, the `ck`/`higher_in`/`lower_out` definitions and the three guards). "Quotes" and
  "each" are both untrue; the rest of the comment (what the helper carries) is right. Something like "the outcomes
  article reads fdis_inside's halves from these values".
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" ("treat any sentence that gained a
    quantifier ... as unsupported until the source is checked")

- **[severity: fragile]** planning/active/findings.md:72-73 — "westslope cutthroat were incidental (no density
  estimate at 5 of 13, p. 35), and their density analysis found only pool area significant." These are the two claims
  round 2 withdrew from rows 1305 and 1306's notes: "incidental captures" is on p. i, not p. 35, and "only" says
  other variables were tested against westslope cutthroat density and failed, which Cope 2007 does not report (its one
  WCT density relation is pool area, p = 0.05, p. 35; the variable-by-variable p-values on pp. 31-32 are bull trout's).
  `findings.md` moves into the archive as the record of what is known, so the next session reading it for Cope takes
  the withdrawn reading. Correct the two clauses as the notes now read.
  - **Rule:** code-check.md "Written data outlives the fix"

## Enumeration

Every sentence or clause the branch wrote or changed in public text, and each other copy of a fact it changed, against
its source: Cope 2007's page text (printed pages, read from the layout text), the code, the rebuilt
`inst/vignette-data/method.rds`, `inst/method/checks.csv`. 66 rows; 4 wrong (rows 25, 26, 56, 61).

| # | where | claim | verdict |
|---|---|---|---|
| 1 | NEWS b1 | the outcomes article says which half of a failing check failed | holds: `fdis_inside`, the one check whose halves the article reads, for BT, GR, WCT rearing |
| 2 | NEWS b1 | gives WCT rearing a cited life-history sentence (#455, move 60 of #466) | holds: Rmd WCT section; #466 is "Backlog move 60", house style as "move 8 of #177" |
| 3 | NEWS b1 | the helper carries each tuned key's checks, bar those only reported, with values, limits, directions | holds: `e[!e$reported, c(check, value, limit, direction)]`; bundle 9 of 11 per key |
| 4 | NEWS b1 | BT rearing higher inside but higher outside too | holds: bundle 0.2143 > 0.1690, 0.0796 > 0.0626 |
| 5 | NEWS b1 | GR and WCT lower outside but lower inside too | holds: GR 0.0379 < 0.0467, 0.1474 < 0.1540; WCT 0.1984 < 0.2413, 0.3077 < 0.3152 |
| 6 | NEWS b1 | two evidence rows (1305, 1306) quote Cope 2007's upper Kootenay summary | holds: data rows 1305-1306; the report is the program's 2000-2005 Summary |
| 7 | NEWS b1 | which judges 0 to 2 % reaches the commonest stream type where young WCT and BT rear | holds: "appear to be the dominant stream type ... fry and juveniles", p. 43 (p. ii) |
| 8 | NEWS b1 | and 2 to 4 % reaches ideal for their juveniles | holds: "appear to be ideal habitat ... juveniles", p. 43 (p. iii) |
| 9 | NEWS b2 | vignette_bib.R no longer changes the Bayesian-practice bib on every run | holds: committed bib now equals the script's output (findings Part D, second run `cmp` identical) |
| 10 | NEWS b2 | its `link` entry gives 0.78.1, the tuning's version, as the other articles do | holds: all five bibs 0.78.1; bundle `link_version` 0.78.1 |
| 11 | NEWS b2 | two runs leave every bibliography byte-identical | holds on the record (findings Part D); not rerun here, needs Zotero |
| 12 | CLAUDE.md register | an edit to its prose does not stale `method.rds` | holds: outcomes carries only check, value, limit, direction and names; checks.csv not pinned |
| 13 | CLAUDE.md register | one that moves a check's value, limit or verdict does | holds: `test-vignette-data.R:199` holds outcomes identical to a fresh helper run |
| 14 | CLAUDE.md register | outcomes carries each key's checks pointing away | holds: `checks_away` |
| 15 | CLAUDE.md register | and the value, limit and direction of every check not `reported` (#455) | holds |
| 16 | CLAUDE.md register | and pins the tables they read | holds: `f_outcomes` md5s (unchanged by the branch) |
| 17 | CLAUDE.md outcomes bullet | one row per key with its checks' values (bar the reported ones ...) | holds |
| 18 | CLAUDE.md outcomes bullet | so a sentence can say which half of a check pointed away | holds: `ck()` over `fdis_inside` |
| 19 | R/tuning_report.R | untuned key: NA after `rule_tuned`, `NULL` in `checks` | holds: `checks = I(list(NULL))`; round-2 probe on 15 untuned keys |
| 20 | R/tuning_report.R | `checks`, for a tuned key, a data frame of every check not `reported` | holds |
| 21 | R/tuning_report.R | in the register's order | holds: `.knw_checks_eval()` laps rows in order; order enforced 1..n (`R/checks_register.R:64`) |
| 22 | R/tuning_report.R | `value`, `limit` (list cells) and `direction` as `.knw_checks_eval()` gives | holds: `R/checks_register.R:196` |
| 23 | R/tuning_report.R | so the outcomes article can say which part of a check pointed away | holds |
| 24 | data-raw/vignette_method.R INPUT | a changed verdict, value or limit stales, through the tables and outcomes' checks column | holds |
| 25 | data-raw/vignette_method.R OUTPUT | each tuned key's checks and their values, limits and directions in `checks` | **wrong**: 9 of 11; reported checks omitted (finding 2) |
| 26 | test comment | the outcomes article quotes each check's values | **wrong**: prints none; reads only `fdis_inside` (finding 3) |
| 27 | test comment | the helper carries, per tuned key, every check not reported, with value, limit, direction; NULL untuned | holds |
| 28 | test comment | `checks_away`/`checks_not_run` are the names the values say point away or went unrun | holds: direction FALSE / NA |
| 29 | Rmd BT | rearing catch rate higher inside the tuned habitat than inside `link`'s, but higher outside too | holds (row 4); guarded `higher_in`, `!lower_out` |
| 30 | Rmd GR | lower outside the tuned habitat than outside `link`'s, but lower inside too | holds (row 5); guarded |
| 31 | Rmd WCT | in the upper Kootenay, a monitoring program for young bull trout | holds: Wigwam, Skookumchuck, White (p. i); "Juvenile Bull Trout ... Monitoring Program" (p. iii) |
| 32 | Rmd WCT | judged 0 to 2 % reaches the commonest stream type where WCT and BT rear | holds: p. 43, "appear to be the dominant stream type" |
| 33 | Rmd WCT | and moderately steep reaches of 2 to 4 % ideal for their juveniles, p. 43 | holds: p. 43 |
| 34 | Rmd WCT | catch rate lower outside the tuned habitat than outside `link`'s but lower inside too | holds (row 5); guarded |
| 35 | Rmd WCT | tuned slope limit much steeper than the reaches the program describes | holds: 25 % against at most 4 %; guard >= 0.08 |
| 36 | Rmd comment | `ck()`: a check's value or limit; `half` names a part of a two-part one | holds |
| 37 | Rmd comment | fdis_inside's halves: inside above default's, outside below | holds: what `higher_in`/`lower_out` test |
| 38 | Rmd comment | "much steeper": at least twice the program's top | holds: `>= 2 * 0.04` |
| 39 | row 1305 fields | WCT, rearing, gradient, `rear_gradient_max`, `range` 0-2 percent, `expert`, page ii, text, reach | holds: p. ii; `expert` for "appear to be" (round 1) |
| 40 | row 1305 region | Upper Kootenay River tributaries (East Kootenay), BC | holds: p. i, p. 39 |
| 41 | row 1305 quote | the C3/C4 sentence | holds: verbatim on p. ii (read; 0280 verified, PDF page 3) |
| 42 | row 1305 note | executive summary | holds: Executive Summary runs pp. i-iii |
| 43 | row 1305 note | 'appear to be' is the author's judgement, so `expert`, as the B3 statement (next row) | holds |
| 44 | row 1305 note | eleven of the 13 index sites were Rosgen C3 or C4 | holds: p. ii |
| 45 | row 1305 note | p. 39 counts ten C reaches and one evolving from F4 to C4 | holds: p. 39 |
| 46 | row 1305 note | the 0 to 2 % is the C type's class ("less than 2%", p. 39), not measured site gradients | holds: measured slopes at the eleven are 0.21-1.51 % (Table 15, p. 40), inside the class but not its range |
| 47 | row 1305 note | WCT were incidental captures (p. i) | holds: p. i |
| 48 | row 1305 note | sites chosen for bull trout fry, so 5 of 13 gave no WCT density estimate (p. 35) | holds: "primarily due to site selection for bull trout fry ... 38% (n=5)", p. 35 |
| 49 | row 1305 note | conclusions restate it in words, for fry and juveniles (p. 43) | holds |
| 50 | row 1305 note | the 2 to 4 % B3 reaches are the next row | holds |
| 51 | row 1306 fields | `optimum` 2-4 percent, `expert`, page 43, text, reach | holds: "ideal" is an optimum by the conventions |
| 52 | row 1306 quote | the B3 sentence with ellipsis | holds: p. 43 (0280 verified, PDF page 50) |
| 53 | row 1306 note | conclusions; the executive summary says it with digits (p. iii) | holds: p. iii "2 - 4 %" |
| 54 | row 1306 note | two of the 13 index sites were B stream types (p. 39) | holds |
| 55 | row 1306 note | the 2 to 4 % is the B3 class, not measured site gradients | holds: measured 1.79 and 0.77 % (Table 15, p. 40) |
| 56 | research/westslope_cutthroat_rearing_tuned.md:15 | no gradient, channel-width, discharge or stream-order row | **wrong** after this branch: rows 1305, 1306 (finding 1) |
| 57 | row 1306 note | 'ideal habitat' is the author's judgement | holds |
| 58 | row 1306 note | the one WCT density relation the report gives is pool area (p = 0.05) | holds: p. 35 (and p. ii, p. 42); the LWD sentence is about captures; pp. 31-32 regressions are bull trout's |
| 59 | row 1306 note | density estimated at 8 of the 13 sites, p. 35 | holds: 13 - 5 |
| 60 | row 1306 note | sites chosen for bull trout fry (p. 35); the C reaches are the previous row | holds |
| 61 | planning/active/findings.md:72-73 | incidental (p. 35); density analysis found only pool area significant | **wrong**: withdrawn in round 2 (finding 4) |
| 62 | research/westslope_cutthroat_rearing_tuned.md:142 | nothing in the literature rows places a limit | holds: the new rows describe dominant and ideal types, not a limit of use |
| 63 | research/habitat_literature.md:14 | WCT 64 rows | dated by its header ("re-read against the 1,304 rows"); now 66, but qualified |
| 64 | research/flow_requirements.md:5, thermal_requirements.md:8, ip_models.md:7 | 1,304 rows | each dated or tied to a run; qualified |
| 65 | data-raw/vignette_method.R:568-569 | checks' verdicts read from the tables they name, whose md5s the bundle pins | holds |
| 66 | planning/active/findings.md:52 | 1,304 data rows; no WCT rearing gradient row | holds as dated exploration of the pre-branch table |

Also checked, not counted: the 0280 logs (`scripts/logs/habitat/20261220_literature_verify*.csv`) carry no `kind` or
note, so rounds 1-2's edits to rows 1305-1306 leave them true; `research/tuning/*.md` pin `R/tuning_report.R` at
`3b087461...`, its current md5; the bundle was built at `e4536c38`, after the helper's last code change, and only
comments in `data-raw/vignette_method.R` moved since.

index, diff and changed files read from file
