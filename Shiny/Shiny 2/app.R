library(shiny)
library(tidyverse)
propinas <- read_csv(here("Datos","propina.csv" ))
ui <- fluidPage(
  titlePanel("Datos de Propina"),
  sidebarLayout(
    sidebarPanel(
      selectInput('varcolor', 'Variable en color',
                  c("sexo", "fuma", "dia", "momento") ) ),
    mainPanel(
      h2("Diagrama de dispersión", align = "center"),
      plotOutput("scat" ) ) )
)
  server <- function(input, output){
    output$scat <- renderPlot({
      ggplot(data = propinas,
             aes(x = total, y = propina,
                 color = .data[[input$varcolor]] ))+
        geom_point() + theme(aspect.ratio = 1) +
        scale_x_continuous(name ="Total de la cuenta") +
        scale_y_continuous(name = "Propina")
    })
  }
  shinyApp(ui, server)
  
