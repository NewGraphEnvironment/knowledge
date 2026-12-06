#' Class Fish Data Submission workbook records against bcfishobs
#'
#' A workbook site's catch reaches bcfishobs, if it is loaded, as presence-only
#' records keyed by the FDIS collection the submission was loaded under, which
#' the workbook does not carry (issue #333). So a workbook unit (one site ×
#' species, on the site's date) is matched to the bcfishobs records of its own
#' EcoCat report (`acat_report_url`'s `reportId`) with the same species code, a
#' date within `days` and a UTM in the same zone within `distance_m`, and classed
#' by the collection of the records it matches:
#'
#' * `in_export`: a matched record's collection is in the FDIS export (its
#'   kept or repeat copies), which already carries the catch;
#' * `bcfishobs_only`: matched, but no matched record's collection is in the
#'   export, so the workbook adds its count to presence-only records (and,
#'   where it was fished by backpack electrofishing, its effort);
#' * `not_in_bcfishobs`: no record matches, a new observation (on the bcfishobs
#'   table read);
#' * `unmatchable`: the unit cannot be matched, with its `reason`: `no Step 1
#'   site`, `no date`, `no placeable UTM`, or `species not in bcfishobs` (a label
#'   the codes table does not read and bcfishobs does not use as a code).
#'
#' A unit's rows of several methods are one unit (`methods` lists them, and its
#' catch sums them). A record that matches two units is kept with each, and
#' `record_units` counts them, as [knw_bcfishobs_match()] flags `many`.
#'
#' @param conn a `DBI` connection to a database holding the bcfishobs table.
#' @param units `data.frame`, `data/fiss_site_species.csv` as `0250` writes it:
#'   one row per site × species × method with `site_key`, `report_id`, `wsg`,
#'   `step1`, `date`, `utm_zone`, `utm_easting`, `utm_northing`, `placeable`,
#'   `species_code`, `species`, `method`, `n_caught`, `in_fdis`.
#' @param export_collections `integer`, the FDIS collection ids the export holds,
#'   its dropped repeat copies included.
#' @param distance_m `numeric(1)`, the largest distance between the site's and the
#'   record's UTM, in metres.
#' @param days `numeric(1)`, the largest difference between their dates, in days.
#' @inheritParams knw_bcfishobs_match
#' @return A list: `classes`, a `tibble` with one row per unit and matched record
#'   (one row with no record for a unit that matches none): the unit (`site_key`,
#'   `species_code`, `report_id`, `wsg`, `date`, `methods`, `n_caught`,
#'   `in_fdis`, `class`, `reason`) and the record (`observation_key`,
#'   `fish_observation_point_id`, `source`, `fshclctn_id`, `record_in_export`,
#'   `distance_m`, `record_units`); `summary`, units and fish caught per class.
#' @export
#' @examples
#' \dontrun{
#' conn <- DBI::dbConnect(RPostgres::Postgres())
#' units <- utils::read.csv("data/fiss_site_species.csv", na.strings = c("", "NA"),
#'                          colClasses = c(site_key = "character", report_id = "character", date = "Date"))
#' coll <- as.integer(sub("_.*", "", readRDS("data/fdis/build/sites.rds")$site_visit))
#' knw_bcfishobs_match_workbook(conn, units, coll)$summary
#' }
knw_bcfishobs_match_workbook <- function(conn, units, export_collections, distance_m = 100, days = 0,
                                         table = "bcfishobs.observations") {
  .knw_workbook_units_check(units)
  tbl <- .knw_bcfishobs_table(conn, table)
  reports <- unique(stats::na.omit(as.character(units$report_id)))
  sql <- paste0("
    SELECT observation_key, fish_observation_point_id, species_code, observation_date, source,
           utm_zone, utm_easting, utm_northing, substring(acat_report_url from 'reportId=([0-9]+)') AS report_id
    FROM ", tbl, " WHERE substring(acat_report_url from 'reportId=([0-9]+)') = ANY($1::text[])")
  obs <- DBI::dbGetQuery(conn, sql, params = list(paste0("{", paste(reports, collapse = ","), "}")))
  codes <- DBI::dbGetQuery(conn, paste0("SELECT DISTINCT species_code FROM ", tbl))$species_code
  .knw_workbook_class(units, obs, export_collections, codes, distance_m, days)
}

.knw_workbook_units_check <- function(units) {
  chk::chk_data(units)
  chk::check_names(units, c("site_key", "report_id", "wsg", "step1", "date", "utm_zone", "utm_easting",
                            "utm_northing", "placeable", "species_code", "species", "method", "n_caught", "in_fdis"))
  invisible(units)
}

# the matching and classing, on data frames: `obs` the bcfishobs records of the units' reports (`report_id` parsed
# from the EcoCat URL), `codes` every species code the bcfishobs table uses
.knw_workbook_class <- function(units, obs, export_collections, codes, distance_m = 100, days = 0) {
  .knw_workbook_units_check(units)
  chk::check_names(obs, c("observation_key", "fish_observation_point_id", "species_code", "observation_date",
                          "source", "utm_zone", "utm_easting", "utm_northing", "report_id"))
  chk::chk_number(distance_m)
  chk::chk_gte(distance_m)
  chk::chk_number(days)
  chk::chk_gte(days)
  num <- function(x) suppressWarnings(as.numeric(x))
  # ---- one unit per site and species: its methods' rows together
  u <- units
  # a blank cell is missing, however the table was read (utils::read.csv() keeps "")
  for (col in c("species_code", "species", "method")) u[[col]][u[[col]] %in% ""] <- NA
  u$species_key <- ifelse(is.na(u$species_code), u$species, u$species_code)
  if (anyNA(u$species_key)) stop("a units row carries neither species_code nor species", call. = FALSE)
  grp <- paste(u$site_key, u$species_key, sep = "\r")
  first <- !duplicated(grp)
  idx <- unname(split(seq_len(nrow(u)), factor(grp, levels = unique(grp))))
  sum_na <- function(x) if (all(is.na(x))) NA_real_ else sum(x, na.rm = TRUE)
  methods_of <- function(i) paste(sort(unique(stats::na.omit(u$method[i])), method = "radix"), collapse = "; ")
  un <- tibble::tibble(
    site_key = u$site_key[first], species_code = u$species_key[first],
    report_id = as.character(u$report_id[first]), wsg = u$wsg[first], step1 = as.logical(u$step1[first]),
    date = as.Date(u$date[first]), utm_zone = num(u$utm_zone[first]), utm_easting = num(u$utm_easting[first]),
    utm_northing = num(u$utm_northing[first]), placeable = as.logical(u$placeable[first]),
    methods = vapply(idx, methods_of, character(1)),
    n_caught = vapply(idx, function(i) sum_na(num(u$n_caught[i])), numeric(1)),
    in_fdis = vapply(idx, function(i) any(as.logical(u$in_fdis[i]), na.rm = TRUE), logical(1))
  )
  un$reason <- ifelse(!un$step1, "no Step 1 site",
                      ifelse(is.na(un$date), "no date",
                             ifelse(!un$placeable | is.na(un$utm_zone), "no placeable UTM",
                                    ifelse(!un$species_code %in% codes, "species not in bcfishobs", NA_character_))))
  # ---- the records each matchable unit matches
  ob <- obs
  ob$report_id <- as.character(ob$report_id)
  ob$observation_date <- as.Date(ob$observation_date)
  ob$fshclctn_id <- .knw_fshclctn_id(ob$source)
  ok <- which(is.na(un$reason))
  key_u <- paste(un$report_id[ok], un$utm_zone[ok], un$species_code[ok], sep = "\r")
  key_o <- paste(ob$report_id, num(ob$utm_zone), ob$species_code, sep = "\r")
  cand <- split(seq_len(nrow(ob)), factor(key_o, levels = unique(key_o)))
  pairs <- lapply(seq_along(ok), function(k) {
    j <- cand[[key_u[k]]]
    if (is.null(j)) return(NULL)
    i <- ok[k]
    d <- sqrt((num(ob$utm_easting[j]) - un$utm_easting[i])^2 + (num(ob$utm_northing[j]) - un$utm_northing[i])^2)
    dd <- abs(as.numeric(ob$observation_date[j] - un$date[i]))
    keep <- !is.na(d) & d <= distance_m & !is.na(dd) & dd <= days
    if (!any(keep)) return(NULL)
    data.frame(unit = i, rec = j[keep], distance_m = d[keep])
  })
  pairs <- do.call(rbind, c(list(data.frame(unit = integer(), rec = integer(), distance_m = numeric())), pairs))
  pairs$record_in_export <- ob$fshclctn_id[pairs$rec] %in% export_collections
  pairs$record_units <- as.integer(stats::ave(pairs$unit, pairs$rec, FUN = length))
  # ---- the class: by the collections of the records a unit matches
  hit <- tapply(pairs$record_in_export, factor(pairs$unit, levels = seq_len(nrow(un))), function(x) {
    if (!length(x)) NA else any(x)
  })
  un$class <- ifelse(!is.na(un$reason), "unmatchable",
                     ifelse(is.na(hit), "not_in_bcfishobs", ifelse(hit, "in_export", "bcfishobs_only")))
  # ---- one row per unit and matched record
  unit_cols <- c("site_key", "species_code", "report_id", "wsg", "date", "methods", "n_caught", "in_fdis", "class",
                 "reason")
  none <- setdiff(seq_len(nrow(un)), pairs$unit)
  rows <- rbind(pairs[, c("unit", "rec", "distance_m", "record_in_export", "record_units")],
                data.frame(unit = none, rec = rep(NA_integer_, length(none)), distance_m = rep(NA_real_, length(none)),
                           record_in_export = rep(NA, length(none)), record_units = rep(NA_integer_, length(none))))
  out <- tibble::as_tibble(un[rows$unit, unit_cols])
  out$observation_key <- ob$observation_key[rows$rec]
  out$fish_observation_point_id <- num(ob$fish_observation_point_id[rows$rec])
  out$source <- ob$source[rows$rec]
  out$fshclctn_id <- ob$fshclctn_id[rows$rec]
  out$record_in_export <- rows$record_in_export
  out$distance_m <- rows$distance_m
  out$record_units <- rows$record_units
  out <- out[order(out$site_key, out$species_code, out$observation_key, method = "radix"), , drop = FALSE]
  summary <- tibble::tibble(class = c("in_export", "bcfishobs_only", "not_in_bcfishobs", "unmatchable"))
  summary$units <- vapply(summary$class, function(k) sum(un$class == k), integer(1), USE.NAMES = FALSE)
  summary$n_caught <- vapply(summary$class, function(k) sum(un$n_caught[un$class == k], na.rm = TRUE), numeric(1),
                             USE.NAMES = FALSE)
  list(classes = out, summary = summary)
}
