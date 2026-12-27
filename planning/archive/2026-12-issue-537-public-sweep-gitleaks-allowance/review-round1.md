# Code review, round 1, for #537

## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all 14 headings under Mechanisms (table rows skipped); "Do not edit files a long test
  run is reading"; "Documentation Staleness"; the six headings under Security. 17 headings not read.
- `code-check-shell.md`: "`gh` CLI"; "`grep -c` prints the count AND exits 1 when it is zero"; "A list read page by page
  repeats an item when the list grows between pages"; "Quoting". 74 headings not read.
- `code-check-r.md`: none (no R in the diff). 139 headings not read.
- `code-check-spatial.md`: none (no spatial code in the diff). 103 headings not read.

index, diff and changed files read from file.

## Clean

No issues found.

What was run, on the branch at `3cb151af`:

- `tree` and `commits` both exit 0 with no hits.
- The allowance matches only the one delimited run it spells. In a scratch clone, starting each time from the untouched
  `.gitleaks.toml`, the untouched file exited 0 and each of these reported the planted line and exited 1: a made-up
  secret reference on a new line; appended to an allowed line with a space, without one, and before a comma; spliced
  into the run before its end; put in front of the run, joined and space separated; the matched scheme alone on a line;
  the manager's read command appended to an allowed line; a reference joined to the run's tail on a new line.
- `allowed()` compares the whole run or the whole matched text for equality, so no pattern's match can pass by being
  part of the allowed string.
- The planning files were searched with the script's own patterns (home paths, host names, private repository names and
  its other classes): nothing found.
