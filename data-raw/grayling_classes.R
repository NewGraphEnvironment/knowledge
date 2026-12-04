# data-raw/grayling_classes.R
# ---------------------------------------------------------------------------
# The gradient, channel width and MAD classes of grayling's capture tables (#140), sourced by data-raw/grayling_use.R
# and data-raw/grayling_workbook_use.R (#281) so the two class visits and workbook sites alike. Gradient on
# `segment_gradient` in upper-inclusive classes (as link's `<=` limit); width on `cw_deploy` and MAD on `mad_pick` in
# lower-inclusive classes (as link's `>=` floors); a site with no width is its own class. `vars[[v]]$f(d)` gives each
# row of `d` its class; `ref` is grayling_use.R's reference class for the rate ratios.
# ---------------------------------------------------------------------------
lab <- function(b, unit) {
  c(paste0("< ", b[2], unit), paste0(b[2:(length(b) - 2)], "-", b[3:(length(b) - 1)], unit),
    paste0(">= ", b[length(b) - 1], unit))
}
cut_lo <- function(x, b) cut(x, b, labels = FALSE, right = FALSE)   # [lower, upper)
cut_hi <- function(x, b) cut(x, b, labels = FALSE, right = TRUE)    # (lower, upper]
grad_b <- c(-Inf, 0.005, 0.01, 0.02, 0.0249, 0.0349, 0.0549, 0.08, 0.12, Inf)
grad_lab <- c("<= 0.5 %", "0.5-1 %", "1-2 %", "2-2.49 %", "2.49-3.49 %", "3.49-5.49 %", "5.49-8 %", "8-12 %", "> 12 %")
width_b <- c(-Inf, 1.5, 2, 4, 8, 15, 30, Inf)
width_lab <- c(lab(width_b, " m"), "no width")
mad_b <- c(-Inf, 0.021, 0.05, 0.2, 0.5, 1, 5, 20, Inf)
mad_lab <- lab(mad_b, " m3/s")
vars <- list(
  gradient = list(lab = grad_lab, ref = "1-2 %", f = function(d) grad_lab[cut_hi(d$segment_gradient, grad_b)]),
  channel_width = list(lab = width_lab, ref = "4-8 m",
                       f = function(d) ifelse(is.na(d$cw_deploy), "no width", width_lab[cut_lo(d$cw_deploy, width_b)])),
  mad = list(lab = mad_lab, ref = "0.2-0.5 m3/s", f = function(d) mad_lab[cut_lo(d$mad_pick, mad_b)]))
