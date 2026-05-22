test_that("Exported object is a data.frame", {
  expect_s3_class(cosmix_pesticides, "data.frame")
})

test_that("cosmix_pesticides has the expected columns", {
  expect_named(
    cosmix_pesticides,
    c(
      "pesticide",
      "pesticide_type",
      "tmoa",
      "molecule_group",
      "dt50",
      "hc50",
      "henry",
      "koc",
      "casrn"
    )
  )
})

test_that("cosmix_pesticides columns have the expected types", {
  expect_type(cosmix_pesticides$pesticide, "character")
  expect_type(cosmix_pesticides$pesticide_type, "character")
  expect_type(cosmix_pesticides$tmoa, "character")
  expect_type(cosmix_pesticides$molecule_group, "character")
  expect_type(cosmix_pesticides$dt50, "double")
  expect_type(cosmix_pesticides$hc50, "double")
  expect_type(cosmix_pesticides$henry, "double")
  expect_type(cosmix_pesticides$koc, "double")
  expect_type(cosmix_pesticides$casrn, "character")
})

test_that("cosmix_pesticides has one row per pesticide CAS RN", {
  expect_false(anyNA(cosmix_pesticides$casrn))
  expect_equal(
    nrow(cosmix_pesticides),
    dplyr::n_distinct(cosmix_pesticides$casrn)
  )
})