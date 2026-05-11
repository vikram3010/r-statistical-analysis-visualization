packages <- c(
  "tidyverse",
  "lubridate",
  "broom",
  "scales"
)

installed <- rownames(installed.packages())
for (pkg in packages) {
  if (!pkg %in% installed) {
    install.packages(pkg)
  }
}

invisible(lapply(packages, library, character.only = TRUE))
