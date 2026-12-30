# knw_access_gate(): a visit above a lifted barrier counts only when records other than its own lift it (#131)

# one stream, line 10: a barrier lifts where enough records lie upstream of it, as link lifts it, and a point's access
# follows. `visits` carry `caught`; a visit that caught the species became one record, plus any in `extra`.
gate_case <- function(visits, barriers, rules = data.frame(lift_rule = "own", threshold = 1L), extra = NULL,
                      habitat = numeric()) {
  coll <- as.integer(sub("_.*$", "", visits$site_visit))
  rec <- data.frame(evidence_key = paste0("k", visits$site_visit), fshclctn_id = coll, observation_date = visits$date,
                    blue_line_key = 10, downstream_route_measure = visits$m)[visits$caught, ]
  if (!is.null(extra)) rec <- rbind(rec, extra)
  ev <- do.call(rbind, lapply(which(barriers$source != "USER_DEFINITE"), function(i) {
    up <- rec$evidence_key[rec$downstream_route_measure >= barriers$m[i]]
    out <- do.call(rbind, lapply(seq_len(nrow(rules)), function(j) {
      if (length(up) < rules$threshold[j]) return(NULL)
      data.frame(lift_blue_line_key = 10, lift_measure = round(barriers$m[i]), species_code = "WCT",
                 lift_rule = rules$lift_rule[j], observation_threshold = rules$threshold[j], evidence = "observation",
                 evidence_key = up)
    }))
    if (any(habitat >= barriers$m[i])) {
      out <- rbind(out, data.frame(lift_blue_line_key = 10, lift_measure = round(barriers$m[i]), species_code = "WCT",
                                   lift_rule = "habitat", observation_threshold = NA, evidence = "habitat",
                                   evidence_key = "WCT:10"))
    }
    out
  }))
  if (is.null(ev)) {
    ev <- data.frame(lift_blue_line_key = numeric(), lift_measure = numeric(), species_code = character(),
                     lift_rule = character(), observation_threshold = integer(), evidence = character(),
                     evidence_key = character())
  }
  dn <- merge(data.frame(blue_line_key = 10, downstream_route_measure = visits$m), barriers, by = NULL)
  dn <- unique(dn[dn$m < dn$downstream_route_measure, ])
  lifted <- round(dn$m) %in% ev$lift_measure & dn$source != "USER_DEFINITE"
  dn <- data.frame(blue_line_key = rep(10, nrow(dn)), downstream_route_measure = dn$downstream_route_measure,
                   species_code = rep("WCT", nrow(dn)), barrier_blue_line_key = rep(10, nrow(dn)),
                   barrier_measure = dn$m, barrier_source = dn$source, lift_measure = ifelse(lifted, round(dn$m), NA))
  shut <- dn$downstream_route_measure[is.na(dn$lift_measure)]
  v <- data.frame(site_visit = visits$site_visit, date = visits$date, blue_line_key = 10,
                  downstream_route_measure = visits$m, access_wct = ifelse(visits$m %in% shut, 0L, 1L))
  list(visits = v, lifts = list(species = "WCT",
                                points = data.frame(blue_line_key = 10, downstream_route_measure = unique(visits$m),
                                                    coded = TRUE), barred = dn[is.na(dn$lift_measure), ],
                                lifted = dn[!is.na(dn$lift_measure), ], evidence = ev, records = rec))
}
gate_of <- function(case, ...) knw_access_gate(case$visits, case$lifts, "WCT", ...)
why_of <- function(case, ...) stats::setNames(gate_of(case, ...)$why, case$visits$site_visit)
vis <- function(id, m, caught, day = seq_along(id)) {
  data.frame(site_visit = id, m = m, caught = caught, date = as.Date("2005-08-01") + day)
}
falls <- data.frame(m = 100.4, source = "FALLS")

test_that("a lone catch above a falls is out, and so is its empty twin", {
  g <- gate_of(gate_case(vis(c("1_1_1", "2_1_1"), c(5000, 50), c(TRUE, TRUE)), falls))
  expect_identical(g$why, c("lifted_own_only", "open"))
  expect_identical(g$keep, c(FALSE, TRUE))
  expect_identical(g$n_lifted, c(1L, 0L))
  g <- gate_of(gate_case(vis(c("1_1_1", "2_1_1"), c(5000, 50), c(FALSE, TRUE)), falls))
  expect_identical(g$why, c("blocked", "open"))
  expect_identical(g$keep, c(FALSE, TRUE))
})

test_that("two surveys' catches keep each other, and the empty visits beside them", {
  g <- gate_of(gate_case(vis(c("1_1_1", "2_1_1", "3_1_1"), c(5000, 9000, 7000), c(TRUE, TRUE, FALSE)), falls))
  expect_identical(g$why, rep("lifted_independent", 3))
  expect_true(all(g$keep))
})

