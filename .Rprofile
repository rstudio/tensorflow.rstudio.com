if (interactive() && file.exists("~/.Rprofile"))
  sys.source("~/.Rprofile", envir = globalenv())

Sys.setenv(
  RETICULATE_PYTHON = "managed",
  KERAS_BACKEND = "tensorflow"
)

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
