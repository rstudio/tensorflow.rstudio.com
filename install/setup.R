Sys.setenv(RETICULATE_PYTHON = "managed", KERAS_BACKEND = "tensorflow")
library(tensorflow)
py_require_tensorflow()
library(keras3)

# Keras also requests the standard wheel. Keep only one TensorFlow build.
if (any(startsWith(reticulate::py_require()$packages, "tensorflow-cuda13"))) {
  reticulate::py_require("tensorflow[and-cuda]", action = "remove")
}
