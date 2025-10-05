#' Maternal Mortality Dataset
#'
#' A dataset containing maternal mortality ratios (modeled estimates, per 100,000 live births)
#' for various countries from 2000 to 2019. This dataset is in wide format and can be used
#' to demonstrate the `pivot_data_longer` function.
#'
#' @format A data frame with columns:
#' \describe{
#'   \item{iso}{ISO-3 country code (character).}
#'   \item{country}{Country name (character).}
#'   \item{indicator}{Indicator name, e.g., "Maternal mortality ratio (modeled estimate, per 100,000 live births)" (character).}
#'   \item{X2000, X2001, X2002, X2003, X2004, X2005, X2006, X2007, X2008, X2009, X2010, X2011, X2012, X2013, X2014, X2015, X2016, X2017, X2018, X2019}{Maternal mortality ratios for each year (numeric, may contain NA).}
#' }
#' @source World Bank data
#' @examples
#' data(maternal_mortality)
#' temp_file <- tempfile(fileext = ".csv")
#' write.csv(maternal_mortality, temp_file, row.names = FALSE)
#' result <- pivot_data_longer(temp_file, "maternal_mortality")
#' head(result, 20)
"maternal_mortality"
