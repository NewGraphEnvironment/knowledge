## Checklist read

- code-check.md "Documentation Staleness" (full text): read.
- Every other heading of code-check.md, code-check-r.md, code-check-shell.md, code-check-python.md and
  code-check-spatial.md: not read (index headings only).

index, diff and changed files read from file

# Review round 7 of #374: the merge of origin/main (2ad7bdc2)

Scope: merge commit 2ad7bdc2 (parents b58e4141, the branch, and e43bbecf, origin/main at v0.13.2 with PRs #434 and #436),
and `git diff 054bfe36 HEAD` outside `planning/active` and `planning/archive`.

## What was checked, and how

1. **Which files took a real merge.** Over every file that differs between the merge base (e0eafede) and 2ad7bdc2,
   outside `planning/active` and `planning/archive`, the merge's blob equals one parent's blob for every file except
   four: `CLAUDE.md`, `NEWS.md`, `data-raw/README.md` and `planning/backlog.md`. These four are exactly the files
   both sides changed since the base (`comm -12` of the two sides' name lists). Every other file is one side's copy,
   unchanged.
2. **NEWS.md (the conflict resolved by hand).** The merged file's lines 1-4 are byte-identical to the branch's lines
   1-4 (`# knowledge (development version)` and the #374 bullet). From line 5 on, the merged file is byte-identical
   to origin/main's whole NEWS.md (`# knowledge 0.13.2` with its #413 bullet, then 0.13.1 and everything older).
   `git diff b58e4141 2ad7bdc2 -- NEWS.md` adds only the 0.13.2 heading and bullet. Neither side lost anything, nothing
   is duplicated, and the development section sits above the newest release.
3. **The three auto-merged files.** `git merge-file` of the base, the branch and main's copy gives 0 conflicts for
   each, and the merge's blob is byte-identical (`cmp`) to that clean three-way result. No hand edits went into them.
4. **Whether main's edits touch this branch's subjects.** Main changed these, all since the base:
   - `CLAUDE.md` above the soul marker: the `research/tuning/` bullet (bull trout pages, #413), and the public-sweep
     paragraph (`data-raw/public_sweep.py`, its `ALLOWED` pairs, #411).
   - `data-raw/README.md`: a new `public_sweep.py` paragraph after `tuning_reports.R`.
   - `planning/backlog.md`: moves 39 and 48 and their sections 58 and 67 ticked done.

   None of them names `fraser`, the key map, `0152`, `0156`, `--from-store`, `store_rebuild_compare.R` or harvest
   naming (grep over main's changed files). The branch's hunks are in other places: CLAUDE.md's opening line, its
   `data/` root bullet (`zotero_key_map.csv`), and its ragnar and EcoCat working notes; data-raw/README.md's
   `store_key_map.R` and `store_rebuild_compare.R` paragraphs near its end; and backlog section 54's **Touches**
   line. These sections don't overlap, so nothing contradicts or duplicates.
5. **Seams.** Main's `research/tuning/` bullet ends at "over four rounds." and the next bullet (`scripts/`) follows,
   two bullets above the branch's `zotero_key_map.csv` text in the `data/` root bullet; both read whole. Main's
   public-sweep paragraph in data-raw/README.md sits between the `tuning_reports.R` paragraph and "Four scripts are
   checks", far from the branch's paragraphs. CLAUDE.md, data-raw/README.md and scripts/README.md no longer carry the
   retired `0152`/`0156` ingest and dedup prose (the branch's rewrite held through the merge); the remaining
   "harvest" mentions are the EcoCat workflows and the `until #374` history the branch wrote.

## Clean

No issues found.

Note (not a finding): `planning/active/task_plan.md:226`, a ticked validation line, names the sweep as "`public_sweep.py`
from the #56 archive". The merge took that file out of the archive and moved it to `data-raw/public_sweep.py` (#411),
which now reads (file, text) `ALLOWED` pairs. Any sweep run from here on, such as the one before the PR, uses
`python3 -I data-raw/public_sweep.py`. The old path would fail loudly, not silently, so this is a record to read with
the move in mind, not a defect. Rule: code-check.md "Documentation Staleness" applies only loosely, since the line
records a step already done.
