# Modular Shiny App using Shiny Modules
# Load required libraries
library(shiny)
library(ggplot2)
library(plotly)

# Load data
ADSL <- read.csv("data/adsl.csv")
data <- ADSL[, c("USUBJID", "COUNTRY", "AGE", "SEX", "ARM", "BMRKR1", "BMRKR2")]

# =============================================================================
# DATA TABLE MODULE
# =============================================================================

# Data table module UI

dataControlUI <- function(id) {
  ns <- NS(id)
  tagList(
    h3("Data Controls"),
    checkboxGroupInput(
      ns("columns"),
      "Select columns to display:",
      choices = names(data),
      selected = names(data)
    ),
    numericInput(
      ns("max_rows"),
      "Maximum rows to display:",
      value = 100,
      min = 10,
      max = 1000,
      step = 10
    )
  )
}

dataTableUI <- function(id) {
  ns <- NS(id)
  tagList(
    h3("Data Table"),
    tableOutput(ns("data_table"))
  )
}

# Data table module server
dataTableServer <- function(id, dataset) {
  moduleServer(id, function(input, output, session) {
    output$data_table <- renderTable({
      # Filter columns based on user selection
      filtered_data <- dataset[, input$columns, drop = FALSE]

      # Limit rows based on user input
      head(filtered_data, input$max_rows)
    })
  })
}


# =============================================================================
# MAIN APP
# =============================================================================

# Main UI
ui <- fluidPage(
  titlePanel("Modular Data Display App"),

  sidebarLayout(
    sidebarPanel(
      dataControlUI("data_module") # ??
    ),

    mainPanel(
      dataTableUI("data_module")
    )
  )
)

# Main server
server <- function(input, output, session) {
  # Call module servers
  dataTableServer("data_module", data)
  # plotServer("plot_module", ADSL)
}

# Run the app
shinyApp(ui = ui, server = server)

# =============================================================================
# PLOT MODULE
# =============================================================================

# # Plot module UI
# plotUI <- function(id) {
#   ns <- NS(id)
#   tagList(
#     h3("Country Plot"),
#     plotOutput(ns("country_plot"))
#   )
# }

# # Plot module server
# plotServer <- function(id, dataset) {
#   moduleServer(id, function(input, output, session) {
#     output$country_plot <- renderPlot({
#       ggplot(dataset, aes(x = COUNTRY)) +
#         geom_bar(fill = "steelblue", alpha = 0.7) +
#         labs(title = "Patient Count by Country", x = "Country", y = "Count") +
#         theme_minimal() +
#         theme(axis.text.x = element_text(angle = 45, hjust = 1))
#     })
#   })
# }
