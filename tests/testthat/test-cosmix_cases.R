test_that("Cases dataset is a data.frame", {
  expect_s3_class(cosmix_cases, "data.frame")
})