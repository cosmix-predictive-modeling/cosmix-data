test_that("Exported object is a data.frame", {
  expect_s3_class(cosmix_cases, "data.frame")
})

test_that("Dataset has one row per case-endpoint combination", {
  key <- cosmix_cases |>
    dplyr::transmute(case_id, endpoint, effect_type)
  
  expect_equal(nrow(key), dplyr::n_distinct(key))
})

test_that("Dataset has a 'reference_id' column", {
  expect_true("reference_id" %in% names(cosmix_cases))
})

test_that("Pesticide properties are consistent across the dataset", {
  n_pesticides <- cosmix_cases |>
    dplyr::select(pesticide) |>
    dplyr::n_distinct()
    
  n_pesticides_v2 <- cosmix_cases |>
    dplyr::select(
      pesticide, 
      pesticide_cas, 
      pesticide_type, 
      pesticide_tmoa,
      pesticide_molecule_group, 
      pesticide_henry, 
      pesticide_koc, 
      pesticide_log_kow,
      ) |>
    dplyr::n_distinct()
  
  expect_equal(n_pesticides, n_pesticides_v2)
})

test_that("Dataset has valid effect classes", {
  expect_true(all(cosmix_cases$effect_class %in% c(0, 1, 2)))
})

test_that("`endpoint_group` is not NA", {
  expect_all_false( is.na(cosmix_cases$endpoint_group) )
})

test_that("`tmoa_group` is not NA", {
  expect_all_false( is.na(cosmix_cases$pesticide_tmoa_group) )
})