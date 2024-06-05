library(tidyverse)
library(shiny)
library(ggplot2)
ui <- fluidPage(
  sliderInput(inputId = "cant",
              label = "tamaño muestral:",
              min = 1,
              max = 500,
              value = 30),
  plotOutput(outputId = "hist"),
  numericInput(inputId = "media",
               label = "media",
               value = 0
  ),
  numericInput(inputId = "desvio",
               label = "desvio",
               value = 0
        )
)
server <- function(input, output){
  output$hist <- renderPlot({
    ggplot(
      data = data.frame(
        x = rnorm(
          input$cant,
          input$media,
          input$desvio
          )
        ), 
      aes(x = x)) + 
      geom_histogram()
  })
}
shinyApp(ui, server)

