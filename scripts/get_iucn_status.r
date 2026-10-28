# Function to get latest global assessment

get_iucn_history <- function(sciname, key) {
  tryCatch({
    # Split name into genus and species
    name_parts <- strsplit(sciname, "\\s+")[[1]]
    genus <- name_parts[1]
    species <- paste(name_parts[-1], collapse = " ")

    # Query IUCN API (returns all assessments)
    sp_data <- rl_species(genus = genus, species = species, key = key)
    assessments <- sp_data$assessments

    if (is.null(assessments) || nrow(assessments) == 0) {
      tibble(
        scientific_name = sciname,
        year_published = NA,
        red_list_category = NA
      )
    } else {
      assessments %>%
        dplyr::select(year_published, red_list_category_code, scopes) %>%
        dplyr::filter(grepl("Global", scopes)) %>%    # keep only global
        dplyr::mutate(scientific_name = sciname) %>%
        dplyr::rename(red_list_category = red_list_category_code) %>%
        dplyr::arrange(year_published)
    }
  },
  error = function(e) {
    tibble(
      scientific_name = sciname,
      year_published = NA,
      red_list_category = NA
    )
  })
}