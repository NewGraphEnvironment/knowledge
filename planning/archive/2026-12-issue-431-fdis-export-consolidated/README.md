## Outcome

`research/fdis_export.md` is consolidated back under the research-file length limit, with its headings and tables
unchanged and its `research/README.md` row rewritten. The superseded 2026-09-26 first-read and `fwa_indexpoint()`
probe prose is deleted and both tables kept (the owner's answer at the plan gate), and mechanism that a code header
states is pointed at rather than restated. What was learned: cutting to a word count changes meaning quietly. A set
diff of numbers, references and paths passed while qualifiers, populations and caveats had moved; three review rounds
each found some, and the last full one verdicted every changed sentence in both directions.

## Measurement

Prose words by `research_check.sh`: 3,713 before, 2,980 after, against a limit of 3,000 and a plan target of 2,900.
The target is missed by 80. Headroom is 20 words, so the next finding added to the file will likely put it over again
(#322 and #277 are open and may add to it).

## Evidence

`planning/archive/2026-12-issue-431-fdis-export-consolidated/review-round*.md`; round 3 holds the sentence-by-sentence
enumeration (113 new, 132 old).

Closed by: the pull request for branch 431-research-fdis-export-md-consolidate-unde
