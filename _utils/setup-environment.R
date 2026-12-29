#!/usr/bin/env -S Rscript --vanilla

if (!requireNamespace("pak", quietly = TRUE))
  install.packages("pak", repos = "https://cloud.r-project.org")

pak::pkg_install(c(
  "knitr", "rmarkdown", "reticulate",
  "tensorflow", "keras3", "tfdatasets", "tfautograph", "tfruns",
  "coro", "ggplot2", "jpeg", "plumber", "rsconnect", "shiny",
  # Additional packages used by tutorials and examples.
  "abind", "GGally", "ggfortify", "keras", "raster", "skimr", "tfhub",
  "tidymodels", "tidyverse"
), upgrade = TRUE)

# Resolve the Python environment used by the guides and verify the backend.
source(".Rprofile")
library(keras3)
stopifnot(config_backend() == "tensorflow")
print(tensorflow::tf$constant("Hello TensorFlow!"))
