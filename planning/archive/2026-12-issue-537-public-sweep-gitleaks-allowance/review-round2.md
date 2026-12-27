## Checklist read

- `code-check-python.md`: in full.
- `code-check.md`: the prose of all 14 H3 under `## Mechanisms` (table rows skipped), "Do not edit files a long test run is reading", "Documentation Staleness", and the six H3 under `## Security`. The other 17 of 39 H3 not read.
- `code-check-shell.md`: "Quoting", "`gh` CLI", "`grep -c` prints the count AND exits 1 when it is zero". The other 75 H3 not read (the diff's only code is Python; the shell in it is planning text).
- `code-check-r.md`: none of its 139 H3 read (no R in the diff).
- `code-check-spatial.md`: none of its 103 H3 read (no spatial code in the diff).

Index, diff and changed files read from file.

## Clean

No issues found.

What was checked, on `3cb151af`:

- `tree` and `commits` modes both exit 0 on the checkout.
- In a local clone under the scratch folder, `tree` exits 0 untouched. Ten planted cases, each from the untouched scanner config, exit 1 and report the one planted line: a made-up reference on a new line, after a space on an allowed line, spliced into the allowed run, appended to it with no space, prefixed to it, after it behind a comma or a quote; the matched scheme alone; and the class's other two spellings.
- The three lines of `.gitleaks.toml` (28, 46, 64) hold the allowed run, as the code comment says.
- Planning notes: the config's md5, the two template copies (byte-identical, three lines each, read from GitHub), no test or workflow running the sweep, and the previous backlog pass not having found the template all hold. The issue body matches what the notes quote of it.
- Private text in the added lines: none found among home paths, host names, private repository names and IP addresses.
