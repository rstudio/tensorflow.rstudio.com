if (interactive() && file.exists("~/.Rprofile"))
  sys.source("~/.Rprofile", envir = globalenv())

Sys.setenv(
  RETICULATE_PYTHON = "managed",
  PY_REQUIRE_TENSORFLOW = "yes",
  KERAS_BACKEND = "tensorflow"
)

# TensorFlow 2.22.1 attaches attributes to np.issubdtype, a builtin in NumPy 2.6.
setHook(packageEvent("reticulate", "onLoad"), function(...) {
  reticulate::py_require("numpy<2.6")
})

set.seed(123456)
options(
  warn = 1L,
  showWarnCalls = TRUE,
  showErrorCalls = TRUE,
  warnPartialMatchArgs = TRUE,
  warnPartialMatchAttr = TRUE,
  warnPartialMatchDollar = TRUE,
  scipen = 6,
  keras.view_metrics = FALSE,
  str = utils::strOptions(list.len = 8),
  width = 76
)
setHook("plot.new", function() par(las = 1))
