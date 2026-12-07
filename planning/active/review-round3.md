# Code-check round 3 of #232 (HEAD 47944b5d)

## Checklist read

- `code-check-python.md`: in full (the diff has no Python).
- `code-check.md`: the prose of the H3s under `## Mechanisms` (table rows and evidence blocks skipped): "A guard that fails toward pass", "A fixture that cannot reach the failure mode", "A proxy is not the property", "Verification that reads its own output", "A guard's scope, escape hatches, and remedies", "A fix lands in one of two callers that share a harness", "Restore the bug and prove the guard fires", "A shared working tree, and what generators leave in it", "A wrapper's exit is not the work", "Zero-length, empty, and unset are three different things" (start); the remaining four ("The probe is broken before the world is", "Written data outlives the fix", "Serialization loses meaning silently", "One fact derived twice") and the standalone rules by index line only.
- `code-check-r.md`: by index line, and the full sections of none beyond what rounds 1 and 2 recorded (the diff since round 2 adds no new R tool); about 140 headings not read in full.
- `code-check-shell.md`: none read (no shell in the diff); all not read.
- `code-check-spatial.md`: none read (no spatial code); all not read.

Index, diff and changed files read from file. Probes ran in a detached worktree of HEAD (scratchpad), removed afterwards.

## The mechanism

Every round-1 and round-2 finding has one shape: **a sentence states a universal ("every number", "every file it reads",
"stops when a claim no longer holds", "refuses ... of another run") and the code enforcing it is a separate,
hand-written enumeration that happens to agree with today's data**. Each fix added the one missing member to the
enumeration (floodplain.csv to the pins, `R/rows_md5.R` to the pins, string constants to the literal walker, a
NULL-stop to `$`) and left the sentence universal, so the next member outside the list is the next finding. The lists
that agree by accident:

1. the pins' file vector (`R/tuning_report.R:356-359`) and the tables the facts, the render and the check register
   read (`inst/method/checks.csv`'s `tables` column) — nothing derives one from the other, and the pins test
   recomputes the pins with the same function, so it cannot see a read the list lacks;
2. the digit guard's notion of "a number" (ASCII `[0-9]` in seven block fields) and every route by which a number
   reaches a page (generator literals, register text, number words, non-ASCII digits, base-R values in placeholders,
   the README's opening, which is never filled);
3. the block's expectations and the claims its prose and the generator's own prose make about the tables — a claim
   is guarded only if someone wrote an expectation for it;
4. the page's refusals and the README's refusals over the same facts read from two different files
   (`<key>_compare.csv` and `compare.csv`).

Where it reaches: the comments of `R/tuning_report.R` (lines 3-5, 51, 165-167, 299, 349-350, 705), the
`data-raw/tuning_reports.R` header, CLAUDE.md's `research/tuning/` bullet, `_opening.md` (and so the generated
README), NEWS.md, `data-raw/README.md`, `research/README.md`; the claim table below marks each.

## Findings

- **[severity: bug]** research/tuning/blocks/_opening.md:16-17 (and the generated README.md:16-17), NEWS.md (new bullet, "whose claims are expectations that stop the generator when the tables move"), R/tuning_report.R:4-5 ("expectations ... that stop the generator when a claim no longer holds") — the expectations cover only the claims someone wrote one for. Probed in the worktree: adding one CH `rearing` row to `data/life_history_timing.csv` generates the page without a refusal, and it then says both "The timing table ... holds 15 chinook rows, among them rearing:" (generator) and "the timing table sets no rearing window" (block `left_open`). Other table-checkable claims in `chinook_rearing.yml` with no expectation: link's `default` reads width ("at least {…} m wide", "reads flow instead of width"; nothing holds `facts$default$size_var == "width"`), `default` has no near-a-river allowance (no `is.na(facts$default$exc_q)`), "The baselines register proposes a MAD floor" (nothing holds that row's `link_version == "proposed"`), and the `door` structure the `draws` and `not` fields describe (nothing holds `facts$draws$structure == "door"`). The generator's own prose has the same gap with no expectation mechanism at all: R/tuning_report.R:607-608 prints "so its near-a-river row is less than the allowance's whole gain above" for every key, which holds for chinook (11,787 < 12,262 km) and is false for a pick with no allowance (BT_rear, GR_rear and WCT_rear today), the pages the branch says follow. Either add the missing expectations and narrow the sentences to "expectations that stop the generator when one of the claims they hold no longer holds", or derive the guarded claims from the tables.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" ; code-check.md "A proxy is not the property"

