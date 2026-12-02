bd_load <- function() {
  f <- system.file("extdata", "bdfish.rds", package = "rbdfish")
  if (!nzchar(f)) stop("Local database not installed")
  readRDS(f)
}
bd_filter <- function(x, species = NULL) {
  if (is.null(species)) return(x)
  x[tolower(trimws(x$Scientific_name)) %in% tolower(trimws(species)), , drop = FALSE]
}
bd_species <- function(species = NULL) bd_filter(bd_load()$species, species)
bd_articles <- function(species = NULL) bd_filter(bd_load()$articles, species)
bd_database <- function(species = NULL) bd_filter(bd_load()$database, species)
bd_species_database <- function(species = NULL) bd_filter(bd_load()$species_database, species)
bd_reviewed_measurements <- function(species = NULL) bd_filter(bd_load()$reviewed_measurements, species)
bd_reviewed_mentions <- function(species = NULL) bd_filter(bd_load()$reviewed_mentions, species)
bd_sections <- function(species = NULL, variable = NULL) {
  x <- bd_filter(bd_load()$sections, species)
  if (!is.null(variable)) x <- x[x$Variable %in% variable, , drop = FALSE]
  x
}
bd_taxonomy <- function(species = NULL) bd_sections(species, "Taxonomy")
bd_morphology <- function(species = NULL) bd_sections(species, "Morphology")
bd_distribution <- function(species = NULL) bd_sections(species, "Distribution")
bd_habitat <- function(species = NULL, mentions = FALSE) {
  if (mentions) bd_filter(bd_load()$habitat, species) else bd_sections(species, "Habitat")
}
bd_diet <- function(species = NULL, mentions = FALSE) {
  if (mentions) bd_filter(bd_load()$diet, species) else bd_sections(species, "Diet")
}
bd_breeding <- function(species = NULL, mentions = FALSE) {
  if (mentions) bd_filter(bd_load()$breeding, species) else bd_sections(species, "Breeding")
}
bd_length <- function(species = NULL) bd_filter(bd_load()$length, species)
bd_weight <- function(species = NULL) bd_filter(bd_load()$weight, species)
bd_size <- function(species = NULL) list(length = bd_length(species), weight = bd_weight(species))
bd_conservation <- function(species = NULL, status = NULL) {
  x <- bd_species(species)
  if (!is.null(status)) x <- x[x$Status_code %in% toupper(status), , drop = FALSE]
  x[, c("Species_ID", "Scientific_name", "Conservation_status", "Status_code", "Assessment_year", "Checklist_URL"), drop = FALSE]
}
bd_references <- function(species = NULL) bd_filter(bd_load()$references, species)
bd_coverage <- function(species = NULL) bd_filter(bd_load()$coverage, species)
bd_completeness <- function() bd_load()$completeness
bd_plot <- function() {
  x <- bd_completeness()
  old <- graphics::par(mar = c(5, 12, 3, 1)); on.exit(graphics::par(old))
  graphics::barplot(rev(x$Coverage_percent), names.arg = rev(x$Variable), horiz = TRUE, las = 1,
    xlim = c(0, 100), col = "steelblue", xlab = "Species with extracted information (%)")
  invisible(x)
}
bd_verified_taxonomy <- function(species = NULL) {
  x <- bd_load()$verified_taxonomy
  if (is.null(species)) return(x)
  ids <- bd_species(species)$Species_ID
  x[x$Species_ID %in% ids, , drop = FALSE]
}
bd_review_progress <- function() bd_load()$review_progress
bd_full_article_audit <- function() bd_load()$full_article_audit
bd_reviewed_habitats <- function(species = NULL) {
  x <- bd_load()$reviewed_habitats
  if (is.null(species)) return(x)
  x[x$Species_ID %in% bd_species(species)$Species_ID, , drop = FALSE]
} 
