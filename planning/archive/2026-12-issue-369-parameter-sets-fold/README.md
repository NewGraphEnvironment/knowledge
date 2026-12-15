## Outcome

`research/parameter_sets.md` went from 5,125 to 2,992 prose words under the research-file check's 3,000 and now reads as one statement of rearing and spawning together: a short answer, the sets, the readings, what came back, spawning, the caveats and a specification table. The three pre-registered rule blocks (`### The verdict rule`, `### The spawning readings`, `### The spawning verdict rule`) are spliced unchanged from their first commits (`6464baa6`, `43cec8f2`), so the two scoring scripts' guards still pass; no value was re-measured. What was learned: a fold under a word limit loses limiting qualifiers first. Six code-check rounds each found a branch, population, source, base or direction a sentence had lost or whose referent a fix had changed, several inside the previous round's fix, and none found a wrong number. What made room was moving figures and file lists into tables, never a caveat that limits a claim into one.

## Measurement

5,125 to 2,992 prose words (`research_check.sh`, limit 3,000), from the 1,728 frozen words plus 1,264 for everything else, against 3,397 before. Frozen blocks identical by the scripts' own `rule_block()` and `block()` run on the first commits and on the new file; one flipped byte in each is detected. A numeric-token diff of old and new found no number absent from the old file but the two the psf own-groups table adds from `ch_rear_run.csv` and shares and scores computed from the tracked tables. A token diff cannot see a number in the wrong sentence: the first rewrite stated the agree table's 8.4 % and 12.9 % as shares of visits when they are the chinook rate in the visits the pick puts in and the set leaves out.

## Evidence

`planning/archive/2026-12-issue-369-parameter-sets-fold/review-round*.md` and `review-verdict.md` (six rounds, ended by enumeration); the quantifier table in `findings.md`.

Closed by: the pull request for branch 369-research-parameter-sets-md-fold-into-one
