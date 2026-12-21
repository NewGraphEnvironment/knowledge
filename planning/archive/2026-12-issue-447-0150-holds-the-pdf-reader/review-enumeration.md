# Enumeration that ends the /code-check loop, #447, 2026-12-20

Rounds 2 and 3 each found something left over from an earlier fix, so the loop ends by enumeration. Two sets, both taken
from the population the mechanism names (a second reader of a value `uv` consumes, and the sentences saying what that
reader does).

## Values: helper against `uv`

457 constructed `UV_CONSTRAINT` values, each judged by the helper and by `uv pip compile` (findings.md). After the
rebuild: 0 values pass that `uv` cannot open, 0 are called held that `uv` does not pin, and the 69 the helper stops
though `uv` opens them are all `file:` URLs, by design.

## Claims: every sentence the branch wrote or changed

| Claim | Where | Checked by | Verdict |
|---|---|---|---|
| from 0.1.6 words of two-column pages run together | README, NEWS, CLAUDE.md, research, uv_constraints.txt | research/pdf_reader.md; 15.476 % on one article today | holds |
| `ragnar` takes `markitdown` unpinned | CLAUDE.md, README, R comment | ragnar's `.onLoad` `py_require("markitdown[all]")` | holds |
| `0150` holds it for `build` and `update` only | all | the call inside that branch; source-order test | holds |
| set where the caller has not (unset or empty); else left as it is | all | unit tests | holds |
| the workers inherit it | README, research, R comment | `mirai` probe, 0.1.5 with, 0.1.10 without | holds |
| says where no local file has a `markitdown` line | README, NEWS, R comment, plan | unit tests, a URL-only and a blank value among them | holds |
| stops on an entry, `http(s)` aside, not a file at that path | README, NEWS, plan | the 457 values; unit tests | holds |
| space in the checkout's path stops only with the variable unset | README, NEWS | the code returns first for a caller's value | fixed in round 3 |
| "stop on an entry uv could not open" | R comment | an `http(s)` entry is not fetched | cut to "a local file" |
| `cred` reads with `pdftools` when the conversion fails | R comment, plan | `cred:::.crd_ingest_prepare` | holds |
| "a LOG= log is never refused for a path" | R comment, plan | an unreadable file's warning would carry its path | quantifier cut |
| 0.047 % and 15.476 %; `markitdown` 0.1.10 without | research, findings | the two builds; the version is the worker probe's | attribution fixed |
| a build calling `cred` another way needs the variable | CLAUDE.md, README, research, uv_constraints.txt, NEWS | grep: only `0150` calls the helper | holds |
| removed when `cred` holds the version | CLAUDE.md, R comment, plan | intent | not measurable |
| `query`, `check`, `push` read no PDF and are untouched | README, plan | the helper is called in one branch | holds |
| the plan's "Mechanism" bullets | plan | diff against the parked baseline | restored: an edit of this session had dropped them |
