## Checklist read

(Added by the orchestrating session, not the reviewer.) An enumeration round: the prompt gave the checklist index only to name each finding's rule, and asked for every candidate line to be checked against the code and sources, not against the convention files; no convention file was read in full or by heading. Index, diff and candidate list read from file.

# Code-check round 8 (#312)

Scope: commit 8480b9b6 (round 7's fix to CLAUDE.md:27, "A hub section answers its question in a few sentences (three
to five so far)") checked against the articles, and the rest of that CLAUDE.md bullet checked against `_pkgdown.yml`
and `tests/testthat/test-pkgdown-navbar.R`. Read only; nothing edited, staged or committed.

## Clean

No finding. The fixed sentence holds for every hub section a spoke links back to, and the rest of the bullet holds.

## Enumeration

### The commit

- `git diff --stat 8480b9b6~1 8480b9b6`: `CLAUDE.md` (1 line changed) and `planning/active/review-round7.md` (new, 79
  lines). Nothing else. Verdict: true.

### Which sections are hub sections

A hub section is the one a spoke opens by linking back to (CLAUDE.md:28). Each spoke's opening italic line, read:

- `vignettes/tuning-stream-splits.Rmd:166` links `tuning-method.html#cuts`.
- `vignettes/tuning-bayesian-practice.Rmd:138` links `tuning-method.html#bayes`.
- `vignettes/tuning-chinook-rearing.Rmd:178` links `tuning-outcomes.html#chinook`.

So the hub sections are `#cuts`, `#bayes` and `#chinook`, and each links its spoke
(`tuning-method.Rmd:514`, `:438`; `tuning-outcomes.Rmd:192`). No other section of either hub links a spoke article:
the outcomes article's only cross-article links are `tuning-method.html` (line 95) and `tuning-chinook-rearing.html`
(line 192); the method article's are lines 160, 163, 192 (intro and `#thresholds`), 438 and 514.

### Sentences per hub section (prose only; code chunks and guards excluded)

- `tuning-method.Rmd` `#cuts` (lines 508-514): 1 "It can, and so ... minimal network." 2 "`link`'s full network also
  cuts ... stages too." 3 "[Splitting streams ...] shows it on our own records (its data were written on ... at commit
  ...)." **3 sentences.**
- `tuning-method.Rmd` `#bayes` (lines 430-439): 1 "Two textbooks set out ... [@gelman_etal2013Bayesiandata]." 2 "Read
  against them, ... reports the close calls beside the one it chooses." 3 "Its prior is used as a penalty ... at every
  site or at none." 4 "Two things should change: ... differently." 5 "[Checking the tuning ...] takes each in turn."
  **5 sentences.**
- `tuning-outcomes.Rmd` `#chinook` (lines 186-193): 1 "Young chinook do not always rear ... [-@kirsch_etal2014Fishinventory,
  p. 42]." ("Kirsch et al." is an abbreviation, not a sentence end.) 2 "The tuning finds the same in BC: ... % less
  habitat." 3 "No check points against it." 4 "[Tuning habitat: chinook rearing] works through it in full, and its
  [research page] holds every check." **4 sentences.**

"A few sentences (three to five so far)": 3, 5, 4. Verdict: true; the minimum and maximum are each attained.

### The method article's intro list (lines 157-167)

"Four questions have an article of their own. Each is answered here in a sentence or two:" Each item is one sentence
(outcomes count; chinook's flow and near-river finding; `#cuts`'s "It can ..."; `#bayes`'s "In how it scores ... it
does"). The article's own "a sentence or two" is true. These items are not hub sections under CLAUDE.md's definition:
items 1 and 2 link `tuning-outcomes` (the other hub, not a spoke of the method hub) and `tuning-chinook-rearing` (a
spoke of the outcomes hub, whose hub section is `#chinook`), and items 3 and 4 point to `#cuts` and `#bayes` "below",
which are counted above. So they do not bear on "three to five". Verdict: consistent.

### The rest of the CLAUDE.md bullet (lines 24-30)

- "`_pkgdown.yml` groups them as 'How the tuning works' (the methodology article, the hub, then the stream-splits
  article)": `_pkgdown.yml:27-31` title and navbar "How the tuning works", contents `tuning-method`,
  `tuning-stream-splits`. True.
- "'What the tuning found' (the outcomes article, the hub, then each case study, `tuning-<species>-<stage>`)":
  `_pkgdown.yml:32-36`, contents `tuning-outcomes`, `tuning-chinook-rearing`. True.
- "with one internal article, a spoke of the method hub": `_pkgdown.yml:39-41`, section `internal`, one article
  `tuning-bayesian-practice`; the test adds it as a spoke of `tuning-method` (test-pkgdown-navbar.R, second block). True.
- "and redirects their earlier names": `_pkgdown.yml:43-46`, three redirects (habitat_thresholds to tuning-method,
  chinook_rearing to tuning-chinook-rearing, stream_splits to tuning-stream-splits). True for every article that had an
  earlier name.
- "the spoke opens with a line linking that section back": each spoke's first prose line after its setup chunk is the
  italic link-back line (stream-splits:166, bayesian-practice:138, chinook-rearing:178). True. "and defines its own
  terms": not re-audited this round (unchanged by 8480b9b6).
- "`test-pkgdown-navbar.R` holds each section's order, hub first": the first test holds the hand-written menu to each
  navbar section's `contents` in order; the second sets hub = `contents[1]` and asserts `tuning-method` and
  `tuning-outcomes` are hubs, which pins each first. True.
- "and every hub-spoke link": the second test checks, for every (hub, spoke) pair including the internal article, that
  the hub's Rmd contains `](<spoke>.html` and the spoke's contains `](<hub>.html`. True (it holds the link between
  articles, not to a particular section anchor, which the bullet does not claim).

/Users/airvine/Projects/repo/knowledge-312/planning/active/review-round8.md
