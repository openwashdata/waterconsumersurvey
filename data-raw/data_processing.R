# Description ------------------------------------------------------------------
# R script to process uploaded raw data into a tidy, analysis-ready data frame
# Load packages ----------------------------------------------------------------
## Run the following code in console if you don't have the packages
## install.packages(c("usethis", "fs", "here", "readr", "readxl", "openxlsx"))
library(usethis)
library(fs)
library(here)
library(readr)
library(dplyr)
library(readxl)
library(openxlsx)
library(lubridate)
library(ggplot2)

# Load Data --------------------------------------------------------------------
# Load the necessary data from a CSV file
data_in <- readr::read_csv("data-raw/water consumer survey.csv")

# (Optional) Read and clean the codebook if needed (commented out for now)
# codebook <- readxl::read_excel("data-raw/codebook.xlsx") %>%
#   clean_names()

# Tidy data --------------------------------------------------------------------
# Data protection (version 2.0.0): the published data hold no household
# locations, no place names below the district, no household characteristics
# and no household number. The raw file in this repository is the reduced one:
# these columns were taken out before it was added. The step below keeps the
# reduction in code, so a raw file that still carries them gives the same
# result.
personal_columns <- c(
  "latitude", "longitude", "gps_method",
  "traditional_authority", "group_village_headman", "village",
  "attended_school", "highest_education_qualification", "marital_status",
  "religion", "monthly_family_income", "household_size",
  "household_id"
)
data_in <- data_in %>%
  select(-any_of(personal_columns))


# Function to check for non-UTF-8 characters in character columns
check_utf8 <- function(df) {
  # Identify columns with invalid UTF-8 characters
  invalid_cols <- sapply(df, function(column) {
    if (!is.character(column)) return(FALSE) # Skip non-character columns
    any(sapply(column, function(x) {
      if (is.na(x)) return(FALSE) # Ignore NA values
      !identical(iconv(x, from = "UTF-8", to = "UTF-8"), x)
    }))
  })

  # Extract the column names with invalid characters
  bad_cols <- names(df)[invalid_cols]

  # Output a message depending on whether non-UTF-8 characters were found
  if (length(bad_cols) > 0) {
    message("Non-UTF-8 characters detected in columns: ",
            paste(bad_cols, collapse = ", "))
  } else {
    message("No non-UTF-8 characters found.")
  }
}

# Convert character columns from Latin1 encoding to UTF-8, removing problematic
#   characters
data_in[] <- lapply(data_in, function(x) {
  if (is.character(x)) {
    # Convert to UTF-8 and remove problematic characters
    iconv(x, from = "latin1", to = "UTF-8", sub = "")
  } else {
    x
  }
})

# Re-check the data for non-UTF-8 characters after the conversion
check_utf8(data_in)

waterconsumersurvey <- data_in



# Export Data ------------------------------------------------------------------
usethis::use_data(waterconsumersurvey, overwrite = TRUE)
fs::dir_create(here::here("inst", "extdata"))
readr::write_csv(waterconsumersurvey,
                 here::here("inst", "extdata", paste0("waterconsumersurvey", ".csv")))
openxlsx::write.xlsx(waterconsumersurvey,
                     here::here("inst", "extdata", paste0("waterconsumersurvey",
                                                          ".xlsx")))




