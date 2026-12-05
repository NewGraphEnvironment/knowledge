test_that("each source is a line or a point, and FISS, PSF or other", {
  s <- c("FISS spawning points", "Pacific Salmon Foundation", "Pacific Salmon Foundation; expert",
         "pse_spawning_points_Chinook(PSF)", "Pacific Salmon Explorer - Skeena Spawning Lines",
         "spawning_lines_fraser(PSF)", "fish observation point", "CWF WCRP", "Workshop")
  x <- .ks_source_class(s)
  expect_identical(x$kind, c("point", "line", "point", "point", "line", "line", "point", "line", "line"))
  expect_identical(x$source_class, c("fiss", "psf", "psf", "psf", "psf", "psf", "other", "other", "other"))
})

test_that("overlapping and touching reaches on one line merge, other lines stay apart", {
  u <- .ks_union(c(1, 1, 1, 2, 1), c(0, 50, 100, 0, 300), c(80, 100, 150, 10, 400))
  expect_identical(u$blue_line_key, c(1, 1, 2))
  expect_identical(u$from, c(0, 300, 0))
  expect_identical(u$to, c(150, 400, 10))
})

test_that("a reach inside another adds nothing, whatever the order", {
  u <- .ks_union(c(5, 5), c(10, 0), c(20, 100))
  expect_identical(nrow(u), 1L)
  expect_identical(u$to - u$from, 100)
})

test_that("a reversed or missing reach is refused", {
  expect_error(.ks_union(1, 10, 10), "at or below")
  expect_error(.ks_union(1, NA_real_, 10), "missing")
  expect_identical(nrow(.ks_union(numeric(), numeric(), numeric())), 0L)
})

test_that("overlap counts each segment's length inside the merged reaches", {
  seg <- data.frame(blue_line_key = c(1, 1, 1, 2), downstream_route_measure = c(0, 100, 200, 0),
                    upstream_route_measure = c(100, 200, 300, 50))
  iv <- .ks_union(c(1, 1, 3), c(50, 90, 0), c(120, 250, 10))
  expect_identical(.ks_overlap(seg, iv), c(50, 100, 50, 0))
  expect_identical(.ks_overlap(seg, iv[0, ]), rep(0, 4))
})

test_that("a point falls in the segment holding its measure, at a line's top in the top segment", {
  seg <- data.frame(blue_line_key = c(1, 1, 2), downstream_route_measure = c(0, 100, 10),
                    upstream_route_measure = c(100, 200, 60))
  got <- .ks_point_seg(seg, c(1, 1, 1, 1, 2, 2, 3), c(0, 99.9, 100, 200, 5, 30, 1))
  expect_identical(got, c(1L, 1L, 2L, 2L, NA, 3L, NA))
  expect_identical(.ks_point_seg(seg, 1, 250), NA_integer_)
})

test_that("a segment's branch: connector first, then river polygon, stream line, lake, wetland, other", {
  b <- .ks_branch(c(1450L, 1250L, 1000L, 1000L, 1000L, 1000L, 1050L, 1410L, 2300L),
                  c("R", "R", NA, "L", "W", "X", NA, NA, NA))
  expect_identical(b, c("connector", "river_polygon", "stream", "lake", "wetland", "other", "other", "connector",
                        "stream"))
})

test_that("link's default spawning predicate compiles under the installed fresh to the text #323 scored", {
  skip_if_not_installed("fresh")
  cfg <- system.file("extdata/configs/default", package = "link")
  skip_if(!nzchar(cfg), "link is not installed")
  # link 193cb8aa's configs/default, by its two files' md5s
  skip_if(!identical(unname(tools::md5sum(file.path(cfg, c("rules.yaml", "parameters_habitat_thresholds.csv")))),
                     c("81641320559ed644f6539e4bbd456113", "a4fd259a4194b9752474a9738dc069e9")),
          "the installed link's configs/default is not 193cb8aa's")
  x <- .ks_default_spawn_sql(cfg)
  expect_identical(x$md5, .ks_default_spawn_md5)
  expect_match(x$cw, "s.channel_width BETWEEN 4 AND 9999", fixed = TRUE)
  expect_match(x$cw, "fwa_rivers_poly", fixed = TRUE)
})

test_that("a known-habitat file that is not bcfishpass 7bafb952's is refused", {
  f <- withr::local_tempfile(fileext = ".csv")
  utils::write.csv(data.frame(blue_line_key = 1, downstream_route_measure = 0, upstream_route_measure = 100,
                              watershed_group_code = "AAAA", species_code = c("CH", "CO"), spawning = 1,
                              rearing = NA, reviewer_name = "x", review_date = "2021-01-01", source = "Workshop",
                              notes = NA), f, row.names = FALSE, na = "")
  expect_error(.ks_uhc_read(f), "not bcfishpass 7bafb952's (md5", fixed = TRUE)
})
