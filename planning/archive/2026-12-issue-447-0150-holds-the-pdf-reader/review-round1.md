# Code check, round 1 (#447)

## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of every H3 under `## Mechanisms` (table rows skipped); "A preview flag is only safe if it
  previews", "Documentation Staleness", "An assertion that matches an interpolated value cannot see the claim around
  it", "A pluralisation marker takes the quantity of whatever was substituted last". The other headings not read.
- code-check-r.md: 13 headings read (`strsplit()` trailing field; `normalizePath()`; `expect_message()` first
  condition; `expect_message()` return value; tests under `R CMD check`; `skip_if_not()` scope; tests that silently do
  not run; `paste()` zero-length; `nzchar(NA)`; `vapply(USE.NAMES = FALSE)`; `function(...)` mock; uncaught error under
  `error`; cross-function normalization). 123 not read.
- code-check-shell.md: 4 headings read (validated with one grammar and consumed with another; env/PATH in the shell that
  runs; Quoting; Paths). 73 not read.
- code-check-spatial.md: none read (no spatial code in the diff). 101 not read.
- index, diff and changed files read from file (the code files whole; the documents at the changed passages).

## Findings

Probed with uv 0.12.5 (`uv pip compile --offline`, and `uv tool run --offline` for the tilde case) and with the helper
run from a copy. `tests/testthat/test-pdf_reader.R` passes as committed (0 failed, 0 errors, 0 skipped).

- **[severity: fragile]** R/pdf_reader.R:14-20 — the check for a caller's value reads it by different rules from uv, so
  values uv cannot open pass the guard.
  - uv splits `UV_CONSTRAINT` on a space only, not on whitespace. A tab- or newline-separated value of two existing
    files gets "the caller's: 0150 adds nothing to it", with no stop and no "not held". uv fails on it with
    `File not found`, naming the whole joined string as one file.
  - `file.exists()` and `readLines()` expand a leading `~`; uv does not. `UV_CONSTRAINT='~/c.txt'` (quoted in the shell,
    or a line in a `.Renviron`, which does not expand `~`) passes the helper the same way, and uv fails with
    ``File not found: `~/c.txt` ``.
  - Why it matters: this is the case the helper exists to stop. The conversion fails in every worker, cred reads with
    `pdftools` and builds, and the output says nothing wrong.
  - The comment at line 8 ("uv splits the variable on whitespace") is false. So, for these values, is "It stops where a
    file the variable names is not there" (scripts/README.md, NEWS.md). The error text ("uv splits the value on
    spaces") is the correct one.
  - A fix would split on `" +"` and stop on an entry that starts with `~`, so what R tests is what uv opens.
  - **Rule:** code-check.md "A guard that fails toward pass" ; code-check.md "A proxy is not the property"

- **[severity: fragile]** R/pdf_reader.R:15,24-25 — every `scheme://` entry is dropped from both checks, `file://`
  included, although uv reads a `file://` constraint as a local file.
  - `UV_CONSTRAINT=file:///.../c.txt` holding `markitdown==0.1.5` is applied by uv (probed: a conflicting pin in a
    `file://` file makes resolution fail), yet the output says "no file of it here names markitdown, so the PDF reader
    is not held". That is false. The same conclusion is printed for an `https://` entry whose content was never read.
  - A `file://` entry naming a missing file is not stopped: uv fails with `File not found`, so the workers fail and cred
    falls back, against the "stops where a file the variable names is not there" claim.
  - The `https` wording is pinned by the test (tests/testthat/test-pdf_reader.R:33-39). For URLs the output could say
    the entry was not read, rather than that the reader is not held; a `file://` entry could be checked as its path.
  - **Rule:** code-check.md "A guard that fails toward pass" ; code-check.md "A guard's scope, escape hatches, and remedies"
