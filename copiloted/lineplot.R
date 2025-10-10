# Lineplot functions for ADSL age data
# Load required libraries
library(ggplot2)
library(plotly)
library(dplyr)

# ggplot2 version - Age distribution by treatment arm
create_age_lineplot_ggplot <- function(data) {
  # Calculate mean age by treatment arm and country for line plot
  age_summary <- data %>%
    group_by(ARM, COUNTRY) %>%
    summarise(mean_age = mean(AGE, na.rm = TRUE), .groups = 'drop')

  ggplot(
    age_summary,
    aes(x = COUNTRY, y = mean_age, group = ARM, color = ARM)
  ) +
    geom_line(size = 1.2) +
    geom_point(size = 3) +
    labs(
      title = "Mean Age by Country and Treatment Arm",
      x = "Country",
      y = "Mean Age",
      color = "Treatment Arm"
    ) +
    theme_minimal() +
    theme(axis.text.x = element_text(angle = 45, hjust = 1))
}

# plotly version - Age distribution by treatment arm
create_age_lineplot_plotly <- function(data) {
  # Calculate mean age by treatment arm and country for line plot
  age_summary <- data %>%
    group_by(ARM, COUNTRY) %>%
    summarise(mean_age = mean(AGE, na.rm = TRUE), .groups = 'drop')

  plot_ly(
    age_summary,
    x = ~COUNTRY,
    y = ~mean_age,
    color = ~ARM,
    type = 'scatter',
    mode = 'lines+markers',
    line = list(width = 3),
    marker = list(size = 8)
  ) %>%
    layout(
      title = "Mean Age by Country and Treatment Arm",
      xaxis = list(title = "Country"),
      yaxis = list(title = "Mean Age"),
      hovermode = 'closest'
    )
}

# Example usage:
# ADSL <- read.csv("data/adsl.csv")
p1 <- create_age_lineplot_ggplot(ADSL)
p2 <- create_age_lineplot_plotly(ADSL)

# ------
data <- ADSL[, c("USUBJID", "COUNTRY", "AGE", "SEX", "ARM", "BMRKR1", "BMRKR2")]

age_summary <- data %>%
  group_by(ARM, COUNTRY) %>%
  summarise(mean_age = mean(AGE, na.rm = TRUE), .groups = 'drop')

View(age_summary)

# this is a line plot containing 3 variables
# not the best example, but still
# a more appropriate choice would be stacked bar plot

plot_ly(
  age_summary,
  x = ~COUNTRY,
  y = ~mean_age,
  color = ~ARM,
  type = 'scatter',
  mode = 'lines+markers',
  line = list(width = 3),
  marker = list(size = 8)
) %>%
  layout(
    title = "Mean Age by Country and Treatment Arm",
    xaxis = list(title = "Country"),
    yaxis = list(title = "Mean Age"),
    hovermode = 'closest'
  )
