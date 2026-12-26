## Checklist read
- code-check-python.md: in full.
- code-check.md: the prose of all 14 H3s under `## Mechanisms` (table rows and evidence blocks left out), and "Documentation Staleness"; 24 of 39 H3s not read.
- code-check-r.md: "A `data-raw/` script must load the source tree, not the installed package", "`match()` treats NA as a matchable VALUE...", "`data.frame()` recycles a scalar against a zero-length column", "Rscript reads a script as it runs..."; 134 of 138 not read.
- code-check-shell.md: none read (the diff adds no shell code outside a recorded prompt in planning); all 77 not read.
- code-check-spatial.md: "FWA lookup area follows watershed codes...", "A relation between FWA watershed codes is not a place"; 101 of 103 not read.
- index, diff and changed files read from file (index by its headings, its first sentences being also in the project context; diff whole; changed files from the checkout copies).

## Findings

- **[severity: fragile]** research/segment_low_flow.md:123-124: "Every other segment's traits are as they were". "Other" than what is unclear. The nearest set in that paragraph is the five that changed size class, and read that way the sentence is false: the other 19 of the 24 also have a new `log_area` (every one of the 24 moved in the old log's published-against-tree columns, e.g. 1,432.9 to 1,404.4). The section never says all 24 areas moved; line 116-117 gives new values only for the five that read 1,103 km². The intended reading ("other than the 24") is true, and the clause after the colon ("`log_area` differing only where `area_source` is `mainflow_tree`") lets a careful reader recover it, so this is low severity. It is the same mechanism as the round 2 finding, but not the round 2 sentence. Fix: "Every segment outside the 24 has the traits it had: ...".
  - **Rule:** none

## Checked and holding
- The round 2 sentence (line 130) now says "the polygon's area ... still does". This matches wet's `segment_lut_area.txt` at v0.15.0 ("Routed PCIC's flow does not use this area; its runoff_mm does").
- Counts and areas: 24 segments, 7.66 km; five at 1,103 km², now one at 1,056 and four at 882; five size-class moves, 2.58 km; 107 to 99 km² at 97 km. The 2026-12-25 log's four size-reclass lines are 0.000 km.
- Joining the two logs, the old tree areas equal the new areas on all 24 rows.
- The two logs differ only in times, commit, wet, the catchment build and digest, and the closing block.
- wet#373 is closed and wet#374 is open. The before-and-after comparison supports the "no other column, no other row" claim.

## Mechanism behind the round 2 finding
A referring phrase (a demonstrative, pronoun, "other", "both", "its", "same") takes the nearest matching thing before it. The rewrite kept or reused such phrases and changed what now comes before them: reordered sentences, a new noun in between, or a new paragraph or block placed ahead. Each sentence still reads as true to its author, who holds the old referent.

## Every place it reaches in the diff's prose

research/segment_low_flow.md

| line | phrase | intended | verdict |
|---|---|---|---|
| 4 | "the segments read further down the river" (#509) | the old section's subject | right; still reads, though that heading is gone |
| 7 | "its flow catalogue" | wet's | right |
| 8-9 | "both data tables", "its catchment tree" | gauges and reach tables; that run's | right |
| 10 | "which the earlier areas below come from" | the 2026-12-25 log | right |
| 111-112 | "a segment partway up it" | the polygon | loose: "the river" is now the nearer noun, since the rewrite put "further down the river than" ahead of it. True under either reading; wet's own sentence means the polygon |
| 112-113 | "its own", "below its own" | the segment's | right |
| 113 | "since wet 0.15.0 and its catchment tree" | wet's | right |
| 116 | "five of them" | of the 24 | right |
| 116-117 | "they now read" | the five | right |
| 120 | "0 km change outcome with them" | the five's new classes | right |
| 121 | "found none" | no km changing | right |
| 122 | "equal those" | the tree's areas | right |
| 123 | "its reach table", "that run's" | this run's; the 2026-12-25 run's | right |
| 123-124 | "Every other segment" | segments outside the 24 | unclear: the finding above |
| 128 | "That mends the area" | wet's switch to the tree's area | resolves. It now follows the comparison-file sentence, but "mends" can only be wet's change |
| 128-129 | "the polygon's outlet", "on them" | each segment's own polygon; the 24 | right |
| 129 | "what that does" | the mismatch of places | right |
| 130 | "the polygon's area", "beside it", "still does" | polygon; routed flow; uses that area | right (the round 2 fix) |
| 132 | "the same rule" | the on-own-line, coded-below rule | right |
| 133 | "when that is published", "these segments" | the flow-table mend; the 24 | right |

research/README.md

| phrase | verdict |
|---|---|
| "which reach segments wet takes the area of from the main-flow tree ..., their balance flow still that of a point further down the river" | right: "their" is those segments |

scripts/README.md

| line | phrase | verdict |
|---|---|---|
| 679 | "it refuses an older one" | right |
| 681-682 | "its log", "their size class" | right: the script's log; the listed segments |

data-raw/segment_low_flow_flag.R (header, comments, messages)

| line | phrase | verdict |
|---|---|---|
| 41 | "AREAS OFF THE MAIN-FLOW TREE" (and line 518, "comes off the main-flow tree") | means "taken from". wet uses "off the main-flow tree" for segments that are not on it, so it can read the other way; the sentences under it are clear. Wording only, not a finding |
| 41-43 | "its lookup polygon", "that polygon", "coded below it" | right ("it" is the segment) |
| 43-44 | "their area", "on them", "the polygon's area" | right |
| 47-48 | "for the reach and the gauge snap" | right: the only database reads left |
| 102 | "whose segment traits carry area_source" | right |
| 220 | "exactly the segments that have an area" | right |
| 222 | "both areas wet's" (unchanged line, new block above it) | the mechanism reaches it: it now sits under a guard naming `polygon` and `mainflow_tree`, so "both" could read as those two. It means the reach's foot and the gauge's segment, as the next lines show. True either way |
| 405 | "their size class reads wet's area as given" (unchanged) | right |
| 520 | "reach segments whose area wet takes from the main-flow tree" | right |

## Private text
Searched the branch's added lines for home paths, temp paths, local database endpoints, host names and private repository names. Nothing newly disclosed: the only private-repository mention found is a convention's home in the recorded prompt in planning, a name this public repo's tracked files already carry.
