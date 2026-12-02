# rbdfish: local research prototype

This package contains third-party BdFISH material. Do not distribute without permission.
All candidate data are provisional; manually accepted data are separately labelled.
The checklist reports the 2015 national assessment, not current status.
Use bd_review_progress(), bd_full_article_audit() and bd_completeness() before analysis.
Source: https://en.bdfish.org/


## Private evaluation: version 0.1.0

This preliminary prototype includes a 253-species checklist and information matched to 190 articles for 168 species. The 25 exported functions provide access to extracted data and review summaries. All candidate records require validation. Missing matches are not biological absence.

## Installation

After accepting an invitation to this private repository, authenticate using your own authorised GitHub credentials (for example, configure a GitHub personal access token through `gitcreds::gitcreds_set()`). Do not share tokens or put them in scripts.

```r
install.packages("remotes")
remotes::install_github("Mobassher-Invasion/rbdfish", upgrade = "never")
library(rbdfish)
```

## Try the package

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

For private evaluation only. Do not publish or redistribute the package or its data before confirming permissions. See `inst/DATA_NOTICE.txt`. Acknowledgement: BdFISH and the original references cited in its profiles.
