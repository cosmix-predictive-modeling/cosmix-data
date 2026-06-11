renv::use(
  askpass     = "askpass@1.2.1",
  cellranger  = "cellranger@1.1.0",
  cli         = "cli@3.6.5",
  clipr       = "clipr@0.8.0",
  cpp11       = "cpp11@0.5.3",
  crayon      = "crayon@1.5.3",
  credentials = "credentials@2.0.3",
  curl        = "curl@7.0.0",
  desc        = "desc@1.4.3",
  dplyr       = "dplyr@1.2.1",
  fs          = "fs@1.6.6",
  generics    = "generics@0.1.4",
  gert        = "gert@2.3.1",
  gh          = "gh@1.5.0",
  gitcreds    = "gitcreds@0.1.2",
  glue        = "glue@1.8.0",
  hms         = "hms@1.1.4",
  httr2       = "httr2@1.2.2",
  ini         = "ini@0.3.1",
  jsonlite    = "jsonlite@2.0.0",
  lifecycle   = "lifecycle@1.0.5",
  magrittr    = "magrittr@2.0.4",
  openssl     = "openssl@2.3.4",
  pillar      = "pillar@1.11.1",
  pkgconfig   = "pkgconfig@2.0.3",
  prettyunits = "prettyunits@1.2.0",
  progress    = "progress@1.2.3",
  purrr       = "purrr@1.2.1",
  R6          = "R6@2.6.1",
  rappdirs    = "rappdirs@0.3.4",
  readxl      = "readxl@1.4.5",
  rematch     = "rematch@2.0.0",
  renv        = "renv@1.1.7",
  rlang       = "rlang@1.1.7",
  rprojroot   = "rprojroot@2.1.1",
  rstudioapi  = "rstudioapi@0.18.0",
  stringi     = "stringi@1.8.7",
  stringr     = "stringr@1.6.0",
  sys         = "sys@3.4.3",
  tibble      = "tibble@3.3.1",
  tidyr       = "tidyr@1.3.2",
  tidyselect  = "tidyselect@1.2.1",
  usethis     = "usethis@3.2.1",
  utf8        = "utf8@1.2.6",
  vctrs       = "vctrs@0.7.1",
  whisker     = "whisker@0.4.1",
  withr       = "withr@3.0.2",
  yaml        = "yaml@2.3.12",
  zip         = "zip@2.3.3"
)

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
    ifelse(Pesticide == "Diﬂubenzuron", "Diflubenzuron", Pesticide)
    ) |>
  
  transmute(
    case_id = `Case No.`,
    pesticide = tolower(Pesticide),
    pesticide_cas = CAS,
    pesticide_type = Pesticide_type,
    pesticide_tmoa = `Mode of action`,
    pesticide_molecule_group = `Molecule group`,
    dt5 = coalesce(`DT50w (d) EXP`, `DT50w (d) FOOTPRINT`),
    henry = `Henry law coefficient 25 degrees C (Pa/m3/mol)`,
    koc = `Koc (L/Kg)`,
    log_kow = `log Kow`,
    
    hydrology = Hydrology,
    exposure_type = `Exposure type`,
    indoor_outdoor = `Indoor/Outdoor`,
    climate = Climate,
    temperature = Temperature,
    sediment_type = `Sediment (Y/N)` |> as.logical(),
    nutrient_add = `Nutrients (Y/N)` |> as.logical(),
    has_macrophytes = `Macrophytes (Y/N)` |> as.logical(),
    volume_L = suppressWarnings( as.numeric(`Volume (L)`) ),
    cosm_type = `Cosm type`,
    duration_day = `Experiment Duration (d)`,
    duration_perpest = `Exposure Duration PERPEST (d)`,
     
    hc50_perpest = `HC50 (µg/L) PERPEST`,
    applications = `Num. Applic.` |> as.integer(),
    concentration_ug_L = `Conc. (µg/L)`,
  )
   
# ------------------------------------------------------------- Transform: cases
cosmix_effects <- effects_raw |>
  transmute(
    case_id = `Case No.`,
    effect_type = tolower(Effect),
    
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
  transmute(case_id = `Case No.`, reference_id = RefNo)



cosmix_cases <- inner_join(
  cosmix_predictors, cosmix_effects, cosmix_references,
  by = "case_id"
  ) |>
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

# -------------------------------------------------------- Transform: references



################################################################################
# Load #########################################################################
################################################################################

usethis::use_data(cosmix_cases, overwrite = TRUE)
