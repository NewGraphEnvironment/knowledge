# Code-check round 4, branch 405 (#402, #403), against fd3ece4f

## Checklist read

- code-check-python.md: in full (no Python in the diff).
- code-check.md: the prose of every H3 under `## Mechanisms` (`|` rows and evidence blocks skipped); of the rest, the
  index only.
- code-check-r.md, code-check-shell.md, code-check-spatial.md: the index only. Round 4's new commit (0bdbc6c0) changes
  prose and roxygen only, and the code paths it describes were read in R/fiss_nfc.R, scripts/0220 and scripts/0250
  directly, without a tool-specific trap the earlier rounds had not already read.

Probes were read-only: `data/fiss_seen_rows.csv`, `scripts/logs/fdis/20261215_fiss_seen_candidates.csv`, and
`data/nfc.gpkg` at HEAD and at fd3ece4f (a copy of the base file read in the scratchpad). No database, no worktree
needed, no file in the checkout changed bar this one.

## Round 3's rewording, checked against the code and tables

| Sentence (where) | Verdict |
|---|---|
| A seen-only site reads `nfc_source` "submitted" where a no-fish entry was also made, else "seen" (CLAUDE.md:507-509, R/fiss_nfc.R roxygen, man, scripts/README.md:496 and :543, 0220 and 0225 headers, research, NEWS) | Holds: `case_when` at R/fiss_nfc.R:162-165 puts `any_no_fish` first, then `fish_seen` |
| `data/nfc.gpkg` gains 18 sites, every one with `fish_seen` (NEWS, research) | Holds: 660 to 678, none lost; the 18 new are 12 "seen" and 6 "submitted", all `fish_seen` TRUE; 20 `fish_seen` sites in all (12 seen, 8 submitted) |
| "98 rows, from the 104 a word search finds" (NEWS); "a wide word search finds 104 rows ... the 98 not recorded by an observation method" (research) | Holds: the candidates log has 104 rows, 6 `observation_method` TRUE; the list's 98 keys equal the 98 others exactly |
| "Step 2 rows a word search over the comments finds, bar those recorded by an observation method" (CLAUDE.md:136) | Holds |
| "(52 of them name no fish seen)" (research/fdis_export.md:333) | Does not hold: finding 1 |
| "the rows a word search over the comments finds, each with its reading" (scripts/README.md:494) | Does not hold: finding 2 |

## Findings

- **[severity: bug]** research/fdis_export.md:333 — "(52 of them name no fish seen)". The 52 is right as a count of
  lines reading 0 in the total and nothing beyond, but 10 of those 52 comments do name fish seen: four with no number,
  left uncounted by the next clause of the same sentence (42639:25 "Abundant juvenille salmonids observed", 52789:2
  "Unidentified fish visually observed", 52804:72 "sculpins, rainbow trout and salmonids visually observed", 62266:15
  "Schools of CBC ... observed in R3"), and six whose fish are counted on another row (49110:3 "other three were visual
  observation", read by the site's VO row; 52772:1, :38, two at :39 and :42, comments copied from a sibling row and
  counted there). So 42 name no fish seen, and the sentence contradicts the clause after it ("a fish a comment names
  with no number is left uncounted"), which these four lines are the instances of. Round 3's prescribed wording was
  "read no fish seen" (counted none); the rewording turned it into a claim about what the comments say. Fix: "52 of
  them count no fish seen".
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" (a reviewer's prescribed wording is an
    unexecuted claim; a compression that gains a claim)

- **[severity: fragile]** scripts/README.md:494-495 — `data/fiss_seen_rows.csv` is described as "the rows a word search
  over the comments finds, each with its reading". The search finds 104 rows and the list holds 98: the 6 recorded by
  an observation method are left out by design (they are read by method, and `.knw_fiss_seen()` refuses a list line on
  an observation row). This is round 3's second finding surviving in the one copy not reworded to match CLAUDE.md:136
  and research ("bar those recorded by an observation method"). A reader adding a new workbook's candidates from this
  description would list the observation rows, which 0220 and 0250 then refuse. Fix: add "bar those recorded by an
  observation method".
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies" (every copy of a changed fact)

- **[severity: fragile]** CLAUDE.md:505-507 (the sentence at :506) — "A fish seen and not caught is no catch ...: a Step 2 total a comment
  says was seen, a row or Step 3 fish recorded by an observation method ..., and fish a comment names beyond its row.
  They are read from `data/fiss_seen_rows.csv`, row by row". Of the three, only the first and third are read from the
  list; observation-method rows and Step 3 fish are read by their method (`.knw_fiss_observation()`), and the list
  holds none of them (the reader refuses a list line on an observation row). An agent following this sentence would
  look for, or add, observation rows in the list. Fix: "The comments are read from `data/fiss_seen_rows.csv` ...;
  observation rows by their method".
  - **Rule:** code-check.md "A proxy is not the property" (a sentence stated by a set's best-known member rather than
    the code's definition)

No code defect found. The commit since round 3 changes prose and roxygen only; the 0220 stamp now lags it, accepted.

index, diff and changed files read from file
