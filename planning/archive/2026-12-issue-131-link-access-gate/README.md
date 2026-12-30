# Tune on the visits link's access lets in (#131)

## Outcome

The tuning leaves out electrofishing visits above natural barriers, though `link` opens such water where fish records or confirmed habitat lie
above. `knw_link_lifts()` now reads what each opened barrier rests on, and `knw_access_gate()` lets a visit above one count only where the
barrier would still be open without that visit's own survey, so its own catch never decides. `knw_tune_run(gate = )` tunes on the result;
no published run uses it. Westslope cutthroat rearing was tuned on it beside today's visits, and the published definition holds up. The
write-up is [`research/access_gate.md`](../../../research/access_gate.md); using the gate for every species is #558.

What the review taught: two things meant to describe one place, or one run, are read from two sources and assumed to agree. A visit's access
was its segment's while its barriers were looked up at its own point; a barrier with no watershed codes fell out of a join; a record whose
key a reload had changed read as lost; a score cache did not say which code made it. Each check now compares both sides, and the build stops on
one disagreement.

## Measurement

- Cutthroat: 1,809 to 2,978 visits, 577 to 1,121 with cutthroat, and 6 to 13 watershed groups with both outcomes.
- The published definition (mean annual discharge 0.03 m³/s or more, slope to 25 %) is a close call in all four readings; `link`'s `default` is
  outside in all four, by 1.1 to 1.4 standard errors.
- The gate's own pick (1.5 m wide, slope to 30 %) leaves the close calls without 16 visits on ground steeper than 20 % and in today's six groups. A
  30 % limit with the flow floor stays, so the slope limit is not settled.
- Every lift equals the published build's (740 for cutthroat, 733 for bull trout), and access agrees with the barriers left on every visit of nine species.
- Today's filter gives back all seven published populations, and today's reading the published cutthroat run, 7,224 definitions to six decimals.
- Wrong turns: the write-up first said the 30 % limit goes with the 16 visits (one definition does), then that the database had lost 29 cutthroat
  records (they have new keys). Access first agreed on all but 0.08 % of visits with those at a barrier's foot set aside; it now agrees on all.
- Today's filter misses barriers with no watershed codes, so up to 5 empty visits a key (cutthroat none) count that should not: in #491.
- Defects restored on purpose: 22, of which 21 made a test fail and one changes nothing. Review: 5 rounds, ended on an enumeration (`review-verdict.md`).

## Evidence

`scripts/logs/habitat/20261229_access_gate_*`, `data/tune/access_gate/`

Closed by: the pull request for branch 131-tune-on-link-s-access-with-its-overrides
