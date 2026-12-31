# [TensorFlow for R](https://tensorflow.rstudio.com)

This repository contains the Quarto website for TensorFlow for R.
Contributions are welcome!

## Preview the site

Fork and clone the repository, then install [Quarto](https://quarto.org/docs/get-started/) 1.11.10 or later.
From the project root, run the following command.

```bash
quarto preview
```

Open the local URL printed in the terminal. Quarto uses the results in
`_freeze/` for unchanged pages. Publishing to Netlify uses the same cache.

## Work on a guide

Install R and [Graphviz](https://graphviz.org/download/) (for model diagrams).
From the project root, run the setup script once to install or update the R
packages, including the development version of
[tensorflow](https://github.com/rstudio/tensorflow), and check that Keras
can use TensorFlow.

```bash
Rscript --vanilla _utils/setup-environment.R
```

The [quick start](install/index.qmd) and the setup script both run
[`install/setup.R`](install/setup.R). It calls `py_require_tensorflow()`
before loading Keras 3 so reticulate can select a compatible TensorFlow
build. The first run can download several gigabytes on a machine with an
NVIDIA GPU. To select a particular GPU, set `CUDA_VISIBLE_DEVICES` before
starting Quarto.

Render the page you changed and check its examples, figures and links.
Rendering a single page runs its code, even if the page has frozen output.
Some pages download datasets or train models.

```bash
quarto render guides/keras/functional_api.qmd
```

When updating a port, compare it with the current
[TensorFlow](https://www.tensorflow.org/guide) or [Keras](https://keras.io/guides/)
guide and link to the original. Keep the R source, figures and corresponding
`_freeze/` changes together in your pull request. Leave upstream notebooks,
Python sources and the generated `_site/` directory out of the commit.

If you run into difficulties, please [open an issue](https://github.com/rstudio/tensorflow.rstudio.com/issues/new).
