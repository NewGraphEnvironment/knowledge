# Whether each visit is in under one of bcfishpass's example parameter sets, as its chinook rearing SQL reads it
#
# bcfishpass's `model/02_habitat_linear/sql/load_habitat_linear_ch.sql` (#276): a stream segment is rearing
# potential when its gradient is at most `rear_gradient_max` and, in a group whose method is `cw`, it has a channel
# width at most `rear_channel_width_max` and either at least `rear_channel_width_min` or a first-order stream whose
# parent is of order 5 or more; in a `mad` group, MAD above `rear_mad_min` and at most `rear_mad_max`. A group the
# method file does not list draws nothing (the SQL inner-joins the method table). A missing gradient, width or MAD
# fails its test as SQL's NULL does, and the result holds no NA. The first-order exception is read only when `cols`
# names `order` and `order_parent`, and like the SQL's needs a width. Only the segment predicate: bcfishpass's
# rearing-on-spawning and connectivity steps are not here, as link's third stage is not in [knw_rule_in()]. Nor is
# the SQL's waterbody filter (a river polygon, or no waterbody): the visits are the tuned rules' population, which
# already leaves out river, wetland and lake visits, and it keeps any on a smaller waterbody's line.
#
# d: visits with the columns `cols` names and `edge_type`. set: one row with bcfishpass's rearing thresholds.
# methods: named character, group code to "cw" or "mad". Returns logical of nrow(d).
.set_rule_in <- function(d, set, methods,
                         cols = c(grad = "segment_gradient", width = "cw_deploy", mad = "mad_pick", wsg = "wsg"),
                         edge_stream = c(1000L, 1100L, 2000L, 2300L)) {
  cols_thr <- c("rear_gradient_max", "rear_channel_width_min", "rear_channel_width_max", "rear_mad_min",
                "rear_mad_max")
  chk::chk_data(set)
  chk::check_names(set, cols_thr)
  if (nrow(set) != 1L) stop("set must be one row", call. = FALSE)
  if (!is.character(methods) || is.null(names(methods)) || anyNA(names(methods)) || any(names(methods) == "")) {
    stop("methods must be a named character vector, group code to method", call. = FALSE)
  }
  if (!all(methods %in% c("cw", "mad"))) stop("each method must be cw or mad", call. = FALSE)
  chk::check_names(d, c("edge_type", unname(cols)))

  m <- unname(methods[as.character(d[[cols[["wsg"]]]])])
  g <- d[[cols[["grad"]]]]
  wd <- d[[cols[["width"]]]]
  q <- d[[cols[["mad"]]]]
  grad_ok <- !is.na(g) & g <= set$rear_gradient_max
  first <- rep(FALSE, nrow(d))
  if (all(c("order", "order_parent") %in% names(cols))) {
    o <- d[[cols[["order"]]]]
    op <- d[[cols[["order_parent"]]]]
    first <- !is.na(o) & !is.na(op) & o == 1 & op >= 5
  }
  cw_ok <- !is.na(wd) & wd <= set$rear_channel_width_max & (wd >= set$rear_channel_width_min | first)
  mad_ok <- !is.na(q) & q > set$rear_mad_min & q <= set$rear_mad_max
  size_ok <- (m %in% "cw" & cw_ok) | (m %in% "mad" & mad_ok)
  d$edge_type %in% edge_stream & grad_ok & size_ok
}
