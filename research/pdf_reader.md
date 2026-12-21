# The PDF reader under the ragnar stores

**Verified:** 2026-12-15 (the hold on a build, 2026-12-20) · **Issues:** #420 (#430), #447, NewGraphEnvironment/cred#82 · **Produced by:** per-document
comparison of the stores `scripts/0150-store.R` built with `markitdown` 0.1.5 and 0.1.10, and single-file conversions
with 0.1.3 to 0.1.10. cred 0.17.0, ragnar 0.4.0.

## Which version a build uses

`cred` reads each PDF with `ragnar::read_as_markdown()`, and `ragnar` takes `markitdown` unpinned, so a build or update
gets the newest release. An update keeps unchanged documents unread, so one store can hold text from several versions.

**Hold it on every build and update.** `scripts/uv_constraints.txt` holds `markitdown==0.1.5`, and `0150` sets
`UV_CONSTRAINT` to it for a `build` or `update` where the caller has not (#447); a build that calls `cred` another way
passes `UV_CONSTRAINT="$PWD/scripts/uv_constraints.txt"` itself. `ragnar_store_ingest()` converts in `mirai` worker
processes, which inherit the variable and do not see a `reticulate::py_require()` made in the calling script. Measured
2026-12-20 on one two-column article built into two scratch stores: 0.047 % of tokens over 25 characters with the
variable set by `R/pdf_reader.R`, and 15.476 % without it (a worker without the variable got `markitdown` 0.1.10).

## Neither version reads every page well

| | 0.1.5 | 0.1.6 to 0.1.10 |
|---|---|---|
| two-column journal pages | words kept apart | words run together (one article: 4,863 tokens for 10,790) |
| some older scans with a text layer | spaces inside words | read whole |
| table padding | less | more, so more chunks for the same characters |

Nothing reports either failure: document counts, dropped lists and `crd_store_check()` all look right. To see it,
compare two builds document by document, on the letters held in words of 4 to 19 letters.

Across the 893 documents of `coho`, `peace`, `bull_trout_grayling` and `habitat_modelling`, rebuilt at 0.1.5 and set
against the published copies (read by a mix of versions), 8 documents read better by over 3 % on that measure and 3
worse, all three older scans (measured 2026-12-15, documents over 2,000 such letters).

The other published stores were not compared. A share of tokens over 25 characters above 3 % of a document's tokens is a
cheap flag for run-together text, with some false positives.
