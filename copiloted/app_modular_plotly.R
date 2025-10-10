# use ADSL data
library(ggplot2)
library(plotly)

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


# ggplot2 version
create_country_barplot_ggplot <- function(data) {
  ggplot(data, aes(x = COUNTRY)) +
    geom_bar(fill = "steelblue", alpha = 0.7) +
    labs(title = "Patient Count by Country", x = "Country", y = "Count") +
    theme_minimal() +
    theme(axis.text.x = element_text(angle = 45, hjust = 1))
}

# plotly version
create_country_barplot_plotly <- function(data) {
  # Create data summary for plotly
  country_counts <- table(data$COUNTRY)

  plot_ly(
    x = names(country_counts),
    y = as.numeric(country_counts),
    type = "bar",
    marker = list(color = "steelblue", opacity = 0.7)
  ) %>%
    layout(
      title = "Patient Count by Country",
      xaxis = list(title = "Country"),
      yaxis = list(title = "Count")
    )
}

# Example usage:
# ADSL <- read.csv("data/adsl.csv")
p1 <- create_country_barplot_ggplot(ADSL)
p2 <- create_country_barplot_plotly(ADSL)
p1
p2


# shiny plotly app (no module) -----
# make a shiny app to show the plotly plot, without modules for now
library(shiny)

# Define UI
ui <- fluidPage(
  titlePanel("Patient Count by Country - Plotly"),

  mainPanel(
    plotlyOutput("country_plot")
  )
)

# Define server
server <- function(input, output, session) {
  output$country_plot <- renderPlotly({
    create_country_barplot_plotly(ADSL)
  })
}

# Run the app
shinyApp(ui = ui, server = server)


# shiny plotly app with modules -----

# module_ui
country_bar_ui <- function(id) {
  ns <- NS(id)
  plotlyOutput(ns("country_plot"))
}

# module_server
country_bar_server <- function(id, data) {
  moduleServer(id, function(input, output, session) {
    output$country_plot <- renderPlotly({
      create_country_barplot_plotly(
        data()
      )
    })
  })
}

# put together
ui <- fluidPage(
  titlePanel("Patient Count by Country - Plotly Module"),

  mainPanel(
    country_bar_ui("country_bar_1")
  )
)

server <- function(input, output, session) {
  # Create a reactive data source
  data_reactive <- reactive({ ADSL })
  country_bar_server("country_bar_1", data_reactive)
}

shinyApp(ui = ui, server = server)
