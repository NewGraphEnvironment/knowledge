# Findings — research/large_rivers.md: consolidate under the length limit (#573)

## Issue context

**If we do it:** a reader finds where young fish are caught on large rivers in one short file that matches what `link` draws now. **If we never do:** the file stays over the length limit and goes on saying `link` stops cutthroat rearing at 40 m³/s.

Move 84 of `planning/backlog.md`, batch 103, which holds the detail. It waits on nothing: start it with `/planning-init <this issue>`. When the plan finds that it is more than one pull request's work, it carries the first piece and files each other piece as its own issue naming move 84, and places it nowhere in the backlog file.

The research-file check reads 4,050 prose words in `research/large_rivers.md` against a limit of 3,000 (2026-12-31), since #564 added cutthroat and bull trout. Revise each statement in place and delete what a later finding replaced.

One thing it says is out of date. `link` 0.129.0 cleared the 40 m³/s limit on westslope cutthroat rearing in `default` and `default_tuned`, and the file still treats that limit as standing: in the answer's text and table, in "Where the limits come from", in "What we recommend", and in the file's row in `research/README.md`. Three issue bodies say the same and are corrected with it: the last paragraph of #558, "An upper flow limit cannot be scored as the tuning stands" in #491, and "Cutthroat and bull trout on the large rivers" in #301.

Its other three limits need the same care. `link`'s `default_tuned` cleared chinook's 100, coho's 40 and steelhead's 60 m³/s in 0.120.0, and `default` still holds all three (read at 0.130.0, 2027-01-02). `default` sizes streams by width, so there they draw nothing, but they act in the two bundles that take `default`'s thresholds and size by flow, `default_mad` and `default_minimal_mad`.

Other places that state the limit change with the file: the line of `CLAUDE.md` on `data/large_river_use.csv`, the words on it in `data-raw/large_river_use.R` (its header, the comment above its limits and the label its log prints) and the header of `data-raw/large_river_records.R`. The 40 in both scripts stays, since it is the edge the counts were made on, and neither script is rerun. The entry in `NEWS.md` is a released one and stays.

The move also corrects the passage of `CLAUDE.md` that gives the published minimal build and the full one by their old schema names: since 2027-01-01 they are `fresh_default_minimal_20261102` and `fresh_default_20261103`.

- [ ] Under 3,000 words, with every number still traceable to its table or log
- [ ] The cutthroat limit described as `link` holds it now, with the version, and the other three limits by which of `link`'s bundles hold them
- [ ] The file's quotes still pass the evidence gate, and `research/README.md`'s row agrees
- [ ] `CLAUDE.md`'s line and the words in the two scripts agree, and `CLAUDE.md` names both builds as they are now
- [ ] The paragraphs in #558, #491 and #301 corrected

Found by the backlog pass of 2026-12-31 (#572) and placed by the pass of 2027-01-02 (#580).


## Measured at planning (2027-01-02, knowledge 36cf4240)

- `research/large_rivers.md`: 4,050 prose words, verified 2026-12-30, flagged for words alone.
- Quote gate on the file alone: exit 0, 14 quotes, all `verified_text`.
- No other research file states the cutthroat 40 m³/s limit; among open issues it is stated as standing in #558, #491 and
  #301.

Prose words by section:

| section | words |
|---|---:|
| title, header and answer | 361 |
| Where the limits come from | 133 |
| What was counted | 168 |
| What the visits show | 447 |
| Steelhead: why no catch is not an absence | 188 |
| The Bulkley and Morice rivers | 454 |
| Westslope cutthroat: the Elk River | 686 |
| Bull trout: the map's large rivers | 652 |
| What we recommend | 344 |
| Limits | 617 |

### Which configs hold each limit (`link` v0.130.0, `inst/extdata/configs/`)

Rearing's upper mean annual discharge (`rear_mad_max`, m³/s) in each config's thresholds, and how its
`parameters_habitat_method.csv` sizes streams.

| config | sizes by | CH | CO | ST | WCT |
|---|---|---|---|---|---|
| `default`, and `default_minimal`, `default_parent`, `default_xing`, which extend it | width | 100 | 40 | 60 | open |
| `default_mad`, `default_minimal_mad` | flow | 100 | 40 | 60 | open |
| `bcfishpass`, `default_extrabreaks`, `default_rearbreaks` | width | 100 | 40 | 60 | 40 |
| `default_tuned`, and `default_tuned_parent`, `default_tuned_xing`, `default_tuned_review`, which extend it | flow | open | open | open | open |

Bull trout's rearing has no upper flow in `default` or `default_tuned`. `link` 0.120.0 (2026-12-28) cleared the three
salmon and steelhead limits from `default_tuned` and its extensions; 0.129.0 cleared cutthroat's from `default` and
`default_tuned`.

### The two builds' schema names

Read from the database on 2027-01-02, each schema's `log_recompute`:

| schema | run |
|---|---|
| `fresh_default_minimal_20261102` | `20261102_203300-60ab009d` (published minimal) |
| `fresh_default_20261103` | `20261103_163715-269b585a` (full) |
| `fresh_default_minimal` | `20270101_050028-584503ba` (newer) |
| `fresh_default` | `20270101_121209-1e9c5324` (newer) |

`knw_parent_read()` (`R/parent_read.R`) holds the schema name its `streams_parent` was joined to, so the renamed pair is
refused: the old minimal name now holds another run, and the new name is not the one recorded.

`scripts/0300`, `0310`, `0320` and `0330` default `SCHEMA` to `fresh_default`, which is now a newer build.
