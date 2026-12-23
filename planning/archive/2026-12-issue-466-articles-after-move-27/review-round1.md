# Code check, round 1: branch diff of #466 (move 60; #454, #455)

## Checklist read

- code-check-python.md: in full (no Python in the diff; nothing applies).
- code-check-r.md, by heading: "Tests that silently do not run"; "Regenerated binaries churn git even when nothing
  changed"; "`$` on a list partial-matches, so a longer sibling key answers for a missing one"; "`identical()` on two
  reader results tests the reader, not the file"; "`[[` on a named ATOMIC vector with an absent key is an error, not
  `NULL`"; "`data.frame()` recycles a scalar against a zero-length column" (6 read). The rest (about 170) not read:
  their index lines name tools or shapes the diff does not use.
- code-check-shell.md: no heading read (the diff has no shell code).
- code-check-spatial.md: no heading read (the diff has no spatial code).
- code-check.md: the prose of all fourteen H3s under `## Mechanisms`, table rows and evidence blocks skipped; under
  "Rules that stand alone", "Documentation Staleness" (index line).

## Findings

- **[severity: bug]** data/literature_evidence.csv:1306 (data row 1305), with vignettes/tuning-outcomes.Rmd:267 —
  row 1305 is coded `kind = dist` ("a statistic of where fish were found", `R/literature.R`'s vocabulary), but its own
  note says the 0 to 2 % "is the C stream type's gradient class ..., not measured site gradients", that the sites were
  chosen for bull trout fry, and that westslope cutthroat had no density estimate at 5 of the 13 sites. The statement
  is the author's generalisation ("appear to be the dominant stream type", p. ii; the same words on p. 43), worded
  exactly as the B3 statement beside it on p. 43 and p. iii ("appear to be ideal habitat"), which row 1306 codes
  `expert`. CLAUDE.md's drafting rules say statements from one page are coded alike unless the note says why, and
  neither note says why. The 0 to 2 % is a share of a site sample chosen for another species, not where westslope
  cutthroat were found, so a reader filtering `dist` rows takes a class description as a distribution. The article
  carries the same overstatement: "a monitoring program for young bull trout found that gentle reaches of 0 to 2 %
  slope were the commonest stream type where westslope cutthroat trout and bull trout rear" turns the source's
  "appear to be" (p. 43, the page cited) into a finding, while the next clause correctly says "judged". Either code
  row 1305 as the 1306 sibling is coded (or say in its note why it differs) and word the article sentence as the
  author's judgement ("judged ... to be the dominant stream type"), or show that the source measured where the fish
  were.
  - **Rule:** code-check.md "A proxy is not the property"

- **[severity: bug]** CLAUDE.md:75-76 — two claims about `method.rds`'s `outcomes` are false after this branch. (1)
  "every check's value, limit and direction": `.knw_report_outcomes()` keeps only checks that are not `reported`
  (`e[!e$reported, ...]`, as its own header comment says), so 9 of the register's 11 checks are carried; `seeds_exact`
  and `boot_exact` have values and limits in `.knw_checks_eval()` and are left out (read from the rebuilt bundle:
  every tuned key's `checks` frame holds 9 rows, without those two). (2) The clause left unedited on line 75, "an edit
  to it does not stale `method.rds`, but a changed verdict does", no longer holds: the bundle now carries every
  non-reported check's value and limit, and `test-vignette-data.R:199` holds `outcomes` `identical()` to a fresh helper
  run, so an edit to `checks.csv` that moves any value or limit (or adds, removes or reorders a non-reported check)
  stales `method.rds` with the verdict unchanged. A reader editing the register is told no rebuild is needed and meets
  a failing test. NEWS.md:3 ("carries each tuned key's checks with their values, limits and directions") reads the
  same way as (1), less plainly.
  - **Rule:** code-check.md "Documentation Staleness"

- **[severity: security]** planning/active/progress.md:13, :17 — the parked resume block carries a home-directory
  path of the class `data-raw/public_sweep.py` holds `planning/active/` to (`local_path`; the comment there says "no
  planning file may carry" it), and CLAUDE.md says `planning/` carries no home paths from 2026-10-16. The repo is
  public; a tree sweep of this branch reports both lines. Rewrite them repo-relative (or drop the block) before the
  push; `/planning-archive` moves the file under the sweep's exempt prefix, but the CLAUDE.md rule covers the archive
  too, and the most recent archives (2026-12) carry no such path.
  - **Rule:** none

## Checked and found sound (not findings)

- Row 1305's and 1306's notes against the PDF text: "eleven of the 13" (p. ii), "ten C reaches and one evolving from
  F4 to C4" (p. 39), C channels "less than 2%" (p. 39), "no density estimate at 5 of the 13" (p. 35, "38% (n=5)"),
  "fry and juveniles" (p. 43), the B3 statement in digits on p. iii, "Two of the 13 ... B stream types" (p. 39),
  pool area significant (p. 35). `bound = optimum` for "ideal habitat" and `range` for the C reaches follow the
  conventions; `scale = reach` and the region hold.
- `fdis_inside` (checks.csv): `value` is the tuned structure's catch rate on `rearing` and `accessible_not_rearing`
  segments, `limit` is `default`'s. Rebuilt bundle: BT rear 0.214 > 0.169 inside, 0.080 > 0.063 outside; GR rear
  0.147 < 0.154, 0.038 < 0.047; WCT rear 0.308 < 0.315, 0.198 < 0.241. All three rewritten sentences match, and each
  is guarded on both halves. `ck()` stops loudly on a missing check, an NA value (unnamed, so `[["inside"]]` errors)
  or a missing half.
- WCT's tuned slope limit is 0.25; the "much steeper" guard (>= 0.08) holds and covers the claim.
- Bibliographies: every article's `link` entry is 0.78.1, matching the bundle's `link_version`; the FDIS url is the
  public `fdis/` prefix; the Cope entry is the report's own record.
- The helper and its test, as in the three helper rounds.

index, diff and changed files read from file
