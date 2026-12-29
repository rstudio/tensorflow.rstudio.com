reticulate::py_require(c("tensorboard", "numpy<2.6"))
library(keras3)
use_backend("tensorflow")

FLAGS <- flags(
  flag_integer("units", 64L),
  flag_numeric("dropout", 0.2)
)

set_random_seed(42)
mnist <- dataset_mnist()
x <- mnist$train$x[1:6000, , ] / 255
y <- mnist$train$y[1:6000]

model <- keras_model_sequential(input_shape = c(28, 28)) |>
  layer_flatten() |>
  layer_dense(FLAGS$units, activation = "relu") |>
  layer_dropout(FLAGS$dropout) |>
  layer_dense(10, activation = "softmax")

model |> compile(
  optimizer = "adam",
  loss = "sparse_categorical_crossentropy",
  metrics = "accuracy"
)

history <- model |> fit(
  x, y, epochs = 3, batch_size = 128,
  validation_split = 0.2, verbose = 0
)
save_model(model, file.path(run_dir(), "digits.keras"))
