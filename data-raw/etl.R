renv::load("data-raw/")
library(dplyr)
source("data-raw/categorical_maps.R")

################################################################################
# Extract ######################################################################
################################################################################

filename <- "New PERPEST database 16072026_EN_AR_rev2.xlsx"
path     <- file.path("data-raw/raw", filename)

predictors_raw <- readxl::read_xlsx(path, sheet = "Predictors")
effects_raw    <- readxl::read_xlsx(path, sheet = "Effects Metab")
db_raw         <- readxl::read_xlsx(path, sheet = "Database")



################################################################################
# Transform ####################################################################
################################################################################

# -------------------------------------------------------- Transform: predictors
cosmix_predictors <- predictors_raw |>

  transmute(
    case_id = `Case No.` |> as.character(),
    pesticide = tolower(Pesticide) |> as.character(),
    pesticide_cas = gsub("[^0-9]", "", CAS) |> as.character(),
    pesticide_type = tolower(Pesticide_type) |> as.character(),
    pesticide_tmoa = `Mode of action` |> as.character(),
    pesticide_molecule_group = `Molecule group` |> as.character(),
    pesticide_henry = `Henry law coefficient 25 degrees C (Pa/m3/mol)` |> as.numeric(),
    pesticide_koc = `Koc (L/Kg)` |> as.numeric(),
    pesticide_log_kow = `log Kow` |> as.numeric(),
    
    dt50 = coalesce(`DT50w (d) EXP`, `DT50w (d) FOOTPRINT`) |> as.numeric(),
    hydrology = Hydrology |> as.character(),
    exposure_type = `Exposure type` |> as.character(),
    indoor_outdoor = `Indoor/Outdoor` |> as.character(),
    climate = Climate |> as.character(),
    temperature = Temperature |> as.numeric(),
    sediment = `Sediment (Y/N)` |> as.logical(),
    nutrient_add = `Nutrients (Y/N)` |> as.logical(),
    has_macrophytes = `Macrophytes (Y/N)` |> as.logical(),
    volume_L = suppressWarnings( as.numeric(`Volume (L)`) ),
    cosm_type = `Cosm type` |> as.character(),
    duration_day = `Experiment Duration (d)` |> as.numeric(),
    duration_perpest = `Exposure Duration PERPEST (d)` |> as.numeric(),
    n_applications = `Num. Applic.` |> as.integer(),
     
    hc50_perpest = `HC50 (µg/L) PERPEST` |> as.numeric(),
    concentration_ug_L = `Conc. (µg/L)` |> as.numeric(),
  )

# Compute HC50s through {ssdbuilder}
compute_hc50 <- function(compound_type, ssd_compound_type) {
  cosmix_predictors |>
    filter(pesticide_type == compound_type) |>
    with(pesticide_cas) |>
    unique() |>
    gsub(pattern = "-", replacement = "", x = _, fixed = TRUE) |>
    ssdbuilder::build_ssd(compound_type = ssd_compound_type) |>
    transmute(
      pesticide_cas = as.character(compound_cas),
      
      mu_log10_mg_L,
      sd_log10,
      ssd_type,

      hc50 = (10 ^ (mu_log10_mg_L)) * 1e3
    ) |>
    tidyr::pivot_wider(
      id_cols = pesticide_cas,
      values_from = c(hc50, mu_log10_mg_L, sd_log10),
      names_from = ssd_type
      #names_prefix = "hc50_"
      )
}

# NB: We purposely use the "fungicide" ssd protocol for all pesticide types!
hc50_df <- bind_rows(compute_hc50("fungicide", ssd_compound_type = "fungicide"),
                     compute_hc50("herbicide", ssd_compound_type = "fungicide"),
                     compute_hc50("insecticide", ssd_compound_type = "fungicide")
                     )

cosmix_predictors <- cosmix_predictors |>
  left_join(hc50_df, by = "pesticide_cas")


   
# ------------------------------------------------------------- Transform: cases
cosmix_effects <- effects_raw |>
  transmute(
    case_id = `Case No.` |> as.character(),
    effect_type = tolower(Effect) |> as.character(),
    
    endpoint_oxygen = `Oxygen` |> as.character(),
    endpoint_ph = `pH` |> as.character(),
    endpoint_nutrients = `Nutrients` |> as.character(),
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
    ),
    endpoint_group = endpoint_group_map[endpoint],
    pesticide_tmoa_group = tmoa_group_map[pesticide_tmoa]
  ) |>
  (\(x) x[, sort(colnames(x))])()

################################################################################
# Load #########################################################################
################################################################################

usethis::use_data(cosmix_cases, overwrite = TRUE)
