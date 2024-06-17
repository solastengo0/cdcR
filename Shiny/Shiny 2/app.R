library(shiny)
library(tidyverse)
library(readxl)
library(here)

# Cargar los datos (asegúrate de cambiar la ruta a tu archivo Excel)
receptivo_fecha <- read_excel(here("Shiny/Shiny 2/receptivo_fecha.xlsx"))

# Definir las columnas de gasto que queremos incluir en el análisis
columnas_gasto <- c("GastoAlojamiento_porPersona", "GastoAlimentacion_porPersona", 
                    "GastoTransporte_porPersona", "GastoCultural_porPersona", 
                    "GastoTours_porPersona", "GastoCompras_porPersona", 
                    "GastoOtros_porPersona")

# Nombres descriptivos para las leyendas
nombres_descriptivos <- c("Gasto en Alojamiento", "Gasto en Alimentación", 
                          "Gasto en Transporte", "Gasto en Cultural", 
                          "Gasto en Tours", "Gasto en Compras", 
                          "Otros Gastos")

ui <- fluidPage(
  titlePanel("Gastos por Persona según Motivo"),
  sidebarLayout(
    sidebarPanel(
      selectInput('motivo', 'Seleccionar Motivo', unique(receptivo_fecha$Motivo))
    ),
    mainPanel(
      h2("Gastos por Persona según Motivo", align = "center"),
      plotOutput("gastosPlot")
    )
  )
)

server <- function(input, output) {
  output$gastosPlot <- renderPlot({
    datos_filtrados <- receptivo_fecha %>% 
      filter(Motivo == input$motivo) %>%
      select(Motivo, all_of(columnas_gasto))
    
    datos_gathered <- datos_filtrados %>%
      gather(key = "TipoGasto", value = "Gasto", -Motivo)
    
    ggplot(data = datos_gathered, aes(x = reorder(TipoGasto, Gasto), y = Gasto, fill = TipoGasto)) +
      geom_bar(stat = "identity") +
      scale_fill_manual(values = palette()[1:length(nombres_descriptivos)], 
                        labels = setNames(nombres_descriptivos, nombres_descriptivos)) +
      theme_minimal() +
      labs(x = "Tipo de Gasto", y = "Gasto por Persona", 
           title = paste("Gastos por Persona para el Motivo:", input$motivo)) +
      scale_x_discrete(labels = nombres_descriptivos) +
      theme(axis.text.x = element_text(angle = 45, hjust = 1))
  })
}

shinyApp(ui, server) 
