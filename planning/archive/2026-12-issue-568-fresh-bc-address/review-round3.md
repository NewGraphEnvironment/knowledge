## Checklist read

- code-check-python.md: in full.
- code-check-r.md, read by heading: "A URL handed to a reader goes through R's 60 s connection timeout", "A `data-raw/` script must load the source tree, not the installed package", "Regenerated binaries churn git even when nothing changed", "Under `R CMD check`, tests run from a temp dir against the INSTALLED package", "R's default curl user-agent fails on canada.ca, and the error names HTTP/2, not the agent". 137 of 142 headings not read.
- code-check-shell.md, read by heading: "`aws s3 cp` cannot tell a missing key from a missing bucket", "An S3 multipart ETag depends on the uploader's part size, so try every size that gives its part count", "`curl -o` without `-L` saves the redirect page as the download". 78 of 81 headings not read.
- code-check-spatial.md, read by heading: "GDAL caches a failed `/vsicurl/` open, so an in-process retry sends no request", "Test HTTP range support by a 206, not by `Accept-Ranges`". 101 of 103 headings not read.
- code-check.md: the prose of all 14 headings under Mechanisms, plus "Percent-encode a URL at construction, not at consumption", "A preview flag is only safe if it previews", "Documentation Staleness", "A link to a repo-hosted artifact must be *tracked*, not merely present", "\"Public bucket\" ≠ listable: GetObject vs ListBucket". 20 of 39 headings not read.

index, diff and changed files read from file.

## Clean

No issues found.

What was checked, all read-only:

- Consumers of `data-raw/nuseds_dates_read.R`: `timing_nuseds.R`, `nuseds_dates_check.R`, `coho_upper_fraser_records.R` and `nuseds_psf_compare.R` all source it and take the address from `nuseds_read()`; none builds or matches the old one itself.
- `data-raw/review_grade_check.R` is in the review grades' code token: the new URL matches neither path pattern `test-review_grade.R` scans the script for, and the two status codes are integers, so `vapply(..., integer(1))` holds.
- `data/fdis_README.md` is consumed only by `scripts/0299-fdis-publish.R`, which uploads it; I found no pin of its bytes in the tracked code.
- Both addresses, HEAD: same ETag and length for `fdis/README.md`, the NuSEDS v1 README, manifest and records file, and the FDIS v2 manifest; `habitat/review_grade/manifest.json` answers 403 at both. Repeated GETs at the new address were all cache misses, so a republish under the same path showed no stale-copy risk in this probe.
- `method.rds` against `b4997a01`: only `svg$flow` (equal once the address is replaced), `meta$written` and `meta$commit` differ.
- The eight tracked `.rds` files: the only old-address hit is `method.rds`'s `meta$flow_load`.
- Old-address search of tracked files outside `planning/archive/` and `scripts/logs/`: the accepted run records and research pages, the S3 line of the refused-file check, and `planning/` text about the move.
- The three bibliographies named in `NEWS.md` are the ones that hold the FDIS extract entry.
- `NEWS.md`, `planning/active/` and the branch's commit messages: searched for home paths, host names and private repository names; nothing found.
