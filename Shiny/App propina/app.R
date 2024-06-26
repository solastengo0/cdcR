library(shiny)
library(DT)
ui <- fluidPage(
  plotOutput("plot1", brush = "plot1_brush"),
  DTOutput("data")
)
server <- function(input, output) {
  output$plot1 <- renderPlot({
    propinas %>%
      ggplot(aes(y = total, x = propina )) +
      geom_point() +
      theme(aspect.ratio = 1)
  })
  output$data <- renderDT({
    brushedPoints(propinas, input$plot1_brush)
  })
}
shinyApp(ui, server)
