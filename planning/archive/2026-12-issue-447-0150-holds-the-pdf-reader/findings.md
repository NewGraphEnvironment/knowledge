# Findings — 0150: build and update take the PDF reader constraint only when the caller passes it (#447)

## Issue context

**If we do it:** a store built or updated without remembering the environment variable still reads its PDFs with the reader we checked. **If we never do:** the next build or update that omits it can run the words of two-column pages together, and nothing reports it.

Since #430 every `0150` build and update needs `UV_CONSTRAINT="$PWD/scripts/uv_constraints.txt"` (`research/pdf_reader.md`). No script sets it, because the version is meant to be held by `cred` (its open issue on the reader's version).

### To decide

- `scripts/0150-store.R` sets the constraint itself for `build` and `update` when the caller has not, and says so in its output; removed when cred's issue is done.
- Or leave it to the command line and wait for cred.

The one comment on the issue is the in-flight claim.

## Exploration, 2026-12-20 (origin/main fcacff72)

- `scripts/0150-store.R` sources `R/run_ledger.R`, `R/env_flag.R` and `R/zot_check_files.R`; `build` and `update` share one
  block that calls `collection_keys()`, then `crd_store_build()` or `crd_store_update()`. No line names `UV_CONSTRAINT`.
- No other script, test or package file calls `0150`.
- cred's `main` sets no constraint: its `R/store.R` names `markitdown` only in documentation and in the message for
  its `pdftools` fallback. Installed here: cred 0.17.0 (current), ragnar 0.4.0, uv 0.12.5.
- cred reads a PDF `markitdown` cannot read with `pdftools::pdf_text()` and carries on, printing a message. So a
  constraint that breaks `markitdown` does not stop a build.
- `research/pdf_reader.md`: `ragnar` converts in `mirai` workers, which inherit the environment variable and do not see
  a `reticulate::py_require()` in the calling script.

## uv and the variable (probed 2026-12-20, uv 0.12.5, `uv pip compile`)

- `UV_CONSTRAINT=<dir>/c.txt` resolves under the constraint.
- A path holding a space fails: `error: File not found: <first part>`, so the variable is split on spaces.
- A missing file fails: `error: File not found: <name>`.
- `uv tool run`, which reticulate calls, gives the same answers (probed 2026-12-20): resolves under a good file, and
  `File not found` for a missing file or a path holding a space.

## Plan review, 2026-12-20

`review-plan.md`: 0 blockers, 1 owner fork (open decision 1).

## Phase 2: the reader is held, both answers (2026-12-20, m4, cred 0.17.0, ragnar 0.4.0, uv 0.12.5)

- `mirai` worker that had loaded ragnar, one `Rscript` per answer, `UV_CONSTRAINT` unset: `markitdown` 0.1.5 after the
  helper (the worker saw `uv_constraints.txt`), 0.1.10 without it (the worker saw no constraint).
- `crd_store_build()` of `lusardi_etal2020Oversummergrowth` into two scratch stores, share of tokens over 25 characters
  (URLs and DOIs dropped): 0.047 % of 10,727 tokens after the helper, 15.476 % of 4,801 tokens without it.
- `env -u UV_CONSTRAINT ACTION=build STORE=probe447 COLLECTIONS=545K8HP4 Rscript scripts/0150-store.R` printed that it
  set the constraint and built one document.
- Nothing was pushed; the three stores were deleted.

## /code-check round 1: how uv reads `UV_CONSTRAINT` (probed 2026-12-20, uv 0.12.5, `uv pip compile`)

The first helper read a caller's value by R's rules, so values uv cannot open passed it. uv:
- splits on spaces only (runs and leading or trailing spaces are fine); a tab or newline stays in the name and fails;
- expands neither `~` nor `${HOME}`;
- reads `file://` (also `file://localhost`) as a local file, percent-decoded; `FILE://` and `file:/` are taken as paths
  and fail;
- follows a `-c` include inside a constraint file, which the helper does not.

## /code-check round 2 and the rebuilt check (2026-12-20)

Round 2 found two `file://` forms the decoding passed and `uv` refused, inside round 1's fix. The check was rebuilt
rather than widened: it reads no URL, so a local entry must be a file at its literal path. Compared with `uv pip
compile --offline` on 457 constructed values (13 file names holding `#`, `?`, `%`, spaces, quotes, backslashes, `;`,
`:`, `&` and a non-ASCII letter; separators, `~`, `${HOME}`, quoted paths; nine `file:` spellings and percent-encoded
forms):
- before the rebuild: 5 values passed that `uv` could not open, and 3 were called held that `uv` did not pin, all
  `file:` URLs (a backslash read as `/`, `%00`, a bad escape);
- after it: 0 and 0; 30 values pass and all 30 pin 0.1.5 in `uv`; 69 stop that `uv` would open, every one a `file:` URL.
Not covered: `http(s)://` entries (passed over) and `-c` includes (not followed).

