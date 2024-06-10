ui <- fluidPage(
  titlePanel("Tsuki"),
  sidebarLayout(position = "right",
                sidebarPanel("El conejo boludo"),
                mainPanel(
                  img(src = "imagen.png", height = 140, width = 140)
                )
  )
)
server <- function(input, output){}
shinyApp(ui = ui, server = server)