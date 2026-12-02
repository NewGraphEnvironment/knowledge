# Plan review — #317 (2026-12-02, a Plan agent reading the plan against #317, #70 and the code)

Blockers raised: 0
Owner forks: 0

No blocker. The mechanism works with the code: the layer's `NEW_WATERSHED_CODE` takes 0230's 45-digit filter, the
snap block, `knw_fdis_place()`, `knw_link_place()` and `knw_parent_read()` all take arbitrary points.

| # | kind | finding | verdict |
|---|---|---|---|
| 1 | Gap | 0230's drops are `knw_fdis_quality()`'s, not `knw_fdis_place()`'s: far snap and 1:50k mismatch | probed (`R/fdis_quality.R:45-48`): both dropped, each a funnel line |
| 2 | Gap | neither source carries the right group; the workbook's is the harvest group | the script takes the group from the snapped line (as 0230); sites outside link's groups counted |
| 3 | Gap | workbook rows repeat across harvest groups (469 rows, 353 sites); dates mix Excel serials and d/m/y | one row per `site_key` and 0250's date parser, both in the script |
| 4 | Assumption | same-survey match order; undated sites; one-to-one pairs; same place on another date | the match takes same-date candidates first, then the nearest; undated sites get a funnel line and leave the main population; the layer/FDIS check keeps one pair per FDIS visit; sites within 100 m of an FDIS visit on another date are counted |
| 5 | Assumption | which coordinates | GIS UTM (every row; field UTM on 20,841), stated in the header; no field-UTM sensitivity |
| 6 | Assumption | the layer/FDIS pairs show shared records, not a second reading | taken for the write-up: provenance, not a yardstick; the main result adds sites, places and years on the same card |
| 7 | Gap | which side | the site card puts the UTM at the site's downstream end (guide p. 8): the site's segment, the one its point starts in; access and flips read there |
| 8 | Gap | where the 30-pair floor applies | agreement rows and flip rows (and a flip band) under 30 print counts only; the workbook slice reports its overall agreement |
| 9 | Assumption | sites cluster by report | each agreement row carries its count of reports |
| 10 | Gap | #235's checks: flow load, git stamp, provenance, funnel partition, zeros, snap band | flow load, git stamp, md5 of the read, zeros re-read and snap band already in; a funnel partition check added |
| 11 | Gap | the stream-name test is unused | added: the layer's and workbook's gazetted name against the picked line's |
| 12 | Assumption | walks write to the shared cache and may run long | named in OUTPUT; the run goes in the background on the host |
| 13 | Assumption | host inputs (`sites.rds`, internet) | the layer is read once and passed as `LAYER_RDS`; `sites.rds` md5 compared across the two machines before the run |
| 14 | Acceptance | proofs vs rules (50 vs 100 m, cache vs re-read, workbook years 2001-2021) | the proof numbers are re-measured by the run; `.gitignore` comment corrected; years written as the run reports them |
| 15 | Scope | write-up: no before/after; teach the principle; read writing.md | the table sets this check beside #121's and #235's; writing.md read before drafting |

## Files the plan names

data-raw/sample_site_gradient_check.R
data-raw/pscis_gradient_check.R
scripts/0230-fdis-load.R
R/fdis_place.R
R/fdis_quality.R
R/link_place.R
R/parent_read.R
R/site_gradient.R
research/field_gradient.md
research/fdis_export.md
research/README.md
inst/NOTICE.md
.gitignore