- **[severity: fragile]** R/tuning_report.R:165-170 with 738-740 — `.knw_report_literals()` leaves "an expression that does not parse ... to the fill, which stops", but `_opening.md` is digit-scanned through the same function and never filled. Probed: `.knw_report_digits(list(issues = "Held to {7 %} of keys.", allow = list()))` and the same for `{x7}` return nothing, so the README prints `{7 %}` or `{x7}` verbatim, digit and all (and any `{facts$…}` written there prints as literal braces). The guard's second half exists in one of its two callers only.
  - **Rule:** code-check.md "A fix lands in one of two callers that share a harness"

- **[severity: fragile]** R/tuning_report.R:3 ("Every number on a page is read from a table"), CLAUDE.md `research/tuning/` bullet ("A block's prose holds a number only as a placeholder"), _opening.md:16 ("a placeholder for every number") — the guard sees ASCII digits in seven block fields; numbers reach the page by routes it cannot see. Two print a setting's value as a typed word today: R/tuning_report.R:545 prints "within one standard error of the best" though `se_region` is a registered setting (`inst/method/settings.csv`, value 1) that the same page prints as "set against 1" (two lines later the generator reads `se_strict` through `setting()`), and `inst/method/checks.csv`'s `default_region` and `nested` questions, printed in every page's checks table, say "within one standard error" and "on four sets of groups ... on the fifth" (`folds` = 5). R/tuning_report.R:747 types "the two reported checks aside" into the README, a count of the register's `reported` rows. In block prose, probed through the fixture: number words ("seven per cent, on six keys", the round-1 "six" class), non-ASCII digits ("７ %", "½ m", "٧ m"), an issue-reference shape ("a #7 % gradient"), and base-R values with no literal (`{nchar("abcdefg")}` printed 7, `{pi}` 3.14, `{length(letters)}` 26, `{TRUE + TRUE}` 2, and the same `{pi}` in the title) all generate a page. Narrow the claims to what the guard checks ("a digit in block prose stops the generator outside a placeholder ..."), and read `se_region` and the fold count where the generator and register print them.
  - **Rule:** code-check.md "A proxy is not the property"

- **[severity: bug]** R/tuning_report.R:299 — the comment "floodplain hectares are printed only from rows that name this tuning run" says hectares are printed when the rows name the run; no code path prints them (lines 610-617 print one of two sentences, neither with hectares). Round 2's finding 2 corrected this claim in CLAUDE.md and the page's sentence and left this copy.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" (a remedy repeated across sites is one claim; fix it in every copy)

- **[severity: fragile]** R/tuning_report.R:356-359 against inst/method/checks.csv's `tables` column and `.knw_checks_env()` (R/checks_register.R:146-162) — the pins name `summary`, `honest`, `smoke` and `<key>_checks` by hand, which are exactly the register's tables today. A register row added on another per-key table (the structure check allows any `data/...<key>...csv`) is read and printed on every page with no pin, and the pins test (test-tuning-report.R:255-272) recomputes the pins with `.knw_report_pins()` itself, so it passes. CLAUDE.md's "pins the md5 of every file it reads" then stops holding with every test green. Derive the register part of the pins from `.knw_checks_tables(reg$tables)` with `<key>` substituted.
  - **Rule:** code-check.md "One fact derived twice" ; code-check.md "Verification that reads its own output"

