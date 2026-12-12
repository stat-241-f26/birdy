test_that("birds dataset dimensions", {
  expect_equal(nrow(birds), 10144)
  expect_equal(ncol(birds), 14)
})
