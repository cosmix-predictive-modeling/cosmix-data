test_that("Exported object is a data.frame", {
  expect_s3_class(cosmix_dataset, "data.frame")
})

test_that("cosmix_dataset has the expected columns", {
  expect_named(
    cosmix_dataset,
    c(
      "y_effect_class",
      "x_effect_type",
      "x_pesticide",
      "x_pesticide_type",
      "x_tmoa",
      "x_molecule_group",
      "x_dt50",
      "x_hc50",
      "x_henry",
      "x_koc",
      "x_concentration_ug_L",
      "x_hydrology",
      "x_exposition_type",
      "x_temperature",
      "x_endpoint"
    )
  )
})

test_that("cosmix_dataset columns have the expected types", {
  expect_type(cosmix_dataset$y_effect_class, "character")
  expect_type(cosmix_dataset$x_effect_type, "character")
  expect_type(cosmix_dataset$x_pesticide, "character")
  expect_type(cosmix_dataset$x_pesticide_type, "character")
  expect_type(cosmix_dataset$x_tmoa, "character")
  expect_type(cosmix_dataset$x_molecule_group, "character")
  expect_type(cosmix_dataset$x_dt50, "double")
  expect_type(cosmix_dataset$x_hc50, "double")
  expect_type(cosmix_dataset$x_henry, "double")
  expect_type(cosmix_dataset$x_koc, "double")
  expect_type(cosmix_dataset$x_concentration_ug_L, "double")
  expect_type(cosmix_dataset$x_hydrology, "character")
  expect_type(cosmix_dataset$x_exposition_type, "character")
  expect_type(cosmix_dataset$x_temperature, "double")
  expect_type(cosmix_dataset$x_endpoint, "character")
})

test_that("cosmix_dataset has valid response classes", {
  expect_false(anyNA(cosmix_dataset$y_effect_class))
  expect_true(all(cosmix_dataset$y_effect_class %in% c(0, 1, 2)))
})

test_that("cosmix_dataset has no missing response values", {
  expect_false(anyNA(cosmix_dataset$y_effect_class))
})