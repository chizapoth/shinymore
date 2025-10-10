library(shiny)
library(ggplot2)
library(dplyr)

# practice modularizing the app: data show-er
# ignore the plots for now
ADSL <- read.csv("data/adsl.csv")
data_adsl <- ADSL[, c(
  "USUBJID",
  "COUNTRY",
  "AGE",
  "SEX",
  "ARM",
  "BMRKR1",
  "BMRKR2"
)]

# module: table

table_UI <- function(id) {
  # this line is needed
  ns <- NS(id)
  # use ns() to wrap the input/output IDs
  # type of output needed
  tableOutput(ns("data_table"))
}


table_server <- function(id) {
  moduleServer(id, function(input, output, session) {
    data <- reactive(data_adsl) # for now didn't show the data filtering
    output$data_table <- renderTable(
      data() # needs data()
    )
  })
}

# main app ----

ui <- fluidPage(
  titlePanel("Show data"),

  sidebarLayout(
    sidebarPanel(
      # Add some placeholder controls here if needed
      h4("Controls")
    ),

    mainPanel(
      table_UI("my_first_table")
    )
  )
)

server <- function(input, output, session) {
  table_server("my_first_table")
}

shinyApp(ui = ui, server = server)
