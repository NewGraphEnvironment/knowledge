# Findings — research/habitat_literature.md: consolidate under the length limit (#553)

## Exploration, 2026-12-30

Read at `1e257507`.

- 3,832 prose words. By section: header and scope 349, "What these thresholds are" 91, "Where the modelled values
  come from" 140, chinook's baselines 1,249, bull trout rearing's 1,436, bull trout literature 299, corrections 86,
  timing 62, how a quote is verified 120. The two baseline sections hold 2,685.
- Citers: `inst/method/baselines.csv`; `research/access_gradients.md`, `baseline_anchoring.md`, `bt_spawning.md`,
  `bull_trout_forms.md`, `bull_trout_juveniles.md`, `bull_trout_migration.md`, `bull_trout_redds.md`,
  `ip_models.md`, `README.md`; `research/tuning/blocks/bull_trout_rearing.yml` and its generated page. No test, R
  file or vignette reads the file. The generated page names it in prose and does not pin its bytes.
- Duplicates: `research/baseline_anchoring.md` ("Chinook rearing: a baseline from the literature", "Bull trout
  rearing: a steeper start") holds both retunes' pick tables. The header of `scripts/0280-literature-verify.R`
  documents how a quote is matched. The row corrections listed under "The rows checked" are partly in the rows'
  notes and partly in the #331 archive README; each needs reading before it is cut.
- Superseded: the "< 2 m wetted is the lower limit" bullet, against rows 1314 and 1320 (#544); the truncated coho
  timing key, which `data/life_history_timing.csv` no longer holds.
- The evidence table has 1,346 rows and 17 species codes; the 2026-12-29 gate log verifies every quote (814 text,
  340 table, 123 OCR, 9 abstract) and passes 60 `none` rows.

## Issue context

**If we do it:** `research/habitat_literature.md` is back under the research-file length limit, so a reader finds what the literature says about chinook and bull trout habitat limits without reading two reviews in full. **If we never do:** the research-file check flags it at every pass, and each species' baseline review makes it longer.

`research/habitat_literature.md` holds 3,832 prose words, over the 3,000-word limit (research-file check, 2026-12-30). #544 added bull trout rearing's baselines beside chinook's (#331), and #547 extended them (PR #562, merged 2026-12-30). Consolidate it: revise each statement in place, delete what a later finding superseded, and keep each measurement's date and the issues it came from. `research/baseline_anchoring.md`, `research/bull_trout_redds.md` and the bull trout rearing page's block name its sections by heading, and `research/access_gradients.md` quotes it, so search for a heading or that sentence before changing it. #547 (backlog move 79), which this waited on, has merged.

Move 81 of `planning/backlog.md` (batch 100), its own umbrella. Start it with `/planning-init 553`.

## Resume, 2026-12-30: main merged, nothing the plan names had moved

`origin/main` added only eight lines to `scripts/README.md` (PR #567). The research file is unchanged since the park.

## Phase 1: baseline

Prose words at `1e257507`, the research-file check's counting (`research_check.sh`): 3,832, `FLAG words`. By section:
header and scope 349, "What these thresholds are" 91, "Where the modelled values come from" 140, chinook's baselines
1,249, bull trout rearing's 1,436, bull trout literature 299, corrections 86, timing 62, quote check 120.

What each citer takes (`git grep -n habitat_literature`, outside `planning/` and `scripts/logs/`):

| citer | takes |
|---|---|
| `inst/method/baselines.csv` (CH spawning width) | the 4 m width read as standing in for discharge, a screening device |
| `research/access_gradients.md` | the sentence "BT has no cited source anywhere in bcfishpass", quoted |
| `research/baseline_anchoring.md` | the headings "Chinook's baselines" and "Bull trout rearing's baselines" |
| `research/bt_spawning.md` | Bustard and Schell 2002, 1 to 4 % |
| `research/bull_trout_redds.md` | the heading "Bull trout: what the literature does and does not give", for the thresholds |
| `research/ip_models.md` | the status of the bcfishpass thresholds (screening values) |
| `research/tuning/blocks/bull_trout_rearing.yml` and its page | two Idaho papers and one fitted curve, under "Bull trout rearing's baselines" |
| `research/bull_trout_forms.md`, `bull_trout_juveniles.md`, `bull_trout_migration.md` | spawning gradient and channel size |
| `research/README.md` | the file's index row |
| `NEWS.md` (two released bullets), `planning/backlog.md` | the two baseline headings and the file's name; history, not edited |

## Fold, 2026-12-30: what it measured (ledger still owed)

- Prose words 3,832 → 2,859, research-file check `OK` (2,850 ceiling: 9 over after the last restoring pass, so
  one more trim is owed). By section: header and scope 349 → about 230, chinook 1,249 → about 850, bull trout
  rearing 1,436 → about 1,200.
- Light rewording of the two baseline sections saves little: 3,832 → 3,600 by folding the two picks tables,
  → 3,526 by a sentence-level rewrite. The rest came from removing statements the file or a named file holds and
  from cutting wording. The plan's chinook estimate (700 to 800) and bull trout's (1,000 to 1,150) were not met.
- A first wording pass at 2,850 had lost meaning in several places (who a floor applies to, which start a pick
  moved from, "mean annual" on Woll's flow, "no start holds" the exception); they were put back. The Phase 4
  read of old against new is where the rest would show. A rewrap script also flattened the spawning-gradient
  nested list; restored by hand, and check the rendered list again.
- For the ledger:
  - The 2026-12-29 gate log predates three #547 commits to `data/literature_evidence.csv`; only the `note`
    field of rows 98, 124, 482, 486, 1335 and 1342 changed, so its pass still covers every quote and value.
  - "Porter et al. (2008) found bull trout catch per effort highest in steeper streams" rests on evidence data
    row 102 (p. 66), which the file never cited. The claim moved without adding the row (the plan allows no new
    references).
  - Porter 2008's page reference "pp. 15-16" for its Interior Freshwater Ecoregion fit leaves the file: the
    rows' region field carries the correction and `ip_models.md` states the region without pages; the page
    numbers are otherwise only in the #331 planning archive.
  - The scope paragraph now says a quote was found in the cited PDF "or abstract": 9 rows are verified against
    an abstract only.
