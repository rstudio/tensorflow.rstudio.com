#!/usr/bin/env -S Rscript --vanilla

if (!requireNamespace("pak", quietly = TRUE))
  install.packages("pak", repos = "https://cloud.r-project.org")

pak::pkg_install(c(
  "knitr", "rmarkdown", "reticulate",
  "rstudio/tensorflow", "keras3", "tfdatasets", "tfautograph", "tfruns",
  "coro", "ggplot2", "R6",
  "base64enc", "httr2", "jpeg", "plumber", "rsconnect", "shiny",
  # Additional packages used by the examples.
  "abind", "dplyr", "fs", "ggfortify", "keras", "purrr", "raster",
  "readr", "stringi", "stringr", "tibble", "tidyr", "zip"
), upgrade = TRUE)

# Resolve the Python environment used by the guides and verify the backend.
source("install/setup.R")
stopifnot(config_backend() == "tensorflow")
print(tf$constant("Hello TensorFlow!"))
print(tf$config$list_physical_devices("GPU"))
