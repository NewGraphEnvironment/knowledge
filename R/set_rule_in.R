# Whether each visit or segment is in under one of bcfishpass's example parameter sets, as its chinook SQL reads it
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
# With `stage = "spawn"` (#323) it is the same SQL's spawning predicate, read on link's segments: gradient at most
# `spawn_gradient_max`; in a `cw` group a width over `spawn_channel_width_min` (strictly) or a river polygon, and a
# width at most `spawn_channel_width_max`, so a river polygon with no width fails as SQL's NULL does; in a `mad` group
# MAD over `spawn_mad_min` or a stream of order 8 or more; only river polygons and stream lines in no waterbody on
# the stream edges; only in groups `present` names (the SQL inner-joins the species-presence table, `p.ch is true`)
# and the method file lists. A negative gradient passes, as in the SQL (fresh floors gradient at 0). `cols` then
# also names `river` (logical, the segment is on a river polygon), `nowb` (logical, on no waterbody) and `order`
# (stream order).
#
# d: visits (or segments) with the columns `cols` names and `edge_type`. set: one row with bcfishpass's thresholds
# for the stage. methods: named character, group code to "cw" or "mad". present: for spawning, the groups the
# species-presence table marks as holding chinook. Returns logical of nrow(d).
.set_rule_in <- function(d, set, methods, cols = NULL, edge_stream = c(1000L, 1100L, 2000L, 2300L),
                         stage = c("rear", "spawn"), present = NULL) {
  stage <- match.arg(stage)
  if (is.null(cols)) {
    cols_rear <- c(grad = "segment_gradient", width = "cw_deploy", mad = "mad_pick", wsg = "wsg")
    cols_spawn <- c(grad = "gradient", width = "channel_width", mad = "mad_fwapg", wsg = "watershed_group_code",
                    river = "river", nowb = "nowb", order = "stream_order")
    cols <- if (stage == "rear") cols_rear else cols_spawn
  }
  cols_thr <- paste0(stage, c("_gradient_max", "_channel_width_min", "_channel_width_max", "_mad_min", "_mad_max"))
  chk::chk_data(set)
  chk::check_names(set, cols_thr)
  if (nrow(set) != 1L) stop("set must be one row", call. = FALSE)
  if (!is.character(methods) || is.null(names(methods)) || anyNA(names(methods)) || any(names(methods) == "")) {
    stop("methods must be a named character vector, group code to method", call. = FALSE)
  }
  if (!all(methods %in% c("cw", "mad"))) stop("each method must be cw or mad", call. = FALSE)
  need <- c("grad", "width", "mad", "wsg", if (stage == "spawn") c("river", "nowb", "order"))
  if (!all(need %in% names(cols))) stop("cols must name ", paste(need, collapse = ", "), call. = FALSE)
  chk::check_names(d, c("edge_type", unname(cols[need])))

  m <- unname(methods[as.character(d[[cols[["wsg"]]]])])
  g <- d[[cols[["grad"]]]]
  wd <- d[[cols[["width"]]]]
  q <- d[[cols[["mad"]]]]
  if (stage == "spawn") {
    if (is.null(present)) stop("spawning needs present, the groups holding chinook", call. = FALSE)
    chk::chk_character(present)
    rv <- d[[cols[["river"]]]] %in% TRUE
    nw <- d[[cols[["nowb"]]]] %in% TRUE
    o <- d[[cols[["order"]]]]
    grad_ok <- !is.na(g) & g <= set$spawn_gradient_max
    cw_ok <- !is.na(wd) & (wd > set$spawn_channel_width_min | rv) & wd <= set$spawn_channel_width_max
    mad_ok <- (!is.na(q) & q > set$spawn_mad_min) | (!is.na(o) & o >= 8)
    size_ok <- (m %in% "cw" & cw_ok) | (m %in% "mad" & mad_ok)
    wb_ok <- rv | (nw & d$edge_type %in% edge_stream)
    return(as.character(d[[cols[["wsg"]]]]) %in% present & wb_ok & grad_ok & size_ok)
  }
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
