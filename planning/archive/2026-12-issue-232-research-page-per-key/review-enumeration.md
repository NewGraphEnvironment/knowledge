# Closing enumeration, #232 code-check (after round 3)

Round 2 found defects inside round 1's fixes, so the loop ends on an enumeration, not a quiet round. Round 3 named the
mechanism: a sentence claims a universal ("every number", "every file", "when a claim no longer holds"), while the code
enforcing it is a hand-written list that agrees with today's data. Remedy: each universal is narrowed to what the code
enforces, or the list is derived in code. The candidate set is round 3's claim table (44 sentences, every claim the
branch wrote about what the generator pins, refuses, reads, prints or withholds) and its routes table (19 routes for a
typed number), taken whole. Each row round 3 did not mark "holds", against HEAD after the round 3 fixes:

| round 3 row | claim now | enforced by | verdict |
|---|---|---|---|
| 1, 18, 30, 40 | block prose types no digit outside a placeholder; generator and register text are the generator's own | `.knw_report_digits()`, `\p{N}` bar ² ³ | holds |
| 2, 31, 40 | expectations stop the generator when a claim they test no longer holds; others untested | `.knw_report_expect()`; four expectations added (timing, `default` width and no allowance, MAD floor proposed, door) | holds |
| 3, 42 | nothing touches a database; a declared source must be tracked and inside the tree | refusal on `/`, `~`, `..`; `git ls-files --error-unmatch` where the root is a checkout | holds |
| 4 | `.knw_fmt()` formats a page's computed numbers; `.knw_pct()` and table strings named | comment | holds |
| 5, 134 | issue references exempt only when not followed by `%` | `(?![0-9]\|\s*%)` | holds |
| 6, 138 | `_opening.md` holds no placeholder | refusal | holds |
| 7 | floodplain comment says no code prints hectares | comment | holds |
| 8, 25, 29 | pins: the files read, the register's tables from `checks.csv`'s `tables`, the generator's code, the article | `.knw_report_pins()`, register tables derived | holds |
| 10 | the README refuses a tuned key without exactly one `ALL` row, and another rule or link commit | refusal | holds |
| 14 | INPUT lists the three hashed R files | header | holds |
| 22 | refuses summary, grade record, thresholds of another run or rule, comparison of another rule or link commit; `_checks.csv` not refused | CLAUDE.md narrowed | holds |
| 33 | "the reported checks aside" | no typed count | holds |
| 36 | the near-a-river sentence only for a pick with the allowance | `!is.na(facts$pick$exc_q)` | holds |
| 38 | "one standard error" is generator text, outside the digit claim | narrowed claim | holds |
| 44 | species files become pointers once their key's pages exist; rainbow has none | research/README.md | holds |
| 131, 132 | base-R values and number words are not caught | stated in CLAUDE.md | holds as stated |
| 133 | non-ASCII digits caught | `\p{N}` | holds |
| 139 | declared sources | row 3 | holds |
| 142, 143 | generator and register strings | rows 1, 38 | holds as stated |

Rows 13, 16, 28, 41 (the regenerate test runs where `data/` exists) were accepted in round 2. Every other row of round
3's table already held. Tests: test-tuning-report.R 97, test-checks-register.R 61, test-tune_anchor.R 58, no failures.
