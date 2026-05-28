# Turkish Export Unit Value Index Forecasting

**Student:** Faysal Yaman
**Student Number:** 138721021
**Course:** Forecasting Methods
**Date:** May 2026

---

## 1. Project Overview

This project forecasts the **Turkish Export Unit Value Index (2015=100)** using 10 classical time series forecasting methods. Data is accessed programmatically via the `tuikr` R package. The target forecast period is **April 2026**.

---

## 2. Data Source and TUIK Connection

| Field | Detail |
|---|---|
| **TUIK Data Set Name** | Monthly Unit Value Indices by Standart International Trade Classification |
| **TUIK Theme / Category** | International Trade (Theme ID: 17) |
| **TUIK Table Name** | Monthly Unit Value Indices by Standart International Trade Classification |
| **tuikr Dataflow ID** | Not applicable (istab type; SDMX API returns HTTP 401 — instructor approved) |
| **Selected Variable** | Export Unit Value Index - General (2015=100) |
| **Data Frequency** | Monthly |
| **Time Coverage** | January 2013 - March 2026 |
| **Latest Available Observation** | March 2026 |
| **Forecast Target Period** | April 2026 |
| **Date of Data Access** | 2026-05-25 |
| **R Package** | `tuikr` v0.2.0 |
| **Package Source** | https://github.com/emraher/tuikr |

> **Note:** TUIK SDMX API returns HTTP 401. Data accessed via `tuikr::statistical_tables("17")` + `httr::GET()` entirely in R. No manual downloads. Instructor approved.

---

## 3. Research Objective

This project forecasts the Turkish Export Unit Value Index (2015=100), which measures the average price change of Turkish exports relative to the 2015 base year. Forecasting this index is meaningful for understanding Turkish export competitiveness and trade dynamics.

---

## 4. Use of TUIK Data in R

- **Selected variable:** Export Unit Value Index - General (2015=100)
- **Time variable:** Monthly dates from January 2013
- **Data frequency:** Monthly (12 observations per year)
- **Latest observation:** March 2026 (Index: 130.60)
- **Forecast target:** April 2026
- **R-based adjustments:** Column 3 extracted from raw Excel, year values filled down using zoo::na.locf(), wide-to-long conversion, numeric conversion, NA removal, chronological ordering. All in R only.

No manually prepared, edited, or externally created data was used.

---

## 5. Exploratory Time Series Analysis

- **Moderate upward trend:** Index rose from ~115 (Jan 2013) to ~131 (Mar 2026)
- **Mild seasonality:** Slight seasonal variation across months
- **Structural dip:** Index fell to ~94 in 2016 before recovering
- **COVID impact:** Brief dip in 2020, followed by recovery
- **Missing values:** None (159 complete monthly observations)

---

## 6. Forecasting Methods Applied

| # | Method | Applicable |
|---|---|---|
| 1 | Naive Forecasting | Yes |
| 2 | Moving Average (k=12) | Yes |
| 3 | Weighted Moving Average | Yes |
| 4 | Simple Exponential Smoothing | Yes |
| 5 | Holt Trend-Corrected ES | Yes — series has upward trend |
| 6 | Linear Trend Projection | Yes |
| 7 | Seasonal Indices | Yes — monthly data |
| 8 | Additive Decomposition | Yes |
| 9 | Multiplicative Decomposition | Yes |
| 10 | Regression with Trend + Seasonal Dummies | Yes |

---

## 7. Forecast Accuracy Comparison

Full table: `outputs/tables/accuracy_comparison.csv`

Accuracy measures computed: Bias/ME, MAD, MSE, MAPE, RSFE, Tracking Signal.

---

## 8. Selection of the Superior Method

The superior method was selected based on lowest MAPE, tracking signal behavior, fitted vs actual visual inspection, and structural suitability for a moderately trending series.

See `outputs/tables/final_forecast.csv` for the selected method and final result.

---

## 9. Final Next-Period Forecast

| Field | Value |
|---|---|
| **Forecast Period** | April 2026 |
| **Latest Observation** | March 2026 (Index: 130.60) |
| **Base Year** | 2015=100 |
| **Full Details** | See `outputs/tables/final_forecast.csv` |

---

## 10. Interpretation of Results

The Export Unit Value Index reflects the average price of Turkish exports in USD relative to 2015. The April 2026 forecast continues the moderate upward trend observed throughout 2025-2026, consistent with gradual improvements in Turkish export pricing and product composition.

---

## 11. Limitations

- TUIK SDMX API requires authentication; instructor-approved alternative method used.
- USD-denominated index is affected by exchange rate movements not modelled here.
- Classical methods only (no ARIMA, no ML models).
- Point forecast only, no confidence intervals.
- Global commodity price shocks not incorporated.

---

## 12. Reproducibility

```r
# 1. Install packages
install.packages(c("forecast","zoo","ggplot2","tidyr",
                   "lubridate","readxl","httr","rmarkdown","devtools"))
devtools::install_github("emraher/tuikr")

# 2. Set working directory
setwd("path/to/tuik-export-forecasting")

# 3. Render report
rmarkdown::render("forecasting_project.Rmd")
```

Or restore exact environment:
```r
renv::restore()
rmarkdown::render("forecasting_project.Rmd")
```

Data is fetched automatically. No local data files needed.

---

## 13. Repository Structure
---
    
    ## 14. Author
    
    **Student Name:** Faysal Yaman
**Student Number:** 138721021
**Course:** Forecasting Methods
**Term:** Spring 2026
**GitHub:** https://github.com/faysalyaman/tuik-export-forecasting