- **[severity: fragile]** R/tuning_report.R:340-344, 383 — a declared source is read if `file.exists(file.path(root, s$path))`; nothing holds it tracked or inside the tree. R/tuning_report.R:5 ("Nothing here touches ... an ignored file"), data-raw/tuning_reports.R:7 ("a block may declare further tracked sources ... No database, no ignored file") and data-raw/README.md ("from the tracked tables alone") state what the code does not check: a block naming an ignored file (`data/fdis/derived/...`) or a `../` path generates and pins a page no other checkout can regenerate. Refuse a source path that is absolute, holds `..`, or is ignored (`git check-ignore`), or narrow the sentences.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** R/tuning_report.R:703-718 — the README's refusal (comment line 705, "the page's refusals, for the table's rows") runs only when `compare.csv` holds exactly one tuned-structure `ALL` row for the key: with two such rows `other` is FALSE and `km` stays "—", with none the row silently prints "—" for a tuned key; the page stops on either (line 273). And the README's km comes from `data/compare/compare.csv` while the page's comes from `data/compare/<key>_compare.csv`; nothing ties the two files, so a by-key change to one can put two different "km changed" figures for one key on the README and the page with both regenerations passing. (They agree today: −17,145 km for CH_rear.)
  - **Rule:** code-check.md "A guard that fails toward pass" ; code-check.md "One fact derived twice"

- **[severity: bug]** research/README.md (new paragraph, "The species files still here (`bull_trout_tuned.md`, ..., `rainbow_rearing_tuned.md`, ...) ... each becomes a pointer when its page is generated") — RB_rear is `not_modelled` and has no entry in `.knw_report_pages` (R/tuning_report.R:8-10), so no page is ever generated for it and `rainbow_rearing_tuned.md` never becomes a pointer by this route; `bull_trout_tuned.md` covers two keys (BT_rear and BT_spawn), so it becomes a pointer only once both pages exist.
  - **Rule:** none

- **[severity: fragile]** CLAUDE.md `research/tuning/` bullet ("The generator refuses a summary, grade record, comparison or thresholds rows of another run or rule") — a comparison is refused by rule and link commit only; the page itself says "a comparison of the same rule on the same link commit from another tuning run cannot be told from this one" (R/tuning_report.R:679-681). And `data/compare/<key>_checks.csv`, whose rows the page prints as `fdis_inside` and `bcfishobs_lift`, carries no rule, commit or run and is not refused at all. Narrow the sentence to "of another rule or link commit", as the page's own provenance sentence does.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

## Claims about what the generator pins, refuses, reads, prints or withholds