test_that("two catches of one survey on two days keep each other by day and not by trip", {
  x <- gate_case(vis(c("1_1_1", "1_2_1"), c(5000, 9000), c(TRUE, TRUE)), falls)
  expect_identical(unname(why_of(x)), rep("lifted_own_only", 2))
  expect_identical(unname(why_of(x, independent = "day")), rep("lifted_independent", 2))
  # the same survey and day is the visit's own either way
  x <- gate_case(vis(c("1_1_1", "1_2_1"), c(5000, 9000), c(TRUE, TRUE), day = c(1, 1)), falls)
  expect_identical(unname(why_of(x, independent = "day")), rep("lifted_own_only", 2))
  # a record of the survey with no date cannot be shown to be another day's
  x$lifts$records$observation_date <- as.Date(NA)
  expect_identical(unname(why_of(x, independent = "day")), rep("lifted_own_only", 2))
})

test_that("a survey loaded under two collections is one survey", {
  x <- gate_case(vis(c("1_1_1", "2_1_1"), c(5000, 9000), c(TRUE, TRUE)), falls)
  rep2 <- data.frame(site_visit = "2_1_1", kept_site_visit = "1_1_1")
  expect_identical(unname(why_of(x)), rep("lifted_independent", 2))
  expect_identical(unname(why_of(x, repeats = rep2)), rep("lifted_own_only", 2))
  # copies chain, and a collection in no pair is its own
  trips <- .access_trips(data.frame(site_visit = c("7_1_1", "9_1_1", "20_1_1"),
                                    kept_site_visit = c("3_1_1", "7_2_1", "21_1_1")))
  expect_equal(trips(c(3, 7, 9, 20, 21, 5, NA)), c(3, 3, 3, 20, 20, 5, NA))
})

test_that("a record of the visit's date near it on its line is its own, whatever its source", {
  other <- data.frame(evidence_key = "x", fshclctn_id = NA, observation_date = as.Date("2005-08-02"),
                      blue_line_key = 10, downstream_route_measure = 5150)
  x <- gate_case(vis("1_1_1", 5000, FALSE), falls, extra = other)
  expect_identical(unname(why_of(x)), "lifted_own_only")
  expect_identical(unname(why_of(x, near_m = 100)), "lifted_independent")
  other$observation_date <- as.Date("2005-08-03")
  expect_identical(unname(why_of(gate_case(vis("1_1_1", 5000, FALSE), falls, extra = other))), "lifted_independent")
})

test_that("flipping any one visit's catch never changes whether it is in", {
  set.seed(131)
  seen <- character()
  for (i in 1:60) {
    n <- sample(2:7, 1)
    v <- vis(paste(sample(1:4, n, TRUE), seq_len(n), 1, sep = "_"), sample(c(50, 3000, 5000, 5100, 9000), n, TRUE),
             stats::runif(n) < 0.5, day = sample(1:3, n, TRUE))
    b <- data.frame(m = c(100.4, 4000.2), source = sample(c("FALLS", "GRADIENT", "USER_DEFINITE"), 2, TRUE, c(5, 5, 1)))
    rules <- data.frame(lift_rule = c("own", "also"), threshold = sample(1:3, 2))[seq_len(sample(1:2, 1)), ]
    for (how in c("trip", "day")) {
      g <- gate_of(gate_case(v, b, rules), independent = how)
      seen <- c(seen, g$why)
      for (j in seq_len(n)) {
        v2 <- v
        v2$caught[j] <- !v2$caught[j]
        expect_identical(gate_of(gate_case(v2, b, rules), independent = how)$keep[j], g$keep[j])
      }
    }
  }
  # every class the rule can reach here was reached
  expect_setequal(unique(seen), c("open", "blocked", "lifted_own_only", "lifted_independent"))
})

test_that("a rule's threshold is recounted without the visit's records, and any rule that stands is enough", {
  v <- vis(c("1_1_1", "2_1_1"), c(5000, 9000), c(TRUE, TRUE))
  two <- data.frame(lift_rule = "own", threshold = 2L)
  expect_identical(unname(why_of(gate_case(v, falls, two))), rep("lifted_own_only", 2))
  # a third survey's empty visit has two records that are not its own
  v3 <- rbind(v, vis("3_1_1", 7000, FALSE, day = 9))
  expect_identical(unname(why_of(gate_case(v3, falls, two)))[3], "lifted_independent")
  both <- data.frame(lift_rule = c("own", "also"), threshold = c(2L, 1L))
  expect_identical(unname(why_of(gate_case(v, falls, both))), rep("lifted_independent", 2))
  # records of two rules never add together: one left under each does not make two
  x <- gate_case(v, falls, two)
  x$lifts$evidence <- rbind(x$lifts$evidence, transform(x$lifts$evidence, lift_rule = "also"))
  expect_identical(unname(why_of(x)), rep("lifted_own_only", 2))
})

test_that("a record filed under two codes counts once", {
  x <- gate_case(vis(c("1_1_1", "2_1_1"), c(5000, 9000), c(TRUE, TRUE)), falls,
                 data.frame(lift_rule = "own", threshold = 2L))
  x$lifts$evidence <- rbind(x$lifts$evidence, x$lifts$evidence)
  expect_identical(unname(why_of(x)), rep("lifted_own_only", 2))
})

