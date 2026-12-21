# Code check, round 3 (#447)

## Checklist read

- code-check-python.md: in full.
- code-check.md: the prose of every H3 under `## Mechanisms` (table rows skipped); "A preview flag is only safe if it
  previews", "Documentation Staleness", "An assertion that matches an interpolated value cannot see the claim around
  it", "A pluralisation marker takes the quantity of whatever was substituted last". 21 of 39 H3 headings not read.
- code-check-r.md: 12 headings read (`strsplit()` trailing field; `normalizePath()`; `expect_message()` first
  condition; `expect_message()` return value; `nzchar(NA)`; tests under `R CMD check`; `skip_if_not()` scope; tests
  that silently do not run; long non-ASCII text; `Rscript -e` and `--args`; `load_all()` and `data/`; a library call
  that dispatches on a global option). 124 of 136 not read.
- code-check-shell.md: 5 headings read (validated with one grammar and consumed with another; env/PATH in the shell
  that runs; Quoting; Paths; a verification command can be shadowed). 72 of 77 not read.
- code-check-spatial.md: none read (no spatial code in the diff). 101 not read.
- index, diff and changed files read from file (the code files whole; the documents at the changed passages).

Run in a clone: the `pdf_reader|env_flag|run_ledger|zot_check` tests with `NOT_CRAN=true`, 0 failed, 0 errors, 0
skipped. `uv` was not probed again this round; what is said of `uv` below rests on the earlier rounds' probes.

## The mechanism behind rounds 1 and 2

The guard is a second reader of an input that another program reads. `uv` consumes `UV_CONSTRAINT`; the helper answered
for it with R's grammar (R's whitespace, `file.exists()`'s tilde expansion, a hand-written URL strip). The two agree on
every ordinary value, so ordinary fixtures could not tell them apart. Round 2's rebuild removed the mechanism rather
than widening it: where R would have to interpret a form, it now refuses it.

Every place it reaches in this diff:

| place | second reader | state |
|---|---|---|
| splitting the value | `strsplit(" ")` for `uv`'s delimiter | agrees |
| entry existence | `file.exists()` for `uv`'s open | `~` and `file:` refused, the rest literal |
| URL skip | `^https?://` for `uv`'s scheme test | any other spelling stops, the safe direction |
| relative entries | R's working directory for `uv`'s | same process tree; nothing in the diff changes it |
| the `markitdown` line | a regex for `uv`'s requirements parser | a line `uv` does not pin from gives no warning; the text claims only that a missing line is reported, and `-c` is named |
| "the reader is held" | a set variable for the version `reticulate` resolves | the accepted tradeoff (no preflight) |
| prose: R comment, `0150` header, `uv_constraints.txt`, `CLAUDE.md`, `research/pdf_reader.md` | the code | match |
| prose: `scripts/README.md`, `NEWS.md`, `task_plan.md` | the code | two findings below |

No value was found that passes the guard and that `uv` could not open. No defect found in the code.

## Findings

- **[severity: fragile]** scripts/README.md:402 (and NEWS.md:3), in the sentence describing the check that rounds 1 and
  2 rewrote: "It stops where an entry of it ... is not a file at that path ..., or where the checkout's path holds a
  space" is not true when the caller has set the variable. `R/pdf_reader.R` returns from the caller's branch before
  the space check, which runs only when `UV_CONSTRAINT` is unset (probed: a caller's value with a spaced constraint
  path does not stop). A reader whose checkout path has a space would conclude there is no way to run it, while setting
  `UV_CONSTRAINT` to a copy at a path with no space works. Say "or, with it unset, where the checkout's path holds a
  space", in both files.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"

- **[severity: fragile]** planning/active/task_plan.md:23 (the warning's wording, changed in an earlier round): the
  checkbox says the output says "that the reader is not held where none of its files has a `markitdown` line". The code
  and its test say "may not be held", because a URL is not fetched and a `-c` include not followed.
  - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"
