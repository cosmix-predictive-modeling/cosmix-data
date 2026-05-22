test_that("Exported object is a data.frame", {
  expect_s3_class(cosmix_cases, "data.frame")
})

test_that("cosmix_cases has the expected columns", {
  expect_named(
    cosmix_cases,
    c(
      "effect_type",
      "pesticide",
      "pesticide_type",
      "concentration_ug_L",
      "hydrology",
      "exposition_type",
      "temperature",
      "casrn",
      "climate",
      "season",
      "comm_noec",
      "applications",
      "has_macrophytes",
      "replicates",
      "pretreatment_period_day",
      "volume_L",
      "water_type",
      "sediment_type",
      "nutrient_add",
      "location",
      "cosm_type",
      "duration_day",
      "duration_perpest",
      "analysis_method_comm",
      "analysis_method_pop",
      "dataset",
      "case_id",
      "reference_id",
      "reference",
      "endpoint",
      "effect_class_raw",
      "effect_class"
    )
  )
})

test_that("cosmix_cases columns have the expected types", {
  expect_type(cosmix_cases$effect_type, "character")
  expect_type(cosmix_cases$pesticide, "character")
  expect_type(cosmix_cases$pesticide_type, "character")
  expect_type(cosmix_cases$concentration_ug_L, "double")
  expect_type(cosmix_cases$hydrology, "character")
  expect_type(cosmix_cases$exposition_type, "character")
  expect_type(cosmix_cases$temperature, "double")
  expect_type(cosmix_cases$casrn, "character")
  expect_type(cosmix_cases$climate, "character")
  expect_type(cosmix_cases$season, "character")
  expect_type(cosmix_cases$comm_noec, "double")
  expect_type(cosmix_cases$applications, "integer")
  expect_type(cosmix_cases$has_macrophytes, "character")
  expect_type(cosmix_cases$replicates, "double")
  expect_type(cosmix_cases$pretreatment_period_day, "double")
  expect_type(cosmix_cases$volume_L, "double")
  expect_type(cosmix_cases$water_type, "character")
  expect_type(cosmix_cases$sediment_type, "character")
  expect_type(cosmix_cases$nutrient_add, "character")
  expect_type(cosmix_cases$location, "character")
  expect_type(cosmix_cases$cosm_type, "character")
  expect_type(cosmix_cases$duration_day, "double")
  expect_type(cosmix_cases$duration_perpest, "character")
  expect_type(cosmix_cases$analysis_method_comm, "character")
  expect_type(cosmix_cases$analysis_method_pop, "character")
  expect_type(cosmix_cases$dataset, "character")
  expect_type(cosmix_cases$case_id, "double")
  expect_type(cosmix_cases$reference_id, "double")
  expect_type(cosmix_cases$reference, "character")
  expect_type(cosmix_cases$endpoint, "character")
  expect_type(cosmix_cases$effect_class_raw, "character")
  expect_type(cosmix_cases$effect_class, "double")
})

test_that("cosmix_cases has valid effect classes", {
  expect_true(all(cosmix_cases$effect_class %in% c(0, 1, 2, NA)))
})

test_that("cosmix_cases has one row per case-endpoint combination", {
  key <- cosmix_cases |>
    dplyr::transmute(
      case_id,
      endpoint,
      effect_type
    )
  
  expect_equal(nrow(key), dplyr::n_distinct(key))
})