| # | where | claim | code | verdict |
|---|---|---|---|---|
| 1 | R/tuning_report.R:3 | every number on a page is read from a table | digit guard, routes below; l.545, l.747, checks.csv questions | does not hold |
| 2 | R/tuning_report.R:4-5 | expectations stop the generator when a claim no longer holds | `.knw_report_expect`; only written expectations | does not hold (timing probe) |
| 3 | R/tuning_report.R:5 | nothing here touches a database or an ignored file | fixed reads yes; declared sources unchecked | holds today; not enforced for sources |
| 4 | R/tuning_report.R:51 | every number on a page passes through `.knw_fmt` | `.knw_pct` formats itself; `rec$q_walk` (l.667), `nrow(b)` (l.522), `nrow(tm)` (l.627), rule-string numbers via `.knw_rule_words` m[3] pasted raw | does not hold (formatting only; no wrong value today) |
| 5 | R/tuning_report.R:144-145 | block prose holds a digit only in a placeholder, an issue reference, md5 or an allowed literal | l.146-163 | holds for ASCII digits; issue reference by shape only (`#7 %` passes) |
| 6 | R/tuning_report.R:165-167 | a placeholder's literals are refused; one that does not parse is left to the fill | l.168-187 | holds for blocks; not for `_opening.md` (never filled) |
| 7 | R/tuning_report.R:299 | hectares are printed only from rows that name this run | l.610-617 print no hectares | does not hold |
| 8 | R/tuning_report.R:349-350 | pins: md5 of every file read, the code, whether the article exists | l.351-388 | holds today (enumerated below); a hand list |
| 9 | R/tuning_report.R:492 | the page carries no wall-clock date | run date from `tune_run` | holds |
| 10 | R/tuning_report.R:705 | the README applies the page's refusals | l.707-715, only when one ALL row | holds partly (0 or ≥2 rows pass) |
| 11 | R/tuning_report.R:753-754 | stops on the first refusal and writes nothing then | docs built before l.774 | holds |
| 12 | R/checks_register.R:115-117 | a missing or NULL element is an error, never NULL | l.118-131 | holds |
| 13 | data-raw/tuning_reports.R:1-2 | a page's numbers cannot drift from the tables | regenerate test (local only) and routes below | holds where the test runs, modulo row 1 |
| 14 | data-raw/tuning_reports.R:3-7 | INPUT list | facts/render/pins/README reads | holds, but the three `R/*.R` files the pins hash are unlisted; "tracked sources" unchecked |
| 15 | data-raw/tuning_reports.R:8-9 | nothing written unless every page renders and expectations hold | `.knw_report_write` into a tempdir, then copy | holds |
| 16 | data-raw/tuning_reports.R:11-12 | a promotion stales pages; the test fails until rerun | test l.241-253, skipped without data | holds where data/ exists (accepted) |
| 17 | CLAUDE.md bullet | check register adds no setting; seven keys' real tables tested; BT spawning `NA` | settings.csv unchanged; test l.127-130; README BT_spawn "not run" | holds |
| 18 | CLAUDE.md bullet | a block's prose holds a number only as a placeholder | routes below | does not hold |
| 19 | CLAUDE.md bullet | a digit outside a placeholder stops, bar an issue reference or an allowed literal | l.146-163 (also the word md5) | holds (ASCII) |
| 20 | CLAUDE.md bullet | expectations each return one TRUE | l.446-456 | holds |
| 21 | CLAUDE.md bullet | a cited row is held to eight fields and its line's md5 | l.325-337 | holds |
| 22 | CLAUDE.md bullet | refuses summary, grade record, comparison or thresholds rows of another run or rule | l.226-252 | does not hold for "run" of a comparison; `_checks.csv` unrefused |
| 23 | CLAUDE.md bullet | writes nothing on a refusal; totals from the ALL row | l.762-773; l.270-276 | holds |
| 24 | CLAUDE.md bullet | prints no floodplain hectares; says withheld unless every key row names this run, and not yet printed when they do | l.298-305, 610-617 | holds |
| 25 | CLAUDE.md bullet | no wall-clock date; pins every file it reads, its code, article existence | l.493; l.351-388 | holds today (row 8) |
| 26 | CLAUDE.md bullet | README carries no pins; test holds page and README to a fresh run where research/ and data/ exist | l.736-749; test l.7-8, 241 | holds |
| 27 | CLAUDE.md bullet | a page names its figures in #398 and the article's until then | l.618-619 | holds |
| 28 | CLAUDE.md (0335 paragraph), scripts/0335 header | pages are rerun after a promotion; the test fails until they are | test l.241-253 | holds where data/ exists |
| 29 | _opening.md:14-15 / README | provenance has the md5 of every file the page is generated from | pins | holds today (row 8) |
| 30 | _opening.md:16 / README | a placeholder for every number | routes below | does not hold |
| 31 | _opening.md:16-17 / README | expectations stop the generator when a claim no longer holds | as row 2 | does not hold |
| 32 | _opening.md:17 / README | a key with no block has a row and no page | l.729 | holds |
| 33 | README generated text (l.744-747) | "km changed" is the ALL row's tuned less default; checks away or not run, "the two reported checks aside" | l.703-727 | holds; "two" is typed |
| 34 | page l.3 | status: generated from the published tables | sources are tracked today | holds today |
| 35 | page provenance sentence (l.677-681) | the refusals listed; comparison tables carry no tuning run | l.226-252; headers of compare/change/checks | holds |
| 36 | page (l.607-608) | the change table's near-a-river row is less than the allowance's whole gain | unguarded | holds for CH; false for a pick with no allowance |
| 37 | page (l.614-616) | rows that do name the run need a comparison and a promotion; the generator does not yet print them | 0330 writes `tune_run` into floodplain rows (scripts/0330 l.634) | holds |
| 38 | page (l.545) | rules within one standard error are the region | `se_region` = 1 | holds today; typed word for a setting |
| 39 | NEWS.md | all 22 keys; eleven checks; adds no setting; four figures moved | README; checks.csv; settings.csv; diff | holds |
| 40 | NEWS.md | numbers are placeholders; claims are expectations that stop the generator | as rows 1, 2 | does not hold |
| 41 | NEWS.md, data-raw/README.md | a test holds every page to a fresh run | test, local only | holds where data/ exists (accepted) |
| 42 | data-raw/README.md | from the tracked tables alone | sources not held tracked | holds today; not enforced |
| 43 | research/README.md | `tuning/README.md` lists status, rule, km changed, grade, checks away | l.730-731 | holds (also "not run") |
| 44 | research/README.md | each species file becomes a pointer when its page is generated | `.knw_report_pages` | does not hold (rainbow; bull trout two keys) |

