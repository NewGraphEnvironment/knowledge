# _pkgdown.yml writes the Articles menu out by hand, because its internal section (#204) has no navbar entry and
# pkgdown would otherwise add a "More articles..." link. A hand-written menu goes stale silently, so it is held to the
# sections: every article in a section with a navbar title is in the menu under that title, in the section's order,
# and nothing else is.

test_that("the hand-written Articles menu lists exactly the navbar sections' articles", {
  skip_if_not_installed("yaml")
  f <- testthat::test_path("..", "..", "_pkgdown.yml")
  skip_if_not(file.exists(f), "no _pkgdown.yml (installed package)")
  y <- yaml::read_yaml(f)
  menu <- y$navbar$components$articles$menu
  expect_false(is.null(menu))
  texts <- vapply(menu, function(m) m$text, "")
  hrefs <- vapply(menu, function(m) if (is.null(m$href)) NA_character_ else m$href, "")
  shown <- Filter(function(s) !is.null(s$navbar), y$articles)
  expect_gt(length(shown), 0)
  # the internal section is the only one left out of the menu
  expect_identical(vapply(Filter(function(s) is.null(s$navbar), y$articles), function(s) s$title, ""), "internal")
  expect_setequal(stats::na.omit(hrefs), paste0("articles/", unlist(lapply(shown, function(s) s$contents)), ".html"))
  for (s in shown) {
    at <- match(s$navbar, texts)
    expect_false(is.na(at), info = s$navbar)
    # the section's articles follow its heading, before the next separator
    nxt <- which(texts == "-------" & seq_along(texts) > at)
    end <- if (length(nxt)) min(nxt) - 1 else length(texts)
    # in the section's order, so its hub (first, #291) heads it in the menu too
    h <- hrefs[at:end]
    expect_identical(h[!is.na(h)], paste0("articles/", s$contents, ".html"))
  }
})

# the tuning articles are hubs and spokes (#291): each shown section's first article is its hub, the rest its spokes,
# and the internal article is a spoke of the method hub. A hub links each of its spokes and each spoke links its hub
# back. A section of one article (the past reports' priorities, #1) has no spokes, so nothing to link
test_that("each hub links its spokes and each spoke links its hub", {
  skip_if_not_installed("yaml")
  root <- testthat::test_path("..", "..")
  f <- file.path(root, "_pkgdown.yml")
  skip_if_not(file.exists(f) && dir.exists(file.path(root, "vignettes")),
              "no _pkgdown.yml or vignettes/ (installed package)")
  y <- yaml::read_yaml(f)
  shown <- Filter(function(s) !is.null(s$navbar), y$articles)
  internal <- unlist(lapply(Filter(function(s) is.null(s$navbar), y$articles), function(s) s$contents))
  pairs <- do.call(rbind, lapply(Filter(function(s) length(s$contents) > 1, shown), function(s) {
    data.frame(hub = s$contents[1], spoke = s$contents[-1], stringsAsFactors = FALSE)
  }))
  pairs <- rbind(pairs, data.frame(hub = "tuning-method", spoke = internal, stringsAsFactors = FALSE))
  expect_true(all(c("tuning-method", "tuning-outcomes") %in% pairs$hub))
  text <- function(a) {
    paste(readLines(file.path(root, "vignettes", paste0(a, ".Rmd")), encoding = "UTF-8"), collapse = "\n")
  }
  for (i in seq_len(nrow(pairs))) {
    expect_true(grepl(paste0("](", pairs$spoke[i], ".html"), text(pairs$hub[i]), fixed = TRUE),
                info = paste(pairs$hub[i], "does not link", pairs$spoke[i]))
    expect_true(grepl(paste0("](", pairs$hub[i], ".html"), text(pairs$spoke[i]), fixed = TRUE),
                info = paste(pairs$spoke[i], "does not link", pairs$hub[i]))
  }
})
