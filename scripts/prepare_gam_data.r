prepare_gam_data <- function(df,
                             total_reservations,
                             production_totals,
                             export_totals,
                             country_col,
                             sciname_col,
                             year_col,
                             weight_col,
                             taxa_entry_col   = "earliest_entry",
                             source_entry_col = "source_country_entry",
                             iucn_stats_col   = "red_list_category",
                             excluded_years   = c(2023)) {
  
  # Compute listing status variables
  # has_reservation is already time-aware from upstream join
  df_clean <- df |>
    mutate(
      taxa_entry = if_else(
        as.integer(.data[[taxa_entry_col]]) %in% excluded_years,
        NA_integer_,
        as.integer(.data[[taxa_entry_col]])
      ),
      CITES = if_else(is.na(taxa_entry), "No", "Yes"),
      listed = case_when(
        has_reservation                                          ~ 0,
        !is.na(taxa_entry) & .data[[year_col]] > taxa_entry     ~ 1,
        TRUE                                                     ~ 0
      ),
      member = case_when(
        !is.na(.data[[source_entry_col]]) &
          .data[[year_col]] > .data[[source_entry_col]]  ~ 1,
        !is.na(.data[[source_entry_col]]) &
          .data[[year_col]] <= .data[[source_entry_col]] ~ 0,
        TRUE                                             ~ 0
      ),
      year_entry = if_else(!is.na(taxa_entry),
                           .data[[year_col]] - taxa_entry, 0)
    )
  
  # Aggregate to country-species-year
  df_agg <- df_clean |>
    group_by(.data[[year_col]], .data[[country_col]], .data[[sciname_col]]) |>
    summarise(
      annual_sp       = sum(.data[[weight_col]], na.rm = TRUE),
      listed          = first(listed),
      has_reservation = first(has_reservation),
      member          = first(member),
      year_entry      = first(year_entry),
      CITES           = first(CITES),
      iucn_status     = first(.data[[iucn_stats_col]]),
      .groups         = "drop"
    )
  
  # Join total reservations per country (country-level covariate)
  df_res <- df_agg |>
    left_join(
      total_reservations,
      by = setNames("iso3c", rlang::as_string(country_col))
    ) |>
    mutate(reservations = as.integer(replace_na(reservations, 0)))
  
  # Aggregate production to country-year
  production2 <- production_totals |>
    group_by(year, country_iso3_alpha) |>
    reframe(prod_total = sum(total))
  
  # Join production and export totals
  df_final <- df_res |>
    left_join(
      production2,
      by = setNames(c("country_iso3_alpha", "year"),
                    c(rlang::as_string(country_col),
                      rlang::as_string(year_col)))
    ) |>
    left_join(
      export_totals,
      by = setNames(c("source_country_iso3c", "year"),
                    c(rlang::as_string(country_col),
                      rlang::as_string(year_col)))
    ) |>
    distinct()
  
  return(df_final)
}
