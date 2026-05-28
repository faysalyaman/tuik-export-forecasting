# data_import.R
# Fetches Export Unit Value Index data from TUIK via tuikr + httr

library(tuikr); library(httr); library(readxl)
library(dplyr); library(tidyr); library(lubridate); library(zoo)

import_export_data <- function() {
  trade_tables <- statistical_tables("17")
  export_row <- trade_tables |>
    filter(node_type == "istab",
           grepl("Monthly Unit Value Indices", table_name, ignore.case = TRUE)) |>
    slice(1)
  response <- GET(export_row$table_url,
    add_headers(
      `User-Agent` = "Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36",
      `Accept`     = "application/vnd.ms-excel, application/octet-stream, */*",
      `Referer`    = "https://veriportali.tuik.gov.tr/"
    ))
  tmp_file <- tempfile(fileext = ".xls")
  writeBin(content(response, "raw"), tmp_file)
  raw_data <- read_excel(tmp_file, col_names = FALSE)
  raw_data |>
    select(year = 1, month = 2, index = 3) |>
    filter(!is.na(month), grepl("^[0-9]+$", as.character(month))) |>
    mutate(
      year  = as.numeric(na.locf(year, na.rm = FALSE)),
      month = as.numeric(month),
      index = as.numeric(index),
      date  = as.Date(paste(year, month, "1", sep = "-"))
    ) |>
    filter(!is.na(index), !is.na(date)) |>
    arrange(date) |>
    select(date, index)
}

