# The baselines register (`inst/method/baselines.csv`, #139, #280) records each part of link's `default` rule we stand
# behind: its value, the link version it is in (or `proposed`), what it rests on, its purpose and its standing. These
# tests hold its rows to their vocabularies, each cited source to the table it names, and each value with a link
# version to link's `default` at that version's tag, read from the link checkout at LINK_REPO (default `../link`
# from the repo root; link is no dependency of this package).

root <- testthat::test_path("..", "..")
has_data <- file.exists(file.path(root, "data", "literature_evidence.csv"))
link_repo <- Sys.getenv("LINK_REPO", "../link")
if (!grepl("^(/|~)", link_repo)) link_repo <- file.path(root, link_repo)
has_link <- dir.exists(file.path(link_repo, "inst", "extdata", "configs", "default"))

reg <- function() .knw_baselines_read()
# a copy of the register with one cell changed
mod <- function(x, col, i, val) {
  x[[col]][i] <- val
  x
}

test_that("the register ships with the package and its rows are well formed", {
  expect_true(nzchar(system.file("method", "baselines.csv", package = "knowledge")))
  expect_identical(.knw_baselines_check(reg()), character())
})

test_that("every source the register cites resolves to a row of the table it names", {
  skip_if_not(has_data, "no source-tree data/ (installed package)")
  expect_identical(.knw_baselines_check(reg(), root = root), character())
})

test_that("every value with a link version is link's default at that version", {
  skip_if_not(has_link, paste0("no link checkout at LINK_REPO (", link_repo, ")"))
  r <- reg()
  v <- setdiff(unique(r$link_version), "proposed")
  skip_if(!length(v), "no register row names a link version")
  # every row whose tag the checkout holds is checked; only the rows of a missing tag are skipped
  no_tag <- v[vapply(v, function(x) is.null(.knw_link_default_at(link_repo, x)), logical(1))]
  held <- r[r$link_version %in% setdiff(v, no_tag), , drop = FALSE]
  skip_if(!nrow(held), paste0("the link checkout lacks tag(s) ", paste0("v", no_tag, collapse = ", ")))
  expect_identical(.knw_baselines_check(held, link_repo = link_repo), character())
  if (length(no_tag)) skip(paste0("rows of tag(s) ", paste0("v", no_tag, collapse = ", "), " not checked: not in the checkout"))
})

test_that("the row checks pass a judgement standing and a row link does not yet hold", {
  r <- reg()
  expect_identical(.knw_baselines_check(mod(r, "standing", 1, "judgement")), character())
  expect_identical(.knw_baselines_check(mod(r, "link_version", 1, "proposed")), character())
})

# a `proposed` row is held to nothing, so bull trout rearing's gradient, which link's default now holds (#571), must
# name its version for the link check to compare it
test_that("bull trout rearing's gradient row names a link version", {
  r <- reg()
  i <- which(r$species_code == "BT" & r$link_parameter == "rear_gradient_max")
  expect_length(i, 1L)
  expect_match(r$link_version[i], "^[0-9]+\\.[0-9]+\\.[0-9]+$")
})

# restore the bug: each check fails on a register carrying the defect it guards against
test_that("the row checks refuse a bad standing, purpose, unit, part, gradient, version, source or duplicate", {
  r <- reg()
  hit <- function(x, pattern) expect_match(paste(.knw_baselines_check(x), collapse = "\n"), pattern)
  hit(mod(r, "standing", 1, "firm"), "standing `firm`")
  hit(mod(r, "purpose", 1, "habitat"), "purpose `habitat`")
  hit(mod(r, "unit", r$link_parameter == "rear_mad_min", "m"), "unit `m`")
  hit(mod(r, "link_parameter", 1, "rear_depth_min"), "not one of link's threshold columns")
  hit(mod(r, "link_parameter", 1, "spawn_gradient_max"), "not one of link's threshold columns for stage rear")
  hit(mod(r, "value", r$link_parameter == "rear_gradient_max", "5.49"), "a gradient is a fraction")
  hit(mod(r, "link_version", 1, "latest"), "neither a version nor `proposed`")
  hit(mod(r, "source", 1, "the literature"), "none of the register's forms")
  hit(mod(r, "source", 1, paste0(r$source[1], ";")), "an empty source")
  hit(mod(r, "source", 1, paste0(";", r$source[1])), "an empty source")
  hit(mod(r, "standing", 1, "borrowed"), "borrowed with no borrowed: source")
  hit(rbind(r, r[1, ]), "duplicate row for GR rear rear_gradient_max")
  hit(r[, rev(names(r))], "columns must be")
})

