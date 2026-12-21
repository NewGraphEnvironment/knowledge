## Outcome

`scripts/0150-store.R` now holds the checked PDF reader for a store `build` or `update`: with `UV_CONSTRAINT` unset it
sets it to `scripts/uv_constraints.txt` (`R/pdf_reader.R`), and leaves a value the caller set as it is. The owner chose
this over waiting for cred at the plan gate; the helper goes when cred holds the reader's version. The hard part was
checking a caller's value: a helper that read it by R's rules passed values `uv` cannot open, and one that copied
`uv`'s reading of `file:` URLs did too. It now reads no URL, so a local entry must be a file at its literal path.

## Measurement

- A `mirai` worker that had loaded `ragnar`: `markitdown` 0.1.5 after the helper, 0.1.10 without it.
- One two-column article built into two scratch stores: 0.047 % of tokens over 25 characters after the helper, 15.476 %
  without it. Nothing was pushed.
- 457 constructed `UV_CONSTRAINT` values judged by the helper and by `uv`: before the last rebuild 5 passed that `uv`
  could not open; after it 0, and the 69 the helper stops though `uv` opens them are all `file:` URLs, by design.

Distilled into `research/pdf_reader.md`; the rest is in `findings.md` and `review-enumeration.md` here.

Closed by: the pull request for branch 447-0150-build-and-update-take-the-pdf-reade
