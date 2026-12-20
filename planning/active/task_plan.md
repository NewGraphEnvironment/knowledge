# Task: 0150: build and update take the PDF reader constraint only when the caller passes it (#447)

**If we do it:** a store built or updated without remembering the environment variable still reads its PDFs with the
reader we checked. **If we never do:** the next build or update that omits it can run the words of two-column pages
together, and nothing reports it.

## Decided at the gate

No owner has approved this plan: it was drafted for the coordinator's plan gate (2026-12-20). The scope choice is
under `## Open decisions`; the phases below are drafted for its option (a). Mechanism, decided by the planning session:

- The logic is a helper in `R/`, sourced by `scripts/0150-store.R` as `R/zot_check_files.R` is, so it can be tested.
- A `UV_CONSTRAINT` the caller set (non-empty) is left exactly as it is: the output says it is the caller's and `0150`
  adds nothing, and says the reader is not held where no file of it has a `markitdown` line.
- The script sets an absolute path, and stops before reading anything where the constraint file is missing or its path
  holds whitespace: `uv` splits the variable on spaces and fails on a path it cannot find (findings.md), and cred reads
  a PDF with another reader when the first one fails.
- Output names constraint files without their directory, so a `LOG=` log is never refused for a path.
- Output says what was set, not what was read: no preflight reads the version that resolved.

## Open decisions

1. **Should the store script hold the checked PDF reader itself now, or should this wait for cred to hold it?** Today a build or update holds it only when the command line says so.
   - (a) Recommended: the script holds it now. A build or update reads PDFs with the checked reader even when the command forgets; the lines are removed once cred holds it. No store, bucket or live data changes by itself.
   - (b) wait for cred and change nothing here. A command that forgets can still run the words of two-column pages together with no warning, and this issue stays open. A store built that way can be rebuilt.
   If not answered: the script holds it, as (a).

## Phase 1: The script holds the reader

Changed by the plan review: a caller's value is checked and reported for what it holds, and the call site is tested.

- [ ] `tests/testthat/test-pdf_reader.R`, failing first:
  - unset (and empty) `UV_CONSTRAINT` is set to the absolute path of the constraint file, and the output says so
  - a caller's value is unchanged; the output says it is the caller's, and that the reader is not held where none of
    its files has a `markitdown` line
  - stops: a missing constraint file, a repo path with whitespace, and an entry of a caller's value (split on
    whitespace, URLs passed over) that does not exist
  - the repo's `scripts/uv_constraints.txt` holds a `markitdown==` line
  - `scripts/0150-store.R` calls the helper inside the `build`/`update` branch and before `collection_keys()` (read the
    source, as `test-env_flag.R` does); both repo-file tests skip where `scripts/` is absent
- [ ] `R/pdf_reader.R`: `.knw_pdf_reader_constraint(path = file.path("scripts", "uv_constraints.txt"))`, its comment
  saying it goes when cred holds the reader's version
- [ ] `scripts/0150-store.R`: source it and call it for `build` and `update` only, before `collection_keys()` and so
  before cred starts any worker process; `query`, `check` and `push` read no PDF and are untouched

## Phase 2: Prove the reader is held, both answers

Changed by the plan review: separate processes, a loaded ragnar in the worker, and one document rather than a
collection.

- [ ] Worker probe, each answer its own `Rscript` run from the repo root: with `UV_CONSTRAINT` unset (`env -u`), a
  `mirai` worker that has loaded ragnar reports `markitdown` 0.1.5 after the helper, and a later version without it
- [ ] End to end on one document, on this machine's Zotero and embedder: `crd_store_build()` on one citation key of the
  group library (try `lusardi_etal2020Oversummergrowth`, a two-column article) into two scratch stores, after the
  helper and without it: words kept apart, then run together (share of tokens over 25 characters). If the control does
  not run them together, the article is the wrong one: take another
- [ ] `env -u UV_CONSTRAINT ACTION=build STORE=probe447` on a small collection runs `0150` itself and prints that it set
  the constraint
- [ ] Nothing is pushed; every scratch and probe store is deleted. If Zotero or the embedder is not available, say so
  in findings.md and rest on the worker probe

## Phase 3: Every statement of "pass it yourself"

- [ ] `scripts/0150-store.R` header, `scripts/uv_constraints.txt` header, `scripts/README.md`'s reader bullet,
  `CLAUDE.md`'s reader paragraph and `research/pdf_reader.md` (with its `Verified` line): `0150` holds the reader for
  `build` and `update`; a build that calls cred another way still needs the variable
- [ ] `grep -rn "UV_CONSTRAINT\|uv_constraints"` outside `planning/` and `scripts/logs/`, and read every hit against the
  new behaviour
- [ ] `NEWS.md`: a bullet under a new `# knowledge (development version)` heading; no version change; the PR body carries
  `Bump: patch`

## Validation

- [ ] Tests pass
- [ ] `/code-check` clean (each commit, or once over the branch with `/code-check branch`)
- [ ] PWF checkboxes match landed work
- [ ] `/planning-archive` on completion

Verification: the new tests fail before the helper and pass after; `test-run_ledger.R` and `test-zot_check_files.R`
still pass; Phase 2's two probes show both answers; `lintr` adds nothing in the files touched; the public sweep
(`data-raw/public_sweep.py`) is clean.
