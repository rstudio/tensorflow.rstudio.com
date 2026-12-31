#!/usr/bin/env Rscript

if (!requireNamespace("ecodown", quietly = TRUE))
  remotes::install_github("edgararuiz/ecodown")


library(glue)
library(fs)

dir_delete("reference")

cache_dir <- "/tmp/tf-site/ecodown-reference-cache"

if(dir_exists(cache_dir)) {
  cli::cli_alert("Reusing ecodown cache")
  fs::dir_copy(cache_dir, "reference")
} else {
  dir_create("reference")
  try(ecodown::ecodown_build(verbosity = "verbose"))
  fs::dir_copy("reference", cache_dir)
}


descs <- list(
  tensorflow = "Tensors, graphs and other primitives",
  keras = "Legacy Keras 2 API for R",
  tfdatasets = "Create efficient and fast data loading pipelines",
  tfautograph = "Tools for translating R code to TensorFlow graphs",
  tfruns = "Track and visualize training runs and experiments",
  cloudml = "R interface to Google CloudML",
  tfhub = "R interface to TensorFlow Hub, a library for reusable machine learning modules"
)

dir_ls("reference/") |>
  fs::path_file() |>
  lapply(function(pkg) {
    # browser()
    file_move(glue("reference/{pkg}/latest/reference"),
              glue("reference/_{pkg}"))
    dir_delete(glue("reference/{pkg}"))
    file_move(glue("reference/_{pkg}"), glue("reference/{pkg}"))
    index_pth <- glue("reference/{pkg}/index.md")
    index <- readLines(index_pth)

    index <- sub(glue("/reference/{pkg}/latest/reference/"),
                 glue("/reference/{pkg}/"),
                 index)


    index <- c(glue(
"---
title: {pkg}
description: {descs[[pkg]]}
---\n\n"), index)

    writeLines(index, index_pth)
  }) |> invisible()


writeLines(
r"----(---
title: Reference
listing:
  type: grid
  fields: [title, description]
  sort: '' # don't sort
  contents:
    - tensorflow/index.qmd
    - title: keras3
      description: Build, train and use Keras 3 models in R.
      path: https://keras3.posit.co/reference/
    - keras/index.qmd
    - tfdatasets/index.qmd
    - tfautograph/index.qmd
    - tfruns/index.qmd
    - tfhub/index.qmd
    - cloudml/index.qmd
    - title: tfprobability
      description: A library for statistical computation and probabilistic modeling built on top of TensorFlow.
      path: https://rstudio.github.io/tfprobability/index.html
---

# R packages

)----", "reference/index.qmd")


md_files <- fs::dir_ls("reference", pattern = "\\.md$", recurse = TRUE, type = "file")
qmd_files <- fs::path_ext_set(md_files, "qmd")
fs::file_move(md_files, qmd_files)