test_that("the source checks refuse a cited row of another species, stage or parameter and a missing gr_use class", {
  skip_if_not(has_data, "no source-tree data/ (installed package)")
  r <- reg()
  lit <- utils::read.csv(file.path(root, "data", "literature_evidence.csv"), colClasses = "character")
  hit <- function(x, pattern) expect_match(paste(.knw_baselines_check(x, root = root), collapse = "\n"), pattern)
  i <- which(r$species_code == "GR" & r$link_parameter == "spawn_mad_min")
  expect_length(i, 1L)
  other_sp <- which(lit$species_code == "CH" & lit$life_stage == "spawning" & lit$parameter == "spawn_mad_min")[1]
  other_st <- which(lit$species_code == "GR" & lit$life_stage == "rearing" & lit$parameter == "rear_mad_min")[1]
  other_p <- which(lit$species_code == "GR" & lit$life_stage == "spawning" & lit$parameter == "spawn_gradient_max")[1]
  expect_false(anyNA(c(other_sp, other_st, other_p)))
  for (row in c(other_sp, other_st, other_p)) {
    hit(mod(r, "source", i, paste0("literature_evidence:", row)), paste0("literature_evidence:", row, " is "))
  }
  hit(mod(r, "source", i, "literature_evidence:999999"), "no data row")
  hit(mod(r, "source", 1, "gr_use:gr_caught:gradient:5-8 %"), "names no response, variable and class")
  hit(mod(r, "species_code", 1, "BT"), "is grayling's table")
})

test_that("the link check refuses a value link's default does not hold at the row's version", {
  skip_if_not(has_link, paste0("no link checkout at LINK_REPO (", link_repo, ")"))
  r <- reg()
  i <- which(r$link_version != "proposed")[1]
  skip_if(is.na(i), "no register row names a link version")
  skip_if(is.null(.knw_link_default_at(link_repo, r$link_version[i])), "the link checkout lacks the row's tag")
  hit <- function(x, pattern) {
    expect_match(paste(.knw_baselines_check(x, link_repo = link_repo), collapse = "\n"), pattern)
  }
  hit(mod(r, "value", i, as.character(as.numeric(r$value[i]) * 2)), "where link's default at v")
  hit(mod(r, "link_version", i, "0.0.1"), "link has no tag v0.0.1")
  expect_error(.knw_link_default_at(withr::local_tempdir(), r$link_version[i]), "git could not read")
})

# chinook's rows (#331): one per stage and part, each held to link at its version, and none citing a winter row
test_that("chinook holds one row for each stage and part of link's rule", {
  r <- reg()
  ch <- r[r$species_code == "CH", , drop = FALSE]
  want <- as.vector(outer(names(.knw_baselines_stages), names(.knw_baselines_parts), paste, sep = "_"))
  expect_setequal(ch$link_parameter, want)
})

