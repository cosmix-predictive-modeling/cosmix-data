test_that("Exported object is a data.frame", {
  expect_s3_class(cosmix_references, "data.frame")
})

test_that("cosmix_references is not empty", {
  expect_gt(nrow(cosmix_references), 0)
  expect_gt(ncol(cosmix_references), 0)
})