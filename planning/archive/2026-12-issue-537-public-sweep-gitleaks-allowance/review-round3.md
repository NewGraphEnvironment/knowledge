## Checklist read

- code-check-python.md: in full.
- code-check.md: the intro and prose of all 14 H3s under Mechanisms (table rows skipped), "A preview flag is only safe if it previews", "Documentation Staleness", "An assertion that matches an interpolated value cannot see the claim around it", and the six Security H3s; 16 H3s not read.
- code-check-shell.md: "A verification command can be shadowed by a shell function or alias", "`grep -c` prints the count AND exits 1 when it is zero", "BSD vs GNU sed/grep portability (macOS hits this constantly)"; 75 not read.
- code-check-r.md: none of 139 headings (the diff has no R).
- code-check-spatial.md: none of 103 headings (the diff has no spatial code).
- index, diff and changed files read from file.

## Clean

No issues found.

Checked, on the committed tree:

- The `tree` and `commits` modes of the sweep both exit 0 with no hits.
- The new allowance matches exactly one run on each of the three scanner lines. A made-up reference on a new line, after a space or a comma on an allowed line, quoted ahead of the pattern, glued to either end of the run or spliced inside it is still reported, as is the matched scheme alone.
- The entry is a (file, text) pair held in a set, so it matches by equality, not by substring; the two adjacent raw strings join into one element.
- No test or workflow file reads the sweep.
- The planning files were read for private text (home paths, host names, private repository names, client or project identifiers): none found.
