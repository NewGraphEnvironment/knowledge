# Code-check round 6 (#323, round 5's fixes only)

## Checklist read

- index: in full (headings and first sentences).
- code-check.md: "A proxy is not the property", "A guard's scope, escape hatches, and remedies" and "One fact derived
  twice", their prose in full; nothing else in the file.
- planning/active/review-round5.md: its findings and enumeration, to know what each fix answers.

diff read from file

No repository file but this one was written. Nothing ran in the checkout and no database was reached. The tracked
tables were read with R by absolute path (`ch_spawn_scores.csv`, `ch_spawn_run.csv`, `ch_spawn_presence.csv`,
`ch_spawn_known.csv`, `ch_set_methods.csv`, `ch_sets.csv`), along with `data-raw/known_spawning_read.R` and
`data-raw/parameter_sets_spawn_score.R`. bcfishpass's `data/wsg_species_presence.csv` was read at 7bafb952 through
`gh api`.

## Claim by verdict

Common = the run's `groups_common_list` (116 groups); stream = the `stream` branch; lines = `lines_all`.

| where | claim (changed or adjoining) | verdict |
|---|---|---|
| NEWS.md:3 | `default` draws 0.935 of the known spawning lines on the stream lines chinook can reach | holds: common, stream, lines: 1,432.39 of 1,531.29 km = 0.9354; the denominator is known lines on segments `& acc` |
| NEWS.md:3 | "chinook can reach" = the scored access | holds: the scorer's `acc` is `seg$accessible`, which `known_spawning_read.R:128` and the scorer header define as `accessible AND access_ch > 0` |
| NEWS.md:3 | on 0.184 of their length ("their" = the reachable stream lines) | holds: 23,644.42 of 128,777.60 km accessible stream = 0.1836 |
| NEWS.md:3 | adjoining: the score is the known share drawn less the reachable stream length share; fptwg and cwf worse; 17 of 168 better on the lines, 99 on the FISS points | holds (unchanged; `vs_default` worse for fptwg and cwf on lines and FISS, common) |
| research/parameter_sets.md:330 | random length scores about 0; higher is better | holds: score = capture − footprint, and it repeats the definition at line 283 |
| research/parameter_sets.md:330-332 | adjoining: the score cannot say a rule draws where chinook never spawn, only whether its length holds more known spawning than random length does | holds: score > 0 exactly when capture/footprint > 1 |
| research/parameter_sets.md:351 | cwf differs from `default` in more than its 3 % gradient | holds: cwf `spawn_gradient_max` 0.03 against 0.0449; it also differs in MAD groups and in the strict width test of its cw groups. "More than" counts nothing |
| research/parameter_sets.md:351-352 | (it reads fwapg's MAD in place of width in 55 of the groups) | holds: `ch_set_methods.csv` cwf has `mad` in 55 of the 116 common groups (62 of its 145 overall); `ch_sets.csv` names fwapg's discharge table as the source |
| research/parameter_sets.md:352 | this scoring does not part its differences | holds: every cwf difference is applied together in one rule, and no row scores them apart |
| research/parameter_sets.md:351 | adjoining: cwf "worse still" than fptwg | holds: −0.041 against −0.005 on lines; −0.065 against −0.027 on FISS |
| research/parameter_sets.md table caption | `example_cwf` (3 %, MAD in 55 groups) | holds: matches the fixed sentence |
| inst/NOTICE.md:111-112 | `ch_spawn_*.csv` hold, beside the known-habitat aggregates, each group's chinook presence from bcfishpass's `data/wsg_species_presence.csv` | holds: `ch_spawn_presence.csv`'s `bcfishpass_ch` comes from that file at the pin (`known_spawning_read.R:77, 99-108`); the file exists at 7bafb952 with a `ch` column; `ch_spawn_run.csv`'s `groups_bcfishpass_absent` and `presence_disagree` derive from it. No `ch_spawn_*` column carries anything else from bcfishpass outside the parameter files the bullet's earlier sentence covers (`ch_spawn_known` holds km and counts by group, source, kind, branch and access) |
| inst/NOTICE.md:109-112 | adjoining: "never the reaches" | holds: no `ch_spawn_*` table holds a reach |
| inst/NOTICE.md:112-113 | adjoining: "The file is bcfishpass database content, and most of its chinook length is the PSF's spawning lines" | holds. Two files are now named before "The file", but "its chinook length" can only mean the known-habitat file. Not a wrong claim |

## Clean

No issues found. Each of round 5's four fixes holds against the tables, the code and bcfishpass at the pin, and no
adjoining sentence was made wrong.
