# rbdfish

**Version 0.1.0 — private evaluation prototype for the BdFISH team.**

An R package for querying preliminary biological and ecological information extracted from [BdFISH](https://en.bdfish.org/). The starting checklist contains 253 freshwater fish species, with 168 species matched to 190 articles. The package provides 25 functions. Candidate records remain unvalidated, and the conservation checklist represents the 2015 national assessment, not current status.

## Installation

The repository requires `inst/extdata/bdfish.rds` from the original local package before the functions can be used. If that file is not yet present, the repository is an incomplete source upload; use the original package archive for local evaluation instead.

Once the database is included and your GitHub account has been granted access:

```r
install.packages("remotes")
remotes::install_github("Mobassher-Invasion/rbdfish", upgrade = "never")
library(rbdfish)
```

Authenticate to GitHub using your own authorised credentials before installation from this private repository.

## Examples

```r
head(bd_species())
View(bd_species_database())
bd_habitat("Labeo rohita")
bd_diet("Labeo rohita")
bd_conservation(status = c("CR", "EN", "VU"))
bd_completeness()
bd_plot()
bd_review_progress()
```

## Data quality and rights

This is a preliminary prototype, not a validated national fish database. A missing match or keyword is not biological absence. Measurements are candidates, not verified maximum sizes. The software licence applies to the code only, not to BdFISH content. Keep this repository private for evaluation; do not redistribute or make it public without appropriate data-use permissions. See `inst/DATA_NOTICE.txt`.

Source and acknowledgement: BdFISH and the original references cited in its species profiles.
