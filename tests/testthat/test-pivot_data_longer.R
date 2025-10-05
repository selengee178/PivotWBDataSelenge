library(testthat)
library(PivotWBDataSelenge)

test_that("pivot_data_longer works", {
  data(maternal_mortality)
  temp_file <- tempfile(fileext = ".csv")
  write.csv(maternal_mortality, temp_file, row.names = FALSE)
  result <- pivot_data_longer(temp_file, "maternal_mortality")

  # Check basic output
  expect_true(is.data.frame(result))
  expect_equal(colnames(result), c("iso", "year", "maternal_mortality"))
  expect_equal(result[result$iso == "AFG" & result$year == 2000, "maternal_mortality", drop = TRUE], 1450)
})