What the page reads against the pins today (row 8): `data/tune/<key>_{summary,tune,honest,smoke,grades_record}.csv`
(pinned; `_seeds` pinned and unread), `data/compare/<key>_{compare,change,checks}.csv`, `inst/method/{checks,settings}.csv`,
the key's rows of `thresholds.csv`, `baselines.csv` and `life_history_timing.csv`, the cited `literature_evidence.csv`
rows, `floodplain.csv`, the article's existence, the block, its two sources, and the three R files (every `.knw_*`
the generator calls is defined in `R/tuning_report.R`, `R/checks_register.R` or `R/rows_md5.R`, checked by grep). All
pinned; the gap is that the register's tables are pinned by a second, hand-written list (finding 5).

## Routes by which a typed number can reach a page

| route | example | guard covers? |
|---|---|---|
| ASCII digit in a block prose field (title, issues, walk, prior, draws, left_open, not; list items included) | `0.75 m` | yes |
| numeric literal inside a placeholder | `{0.75}`, `{num(0.75, 1)}` | yes |
| digit in a string constant inside a placeholder | `{"0.75"}`, `{rule("mad>=0.5…")}`, `{as.numeric("\x37")}` | yes |
| `lrow()` / `yr()` argument | `{lrow(120)}` | exempt by design; held to a cited row |
| second argument of `num()` / `pct()` | `{num(x, 0)}` prints 0.75 as "1" | exempt by design (a typed precision can change the printed value) |
| base-R values with no literal in a placeholder | `{nchar("abcdefg")}`→7, `{pi}`, `{length(letters)}`, `{TRUE + TRUE}` | **no** (probed) |
| number words | "six keys", "seven per cent" | **no** (round 1's "six") |
| non-ASCII digits | "７ %", "½ m", "٧ m" | **no** (probed) |
| issue-reference shape | "a #7 % gradient" | **no**: exempt by shape (probed) |
| the word md5 | "md5" | exempt; no number |
| allow list | `text: "2026"` | exempt with a reason, removed in every field, no check the text occurs |
| title | `{pi}` in the title printed "3.14" | as block prose: literals yes, the uncovered routes above no |
| `_opening.md` | `{7 %}`, `{x7}` printed verbatim | **no**: digits outside braces yes, braces never filled (finding 2) |
| declared sources | a hand-typed csv anywhere under the root, or outside it with `../` | read "from a table", whatever the file is; not held tracked (finding 6) |
| literature fields | `value_min: "0.28"` | printed only from the csv, held to it field by field and by md5 |
| expectations | `test:` text | never printed |
| generator's own strings | "#398", "within one standard error" (se_region), "the two reported checks" | **no**: never scanned (finding 3) |
| check register text columns printed on the page | "within one standard error", "on four sets of groups ... the fifth" | **no**: never scanned (finding 3) |
| table strings printed raw | `curve_edf` "10.87", `ref_edge`, `discharge_load`, rule strings | read from tables; holds |

Tests at HEAD in the detached worktree: `test-tuning-report.R` 90 passed, `test-checks-register.R` 61 passed; no
failures, errors or skips. Every finding above passes them.
