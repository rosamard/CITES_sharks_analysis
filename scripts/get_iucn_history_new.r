get_iucn_history <- function(sciname, key) {
  tryCatch({
    name_parts <- strsplit(sciname, "\\s+")[[1]]
    genus <- name_parts[1]
    species <- paste(name_parts[-1], collapse = " ")
    
    sp_data <- rl_species(genus = genus, species = species, key = key)
    assessments <- sp_data$assessments
    
    if (is.null(assessments) || nrow(assessments) == 0) {
      return(tibble(scientific_name = sciname, year_published = NA, red_list_category = NA))
    }
    
    # Extract "Global" scope manually from nested structure
    is_global <- sapply(assessments$scopes, function(s) {
      any(s$description$en == "Global")
    })
    
    assessments <- assessments[is_global, ]
    
    if (nrow(assessments) == 0) {
      return(tibble(scientific_name = sciname, year_published = NA, red_list_category = NA))
    }
    
    tibble(
      scientific_name   = sciname,
      year_published    = as.integer(assessments$year_published),
      red_list_category = assessments$red_list_category_code
    ) %>%
      dplyr::arrange(year_published)
    
  }, error = function(e) {
    message("Error for: ", sciname, " | ", conditionMessage(e))
    tibble(scientific_name = sciname, year_published = NA, red_list_category = NA)
  })
}
