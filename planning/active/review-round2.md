# Code check, round 2: branch diff of #466 (move 60; #454, #455)

## Checklist read

- code-check-python.md: in full (no Python in the diff; nothing applies).
- code-check-r.md, by heading: "Regenerated binaries churn git even when nothing changed"; "`$` on a list
  partial-matches, so a longer sibling key answers for a missing one"; "`[[` on a named ATOMIC vector with an absent
  key is an error, not `NULL`"; "Tests that silently do not run"; "`data.frame()` recycles a scalar against a
  zero-length column" (5 read). The rest (about 170) not read: their index lines name tools or shapes the diff does
  not use.
- code-check-shell.md: no heading read (the diff has no shell code).
- code-check-spatial.md: no heading read (the diff has no spatial code).
- code-check.md: the prose of all fourteen H3s under `## Mechanisms`, table rows and evidence blocks skipped; under
  "Rules that stand alone", "Documentation Staleness".

## Findings

- **[severity: bug]** data/literature_evidence.csv:1307 (data row 1306), note — "the westslope cutthroat density
  analysis found only pool area significant (p. 35)". Cope 2007 reports one westslope cutthroat result: "Westslope
  cutthroat trout density was significantly related to pool area (p=0.05; Figure 14)" (p. 35; the executive summary,
  p. ii, says the same). It reports no other westslope cutthroat regression, significant or not: the variable-by-variable
  lists of p-values (gradient, width, pool area, LWD, pool frequency) on pp. 31-32 are for bull trout fry and
  juveniles, and the section on westslope cutthroat (3.4.1.2) says the analysis "was limited by the low abundance of
  cutthroat trout in the catch". "Only" says other variables were tested for westslope cutthroat and failed, and the
  note uses that to argue that "ideal habitat" was not borne out by the data, so a reader takes it that slope was
  tested against westslope cutthroat density and found to have no effect. The source does not support that. This row
  was added on the branch; round 1 checked "pool area significant" but not the quantifier. Write what p. 35 says (the
  one relation it reports, pool area, p = 0.05, with density estimates at only 8 of the 13 sites) and drop "only".
  - **Rule:** code-check.md "A proxy is not the property" (the paragraph that says a verbatim-quote gate certifies
    the words, not the meaning of the row built around them)

- **[severity: bug]** NEWS.md:3 — "Two evidence rows (1305, 1306) quote Cope 2007's upper Kootenay summary: gentle
  reaches of 0 to 2 % the commonest stream type where young westslope cutthroat and bull trout rear, and 2 to 4 %
  reaches judged ideal for their juveniles." Round 1 found this claim overstated in the article and in row 1305's
  `kind`: the source says the C reaches "appear to be the dominant stream type" (p. ii, p. 43), the author's
  judgement, just as it says of the B3 reaches. The fix reworded the article ("judged gentle reaches ... to be the
  commonest stream type ..., and moderately steep reaches ... ideal") and recoded row 1305 `expert`. The NEWS bullet,
  which round 1's fix changed only for the "bar those only reported" clause, still puts "judged" on the 2 to 4 %
  clause alone. Set beside "judged" in the second clause, the first reads as something the program found. This is a
  copy of a fact a previous round fixed that was left stale. Word both clauses as judgements, as the article now does.
  - **Rule:** code-check.md "Written data outlives the fix" ("When a derived value changes, enumerate every artifact
    quoting it")

- **[severity: fragile]** data/literature_evidence.csv:1306 (data row 1305), note — "The sites were chosen for bull
  trout fry, and westslope cutthroat were incidental captures with no density estimate at 5 of the 13 (p. 35)." Page
  35 holds the site selection and the 5 of 13 ("38% (n=5)"). "Incidental captures" is on p. i ("Westslope cutthroat
  trout were not the target species, but represent incidental captures"), not p. 35, so a reader who checks the page
  cited for the sentence does not find it there. CLAUDE.md's drafting section says each statement in a note gets its
  own page. Either give the clause its page (p. i) or keep to what p. 35 says (low catch "primarily due to site
  selection for bull trout fry"). Round 1 changed the start of this note, not this sentence.
  - **Rule:** none

## Checked and found sound (not findings)

- Round 1's three fixes: row 1305 is now `expert` and its note says why; CLAUDE.md lines 75-77 and 107,
  `data-raw/vignette_method.R`'s INPUT and OUTPUT headers, and NEWS's "bar those only reported" all match the code:
  `.knw_report_outcomes()` keeps `e[!e$reported, ]`. In the bundle as rebuilt, every tuned key carries 9 checks, without
  `seeds_exact` and `boot_exact`, which are the register's two `reported` rows. The resume block holds no home path. No
  other `/Users/` or `~/` path appears anywhere in the diff.
- The article's six `fdis_inside` halves, read from `inst/vignette-data/method.rds`: BT rear inside 0.2143 > 0.1690,
  outside 0.0796 > 0.0626; GR rear 0.1474 < 0.1540, 0.0379 < 0.0467; WCT rear 0.3077 < 0.3152, 0.1984 < 0.2413. The
  value and limit are `n_detect / n` for the tuned structure and for `default` on `rearing` and
  `accessible_not_rearing` segments (`checks.csv` row 10), so "catch rate inside/outside the tuned habitat than
  `link`'s" is what they measure. All three sentences agree with these values and with their `stopifnot()` lines.
  `ck()` stops loudly on a missing check or a missing half (`[[` on a named atomic), and `t7$checks` matches the
  `checks` column exactly, even though `checks_away` and `checks_not_run` exist beside it.
- The WCT life-history sentence against p. 43: both statements are on that page ("appear to be ideal habitat ... B3,
  two to four percent"; C3/C4 "zero to two percent ... appear to be the dominant stream type for spawning, incubation
  and rearing ... fry and juveniles"), and the program's title is "Juvenile Bull Trout and Fish Habitat Monitoring
  Program". "Much steeper": WCT's tuned limit is 0.25 against the program's highest 4 %, and the guard
  (>= 0.08) covers it.
- Row 1305's and 1306's other note sentences: "eleven of the 13" (p. ii); ten C reaches and one F4 to C4 (p. 39); C
  channels "less than 2%" (p. 39); two B stream types (p. 39); B3 in digits on p. iii; the gradients are the Rosgen
  classes (Table 15's measured slopes at the two B3 sites are 1.79 and 0.77 %, so "not measured site gradients" holds).
  `bound` (`range`, `optimum`) and `parameter` follow the vocabulary (`parameter` is the parameter a row "bears on",
  `R/literature.R`, as Bustard's `dist` range row 190 uses it).
- Bibliographies: the Cope entry matches the report's own citation line (p. iii: prepared for the Ministry of
  Environment, Cranbrook; Westslope Fisheries Ltd.); every `link` entry is 0.78.1, the bundle's `link_version`; the
  FDIS url is the public `fdis/` prefix.
- Other copies of the facts the branch changed: `R/tuning_report.R`'s header comment and `data-raw/vignette_method.R`'s
  comment at the `outcomes` call still hold, and no research page or block carries the old "not both higher inside"
  wording. `PGSERVICE=fresh_local` in `task_plan.md` is a local service name, already in five earlier archives.

index, diff and changed files read from file
