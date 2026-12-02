\name{rbdfish-data}
\alias{bd_species}
\alias{bd_articles}
\alias{bd_database}
\alias{bd_sections}
\alias{bd_taxonomy}
\alias{bd_morphology}
\alias{bd_distribution}
\alias{bd_habitat}
\alias{bd_diet}
\alias{bd_breeding}
\alias{bd_length}
\alias{bd_weight}
\alias{bd_size}
\alias{bd_conservation}
\alias{bd_references}
\alias{bd_coverage}
\alias{bd_completeness}
\alias{bd_plot}
\alias{bd_species_database}
\alias{bd_reviewed_measurements}
\alias{bd_reviewed_mentions}
\title{Query provisional local BdFISH data}
\description{Access locally scraped checklist, article sections, candidate measurements, and information extraction coverage.}
\usage{
bd_species(species = NULL)
bd_articles(species = NULL)
bd_database(species = NULL)
bd_sections(species = NULL, variable = NULL)
bd_taxonomy(species = NULL)
bd_morphology(species = NULL)
bd_distribution(species = NULL)
bd_habitat(species = NULL, mentions = FALSE)
bd_diet(species = NULL, mentions = FALSE)
bd_breeding(species = NULL, mentions = FALSE)
bd_length(species = NULL)
bd_weight(species = NULL)
bd_size(species = NULL)
bd_conservation(species = NULL, status = NULL)
bd_references(species = NULL)
bd_coverage(species = NULL)
bd_completeness()
bd_plot()
bd_species_database(species = NULL)
bd_reviewed_measurements(species = NULL)
bd_reviewed_mentions(species = NULL)
}
\arguments{
\item{species}{NULL for all species, or a character vector of exact checklist names (case insensitive).}
\item{variable}{Optional character vector of standardized section categories.}
\item{mentions}{If TRUE, return candidate keyword mentions rather than descriptive sections.}
\item{status}{Optional vector of national 2015 assessment codes, such as EN or LC.}
}
\value{Data frames, except bd_size returns a list of measurement tables and bd_plot returns coverage invisibly.}
\details{All values are provisional. No match or absent keyword is not biological absence. Measurements are candidates, not verified maximum sizes. Taxonomy and assessment dates are historical. Data redistribution requires appropriate permissions.}
\examples{
head(bd_species())
bd_conservation(status = "EN")
bd_completeness()
}
