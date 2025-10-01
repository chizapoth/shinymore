# R/plots.R

# This file exports functions for generating plots, which can be used to visualize data within the app.

generate_plot <- function(data, x, y) {
  plot(data[[x]], data[[y]], main = paste("Plot of", y, "vs", x),
       xlab = x, ylab = y, pch = 19, col = "blue")
}

generate_histogram <- function(data, column) {
  hist(data[[column]], main = paste("Histogram of", column),
       xlab = column, col = "lightblue", border = "black")
}