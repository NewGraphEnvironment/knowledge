# Code-check round 5, the round 4 fixes (#549)

Reviewed: 34d34f1a, the changes since b2d003fe without `review-round4.md`, 2026-12-28.

## Checklist read

- `code-check.md`: the prose of all 14 H3s under `## Mechanisms`, table rows skipped. Its other sections not read.
- `code-check-python.md`, `code-check-r.md`, `code-check-shell.md`, `code-check-spatial.md`: none read, by this round's brief.

The full diff, index and changed files were not read, by this round's brief. Read instead: the commit range's diff,
`research/large_rivers.md` in full, `data-raw/large_river_records.R` in full, the changed parts of `data-raw/large_river_use.R` and
the lines around them, the records log in full and the use log's changed parts, and `review-round4.md`.

## Enumeration

**33 members, 4 failed** (findings 1 to 3; finding 1 holds two of them).

| where | members | verdict |
|---|---|---|
| `NEWS.md` | 3: the tuned build's limits; 61 of 172 and 95 of 224 on unregulated rivers; none of 177 such visits | hold |
| `data-raw/large_river_records.R` | 5: the comment on juvenile surveys, the query's two new columns, the title filter, the two new tables | hold. The second table's "whatever the species" reads only the six codes the query takes; over every species the survey recorded on the river the count is also 29 |
| `data-raw/large_river_use.R` | 2: the visits left out, the line that logs them | hold: recounted apart from the script, 11, 11 and 17, every one with an `SP` fish |
| the two logs | 7: two commit stamps, three left-out lines, two tables | hold: 29, 14, 28 and 29 places recounted on the observations table |
| `planning/active/findings.md` | 2 | hold: 8 and 4 are round 4's own counts |
| `planning/active/progress.md` | 4 | hold as a record; what the pull request will close was not checked |
| `research/large_rivers.md` 37-39 | 1: what makes a visit count | **fails**, finding 1 |
| 86-87 | 1: fish measured one by one on 18 and 39 | holds |
| 102-103 | 1: 78 on one river, 16 more left out | holds: all 16 on the Iskut in the Lower Iskut |
| 136-138 | 3: the lead; the 29 places; what was recorded at them | hold: all 29 above the limits, no stage on any record |
| 138 | 1: "That fits crews writing rainbow trout" | **fails** by omission, finding 2 |
| 138-139 | 1: the first report draws on the survey | holds: its footnote 29 (Bustard 1999b), for the Bulkley |
| 139-140 | 1: the 11 steelhead fry | **fails**, finding 3 |
| 163-164 | 1: visits with an unidentified fish | **fails**, finding 1 |

`data/large_river_use.csv` did not change. No sentence in `NEWS.md`, `research/README.md` or `data-raw/README.md` repeats a claim
the diff dropped or contradicts a new one.

**The page read from top to bottom:** nothing false or contradictory beyond the findings below.

## Findings

1. **[severity: bug]** research/large_rivers.md:37-38 and 163-164 — the page now says a visit counts when it "caught no fish recorded under a
   code that could be the species", and that visits with an unidentified fish "are left out". The rule leaves out only visits that did
   **not** also catch the species: `status` is `blocked` only where `present` is FALSE. Above the limits, 5 of the 61 visits with chinook and
   6 of the 95 with coho also hold an `SP` fish, and all are counted.
   - So the rule works one way: it removes visits without a catch and keeps those with one, which raises the share. With the left-out
     visits counted as no catch, chinook is 61 of 183 (33 %, not 35 %) and coho 95 of 235 (40 %, not 42 %). No verdict moves.
   - For steelhead the first sentence also contradicts line 104. The page says there that rainbow trout may be steelhead, and 35 of the 177
     counted visits caught rainbow trout.
   - The 11, 11 and 17 are on unregulated rivers, which the log line says and the bullet does not. Four coho and two steelhead
     visits to regulated rivers are left out the same way.
   - Fix: line 37, "…with no natural barrier below it, was on a stream…, and fished 10 to 10,000 m². A visit that did not catch the species
     but caught a fish nobody could identify is left out." Line 163, "**Visits without the species but with an unidentified fish are left
     out:** on unregulated rivers, 11 …; counting them as no catch would make chinook 61 of 183 and coho 95 of 235."
   - New wording from round 4's finding 2, whose suggested text had the same fault.
   - **Rule:** code-check.md "A guard's scope, escape hatches, and remedies"
2. **[severity: bug]** research/large_rivers.md:136-138 — "That fits crews writing rainbow trout for young steelhead" leaves out what the same
   survey shows against it. Off the Bulkley the survey has records at 32 places, most of them on the Sustut River and streams near it. It recorded steelhead at
   3 of them, two on the Sustut River and one on an unnamed stream, and at the unnamed one it recorded **both** steelhead and rainbow trout. So this survey did
   use the steelhead code, and at one place told the two apart, which is a reason to read its Bulkley rainbow trout as written. The
   script cannot see this, because it queries the two main stems only.
   - Limits: those three records name no stage either, so they could be adults.
   - Fix: add "The same survey did record steelhead at 3 of its 32 places elsewhere, once beside rainbow trout, so it may also have meant
     what it wrote", or drop the "fits" sentence. No verdict moves.
   - The paragraph was changed in rounds 1, 3 and 4.
   - **Rule:** code-check.md "A proxy is not the property"
3. **[severity: fragile]** research/large_rivers.md:139-140 — "The 11 steelhead fry recorded at the Morice's mouth … are fish released there" reads as
   11 fish. They are 11 rows of the Releases Database, each with its own release id, on seven dates from 1983 to 1988: 11 releases, not 11 fry.
   - Fix: "The 11 records of steelhead fry at the Morice's mouth (1983 to 1988) are releases of stocked fish, so they say…".
   - **Rule:** code-check.md "A proxy is not the property"

## Not done

- No bootstrap was run, the scripts were not rerun, and the test suite was not run.
- Private text: not searched for this round.
