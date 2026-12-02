\name{bd_validation}
\alias{bd_verified_taxonomy}
\alias{bd_review_progress}
\alias{bd_full_article_audit}
\alias{bd_reviewed_habitats}
\title{Access local review results}
\description{Access manually accepted taxonomy and habitat reports and audit summaries.}
\usage{
bd_verified_taxonomy(species = NULL)
bd_review_progress()
bd_full_article_audit()
bd_reviewed_habitats(species = NULL)
}
\arguments{\item{species}{NULL or a character vector of exact checklist names.}}
\value{A data frame. Empty reviewed data are valid before manual review.}
\details{Reviewed records describe the sources and do not establish ecological absence.}
