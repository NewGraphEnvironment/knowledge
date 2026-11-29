## Outcome

Backlog move 15 (#236, one member: #235), the gradient track's (#70) second field check. `data-raw/pscis_gradient_check.R`
places every PSCIS assessment on link's streams as link 0.78.2 places it (owner's decision (a): link keeps no PSCIS
placement in its output, so the script reproduces it and link#529 asks link to keep it), reads the full-network
segment above and below each crossing and each one's minimal parent gradient, and compares the crews' `stream_slope`
with them through #121's statistics. What the slope is was settled from the 2011 field guide (p. 12): a clinometer
reading on either side of the culvert, side and length unrecorded. The write-up is `research/field_gradient.md`.
The review changed the result's framing: the 772 zero slopes gather at open-bottom structures and unconfirmed
crossings, and reading every stratum again on slopes above 0 showed the published gradient tracks crews' slopes about
as well as FDIS site gradients (0.685 against 0.678), not worse.

## Measurement

On the published builds (minimal run `20261102_203300-60ab009d`, full run `20261103_163715-269b585a`):
- Placement reproduces link exactly where link's output can be checked: 10,121 of 10,121 PSCIS barrier rows and
  11,492 of 11,492 leftover working-table picks within 1 m on the same blue line; 86.8 % of 10,919 placed crossings
  with a slope "confirmed" (over the 70 % set before the run, mostly agreement with link's own placement); the
  independent name test 66.8 % of 1,719.
- Stream branch, 10,583 crossings: rank r 0.581 against the published parent gradient (0.685 on the 9,811 with a slope
  above 0), 0.547 against the Atlas line; the full segment below ties the published reading. Flips at the published
  limits from 0.8 % (WCT) to 28.1 % (CO); leaving out zeros moves none by more than 1.4 points.
- Wrong turns kept: the first write-up claimed the published gradient beats the full segment's own and that a
  crossing's slope is "the noisier reading"; rounds 1 and 3 showed the first unsupported and the second an effect of
  zeros concentrated by structure type and confirmation.

## Evidence

`scripts/logs/habitat/20261129_pscis_gradient_check.txt` (knowledge 84a19d8); `planning/archive/2026-11-issue-236-pscis-stream-slope/claims-enumeration.md`
for the claim-by-source check; the per-crossing table stays in the ignored `data/pscis_gradient/`.

## Owed

- Mark #235 done in #70's Members table, and name the next member (FISS workbook gradients, waiting on #34).
- The stand-in placement replaced when link keeps the table.

Closed by: the PR for #236 (Closes #235, Closes #236)