test_that("every lifted barrier downstream has to stand", {
  b <- data.frame(m = c(100.4, 4000.2), source = c("FALLS", "GRADIENT"))
  # the lower falls is lifted by a second survey below the upper one; the upper only by the visit
  x <- gate_case(vis(c("1_1_1", "2_1_1"), c(5000, 3000), c(TRUE, TRUE)), b)
  g <- gate_of(x)
  expect_identical(g$why, c("lifted_own_only", "lifted_independent"))
  expect_identical(g$n_lifted, c(2L, 1L))
})

test_that("a barrier meeting two lifted positions stands when either does", {
  x <- gate_case(vis("1_1_1", 5000, TRUE), falls)
  x$lifts$lifted <- rbind(x$lifts$lifted, transform(x$lifts$lifted, lift_measure = 101))
  x$lifts$evidence <- rbind(x$lifts$evidence, transform(x$lifts$evidence, lift_measure = 101, evidence_key = "other"))
  x$lifts$records <- rbind(x$lifts$records, transform(x$lifts$records, evidence_key = "other", fshclctn_id = 9,
                                                      observation_date = as.Date("1999-01-01")))
  g <- gate_of(x)
  expect_identical(g$why, "lifted_independent")
  expect_identical(g$n_lifted, 1L)
})

test_that("confirmed habitat lifts a barrier for a visit on its own", {
  x <- gate_case(vis("1_1_1", 5000, TRUE), falls, habitat = 8000)
  expect_identical(unname(why_of(x)), "lifted_independent")
  x <- gate_case(vis("1_1_1", 5000, FALSE), falls, habitat = 8000)
  expect_identical(unname(why_of(x)), "lifted_independent")
})

test_that("access open with a barrier the evidence does not lift is no_evidence, and so is a point with no codes", {
  x <- gate_case(vis("1_1_1", 5000, TRUE), falls)
  x$lifts$barred <- x$lifts$lifted
  expect_identical(unname(why_of(x)), "no_evidence")
  expect_false(gate_of(x)$keep)
  x <- gate_case(vis("1_1_1", 5000, FALSE), data.frame(m = 100.4, source = "USER_DEFINITE"))
  expect_identical(unname(why_of(x)), "blocked")
  x$visits$access_wct <- 2L
  expect_identical(unname(why_of(x)), "no_evidence")
  x <- gate_case(vis("1_1_1", 50, TRUE), falls)
  expect_identical(unname(why_of(x)), "open")
  x$lifts$points$coded <- FALSE
  expect_identical(unname(why_of(x)), "no_evidence")
  x$visits$access_wct <- NA_integer_
  expect_identical(unname(why_of(x)), "blocked")
})

test_that("a species the lifts were not read for is refused, never read as open", {
  x <- gate_case(vis("1_1_1", 5000, TRUE), falls)
  x$visits$access_bt <- 1L
  expect_error(knw_access_gate(x$visits, x$lifts, c("WCT", "BT")), "not read for BT")
  x$lifts$species <- NULL
  expect_error(gate_of(x), "species")
})

test_that("input the gate cannot judge is refused", {
  x <- gate_case(vis(c("1_1_1", "2_1_1"), c(5000, 9000), c(TRUE, TRUE)), falls)
  bad <- x
  bad$lifts$evidence$observation_threshold <- 3L
  expect_error(gate_of(bad), "do not meet any of their rules")
  bad <- x
  bad$lifts$evidence <- bad$lifts$evidence[0, ]
  expect_error(gate_of(bad), "no evidence row")
  bad <- x
  bad$lifts$points <- bad$lifts$points[1, ]
  expect_error(gate_of(bad), "at a point lifts was not read for")
  bad <- x
  bad$visits$site_visit <- "1_1_1"
  expect_error(gate_of(bad), "appears twice")
  bad <- x
  bad$visits$site_visit[1] <- "a_1"
  expect_error(gate_of(bad), "collection id")
})

test_that("a visit at a barrier's foot, whose access is the segment's above it, is judged on that barrier", {
  # the falls is at 100.4, the visit at 98 and its segment starts at the falls; its own record lies above
  foot <- function(caught, other) {
    x <- gate_case(vis(c("1_1_1", "2_1_1"), c(500, 900), c(caught, other)), falls)
    x$visits$access_measure <- x$visits$downstream_route_measure
    x$visits$downstream_route_measure[1] <- 98
    gate_of(x)[1, ]
  }
  alone <- foot(TRUE, FALSE)
  expect_identical(alone$why, "lifted_own_only")
  expect_identical(alone$n_lifted, 1L)
  expect_identical(alone$keep, foot(FALSE, FALSE)$keep)
  expect_identical(foot(TRUE, TRUE)$why, "lifted_independent")
  expect_identical(foot(FALSE, TRUE)$why, "lifted_independent")
  x <- gate_case(vis("1_1_1", 500, TRUE), falls)
  x$visits$access_measure <- NA_real_
  expect_error(gate_of(x), "access_measure")
})
