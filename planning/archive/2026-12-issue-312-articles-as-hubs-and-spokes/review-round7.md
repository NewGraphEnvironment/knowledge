## Checklist read

(Added by the orchestrating session, not the reviewer.) An enumeration round: the prompt gave the checklist index only to name each finding's rule, and asked for every candidate line to be checked against the code and sources, not against the convention files; no convention file was read in full or by heading. Index, diff and candidate list read from file.

# Code-check round 7 (#312): closing enumeration of round 6's two fixes

Read-only. Diff reviewed: round 6's fixes (NEWS.md:3, README.md:71-72). Sources: `vignettes/tuning-outcomes.Rmd`,
`vignettes/tuning-method.Rmd`, `_pkgdown.yml`, `tests/testthat/test-pkgdown-navbar.R`, the spokes' opening lines,
`data/literature_evidence.csv` (key presence only).

## Findings

- **[severity: fragile]** CLAUDE.md:27-28 — "A hub section answers its question in two or three sentences and links
  the spoke". This sentence was added on this branch, in the same bullet that says which articles are the method hub's
  spokes. Two of the three hub sections that link a spoke are longer than that. The method article's `#bayes`
  (tuning-method.Rmd:430-439) has five sentences ("Two textbooks…", "Read against them…", "Its prior…", "Two things
  should change…", "[Checking…] takes each in turn."). The outcomes article's `#chinook` (tuning-outcomes.Rmd:186-194)
  has four ("Young chinook…", "The tuning finds the same…", "No check points against it.", "[Tuning habitat…] works
  through it in full…"). Only the method article's `#cuts` (:507-515) has three. The sentence is guidance for
  contributors, not reader-facing text, so no published claim is wrong. Still, as a description of the articles it
  is false for 2 of 3 hub sections, and as a rule the articles break it. Either loosen it (for example, "answers its
  question in brief") or shorten the two sections. **Rule:** Documentation Staleness

## Enumeration

### 1. The two changed lines, against their sources

| line | claim | source | verdict |
|---|---|---|---|
| NEWS.md:3 (changed) | outcomes has "a short section per species on what changed and what weakens it" | tuning-outcomes.Rmd sections :145 BT, :184 CH, :205 CO, :219 GR, :238 ST, :254 WCT | held. All 6 sections say what changed (BT's covers both stages). 5 of 6 name a weakness: BT :160 "What weakens it:", CO :210, GR :226, ST :243, WCT :263 "Four more checks point against it" after the too-few-groups sentence. Chinook :191 says "No check points against it", which the `ch-guard` holds (`checks_away` and `checks_not_run` both empty). That answers the question for chinook, so the clause holds for 6 of 6. The cut "life history" clause is no longer claimed, which matters because WCT has no life-history sentence. |
| README.md:71-72 (changed) | "Two of the articles it links are its spokes, each taking one of its questions in full", naming stream-splits and Bayesian practice | `_pkgdown.yml:27-41`; `test-pkgdown-navbar.R:33-45` (a section's first article is the hub, the rest are spokes, and the internal article is a spoke of `tuning-method`); tuning-method.Rmd links: outcomes :160, :192; chinook :163, :192; Bayesian practice :438; stream-splits :514 | held. The method hub's spokes are exactly `tuning-stream-splits` and `tuning-bayesian-practice`. The method article links 4 tuning articles, so "two of" is right. Each spoke opens with "the full story behind" one of the hub's questions: stream-splits :166 → `#cuts`, Bayesian practice :138 → `#bayes`. Nothing in the prose comes before either line. |

### 2. The rest of NEWS.md:3 and README.md's "Learn more", read again in full

| claim | source | verdict |
|---|---|---|
| NEWS: two hubs and their spokes | `_pkgdown.yml`, navbar test | held |
| NEWS: one table of the seven tuned species and stages against `link` at 0.78.1 | outcomes guard :72 (`nrow(t7) == 7`, `link_v == "0.78.1"`) | held |
| NEWS: reads `outcomes`, built by the helper behind `research/tuning/README.md`'s table, so the two cannot differ | CLAUDE.md:106-108; held in round 6 | held |
| NEWS: method hub answers its own-article questions in a sentence or two and links each | tuning-method.Rmd:157-167. Each of the four items is one sentence. Two link their article directly; `#cuts` and `#bayes` link theirs (:514, :438). | held |
| NEWS: gains a Bayesian practice section and a Terms section | branch diff of tuning-method.Rmd: `+## Does the tuning hold up against Bayesian practice? {#bayes}`, `+## Terms {#terms}` | held |
| NEWS: Articles menu has two sections, each hub first | `_pkgdown.yml:7-23` | held |
| NEWS: stream-splits gains a cuts table, names the builds, links `default_parent` | stream-splits diff (kable "Where each of `link`'s networks cuts a stream…"; builds sentence and guard; :180-182, :638-639) | held (as in round 6) |
| NEWS: settings relabelled, no value moves, md5 moves | held in round 6; not touched since | held (not re-measured) |
| README: method article covers how the tuning works, every species' definition by the same steps, and its limits | tuning-method.Rmd: steps (:194 on), `#limits` :517 | held |
| README: stream-splits shows how where `link` cuts a stream changes the slope limit the records choose | tuning-method.Rmd `#cuts` and the stream-splits title | held |
| README: outcomes covers what the tuning found, species by species | tuning-outcomes.Rmd:96 and its sections | held |
| README: chinook article gives the answer and the map first, then why a nearby river matters, how sure we are, and how it was done | tuning-chinook-rearing.Rmd: answer at :181-191, map at :195-204, then `## Why does a nearby river matter?` :252, `## How sure are we?` :291, `## How was this done?` :424 | held |

### 3. Every copy of the two facts

**Fact A: what each outcomes species section holds** (6 copies)

| copy | verdict |
|---|---|
| NEWS.md:3 | held (above) |
| CLAUDE.md:103-106: "a section per species, each life-history sentence cited to a literature row read against its PDF" | held. Every life-history sentence carries a citation: BT bustard p.106 and mcphail p.5, CH kirsch p.42, CO porter p.67, GR stamford p.16, ST cooney p.C-17. WCT has none, and the sentence does not claim one. Each key is present in `data/literature_evidence.csv`, and round 6 read the rows. |
| README.md:76-77: "species by species" | held |
| tuning-method.Rmd:159-161: the outcomes article "takes them one at a time" | held |
| tuning-outcomes.Rmd:96: "says what it found, species by species" | held |
| tuning-chinook-rearing.Rmd:178: back-link to `tuning-outcomes.html#chinook` | held (anchor at outcomes :184) |

**Fact B: which articles are the method hub's spokes** (8 copies)

| copy | verdict |
|---|---|
| README.md:71-75 | held |
| NEWS.md:3 ("two hubs and their spokes"; method hub links each own-article question) | held |
| `_pkgdown.yml:27-31` (`tuning-method`, then `tuning-stream-splits`) | held |
| `_pkgdown.yml:37-41` (internal `tuning-bayesian-practice`, "a spoke of the method hub", linked from `#bayes`) | held (tuning-method.Rmd:438) |
| `_pkgdown.yml:25` comment ("each first in its section with its spokes after it") | held. It is a comment, and lines 37-38 name the one spoke that sits outside the section. |
| CLAUDE.md:24-29 (method hub, then stream-splits; internal article a spoke of the method hub; spokes open with a back-link; the test holds order and links) | membership, back-links and test description held. The "two or three sentences" clause failed (Findings). |
| CLAUDE.md:97 (`#cuts` answers in brief and links stream-splits) and :115 (`#bayes` links Bayesian practice) | held |
| tuning-stream-splits.Rmd:166 and tuning-bayesian-practice.Rmd:138 (spoke back-links to `#cuts` and `#bayes`) | held |

### Counts

- Changed lines checked: 2, both held.
- Other claims in NEWS.md:3 and README "Learn more" checked: 12, all held (one not re-measured, carried from round 6).
- Copies checked: 14 (Fact A 6, Fact B 8). 13 held. 1 sentence failed (CLAUDE.md:27-28), fragile.
- Outcomes species sections walked: 6. 6 of 6 say what changed, and 6 of 6 address what weakens it (5 name a weakness, chinook states that none points against it).
- Method hub spokes: 2 by `_pkgdown.yml` and the navbar test, out of 4 tuning articles the method article links.
- Hub sections that link a spoke: 3 (`#cuts` 3 sentences, `#bayes` 5, outcomes `#chinook` 4).
