#' Pivot World Bank Data to Long Format
#'
#' Converts a World Bank dataset from wide to long format, selecting columns for ISO code
#' and years starting with "X20" (2000–2019). Removes the "X" prefix from year columns,
#' converts years to numeric, and names the value column based on the provided argument.
#' Returns a tibble with the transformed data.
#'
#' @param data A data frame with World Bank data in wide format, or a character string
#'   specifying the path to a CSV file containing the data.
#' @param value_name Character string specifying the name of the value column in the output.
#' @return A tibble with columns `iso`, `year`, and the specified `value_name`.
#' @examples
#' data(maternal_mortality)
#' result <- pivot_data_longer(maternal_mortality, "maternal_mortality")
#' head(result, 20)
#' @importFrom utils read.csv
#' @import dplyr
#' @import tidyr
#' @export
pivot_data_longer <- function(data, value_name) {
  # Read CSV if data is a file path
  if (is.character(data)) {
    data <- read.csv(data)
  }

  # Pivot to long format
  result <- data %>%
    select(iso, starts_with("X20")) %>%
    pivot_longer(
      cols = starts_with("X20"),
      names_to = "Year",
      names_prefix = "X",
      values_to = value_name
    ) %>%
    mutate(year = as.numeric(Year)) %>%
    select(iso, year, all_of(value_name))

  return(result)
}
