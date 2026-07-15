renv::load("data-raw/")
library(dplyr)

################################################################################
# Extract ######################################################################
################################################################################

filename <- "Perpest database Oct 2024_EN_Jesus_Nov2025_Andreu.xlsx"
path     <- file.path("data-raw/raw", filename)

predictors_raw <- readxl::read_xlsx(path, sheet = "Predictors")
effects_raw    <- readxl::read_xlsx(path, sheet = "Effects")
db_raw         <- readxl::read_xlsx(path, sheet = "Database")



################################################################################
# Transform ####################################################################
################################################################################

# -------------------------------------------------------- Transform: predictors
cosmix_predictors <- predictors_raw |>
  
  # Fix a few misspellings in dataset
  mutate(
    Pesticide = case_when(
      Pesticide == "Diﬂubenzuron" ~ "Diflubenzuron", 
      TRUE ~ Pesticide
      ),
    Pesticide_type = case_when(
      Pesticide == "Atrazine" & Pesticide_type == "Insecticide" ~ "Herbicide", 
      TRUE ~ Pesticide_type
      )
    ) |>
  
  transmute(
    case_id = `Case No.` |> as.character(),
    pesticide = tolower(Pesticide) |> as.character(),
    pesticide_cas = gsub("[^0-9]", "", CAS) |> as.character(),
    pesticide_type = tolower(Pesticide_type) |> as.character(),
    pesticide_tmoa = `Mode of action` |> as.character(),
    pesticide_molecule_group = `Molecule group` |> as.character(),
    dt50 = coalesce(`DT50w (d) EXP`, `DT50w (d) FOOTPRINT`) |> as.numeric(),
    henry = `Henry law coefficient 25 degrees C (Pa/m3/mol)` |> as.numeric(),
    koc = `Koc (L/Kg)` |> as.numeric(),
    log_kow = `log Kow` |> as.numeric(),
    
    hydrology = Hydrology |> as.character(),
    exposure_type = `Exposure type` |> as.character(),
    indoor_outdoor = `Indoor/Outdoor` |> as.character(),
    climate = Climate |> as.character(),
    temperature = Temperature |> as.numeric(),
    sediment_type = `Sediment (Y/N)` |> as.logical(),
    nutrient_add = `Nutrients (Y/N)` |> as.logical(),
    has_macrophytes = `Macrophytes (Y/N)` |> as.logical(),
    volume_L = suppressWarnings( as.numeric(`Volume (L)`) ),
    cosm_type = `Cosm type` |> as.character(),
    duration_day = `Experiment Duration (d)` |> as.numeric(),
    duration_perpest = `Exposure Duration PERPEST (d)` |> as.numeric(),
    applications = `Num. Applic.` |> as.integer(),
     
    hc50_perpest = `HC50 (µg/L) PERPEST` |> as.numeric(),
    concentration_ug_L = `Conc. (µg/L)` |> as.numeric(),
  )

# Compute HC50s through {ssdbuilder}
compute_hc50 <- function(compound_type) {
  cosmix_predictors |>
    filter(pesticide_type == compound_type) |>
    with(pesticide_cas) |>
    unique() |>
    gsub(pattern = "-", replacement = "", x = _, fixed = TRUE) |>
    ssdbuilder::build_ssd(compound_type = compound_type) |>
    transmute(
      pesticide_cas = as.character(compound_cas),
      hc50 = (10 ^ (mu_log10_mg_L)) * 1e3,
      ssd_type
    ) |>
    tidyr::pivot_wider(
      id_cols = pesticide_cas,
      values_from = hc50,
      names_from = ssd_type,
      names_prefix = "hc50_"
      )
}

hc50_df <- bind_rows(compute_hc50("fungicide"),
                     compute_hc50("herbicide"),
                     compute_hc50("insecticide")
                     )

cosmix_predictors <- cosmix_predictors |>
  left_join(hc50_df, by = "pesticide_cas")


   
# ------------------------------------------------------------- Transform: cases
cosmix_effects <- effects_raw |>
  transmute(
    case_id = `Case No.` |> as.character(),
    effect_type = tolower(Effect) |> as.character(),
    
    endpoint_community_metabolism = `Community metabolism` |> as.character(),
    endpoint_clorophyll_a = `Chlorophyll-a` |> as.character(),
    endpoint_decomposition = Decomposition |> as.character(),
    endpoint_periphyton = Periphyton |> as.character(),
    endpoint_macrophytes = Macrophytes |> as.character(),
    endpoint_fish_and_tadpoles = `Fish and tadpoles` |> as.character(),
    endpoint_molluscs = Molluscs |> as.character(),
    endpoint_insecta = Insecta |> as.character(),
    endpoint_macrocrustacea = Macrocrustacea |> as.character(),
    endpoint_other_macroinvertebrate_taxa = `Other macro-invertebrate taxa` |> as.character(),
    endpoint_macroinvertebrates_comm = `Macro-invertebrates_comm` |> as.character(),
    endpoint_rotifers = Rotifers |> as.character(),
    endpoint_microcrustacea = Microcrustacea |> as.character(),
    endpoint_other_zooplankton_taxa = `Other zooplankton taxa` |> as.character(),
    endpoint_zooplankton_comm = Zooplankton_comm |> as.character(),
    endpoint_phytoplankton = Phytoplankton |> as.character(),
    endpoint_phytoplankton_comm = Phytoplankton_comm |> as.character(),
  )

cosmix_references <- db_raw |>
  transmute(
    case_id = `Case No.` |> as.character(), 
    reference_id = RefNo |> as.character()
  )



cosmix_cases <- cosmix_predictors |> 
  inner_join(cosmix_effects, by = "case_id") |>
  inner_join(cosmix_references, by = "case_id") |>
  tidyr::pivot_longer(
    cols = starts_with("endpoint_"),
    names_to = "endpoint",
    names_transform = \(x) gsub("endpoint_", "", x),
    values_to = "effect_class_raw",
    values_ptypes = character()
  ) |>
  filter(!is.na(effect_class_raw)) |>
  mutate(
    effect_class = case_when(
      effect_class_raw %in% c("-1", "1") ~ "0",
      effect_class_raw %in% c("-2", "2") ~ "1",
      effect_class_raw %in% c("-5", "-4", "-3", "3", "4", "5") ~ "2",
      TRUE ~ NA_character_
    )
  )


################################################################################
# Load #########################################################################
################################################################################

usethis::use_data(cosmix_cases, overwrite = TRUE)
