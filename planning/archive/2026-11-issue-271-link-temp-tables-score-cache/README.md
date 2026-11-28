## Outcome

Two small fixes to code every run reads, no published number moving. `knw_link_flow()` and `knw_link_width()` now `ANALYZE` the temporary table of segment ids they write (#255); `knw_tune_run()`'s score cache `spec` now records the three `cols` columns (in fixed order) and the walk's flow source `src`, so two readings sharing a `cache_dir` no longer read each other's scores, and a cache with no record at all is read back only for `fwa_gradient`, `mad_pick` and `pick` (#260). Code-check ran three rounds, all clean, none inside a fix. The 168 s of #255 did not reproduce on the database used; the gain there was 4 to 5 times.

## Measurement

Two ids, local database: `knw_link_flow()` 10 to 14 s before, 2.5 s after; `knw_link_width()` 28 to 35 s before, 6 to 8 s after; `knw_link_regulated()` 0.6 s and `knw_link_barrier_dnstr()` 0.4 s, left alone. Rows `identical()` before and after on a fixed set including #161's tie lines. The new cache test fails on `main` for 7 assertions and passes on the branch. Detail in `findings.md`.

## Owed

- The ignored score caches (`data/tune/*_score.rds`, not the grade tables) rescore at the next `0320` under the new
  `spec`, about 50 min for every key on 14 workers (`research/database_builds.md`), and the rewrite replaces the file
  `0322` reads as its regression reference. After it, compare each key's `rules$recommended` and rounded `dev_heldout`
  with the tracked `data/tune/*_tune.csv`; say so at the next retune's start (Al's word starts it).

Closed by: PR for #271
