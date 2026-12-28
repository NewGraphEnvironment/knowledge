# Findings — Bull trout rearing: baseline gradient, width and discharge values (#544)

## Issue context

**If we do it:** bull trout rearing starts its tuning from gradient, channel width and discharge values we can defend from the literature, and each is published with what it rests on. **If we never do:** the published rule keeps leaning on starting values nobody has checked: on the network we publish from, two of its parts were chosen by the start and not by the fish.

## Problem

- link's `default` for bull trout rearing is gradient up to 10.49 %, channel width from 1.5 m, and mean annual discharge (MAD) from 0.021 m³/s. None has a row in `inst/method/baselines.csv`; grayling and chinook have theirs.
- On the minimal network the start steers this key as much as any (`research/baseline_anchoring.md`). The pick is `mad>=0.35|g<=0.1049|none`; the best rule a pick may be is `mad>=0.1|g<=0.2|none`. The start chose the size test and the gradient.
- `data/literature_evidence.csv` holds 70 rearing rows for bull trout. Several put fish above 10.49 %: up to 14.5 % in the Morice (row 190), 14.7 % in the northern Rockies (row 96), and maxima of 22.5 and 23 % in US surveys (rows 98 and 99). The width rows with a value give 1 to 2 m, wetted, from US studies. The one row for a MAD floor records no value.

## Proposed Solution

- Read the bull trout rearing rows, and `research/bull_trout_juveniles.md` and `research/bull_trout_forms.md`, against the three values. Add sources where a value has none.
- Propose a baseline for each, with its source, purpose and standing (`grounded`, `borrowed` or `placeholder`), as rows of `inst/method/baselines.csv`.
- Retune from the proposed baselines and report the pick beside the picks from link's `default` and from the flow start (#141's check). Whether a published threshold moves is decided at the plan gate.
- File any change to link's `default` in link.

Not here: spawning's values, which wait on redd evidence (#33), and the near-river exception, left out for chinook too (#331).

Relates to #139, #141, #331, #33


## Found while planning (2026-12-28, read-only)

- **The start's gradient is what moves the pick.** Repicked from the saved tables (`knw_tune_repick()`), a width start of
  1, 1.5 or 2 m and a flow start of 0.021 m³/s give the same one-SE pick at each gradient, on both readings, because
  every region rule reads MAD and each larger than 0.021. A MAD start of 0.1 would change it, but no source gives one.
- **15 % does not lessen the anchoring by the parts count.** On the published network the pick from 15 % is
  `mad>=0.15|g<=0.15|none`, still two parts from the best allowed `mad>=0.1|g<=0.2|none`, though closer in deviance (30.6
  behind against 65.3). On #92's network today's start picks the best allowed; 15 % does not (39.8 behind).
- **At 1.96 SE** the published network's pick is `mad>=0.1|g<=0.1049|none` from today's start, `mad>=0.1|g<=0.15|none` from
  15 % and `mad>=0.1|g<=0.2|none` from 20 %.
- **`link`'s own reading** (its `research/habitat_thresholds.md`): bcfishobs gives a P95 gradient of 12.5 % for bull trout
  and 13.1 % pooled with Dolly Varden, all life stages; its 13.49 % in `default_tuned` was retired; "the current 0.1049
  has no source".
- **`link`'s 0.021 m³/s** (its `research/habitat_discharge.md`) is the median MAD of stream segments with a modelled
  channel width within 0.1 m of 1.5 m, on fwapg's flows; on wet's flows it would be 0.023.
- **Held PDFs scanned** for gradient, width and flow (24 sources, text layer only, so a scan with no text reads as no
  hit): D'Angelo and Muhlfeld 2011, Mochnacz 2021 and Cope 2007 bear on the values and have no bull trout rearing row for
  them. No held source gave a mean annual discharge.
- The evidence table's register rows for these values are 95-109, 122, 124, 190, 474, 482, 483 and 485-489.
- **Washington's 2019 fish passage manual (row 1163, p. 10-7)** calls 20 % "the upper limit of spawning and rearing
  habitat" for resident trout and bull trout/Dolly Varden: expert judgement, coded `access`, so the first draft of this
  plan missed it and the Plan review found it. A search of the access rows for "rear" finds no other bull trout one.
