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
