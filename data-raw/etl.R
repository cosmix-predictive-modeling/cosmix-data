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
path <- file.path("data-raw/raw", filename)

cases_raw <- readxl::read_xlsx(path, sheet = "Database")
pesticides_raw <- readxl::read_xlsx(path, sheet = "New Physico-chem")
references_raw <- readxl::read_xlsx(path, sheet = "References")



################################################################################
# Transform ####################################################################
################################################################################

# -------------------------------------------------------- Transform: pesticides
cosmix_pesticides <- pesticides_raw |>
  transmute(
    pesticide = tolower(FullName),
    pesticide_type = tolower(Type_sub),
    tmoa = tolower(`Mode of action`),
    molecule_group = tolower(`Molecule group`),
    dt50 = `DT50 (d)` ,
    hc50 = `HC50 (µg/L)`,
    henry = `Henry law coefficient 25 degrees C (Pa/m3/mol)`,
    koc = `Koc (L/Kg)`,
    casrn = CAS
  )

# ------------------------------------------------------------- Transform: cases
cosmix_cases <- cases_raw |>
  transmute(
    endpoint_community_metabolism = `Community metabolism` |> as.character(),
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
    
    effect_type = tolower(Effect),
    pesticide = tolower(Pesticide),
    pesticide_type = tolower(Pesticide_type),
    concentration_ug_L = `Conc_µg/L`,
    hydrology = tolower(Hydrology),
    exposition_type = tolower(Expos) |>
      (\(x) ifelse(x == "constant/chronic", "constant", x))(),
    temperature = suppressWarnings( as.numeric(Temperature) ),
    
    casrn = CASRN,
    climate = Climate,
    season = Season,
    comm_noec = `Conc_µg/L`,
    applications = Applic |> as.integer(),
    has_macrophytes = `Macrophytes (Y/N)` |> as.logical(),
    replicates = suppressWarnings( as.numeric(Replicates) ),
    pretreatment_period_day = Pretreatment_period_day |> as.integer(),
    volume_L = suppressWarnings( as.numeric(Volume_L) ),
    water_type = `Water type`,
    sediment_type = Sediment,
    nutrient_add = Nutrient_add,
    location = Location,
    cosm_type = Cosm,
    
    duration_day = Duration_days |> as.double(),
    duration_perpest = Duration_perpest |> as.double(),
    analysis_method_comm = Analysis_method_Comm,
    analysis_method_pop = Analysis_method_Pop,
    dataset = Database,
    case_id = `Case No.`,
    reference_id = RefNo,
    reference = Reference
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

cosmix_references <- references_raw


################################################################################
# Load #########################################################################
################################################################################

usethis::use_data(cosmix_cases, overwrite = TRUE)
usethis::use_data(cosmix_pesticides, overwrite = TRUE)
usethis::use_data(cosmix_references, overwrite = TRUE)