test_that("the link check refuses each chinook value link's default does not hold at the row's version", {
  skip_if_not(has_link, paste0("no link checkout at LINK_REPO (", link_repo, ")"))
  r <- reg()
  idx <- which(r$species_code == "CH" & r$link_version != "proposed")
  skip_if(!length(idx), "no chinook row names a link version")
  skip_if(is.null(.knw_link_default_at(link_repo, r$link_version[idx[1]])), "the link checkout lacks the rows' tag")
  for (i in idx) {
    x <- mod(r, "value", i, as.character(as.numeric(r$value[i]) * 2))[i, ]
    got <- .knw_baselines_check(x, link_repo = link_repo)
    pat <- paste0("\\(CH ", r$link_parameter[i], "\\): value .* where link's default")
    expect_match(paste(got, collapse = "\n"), pat)
  }
})

test_that("the source check refuses a chinook winter-rearing row cited on a rearing row", {
  skip_if_not(has_data, "no source-tree data/ (installed package)")
  r <- reg()
  lit <- utils::read.csv(file.path(root, "data", "literature_evidence.csv"), colClasses = "character")
  # Woll 2015's Table 4 (winter rearing) rows: the same values as its summer rows, coded overwintering
  for (p in c("rear_gradient_max", "rear_mad_min")) {
    w <- which(lit$species_code == "CH" & lit$life_stage == "overwintering" & lit$parameter == p &
                 lit$citation_key == "woll2015Landscapescalemapping")
    expect_length(w, 1L)
    i <- which(r$species_code == "CH" & r$link_parameter == p)
    expect_length(i, 1L)
    got <- .knw_baselines_check(mod(r, "source", i, paste0(r$source[i], ";literature_evidence:", w)), root = root)
    pat <- paste0("literature_evidence:", w, " is CH overwintering ", p)
    expect_match(paste(got, collapse = "\n"), pat, fixed = TRUE)
  }
})

# bull trout's rows (#544): rearing only (spawning's wait on redd evidence, #33)
test_that("bull trout holds one row for each part of link's rearing rule and none for spawning", {
  r <- reg()
  bt <- r[r$species_code == "BT", , drop = FALSE]
  expect_setequal(bt$link_parameter, paste0("rear_", names(.knw_baselines_parts)))
  expect_identical(nrow(bt), length(.knw_baselines_parts))
})

test_that("the link check refuses each bull trout value link's default does not hold at the row's version", {
  skip_if_not(has_link, paste0("no link checkout at LINK_REPO (", link_repo, ")"))
  r <- reg()
  idx <- which(r$species_code == "BT" & r$link_version != "proposed")
  skip_if(!length(idx), "no bull trout row names a link version")
  skip_if(is.null(.knw_link_default_at(link_repo, r$link_version[idx[1]])), "the link checkout lacks the rows' tag")
  for (i in idx) {
    x <- mod(r, "value", i, as.character(as.numeric(r$value[i]) * 2))[i, ]
    got <- .knw_baselines_check(x, link_repo = link_repo)
    pat <- paste0("\\(BT ", r$link_parameter[i], "\\): value .* where link's default")
    expect_match(paste(got, collapse = "\n"), pat)
  }
})

test_that("the source check refuses a bull trout spawning or access row cited on a rearing row", {
  skip_if_not(has_data, "no source-tree data/ (installed package)")
  r <- reg()
  lit <- utils::read.csv(file.path(root, "data", "literature_evidence.csv"), colClasses = "character")
  i <- which(r$species_code == "BT" & r$link_parameter == "rear_gradient_max")
  expect_length(i, 1L)
  # an access row speaks of rearing too (Washington's 20 %), so its own rearing row is the one a baseline may cite
  for (k in list(c("spawning", "spawn_gradient_max"), c("access", "access_gradient_max"))) {
    w <- which(lit$species_code == "BT" & lit$life_stage == k[1] & lit$parameter == k[2])[1]
    expect_false(is.na(w))
    got <- .knw_baselines_check(mod(r, "source", i, paste0(r$source[i], ";literature_evidence:", w)), root = root)
    expect_match(paste(got, collapse = "\n"),
                 paste0("literature_evidence:", w, " is BT ", k[1], " ", k[2]), fixed = TRUE)
  }
})
