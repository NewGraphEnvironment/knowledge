# Terminating enumeration (#231), after round 5

Round 5 re-walked round 4's 136 claim rows (all hold), the 14 rows of 6d6b2f58 and 7 restatement rows; its one failure was a
line citation round 4's fix missed. Fixed (R/tune_run.R:300 to :309), then every R/<file>:<line> citation in
research/bayesian_alignment.md resolved by script against HEAD, each cited line printed and read against its sentence:

```
R/grade.R:64  | rate[ok] <- as.numeric(mgcv::predict.gam(curve$model, newdata = nd, type = "response", exclude = "s(
R/grade.R:9  | #' 0.3. It is expected use per standard electrofishing visit, not habitat
R/tune_curve.R:104  | fit <- mgcv::gam(stats::as.formula(paste(resp, "~", smooths(nuis), "+ s(wsg, bs = 're')")),
R/tune_curve.R:114  | ref <- list(log_area = stats::median(dd$log_area),
R/tune_curve.R:139  | lv[!lv %in% levels(tr[[t]])] <- names(which.max(table(tr[[t]])))
R/tune_curve.R:143-148  | eta <- as.numeric(mgcv::predict.gam(mk, newdata = ho, type = "link", exclude = "s(wsg)", newdata.gua
R/tune_curve.R:86  | nuis <- c("log_area", "data_set", "era")
R/tune_curve.R:97-105  | # the prior: a fixed penalty b^2 / prior_sd^2 on each data-set and era coefficient (mgcv's paraPen w
R/tune_repick.R:6-7  | #' whose exception distance is under `d_floor`. One standard error is a
R/tune_run.R:282  | rec$grade_withheld <- !inherits(cv, "knw_curve_failed") && cv$heldout >= rec$null_heldout_curve
R/tune_run.R:308  | d <- d[d$in_range %in% TRUE & d$status != "blocked", , drop = FALSE]
R/tune_run.R:309  | if (bcol %in% names(d)) d <- d[d[[bcol]] %in% FALSE, , drop = FALSE]
R/tune_run.R:311  | d$U <- as.integer(d$present)
R/tune_score.R:160-177  | if (extra) {
R/tune_score.R:167  | s <- .tune_sel(sw$Sw, sample.int(nw, nw, replace = TRUE))
R/tune_score.R:178-185  | out$honest <- do.call(rbind, lapply(seq_len(folds), function(k) {
R/tune_score.R:181  | pk_k <- .tune_pick(.tune_sel(sw$Sw, out_k), col, sw$conv, grid, d_floor)
R/tune_score.R:201  | keep <- tapply(d[[resp]], d$wsg, function(x) any(x == 1L) && any(x == 0L))
R/tune_score.R:211  | w <- names(cnt)[order(-cnt, stats::runif(length(cnt)))]
R/tune_score.R:217  | .tune_fold_setup <- function(d, resp, fold_of, folds) {
R/tune_score.R:224  | nuis <- c("log_area", "data_set", "era")
R/tune_score.R:234  | cols <- intersect(colnames(Xh), colnames(X))
R/tune_score.R:245  | pen = grepl("^(data_set|era)", colnames(Xn)))
R/tune_score.R:256  | fam <- stats::binomial(link = "cloglog")
R/tune_score.R:267  | if (is.null(m) || m$fallback) {
R/tune_score.R:267-270  | if (is.null(m) || m$fallback) {
R/tune_score.R:308  | R <- diag(sqrt(ridge), p)[ridge > 0, , drop = FALSE]
R/tune_score.R:408  | .tune_group_dev <- function(y, eta, fam = stats::binomial(link = "cloglog")) {
R/tune_score.R:410  | p <- pmin(pmax(fam$linkinv(eta + b), 1e-12), 1 - 1e-12)
R/tune_score.R:423  | b <- stats::uniroot(slope, c(-max(eta) - 30, -min(eta) + 30), tol = 1e-10)$root
R/tune_score.R:451  | se <- sqrt(length(ix)) * apply(M - M[, best], 2, stats::sd)
R/tune_score.R:458  | rr <- rr[order(dep[rr], s$tot[col[rr]])]
32 citations; none blank or past the end; each names the code its sentence describes
```
