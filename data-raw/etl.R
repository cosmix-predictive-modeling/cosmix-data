renv::use(
  askpass     = "askpass@1.2.1",
  cellranger  = "cellranger@1.1.0",
  cli         = "cli@3.6.5",
  clipr       = "clipr@0.8.0",
  cpp11       = "cpp11@0.5.2",
  crayon      = "crayon@1.5.3",
  credentials = "credentials@2.0.3",
  curl        = "curl@7.0.0",
  desc        = "desc@1.4.3",
  fs          = "fs@1.6.6",
  gert        = "gert@2.1.5",
  gh          = "gh@1.5.0",
  gitcreds    = "gitcreds@0.1.2",
  glue        = "glue@1.8.0",
  hms         = "hms@1.1.4",
  httr2       = "httr2@1.2.1",
  ini         = "ini@0.3.1",
  jsonlite    = "jsonlite@2.0.0",
  lifecycle   = "lifecycle@1.0.4",
  magrittr    = "magrittr@2.0.4",
  openssl     = "openssl@2.3.4",
  pillar      = "pillar@1.11.1",
  pkgconfig   = "pkgconfig@2.0.3",
  prettyunits = "prettyunits@1.2.0",
  progress    = "progress@1.2.3",
  purrr       = "purrr@1.2.0",
  R6          = "R6@2.6.1",
  rappdirs    = "rappdirs@0.3.3",
  readxl      = "readxl@1.4.5",
  rematch     = "rematch@2.0.0",
  renv        = "renv@1.1.5",
  rlang       = "rlang@1.1.6",
  rprojroot   = "rprojroot@2.1.1",
  rstudioapi  = "rstudioapi@0.17.1",
  sys         = "sys@3.4.3",
  tibble      = "tibble@3.3.0",
  usethis     = "usethis@3.2.1",
  utf8        = "utf8@1.2.6",
  vctrs       = "vctrs@0.6.5",
  whisker     = "whisker@0.4.1",
  withr       = "withr@3.0.2",
  yaml        = "yaml@2.3.10",
  zip         = "zip@2.3.3"
)


# ---------------------------------------------------------------------- Extract

filename <- "Perpest database Oct 2024_EN_Jesus_Nov2025.xlsx"
path <- file.path("data-raw/raw", filename)

cases_raw <- readxl::read_xlsx(path, sheet = 2)
pesticides_raw <- readxl::read_xlsx(path, sheet = 1)
references_raw <- readxl::read_xlsx(path, sheet = 3)




# -------------------------------------------------------------------- Transform

cosmix_cases <- cases_raw
cosmix_pesticides <- pesticides_raw
cosmix_references <- references_raw




# ------------------------------------------------------------------------- Load

usethis::use_data(cosmix_cases, overwrite = TRUE)
usethis::use_data(cosmix_pesticides, overwrite = TRUE)
usethis::use_data(cosmix_references, overwrite = TRUE)
