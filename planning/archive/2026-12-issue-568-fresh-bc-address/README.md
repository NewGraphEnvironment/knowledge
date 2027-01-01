## Outcome

The readers and links of the public `fresh-bc` files now name `https://fresh-bc.data.a11s.one/` (#568): the NuSEDS
reader, the README, the notice, the FDIS provenance note, the methodology article's flow figure (`method.rds`, rebuilt)
and the FDIS extract in three articles' reference lists, through one URL change on its item in the group library. The
records of past runs keep the address they read, and the old address keeps working. The refused-file check of the review
grades now asks at both addresses. The published copy of the provenance note is updated with the next FDIS publication.

What was learned: the two addresses serve the same bytes, so an old-against-new hash comparison passes an edit that was
never made. The proof also printed which base address each run read, a point the plan review raised.

## Measurement

- NuSEDS records file read at both addresses: sha256 `ecc4716f…`, 421001 rows, each run showing its own base address.
- `method.rds` rebuilt: every element identical to the old bundle but the flow figure (identical once the address is
  replaced) and the build stamp.
- Bibliographies: one line changed in each of three files; the other three files the script writes came out byte for
  byte.
- Tests: 4776 passed, none failed, 4 skipped. Code review: three rounds, all clean.

Closed by: the pull request for branch 568-read-the-published-fresh-bc-files-at-the