- A 3 m width start gives the same one-SE picks; at 1.96 SE it switches the pick to `width>=3` from 15 % and 20 %.

## Phase 1: the rows read against their PDFs (2026-12-28)

Each cited or named row was read in its PDF's text, with a render where a figure or sign mattered. Every quote stands.

| row | verdict | fix |
|---|---|---|
| 96, 97, 98, 102, 107, 108, 190, 474, 1156, 1160, 1163 | correct | none |
| 95 | "closest literature number to 10.49 %" is false (14.5 and 14.7 % are closer); it is a cut in the network, both species pooled | note |
| 99 | Trotter gives no life stage | note |
| 105 | "juvenile occurrence": the original counts any bull trout | note; also `research/habitat_literature.md` |
| 106 | the source also cites Zurstadt 2000 | `cited_source` |
| 122 | "August" flow: the paper says average summer flow | note |
| 124 | the search is wider now | note |
| 482, 486 | "only fitted effect" is no longer so (Rich 2003, D'Angelo and Muhlfeld 2011) | notes |
| 487 | the figure's bull trout curve ends at about 0.98 at 15 %, so about 2 % of juvenile sites are steeper, against the paper's <1 % for the species' records | note |

- **Bustard and Schell p. 106, the sentence after row 190's quote:** channel widths at the same 33 rearing sites ran from
  1.5 m to 53 m. link's 1.5 m floor is the narrowest rearing channel seen in the Morice: a sighting, not a limit, so the
  row stays the placeholder the owner chose.
- **Three papers filed** (`Fisheries/habitat_modelling`, the plan's limit): Rich et al. 2003 (bull trout from 1.0 to 15.6 %
  gradient and 1.0 to 6.8 m wetted), Dunham and Rieman 1999 (only in streams over 2 m; no relation with gradient; present
  to about 16 % in Fig. 8), Rieman and McIntyre 1995 (none under 2 m, one earlier record at 1.5 m; throughout the range of
  gradients to nearly 14 %).
- **Evidence toward a lower limit, not in the plan:** Hagen 2008 p. 17 puts Idaho rearing under 10 % gradient, citing those
  two studies, which do not say it; and puts adfluvial production in the Arrow Lakes tributaries at 7 % or less. Neither moves
  the owner's 15 %; both are named in the register row.
- **The two life-history files** say they are no source for thresholds and give none for the three values.
- **Search** (one pass): the `bull_trout` and `habitat_modelling` stores (six questions, top 8, hybrid), the text of the 173
  PDFs of `species/bull_trout` for a mean annual discharge, width or gradient range, eight web searches. No source gives a
  mean annual discharge limit. Not filed, for a new issue: Ripley et al. 2005, Watson and Hillman 1997, Ziller 1992, Parkinson
  and Haas 1996, Al-Chokhachy et al. 2010, Rodtka et al. 2015, Isaak et al. 2022 (reuses the 15 % and 0.0057 m³/s cuts).

## Phase 2: control (2026-12-28)

- Evidence staged as clone copies; md5s equal the summary's `evidence_md5` and the ledger's `md5_fish`. link v0.117.1 is
  the newest tag. DEV control: 2.6 min, both keys keep the published pick from both starts.
- **Control:** every score equal to the published tables (largest difference 0 over 8,385 and 7,095 rules), both picks the same.
- **Proposed** (`START=register`, 3.0 min): every score equal to the control's; both starts pick `mad>=0.15|g<=0.15|none`, 30.6
  behind (SE 42.3); the offline repick agrees, and gives the same rule on #92's network, 39.8 behind (SE 43.2). The plan's
  forecast held on every number.
- **The start still chooses:** two parts from the best allowed on the minimal network before and after; on #92's none before
  and two after. The proposed start itself scores a little worse than link's (236.9 behind against 224.9), both outside the region.
- **Restore the bug** (functions patched in memory): the link comparison's tolerance raised to 1e9 fails the bull trout, chinook
  and grayling link checks; the cited row's stage taken from the register fails the bull trout and chinook source checks;
  dropping `rear_mad_min` or adding a spawning row fails the row-count test. As written, 12 of 12 pass.
- **An error that cost a retry:** the first edit of the evidence table put commas into unquoted notes; the script's own
  field-count check caught it after the write. The script now edits cells and writes last.

## Phases 1 and 3: closing checks, 2026-12-28

- **Filed:** three papers (`scripts/logs/rag/20261228_0270_habitat_modelling_544_{dryrun,live}.log`), 1,332 evidence rows (after the review),
  `scripts/0280` passes on all of them and on 703 research quotes (`scripts/logs/habitat/20261228_literature_verify*`)
- **Store:** `habitat_modelling` 520 documents to 523, three added, none dropped; the bucket still held the copy the update
  started from when it was pushed
- **Suite:** 82 jobs, 4,098 expectations, 0 failed, 5 skipped (a schema, a newer fresh and ignored files not on this machine)
- **Lint:** one long line added by a new test, wrapped; none left that `main` does not have
- **Sources not filed:** #547. **`link` proposal:** drafted (`link_proposal_draft.md`), not filed: the filing was refused by
  the session's permission check and waits for the owner

## Code-check round 1, 2026-12-28

Two reviewers (`review-round1.md`, evidence rows against PDFs; `review-round1b.md`, prose and numbers). All findings real, each
probed in the PDF or the table before it was fixed. The one that bears on the owner's answer:

- **A 10 % reading exists.** `link`'s 10.49 % is how its habit writes 10 %. Rieman and McIntyre 1995 Fig. 3 plots no bull trout
  above 10 % (six steeper reaches empty), though its text says "throughout the range"; Dunham and Rieman 1999 Fig. 8 plots
  them in six reaches from about 11 to 16 %; Hagen 2008 and Rich et al. 2003 (p. 1060) both read the two as a 10 % limit.
  Phase 1 had recorded this as "the two originals do not bear it out", which was wrong for the first. Rows 1318, 1321 and the
  register's note are corrected, and rows 1330 and 1331 hold Rich et al.'s sentence. The case for 15 % still stands on fish
  found between 10 and 16 % in the Morice, Montana and Idaho, but the owner answered without this (Open decisions).

## Code-check round 2, 2026-12-28

Four findings, three inside round 1's fixes (`review-round2.md`); all real. Mochnacz 2021 had been read from chapter 4 alone: its
chapter 2 fits juvenile occupancy that nears zero at 10 % (Fig. 2.3, checked in a render), now row 1332. Rich et al.'s four
models do not all carry the tributary's slope (Table 1). The page said "about as steep as" where the papers say "above".
Since a round has found defects inside a fix, the loop ends by enumeration, not by a quiet round.

## Code-check round 3, 2026-12-28

An enumeration by two reviewers: 138 statements of the evidence rows and the register (`review-round3.md`) and 136 of the prose and
tests (`review-round3b.md`). Eight findings, all real, each probed in its source. What they add for the owner:

- `link`'s own held-out test in BC (its `research/habitat_scoring.md`, step 5) took the steps from 10.49 to 13.49 % and not the one to
  14.49 % (8 records where about 25 were expected). Corrected in round 4: it counts bull trout and Dolly Varden together.
- The 10 % reading is weaker than round 1 had it: Dunham and Rieman 1999 includes Rieman and McIntyre 1995's patches and adds
  the steep reaches with fish, and Mochnacz 2021 says its models did poorly at 8 to 10 %.

## Code-check round 4, 2026-12-28

An enumeration of 114 statements (`review-round4.md`): two findings, both in round 3's text on `link`'s test. It counts bull trout and
Dolly Varden together; without the Babine groups (BABL, BABR), nearly all Dolly Varden, its first two steps read 0.49 and 0.40
against a bar of 0.5, where all eight groups read 0.60 and 0.71 (recomputed here from `link` v0.117.1's
`data-raw/logs/habitat_score_284/bands.csv`, held out, any stage, added). For bull trout alone it settles neither 10.49 nor 13.49 %.

## Code-check round 5, 2026-12-28

An enumeration of the 42 statements round 4 changed and their copies (`review-round5.md`): one finding, inside round 4's fix. The
share of `link`'s test records that the tuning scores is about one in ten, not four in ten; the number is cut, since the sentence
needs only that some are shared. The loop ends here, on enumerations of 138 and 136 (round 3), 114 (round 4) and 42 statements.
