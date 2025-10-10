# Barplot functions for ADSL country data
# Load required libraries
library(ggplot2)
library(plotly)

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


# -------
?plot_ly
# initiate a plotly vis
country_counts <- table(data$COUNTRY)

p <- plot_ly(
  x = names(country_counts), # specify x axis
  y = as.numeric(country_counts), # y axis (counts)
  type = "bar",
  marker = list(color = "steelblue", opacity = 0.7)
  # hovertemplate = paste(
  #   "Country: %{x}<br>",
  #   "Count: %{y}<br>",
  #   "<extra></extra>"
  # )
)


layout(
  p,
  title = "Patient Count by Country",
  xaxis = list(title = "Country"),
  yaxis = list(title = "Count")
)
