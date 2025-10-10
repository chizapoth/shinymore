# Load required libraries
library(shiny)
library(ggplot2)


ADSL <- read.csv("data/adsl.csv")
data <- ADSL[, c("USUBJID", "COUNTRY", "AGE", "SEX", "ARM", "BMRKR1", "BMRKR2")]

# Define the user interface
ui <- fluidPage(
  # Application title
  titlePanel("Data display"),

  # Sidebar layout with input and output definitions
  sidebarLayout(
    # Sidebar panel for inputs
    sidebarPanel(
      checkboxGroupInput(
        "columns",
        "Select columns to display:",
        choices = names(data),
        selected = names(data)
      ),

      numericInput(
        "max_rows",
        "Maximum rows to display:",
        value = 100,
        min = 10,
        max = 1000,
        step = 10
      )
    ),

    # Main panel for displaying outputs
    mainPanel(
      # plotOutput("country_plot") #,
      tableOutput("data_table")
    )
  )
)

# Define server logic
server <- function(input, output) {
  output$data_table <- renderTable({
    # Filter columns based on user selection
    filtered_data <- data[, input$columns, drop = FALSE]

    # Limit rows based on user input
    head(filtered_data, input$max_rows)
  })
}

# Run the Shiny app
shinyApp(ui = ui, server = server)
