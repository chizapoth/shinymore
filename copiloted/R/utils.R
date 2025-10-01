# Utility functions for common tasks

# Function to read a CSV file
read_data <- function(file_path) {
  data <- read.csv(file_path)
  return(data)
}

# Function to summarize a data frame
summarize_data <- function(data) {
  summary_stats <- summary(data)
  return(summary_stats)
}

# Function to check for missing values in a data frame
check_missing_values <- function(data) {
  missing_values <- colSums(is.na(data))
  return(missing_values)
}