# Code check, round 2 (#447)

## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of every H3 under `## Mechanisms` (table rows skipped); "A preview flag is only safe if it
  previews", "Documentation Staleness", "An assertion that matches an interpolated value cannot see the claim around
  it", "A pluralisation marker takes the quantity of whatever was substituted last". The other headings not read.
- code-check-r.md: 11 headings read (`nzchar(NA)`; `strsplit()` trailing field; tests under `R CMD check`;
  `expect_message()` first condition; `expect_message()` return value; `tempfile()` path in an error; `URLencode()` and
  its `URLdecode()` mirror; `normalizePath()`; cross-function normalization; `package_version()`; `vapply(USE.NAMES =
  FALSE)`). The rest not read.
- code-check-shell.md: 4 headings read (validated with one grammar and consumed with another; env/PATH in the shell that
  runs; Quoting; Paths). The rest not read.
- code-check-spatial.md: none read (no spatial code in the diff).
- index, diff and changed files read from file (the code files whole; the documents at the changed passages).

Run: `tests/testthat/` filtered to `pdf_reader|env_flag|run_ledger|zot_check` from source with `NOT_CRAN=true`: 0 failed,
0 errors, 0 skipped. uv 0.12.5 probes made in a scratch directory; the worktree was not changed.

## Findings

- **[severity: fragile]** R/pdf_reader.R:19-21 (the caller-value check that round 1 changed) — two `file://` forms that
  uv cannot open still pass the guard. Both need a malformed or unusual value, so the likelihood is low.
  - `UV_CONSTRAINT=file://c.txt` (a relative path after `file://`): the helper strips the scheme, finds `c.txt` from the
    working directory and prints only "the caller's: 0150 adds nothing to it". uv refuses it with `invalid file URL`
    (probed with `uv tool run`).
  - `UV_CONSTRAINT=file:///dir/h#x.txt`, where that file exists: the helper passes it the same way. uv reads `#x.txt`
    as a URL fragment and fails with ``File not found: `h` `` (probed).
  - In both, every worker's conversion fails and cred reads with another reader, which is the case the helper stops on.
    It also makes these untrue for those values: the comment at lines 9-12 ("Both stop on an entry uv could not open",
    "a lower-case file:// a local file"), and "it stops ... where `uv` could not open an entry of it as written" in
    NEWS.md and scripts/README.md.
  - A fix: accept a `file://` entry only where what follows the scheme (and `localhost`) starts with `/`, and stop on one
    holding `#`. That also removes the opposite case, where `file:///dir/c.txt#frag` is stopped although uv resolves it.
  - **Rule:** code-check.md "A guard that fails toward pass"

Nothing else found. One machine label sits in planning/active/findings.md:40; CLAUDE.md lets `planning/` name hosts and
the public sweep does not scan `planning/active/` for them, so it is noted here and not raised as a finding.
