reticulate::py_require("numpy<2.6")
library(keras3)
library(shiny)
use_backend("tensorflow")
model <- load_model("digits.keras")

ui <- fluidPage(
  titlePanel("Recognize a handwritten digit"),
  sidebarLayout(
    sidebarPanel(
      fileInput("image", "Upload a 28 × 28 grayscale JPEG", accept = "image/jpeg"),
      helpText("Use a light digit on a dark background.")
    ),
    mainPanel(
      fluidRow(
        column(5, h4("Uploaded image"), plotOutput("preview", height = "180px")),
        column(7, h4("Predicted digit"), h1(textOutput("digit")),
               textOutput("probability"))
      )
    )
  )
)

server <- function(input, output, session) {
  image <- reactive({
    req(input$image)
    pixels <- jpeg::readJPEG(input$image$datapath)
    validate(need(identical(dim(pixels), c(28L, 28L)),
                  "Choose a 28 by 28 grayscale JPEG."))
    pixels
  })

  scores <- reactive({
    batch <- array(image(), dim = c(1, 28, 28))
    predict(model, batch, verbose = 0)
  })

  output$preview <- renderPlot({
    par(mar = rep(0, 4))
    plot(as.raster(image()), interpolate = FALSE)
  })
  output$digit <- renderText(which.max(scores()) - 1L)
  output$probability <- renderText({
    sprintf("Model probability: %.1f%%", 100 * max(scores()))
  })
}

shinyApp(ui, server)
