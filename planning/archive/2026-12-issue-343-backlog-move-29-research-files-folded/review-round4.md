# Code-check round 4: #343, round 3's fix commit (b342279c)

## Checklist read

- `index` (headings and first sentences of the six convention files) read in full.
- `code-check.md`: the prose of every H3 under `## Mechanisms` (14 sections, `|` rows skipped). The ones this round
  applies are "A guard's scope, escape hatches, and remedies" (compression both ways; a sentence that gained or lost a
  qualifier) and "One fact derived twice" (one label carrying two populations).
- The commit's diff (`diff_round3fix`, and `git show HEAD -- research`), `planning/active/review-round3.md`, the three
  files at HEAD and at 054036c4.
- Sources: `scripts/logs/habitat/20261030_site_gradient_check.txt` (length, order, population and flip tables),
  `scripts/logs/habitat/20261019_compare.txt` (each key's tuned rule), `data/thresholds.csv` (published rules,
  `n_visits`), `git log` of `data/compare/floodplain.csv`, of the compare log and of `research/bayesian_alignment.md`,
  `scripts/logs/fdis/20261204_fdis_load-place-false.log`, `scripts/logs/fdis/20261204_fdis_age_codes.txt` (ages 9-25
  fish rows summed: 267), the pre-fold sections each hunk came from.
- `research_check.sh` on the three files: all OK (fdis_export.md 2,974 words, habitat_thresholds_tuned.md 2,475,
  bayesian_alignment.md 2,888).

Index, diff and changed files read from file.

## Per-hunk verdicts

| hunk | source checked | verdict |
|---|---|---|
| bayesian_alignment.md:55 "about one parameter per group, about alike for every rule (derived here)" | pre-fold 82-84 ("about the same for every rule") | holds: the approximation is restored; BDA3 p. 174 stays cited in the sentence before |
| bayesian_alignment.md:346-347 "over three rounds on 2026-11-12" | pre-fold 458 "(2026-11-12)"; `git log`: meaning audit rounds 1-3 at 2026-11-12 00:08-00:26 -0700; 11-13/14 commits are #204 | holds |
| fdis_export.md:14-15 "with fish measured one by one" (trim) | pre-fold; line 17 still names size and maturity; line 52's table lists weight, maturity | holds: no later sentence depends on the dropped words; "one by one" claims individual records, not that every fish was measured |
| fdis_export.md:40 `v3` sentence removed (trim) | header line 11 keeps "v3 built, not yet uploaded"; no other `v3` in the file | holds: no sentence left that names v3 without its status |
| fdis_export.md:65 "885 … because none of their site visits has a `visits.csv` row" | 20261204 load log line 7 ("catch rows on a site visit with no visits.csv row … 885"); pre-fold 64-67 | holds |
| fdis_export.md:81 "(226 of 267 measured fish)" | age_codes log: fish_rows for codes 9-25 (incl. 9+, 11+, 13+, 14+) sum to 267; counts.csv adds 14 counted fish at 14 | holds |
| fdis_export.md:150 "3 maturity-coded fish and 1 species measured only there" | pre-fold 172-174 "1 species measured only on a dropped copy" | **wrong (ambiguous)**: see finding |
| fdis_export.md:269-271 "and on orders 5 and 6 (0.50 and 0.47)" | gradient log, stream order table: segment spearman 0.495, 0.466; length (0,10] 0.530 | holds (0.495 printed at three digits rounds to 0.50 by the same half-up reading that makes order 4's 0.695 the "0.70" of the best range) |
| fdis_export.md:272-276 "scored visits with a measured gradient"; "of the 5,660 measured among 11,805 BT visits …" | gradient log population table (CH 4,858 / 2,453; BT_spawn 11,805 / 5,660; BT_rear 4,427; WCT 461) and flip table (6.4, 0.8, 0.7, 25.8, 11.7, 8.5) | holds |
| fdis_export.md:286 Specification: "each rearing key's population held to its tracked `n_visits`" removed (trim) | log's population heading states it; thresholds.csv `n_visits` equal the log's for every rearing key | holds: "scored visits" in the bullet still stands (the log is cited in the header); nothing else in the file restated the clause |
| habitat_thresholds_tuned.md:232-233 "on that day's picks, of which BT rearing's and chinook's are the published rules, read on an earlier build" | 20261019_compare.txt (BT_rear `mad>=0.35\|g<=0.1049\|none`, CH_rear `mad>=0.75\|g<=0.09\|Q3@D1000`; every other key differs from `data/thresholds.csv`: BT spawn, CO, GR, ST, WCT); compare log's link run 20261017 against the published minimal build; floodplain.csv last content change 4534f404 (#65, 2026-10-19), then #145's RB removal; only CH rearing was compared for chinook | holds |

## Findings

- **[low]** research/fdis_export.md:150 — "One copy gives up 78 measured fish rows (…), 3 maturity-coded fish and 1
  species measured only there". Round 3's fix restored the scope of "1 species" but as "there", whose only antecedent
  in the sentence is "One copy", the copy doing the giving up; read that way the species is measured only on the copy
  that loses it, the opposite of the source ("1 species measured only on a dropped copy", pre-fold 173-174). The same
  qualifier class rounds 1-3 kept restoring (where a value sits), now carried by a pronoun. Fix: "1 species measured
  only on a dropped copy" (+3 words, 2,977 of 3,000). (Inside round 3's fix: yes.)
  **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" (compression runs both ways: a qualifier
  replaced by a reference that no longer names it)

No other hunk is wrong. No private fact in the diff (no host, home path, client or private-repo name; the gradient
log's own first line carries a home-relative evidence path, which is a tracked `scripts/logs/` file outside this
commit and not quoted by the research text).
