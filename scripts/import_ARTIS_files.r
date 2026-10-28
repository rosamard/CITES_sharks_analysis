#function to import ARTIS trade and consumption files
# with hs code relevant for each year, method == "capture"
# and sciname included in superclass "chondrichthyes"

import_ARTIS_files <- function(folder_name, year_thresholds) {
  # folder_name: name of the folder containing the CSV files
  # year_thresholds: named vector where names are hs versions and
  # values are the start year for that hs code

  # Get all CSV files from the folder
  folder_path <- here(folder_name)
  file_list <- list.files(path = folder_path, pattern = "\\.csv$", full.names = TRUE) # nolint

  # Create an empty list to store data
  all_data <- list()
  # Iterate through each file in the folder
  for (file_path in file_list) {
    # Extract the filename from the file path
    file_name <- basename(file_path)
    # Extract the HS version and year from the filename
    file_parts <- strsplit(file_name, "_")[[1]]
    # Extract the number after "HS"
    hs_code <- as.numeric(gsub("HS", "", file_parts[3]))
    # Extract the year of trade interaction
    trade_year <- as.numeric(gsub(".csv", "", file_parts[4]))
    # Determine the appropriate HS code for the year
    hs_version <- NA
    for (hs in names(year_thresholds)) {
      if (trade_year >= year_thresholds[[hs]]) {
        hs_version <- hs
      } else {
        break
      }
    }
    # Check if the HS code in the filename matches the appropriate version
    if (hs_code == as.numeric(gsub("HS", "", hs_version))) {
      data <- read.csv(file_path)
      # Filter the dataset to include only rows where method is "capture"
      if ("method" %in% colnames(data)) {
        data <- data |> filter(method == "capture")
      }
      #chondri <- read_csv(here("data", "chondri_file.csv"))
      #Filter sciname included in chondrichthyes dataset 
      #if("sciname" %in% colnames(data)) {
      # data<- data |> filter(sciname %in% chondri$sciname)
      #}
      # Store the filtered data
      all_data[[file_name]] <- data
    }
  }
  # Return the list of imported and filtered data
  all_data
}
