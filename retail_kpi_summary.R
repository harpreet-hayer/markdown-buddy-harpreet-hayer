# ==============================================================================
# AI Assistance Declaration: I used Google Gemini (Gemini 2.5 Pro, Jan 2027) for
# Markdown structure ideation, README.md drafting, and R Markdown (.Rmd)
# formatting suggestions. Prompts used are documented verbatim in
# AI_Prompts_Appendix.md. I verified outputs by executing this script in R 4.6.2,
# knitting retail_kpi_summary_docs.Rmd via rmarkdown/knitr, and previewing all
# rendered Markdown on GitHub. All final calculations are done by myself.
# I am responsible for the accuracy and originality of this work.
# ==============================================================================
# BDA400 Assignment 1 — Companion Synthetic-Data R Script
# Student: Harpreet Hayer (ID: 664432833)
# File   : retail_kpi_summary.R
# ==============================================================================

#' Generate a reproducible synthetic retail transaction dataset
#'
#' @param n Integer number of synthetic transactions (default = 240).
#' @param seed Integer RNG seed for reproducibility (default = 400).
#' @return A clean data.frame with TransactionID, Region, Category, Units, UnitPrice, Revenue.
generate_synthetic_retail <- function(n = 240L, seed = 400L) {
  set.seed(seed)
  regions    <- c("West", "Central", "East", "Atlantic")
  categories <- c("Analytics Suite", "Cloud Storage", "Hardware Kit")
  base_price <- c("Analytics Suite" = 149.00, "Cloud Storage" = 79.00, "Hardware Kit" = 229.00)

  cat_vec <- sample(categories, n, replace = TRUE, prob = c(0.40, 0.35, 0.25))
  units   <- sample(1:12, n, replace = TRUE)
  prices  <- round(base_price[cat_vec] * stats::runif(n, 0.90, 1.12), 2)

  data.frame(
    TransactionID = seq_len(n),
    Region        = sample(regions, n, replace = TRUE),
    Category      = cat_vec,
    Units         = units,
    UnitPrice     = as.numeric(prices),
    Revenue       = round(units * as.numeric(prices), 2),
    stringsAsFactors = FALSE
  )
}

#' Summarize synthetic retail KPIs grouped by Region
#'
#' @param df Synthetic retail data.frame returned by generate_synthetic_retail().
#' @return A data.frame of regional KPIs sorted by TotalRevenue descending.
summarize_regional_kpis <- function(df) {
  required_cols <- c("Region", "Units", "Revenue")
  if (!all(required_cols %in% names(df))) {
    stop("Input data frame must contain columns: Region, Units, Revenue.")
  }

  regions <- sort(unique(df$Region))
  rows <- lapply(regions, function(reg) {
    sub_df <- df[df$Region == reg, , drop = FALSE]
    data.frame(
      Region          = reg,
      Orders          = nrow(sub_df),
      TotalUnits      = sum(sub_df$Units),
      TotalRevenue    = round(sum(sub_df$Revenue), 2),
      AvgOrderValue   = round(mean(sub_df$Revenue), 2),
      MedianOrderVal  = round(stats::median(sub_df$Revenue), 2),
      stringsAsFactors = FALSE
    )
  })
  out <- do.call(rbind, rows)
  out <- out[order(out$TotalRevenue, decreasing = TRUE), ]
  rownames(out) <- NULL
  out
}

# Standalone execution check
if (sys.nframe() == 0) {
  retail_df <- generate_synthetic_retail(n = 240L, seed = 400L)
  kpi_tbl   <- summarize_regional_kpis(retail_df)
  cat("=== SYNTHETIC RETAIL REGIONAL KPI SUMMARY (n = 240) ===\n")
  print(kpi_tbl, row.names = FALSE)
}
