# read in the data
adsl <- read.csv("data/adsl.csv")
# view the structure of the data
str(adsl)
View(adsl)
# probably don't need all the variables
adsl <- adsl[, c("USUBJID", "COUNTRY", "AGE", "SEX", "ARM", "BMRKR1", "BMRKR2")]

# adsl$USUBJID |> unique() |> length()
# ok these should be unique
