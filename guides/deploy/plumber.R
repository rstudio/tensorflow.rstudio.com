#* @apiTitle Handwritten digits
#* @apiDescription Predict a digit from a 28 by 28 grayscale JPEG.

reticulate::py_require("numpy<2.6")
library(keras3)
use_backend("tensorflow")
model <- load_model("digits.keras")

#* Classify a handwritten digit
#* @param enc A base64-encoded 28 by 28 grayscale JPEG
#* @post /cnn-mnist
#* @serializer unboxedJSON
function(enc, res) {
  image <- jpeg::readJPEG(base64enc::base64decode(enc))
  if (!identical(dim(image), c(28L, 28L))) {
    res$status <- 400L
    return(list(error = "Expected a 28 by 28 grayscale JPEG."))
  }

  batch <- array(image, dim = c(1, 28, 28))
  scores <- predict(model, batch, verbose = 0)
  list(digit = which.max(scores) - 1L, probability = max(scores))
}
