# CITES_sharks_analysis
Code and data necessary to perform all analysis for "Persistent trade of threatened sharks reveals loopholes in CITES listings" paper

R folder 
# CITES Sharks Analysis

This repository contains the code and data for: **"Persistent trade of threatened sharks reveals loopholes in CITES listings"** — an analysis of whether CITES listings significantly reduced international shark meat exports, using a matched difference-in-differences (DiD) approach and Generalized Additive Models (GAMs).

---

## Data

All datasets used in this analysis are publicly available and must be downloaded before running the scripts.

### CITES Trade Database
Available at: https://trade.cites.org  
Download the history of listings, history of countries and reservations and place files in `data/`.

### ARTIS (Aquatic Resource Trade in Species) and FAO Fisheries production data
The version of ARTIS used in this analysis is not yet publicly available. An older version can be accessed at:  
https://doi.org/doi:10.5063/F1CZ35N7 (search for "ARTIS")    
Download all data and metadata and place files in `data/artis_v2/`.  
> **Note for reviewers:** The analysis was run on a more recent version of ARTIS than is currently publicly available. Results may differ slightly if run on the older version.

---

## Repository structure

```
CITES_sharks_analysis/
├── data/                       #CITES data, some data after minor processing
│   ├── attribute_tables/       # ARTIS metadata
│   ├── datasets/               # Raw ARTIS data
│   └── model_inputs_2.0_FAO/  # FAO production data inputs
├── output/                     #processed data
│   ├── 01_figures/             # Main manuscript figures
│   ├── 02_sup_figures/         # Supplementary figures
│   └── 03_tables/              # Model output tables
├── R/                          # Analysis scripts (run in numbered order — see below)
├── scripts/                    # Helper scripts
│   ├── get_iucn_history_new.r  # Retrieves IUCN Red List history for study species
│   ├── get_iucn_status.r       # Retrieves current IUCN status
│   ├── import_ARTIS_files.r    # Imports and formats raw ARTIS data
│   ├── prepare_gam_data.r      # Prepares data for GAM models
│   └── theme_mypaper.r         # Custom ggplot2 theme for figures
└── 07-post-processing-validation.html  # Post-processing validation report
```

---

## Running the analysis

Scripts in `R/` should be run in the following order:

| Script | Description |
|---|---|
| `00a_artis_clean.rmd` | Cleans and formats raw ARTIS export data |
| `00b_artis2_hstest.rmd` | Clean and filter ARTIS for sensitivity analysis with harmonised system codes (HS) 96, 02 and 12 |
| `01a_gam_data.rmd` | Prepares final dataset for GAM models |
| `01b_did.rmd` | Prepares and runs the matched difference-in-differences analysis |
| `01c_gam_hstest.rmd` | Prepares data for  GAMs for the sensitivity analysis with HS codes |
| `02b_run_gams.rmd` | Fits the proportional and absolute volume GAM models |
| `03_figures.rmd` | Generates all main manuscript figures |
| `04_sup_figures.rmd` | Generates all supplementary figures |
| `05_sensitivity.rmd` | Runs sensitivity analyses (HS codes and truncated data) |

---

## Methods overview

**Difference-in-differences (DiD):** A matched DiD approach was used to estimate the aggregate effect of CITES listing on shark export volumes, comparing listed species to a synthetic control group of never-listed species matched on pre-listing export volume and production.

**Generalized Additive Models (GAMs):** Two GAMs were fitted to estimate non-linear export trends before and after listing. Both models include a breakpoint variable allowing independent estimation of pre- and post-listing trends. The proportional volume model estimates changes in the share of listed species in national shark exports; the absolute volume model estimates changes in total national export volumes of listed species.

---

## Citation

[Citation to be added upon publication]