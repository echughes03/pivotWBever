
test_that("wide to long format worked", {
  newdata = mortality_cleaner(mortality_data, "matmor")
  expect_equal(ncol(newdata), 4)
})

test_that("number of observations is correct", {
  newdata = mortality_cleaner(mortality_data, "matmor")
  expect_equal(nrow(newdata), 186*20)
})

test_that("all countries kept", {
  newdata = mortality_cleaner(mortality_data, "matmor")
  expect_equal(length(unique(newdata$iso)), 186)
})
