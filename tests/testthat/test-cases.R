test_that("Exported object is a data.frame", {
  expect_s3_class(cosmix_cases, "data.frame")
})

test_that("cosmix_cases has valid effect classes", {
  expect_true(all(cosmix_cases$effect_class %in% c(0, 1, 2, NA)))
})

test_that("cosmix_cases has one row per case-endpoint combination", {
  key <- cosmix_cases |>
    dplyr::transmute(case_id, endpoint, effect_type)
  
  expect_equal(nrow(key), dplyr::n_distinct(key))
})