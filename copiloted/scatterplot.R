# Scatterplot functions for ADSL data
# Load required libraries
library(ggplot2)
library(plotly)

# ggplot2 version - AGE vs BMRKR1 colored by SEX
create_age_bmrkr1_scatterplot_ggplot <- function(data) {
  ggplot(data, aes(x = AGE, y = BMRKR1, color = SEX)) +
    geom_point(size = 2.5, alpha = 0.7) +
    geom_smooth(method = "lm", se = TRUE, alpha = 0.2) +
    labs(
      title = "Age vs Biomarker 1 by Sex",
      x = "Age (years)",
      y = "Biomarker 1",
      color = "Sex"
    ) +
    theme_minimal() +
    scale_color_manual(values = c("F" = "#E69F00", "M" = "#56B4E9"))
}

# plotly version - AGE vs BMRKR1 colored by SEX
create_age_bmrkr1_scatterplot_plotly <- function(data) {
  plot_ly(
    data,
    x = ~AGE,
    y = ~BMRKR1,
    color = ~SEX,
    type = 'scatter',
    mode = 'markers',
    marker = list(size = 8, opacity = 0.7),
    colors = c("#E69F00", "#56B4E9"),
    hovertemplate = paste(
      "Age: %{x}<br>",
      "Biomarker 1: %{y}<br>",
      "Sex: %{color}<br>",
      "Country: %{text}<br>",
      "<extra></extra>"
    ),
    text = ~COUNTRY
  ) %>%
    layout(
      title = "Age vs Biomarker 1 by Sex",
      xaxis = list(title = "Age (years)"),
      yaxis = list(title = "Biomarker 1")
    )
}

# Example usage:
# ADSL <- read.csv("data/adsl.csv")
p1 <- create_age_bmrkr1_scatterplot_ggplot(ADSL)
p2 <- create_age_bmrkr1_scatterplot_plotly(ADSL)

# --------
plot_ly(
  data,
  x = ~AGE,
  y = ~BMRKR1,
  color = ~SEX,
  type = 'scatter',
  mode = 'markers',
  marker = list(size = 8, opacity = 0.7),
  colors = c("#E69F00", "#56B4E9"),
  # add hover
  hovertemplate = paste(
    "Age: %{x}<br>",
    "Biomarker 1: %{y}<br>",
    "Sex: %{color}<br>",
    "Country: %{text}<br>",
    "<extra></extra>"
  ),
  text = ~COUNTRY
)
