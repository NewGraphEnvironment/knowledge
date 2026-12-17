## Outcome

`scripts/0150-store.R` and `data-raw/store_key_map.R` take `LOG=<path>` and write their own log: the home directory as
`~`, duckdb's tempdir notice dropped, and no log at all where a per-user path would survive (#419). The four cred-built
stores (`coho`, `peace`, `bull_trout_grayling`, `habitat_modelling`) were rebuilt and pushed, and every `check` row
reads `ok` (#420). The first rebuild passed those checks while reading two-column pages with their words run together,
because `ragnar` takes the newest `markitdown`; the rebuild that was pushed holds it at 0.1.5, and every later build or
update needs the same (`research/pdf_reader.md`, NewGraphEnvironment/cred#82).

## Measurement

Published copy -> rebuilt, documents unchanged in number, nothing dropped.

| store | documents | rows `ok` | chunks | read worse / better by > 3 % |
|---|---|---|---|---|
| `coho` | 55 | 42 -> 55 of 55 | 10,519 -> 10,508 | 0 / 0 |
| `peace` | 115 | 111 -> 115 of 115 | 18,181 -> 16,250 | 0 / 2 |
| `bull_trout_grayling` | 209 | 98 -> 209 of 209 | 31,431 -> 31,383 | 0 / 0 |
| `habitat_modelling` | 514 | 367 -> 514 of 514 | 91,381 -> 89,051 | 3 / 6 |

The wrong turn: the plan accepted a rebuild on its `check` rows and dropped list. Both passed the degraded `coho`
build (10,519 -> 11,357 chunks); the chunk count and a comparison of the text caught it. A pin made in the calling
script did nothing, since the conversion runs in worker processes.

## Evidence

`scripts/logs/rag/20261215_0150_430_*`

## Owed

- A request to cred's owner that an update record a kept document's current item version (so a library edit does not read
  as `changed` until the next rebuild): written in the PR body, filed by the owner's word.

Closed by: the pull request for branch 430-backlog-move-50-store-logs-written-sanit
