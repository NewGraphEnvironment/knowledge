# Review round 6: the merge of `origin/main` (3209ccff)

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all 14 headings under "Mechanisms" (tables skipped), and "Documentation Staleness" and
  "Secrets in Committed Files". The other 23 headings were not read.
- `code-check-shell.md`: "`git diff a..b` compares TIPS; a change on `a` shows up as the branch's" and "A failed `git
  fetch` leaves the comparison you make next reading stale refs". The other 77 were not read: the resolution holds no shell.
- `code-check-r.md`: none of its 142 sections read. The resolution holds no R; its headings were searched for git, merge and NEWS.
- `code-check-spatial.md`: none of its 103 sections read. The resolution holds no spatial code.

index, diff and changed files read from file

## Findings

- **[severity: fragile]** research/review_grades.md:133-134 — "For coho and steelhead the records on large rivers are
  being read in #549" is out of date in the merged tree, which also holds #549's result, `research/large_rivers.md`. A
  reader deciding what the lines on a large river mean is told the answer is pending and gets no link to it, and the
  0.23.6 NEWS bullet sends readers to this page for that question. The merge causes it: the sentence is the base's and was true there, and the file
  that answers it is the branch's. Git had no conflict to show, because only the base changed this page. The conflict
  resolution in NEWS.md is not at fault. Point the sentence at `large_rivers.md`.
  - **Rule:** code-check.md "Documentation Staleness"

## What was checked and held

- **NEWS.md.** Its non-blank lines are exactly the two parents' together, none lost, repeated or altered, so each new
  bullet is byte-identical to its parent's. Against the first parent the only change is the 0.23.6 section, and against
  the second only the development section. The merge base's text follows unchanged. All 118 headings are set off by
  blank lines, in the order development, 0.23.6, 0.23.5.
- **Conflict markers.** None in any tracked file.
- **Version.** `DESCRIPTION` and both places in `CITATION.cff` read 0.23.6, the top released heading.
- **Files git merged itself.** Both sides changed `CLAUDE.md`, `NEWS.md` and `research/chinook_stream_size.md`. The last
  two hold both sides' hunks, and `CLAUDE.md` differs from the base by the branch's three lines alone. Every other file
  equals the parent that changed it.
- **Which link version opened the limits.** `large_rivers.md` and the development bullet say 0.120.0. The base cites
  link commit `5c875557` and link#690: that commit is first contained in link's tag v0.120.0, whose NEWS says the same.
- **Which rules link draws in full.** `CLAUDE.md`, `review_grades.md`, the comment in `scripts/0326-review-grade.R` and
  the 0.23.6 bullet agree: the rearing of bull trout, chinook, coho and steelhead.
- **Limits and rivers.** 100, 40 and 60 m³/s throughout. The added km (Bulkley for all three species, Morice for coho and
  steelhead only) fit the flows `large_rivers.md` gives for the two rivers.
- **Private text.** The resolution's lines and the commit message were read for hosts, home paths, credentials, clients
  and links to private repositories: none.

The test suite was not run here.
