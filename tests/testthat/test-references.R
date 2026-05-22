test_that("Exported object is a data.frame", {
  expect_s3_class(cosmix_references, "data.frame")
})
