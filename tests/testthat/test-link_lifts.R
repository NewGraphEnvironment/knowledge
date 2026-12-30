# knw_link_lifts() reads fwapg's fwa_downstream() and a link schema, so its contract is pinned on tables made in the
# session's own temporary schema (skipped without a database)

test_that("a lift meets its barrier within a metre, a user-definite barrier is never lifted, and records come back", {
  conn <- skip_if_no_pg("whse_basemapping")
  withr::defer(for (t in c("barriers", "zz_lift_ev", "zz_lift_obs")) {
    DBI::dbExecute(conn, paste0("DROP TABLE IF EXISTS pg_temp.", t))
  })
  ex <- function(sql) DBI::dbExecute(conn, sql)
  ex("CREATE TEMP TABLE zz_lift_obs (observation_key text, source text, observation_date date, blue_line_key integer,
        downstream_route_measure double precision)")
  sch <- DBI::dbGetQuery(conn, "SELECT nspname FROM pg_namespace WHERE oid = pg_my_temp_schema()")$nspname
  ex("CREATE TEMP TABLE barriers (blue_line_key integer, downstream_route_measure double precision, wscode_ltree ltree,
        localcode_ltree ltree, barrier_source varchar, blocks_species text[])")
  ex("CREATE TEMP TABLE zz_lift_ev (blue_line_key integer, downstream_route_measure double precision, species_code text,
        evidence text, evidence_key text, observation_threshold integer, lift_rule text)")
  ex("INSERT INTO barriers VALUES
        (1, 100.6, '100.1', '100.1', 'FALLS', '{WCT,CH}'),
        (1, 200.0, '100.1', '100.1', 'USER_DEFINITE', '{WCT}'),
        (1, 300.0, '100.1', '100.1', 'GRADIENT', '{CH}'),
        (1, 400.0, '100.1', '100.1', 'CABD', '{WCT}'),
        (1, 900.0, '100.1', '100.1', 'GRADIENT', '{WCT}')")
  ex("INSERT INTO zz_lift_ev VALUES
        (1, 101, 'WCT', 'observation', 'a', 1, 'own'), (1, 200, 'WCT', 'observation', 'a', 1, 'own'),
        (1, 105, 'WCT', 'observation', 'b', 1, 'own'), (1, 101, 'CH', 'observation', 'b', 1, 'own')")
  ex("INSERT INTO zz_lift_obs VALUES ('a', 'FDIS Database: fshclctn_id 77', '2001-05-06', 1, 600),
                                        ('b', 'x', NULL, 1, 700)")
  pts <- data.frame(blue_line_key = 1, downstream_route_measure = c(50, 500, 501), wscode = c("100.1", "100.1", NA),
                    localcode = c("100.1", "100.1", "100.1"))
  x <- knw_link_lifts(conn, pts, "WCT", sch, evidence = paste0(sch, ".zz_lift_ev"),
                      observations = paste0(sch, ".zz_lift_obs"))
  expect_identical(x$points$coded, c(TRUE, TRUE, FALSE))
  expect_identical(x$species, "WCT")
  expect_equal(x$lifted$downstream_route_measure, 500)
  expect_equal(x$lifted$barrier_measure, 100.6)
  expect_equal(x$lifted$lift_measure, 101)
  # the user-definite barrier's evidence row lifts nothing
  expect_equal(x$barred$downstream_route_measure, 500)
  expect_identical(x$barred$n_unlifted, 1L)
  expect_identical(x$evidence$evidence_key, "a")
  expect_equal(x$evidence$lift_measure, 101)
  expect_identical(x$records$fshclctn_id, 77L)
  expect_equal(x$records$observation_date, as.Date("2001-05-06"))
  g <- knw_access_gate(data.frame(site_visit = c("1_1_1", "77_1_1"), date = as.Date(c("2010-01-01", "2010-01-01")),
                                  blue_line_key = 1, downstream_route_measure = c(50, 500), access_wct = 1), x, "WCT")
  expect_identical(g$why, c("open", "no_evidence"))
  # two species at once
  x2 <- knw_link_lifts(conn, pts, c("WCT", "CH"), sch, evidence = paste0(sch, ".zz_lift_ev"),
                       observations = paste0(sch, ".zz_lift_obs"))
  expect_equal(x2$lifted$species_code, c("CH", "WCT"))
  expect_equal(x2$barred$species_code, c("CH", "WCT"))
  # a barrier with no watershed codes still lies below a visit further up its own line, and below no other
  ex("INSERT INTO barriers VALUES (2, 100.0, NULL, NULL, 'GRADIENT', '{WCT}')")
  ex("INSERT INTO zz_lift_ev VALUES (2, 100, 'WCT', 'observation', 'c', 1, 'own')")
  ex("INSERT INTO zz_lift_obs VALUES ('c', 'FDIS Database: fshclctn_id 88', '2001-05-06', 2, 600)")
  pts3 <- data.frame(blue_line_key = c(2, 2, 3), downstream_route_measure = c(600, 50, 600), wscode = "100.2",
                     localcode = "100.2")
  x3 <- knw_link_lifts(conn, pts3, "WCT", sch, evidence = paste0(sch, ".zz_lift_ev"),
                       observations = paste0(sch, ".zz_lift_obs"))
  expect_equal(x3$lifted[, c("blue_line_key", "downstream_route_measure")],
               tibble::tibble(blue_line_key = 2, downstream_route_measure = 600))
  g3 <- knw_access_gate(data.frame(site_visit = c("88_1_1", "99_1_1"), date = as.Date("2010-01-01"), blue_line_key = 2,
                                   downstream_route_measure = c(600, 600), access_wct = 1), x3, "WCT")
  expect_identical(g3$why, c("lifted_own_only", "lifted_independent"))
  # a record the bcfishobs table lacks cannot be told from the visit's own
  ex("DELETE FROM zz_lift_obs WHERE observation_key = 'a'")
  expect_error(knw_link_lifts(conn, pts, "WCT", sch, evidence = paste0(sch, ".zz_lift_ev"),
                              observations = paste0(sch, ".zz_lift_obs")), "records behind the lifts are not in")
})
