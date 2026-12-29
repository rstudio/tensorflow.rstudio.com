reticulate::py_require("numpy<2.6")
library(keras3)
use_backend("tensorflow")
set_random_seed(42)

mnist <- dataset_mnist()
x <- mnist$train$x[1:12000, , ] / 255
y <- mnist$train$y[1:12000]

model <- keras_model_sequential(input_shape = c(28, 28)) |>
  layer_reshape(c(28, 28, 1)) |>
  layer_conv_2d(filters = 16, kernel_size = 3, activation = "relu") |>
  layer_max_pooling_2d(pool_size = 2) |>
  layer_flatten() |>
  layer_dense(10, activation = "softmax")

model |> compile(
  optimizer = "adam",
  loss = "sparse_categorical_crossentropy",
  metrics = "accuracy"
)
history <- model |> fit(
  x, y, batch_size = 128, epochs = 3, validation_split = 0.2, verbose = 0
)

save_model(model, "digits.keras")
export_savedmodel(model, "digits/1", verbose = FALSE)
metrics <- model |> evaluate(mnist$test$x / 255, mnist$test$y, verbose = 0)
print(metrics)
