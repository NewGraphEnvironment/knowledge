## Outcome

Bull trout rearing's three starting values were read against the literature and recorded in `inst/method/baselines.csv`: gradient
15 % (`proposed`, in place of `link`'s 10.49 %), width 1.5 m and discharge 0.021 m³/s (placeholders). The tuning was rerun from
them; the published rule does not change and is picked again at the next full retune (#491). Three papers were filed and 22
evidence rows added. The case for and against each value is `research/habitat_literature.md`, "Bull trout rearing's baselines", and
the retune is in `research/baseline_anchoring.md`. Sources left to read are #547.

What was learned: a source has to be read whole before it is called for or against a value. Five review rounds each found a claim
made from part of one (the text and not its figure, one chapter of a thesis, a test that pooled two species), and the evidence
toward a limit near 10 % came out of those rounds, not the first reading. The owner was asked again and kept 15 %.

## Measurement

- **Pick on the published network:** `mad>=0.35|g<=0.1049|none`, 65.3 behind the best (SE 73.7), from `link`'s start;
  `mad>=0.15|g<=0.15|none`, 30.6 behind (SE 42.3), from the proposed one. On #92's full network: 0.6 behind (SE 9.9) before, 39.8
  (SE 43.2) after. Every rule's score is the same from both starts (8,385 rearing and 7,095 spawning rules).
- **Wrong turns kept:** the first reading said neither Idaho study bore out a 10 % limit; one plots no bull trout above 10 %. The
  Northwest Territories thesis was called a null; its second chapter has occupancy near zero at 10 %. `link`'s held-out test was read
  as bull trout alone; it counts Dolly Varden too, and without the two Babine groups its first two steps read 0.49 and 0.40
  against a bar of 0.5, not 0.60 and 0.71.
- **Suite:** 4,098 expectations, 0 failed, 5 skipped.

## Evidence

- `scripts/logs/habitat/20261228_*bt*`, `20261228_baseline_repick-BT_rear.*`, `20261228_literature_verify*`
- `scripts/logs/rag/20261228_*544*`

## Owed

- File the request that `link` take 15 % as its bull trout rearing gradient (`link_proposal_draft.md` in this archive)
- `link`'s decision on the proposed gradient; once `link` takes it, the row's `link_version` moves from `proposed`
  to that version
- Mark #544's place in #139's member table done by hand once the PR merges

Closed by: the pull request for branch 544-bull-trout-rearing-baseline-gradient-wid
