# Enumeration ending the code-check loop (#248), 2026-11-29

Round 4 found a defect inside round 1's fix (an inherited `GIT_LITERAL_PATHSPECS` / `GIT_NOGLOB_PATHSPECS` turned
0225's input globs into literal names, so the dirty check and the stamp saw only the script). The mechanism the rounds
named: a guard taking its list from a second source that agrees with what it guards only in the normal case (files
present, a passing reconcile, a named database, git's default pathspec mode).

The candidate set, by construction: every refusal the branch adds or changes. 0225 (all new): 19 refusal sites; 0220:
the stage A row `site_gradient_raw_outside_0_1`; 0250: its three reconcile refusals; `.knw_fiss_gradient_pct()`'s NA
rule. Each was planted in a scratch worktree at 60d0327 (removed after) and run; the script stated what fired.

| guard | planted defect | result |
|---|---|---|
| 0225 baseline | none | writes both layers |
| 0225 `:98` GeoPackage rows vs reconcile | a row dropped; the GeoPackage deleted and committed | fired (153 vs 154; 0 vs 154) |
| 0225 `:105` no-fish in layer vs `fiss_sites_<wsg>.csv` | one `nfc` TRUE flipped in the CSV | fired |
| 0225 `:109` `nfc` NA vs reconcile | one NA filled in `_all.csv` | fired |
| 0225 `:133` `site_key` across groups | a COTR key copied into LNTH's layer | fired |
| 0225 `:160` point in own polygon | a no-fish point moved out of its group | fired |
| 0225 `:124` same columns | a column dropped from one layer | fired |
| 0225 `:85` reconcile row present | `nfc_na_no_step2` row removed | fired |
| 0225 `:81` reconcile gate | a FALSE row; the file removed; the gradient row removed (pre-#248) | fired, all three |
| 0225 `:43` groups found | every manifest removed | fired |
| 0225 `:61` dirty check | input edited, untracked file added; (round 1) input deleted | fired, all three |
| 0225 `:55` git failure | `GIT_LITERAL_PATHSPECS=1`; `GIT_NOGLOB_PATHSPECS=1` | fired (git refuses `--glob-pathspecs`) |
| 0225 `:64` stamp | (round 1) a committed manifest removal | stamp moved to the removal commit |
| 0225 `:139` database | an unknown service | fired |
| 0220 stage A gate | a site's first gradient set to 1.5; to -0.02 | fired both, no site table written |
| 0250 `:73` `:76` `:81` | reconcile removed; a FALSE row; the gradient row removed | fired, all three (round 1) |
| `.knw_fiss_gradient_pct()` | the old pass-through restored | tests red (Phase 1) |

Not planted, by inspection: `:39` (run from the repo root), `:93` (a malformed `with_coords_placed_clipped`), `:129`
(CRS and group codes, fixed by construction), `:151` (a group with no FWA polygon), `:175` (write read-back), and
`:100` ("no GeoPackage, but sites were clipped"), which `:98` always reaches first: harmless, left as is. None of
these is a list taken from a second source.

After the enumeration 0225 was rerun at 60d0327: two runs, same md5s; content equal to the earlier build but the stamp.
