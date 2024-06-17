library(shiny)
library(tidyverse)
library(DT) 

propinas <- read_csv("propina.csv")

ui <- fluidPage(
  titlePanel("Datos de Propina"),
  tabsetPanel(
    tabPanel("Bivariado",
             sidebarLayout(
               sidebarPanel(
                 selectInput('varcolor', 'Variable en color', 
                             c("sexo", "fuma", "dia", "momento")),
                 selectInput('digitos', 'Cantidad de decimales a mostrar', 
                             choices = c(0, 1, 2), selected = 2),
                 actionButton("show", "Mostrar gráficos y tabla"),
                 actionButton("clear", "Borrar gráficos y tabla")
               ),
               mainPanel(
                 h2("Diagrama de dispersión", align = "center"),
                 plotOutput("scat"),
                 h2("Resumen Estadístico", align = "center"),
                 DTOutput("summaryTable")
               )
             )
    ),
    tabPanel("Univariado",
             sidebarLayout(
               sidebarPanel(
                 selectInput('varcolorBar', 'Variable en color', 
                             c("sexo", "fuma", "dia", "momento"))
               ),
               mainPanel(
                 h2("Gráfico de Barra", align = "center"),
                 plotOutput("bar")
               )
             )
    )
  )
)

server <- function(input, output, session) {
  observeEvent(input$show, {
    output$scat <- renderPlot({
      ggplot(data = propinas, 
             aes(x = total, y = propina, 
                 colour = .data[[input$varcolor]])) +
        geom_point() + 
        theme(aspect.ratio = 1) + 
        scale_x_continuous(name = "Total de la cuenta") +
        scale_y_continuous(name = "Propina")
    })
    
    output$summaryTable <- renderDT({
      decimales <- as.numeric(input$digitos)
      summary_data <- propinas %>%
        group_by(.data[[input$varcolor]]) %>%
        summarise(
          Media_Propina = mean(propina, na.rm = TRUE),
          Desvio_Propina = sd(propina, na.rm = TRUE),
          Media_Total = mean(total, na.rm = TRUE),
          Desvio_Total = sd(total, na.rm = TRUE)
        ) %>%
        mutate(across(where(is.numeric), ~ round(.x, decimales)))
      
      datatable(summary_data, options = list(pageLength = 5))
    })
  })
  
  observeEvent(input$clear, {
    output$scat <- renderPlot({ NULL })
    output$summaryTable <- renderDT({ NULL })
  })
  
  output$bar <- renderPlot({
    ggplot(data = propinas, 
           aes(x = .data[[input$varcolorBar]])) +
      geom_bar( color = "white") +
      labs(title = "Gráfico de Barras")
  })
}

shinyApp(ui = ui, server = server)
