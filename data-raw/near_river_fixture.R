# data-raw/near_river_fixture.R
# ---------------------------------------------------------------------------
# The fixture behind the near-river pair test (.knw_near_river_specs(), #531): chinook's block of rules.yaml and
# chinook's row of parameters_habitat_thresholds.csv, lines copied from link's configs/default at the commit the
# tracked comparison reads. The pair is in the row and chinook's rules inherit it, so the channel width and
# discharge models resolve to different pairs. link is read with `git show`, never installed.
# INPUT:  the link repository at LINK_REPO (default ../link), at CONFIG_SHA
# OUTPUT: inst/testdata/near_river/{parameters_habitat_thresholds.csv,rules.yaml}
# RUN:    Rscript data-raw/near_river_fixture.R   (from the repo root)
# ---------------------------------------------------------------------------
link_repo <- Sys.getenv("LINK_REPO", "../link")
config_sha <- Sys.getenv("CONFIG_SHA", "193cb8aa401376d4278b6c5ee5b24cb57deab8e3")
stopifnot(grepl("^[0-9a-f]{40}$", config_sha), dir.exists(link_repo))

read_config <- function(name) {
  x <- system2("git", c("-C", link_repo, "show", paste0(config_sha, ":inst/extdata/configs/default/", name)),
               stdout = TRUE)
  if (!is.null(attr(x, "status")) || !length(x)) stop("could not read ", name, " at link ", config_sha)
  x
}

thr <- read_config("parameters_habitat_thresholds.csv")
row <- grep("^\"?CH\"?,", thr)
stopifnot(length(row) == 1L, row > 1L)

rules <- read_config("rules.yaml")
top <- grep("^[A-Za-z]", rules)   # one top-level key a species
start <- which(rules == "CH:")
stopifnot(length(start) == 1L)
end <- min(c(top[top > start], length(rules) + 1L)) - 1L

dir_out <- "inst/testdata/near_river"
dir.create(dir_out, showWarnings = FALSE, recursive = TRUE)
writeLines(thr[c(1L, row)], file.path(dir_out, "parameters_habitat_thresholds.csv"))
writeLines(c(sprintf("# Chinook's block of link's inst/extdata/configs/default/rules.yaml at %s,", config_sha),
             "# written by data-raw/near_river_fixture.R. Do not edit by hand.",
             rules[start:end]),
           file.path(dir_out, "rules.yaml"))
message("wrote ", dir_out)
