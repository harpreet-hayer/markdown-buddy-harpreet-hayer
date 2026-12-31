# Markdown Buddy — Synthetic Retail KPI Documentation in R

> **AI Assistance Declaration:** I used Google Gemini (Gemini 2.5 Pro, Jan 2027) for Markdown structure ideation, `README.md` drafting, and R Markdown (`.Rmd`) formatting suggestions. Prompts used are documented verbatim in [`AI_Prompts_Appendix.md`](AI_Prompts_Appendix.md). I verified outputs by executing `retail_kpi_summary.R` in R 4.6.2, knitting `retail_kpi_summary_docs.Rmd` via `rmarkdown`/`knitr`, and previewing rendered Markdown directly on GitHub. All final calculations are done by myself. I am responsible for the accuracy and originality of this work.

![R Version](https://img.shields.io/badge/R-%3E%3D%204.2-276DC3?logo=r&logoColor=white)
![License: MIT](https://img.shields.io/badge/License-MIT-16A34A.svg)
![Course](https://img.shields.io/badge/CDI%20College-BDA400%20Assignment%201-0F2B5B)

**Student:** Harpreet Hayer (ID: `664432833`) | **Course:** BDA400 — Data Science Tools and Techniques (CDI College)  
**Repository:** https://github.com/harpreet-hayer/markdown-buddy-harpreet-hayer

---

## Overview

`markdown-buddy-harpreet-hayer` demonstrates best-practice technical documentation for an R analytics project using GitHub-Flavored Markdown (`README.md`) and R Markdown (`.Rmd`). The repository documents a reproducible, synthetic-data retail KPI workflow ([`retail_kpi_summary.R`](retail_kpi_summary.R)) designed to simulate regional sales transactions and generate verified KPI summary tables without relying on external private datasets.

This documentation structure was benchmarked directly against official `tidyverse` repositories (such as `tidyverse/dplyr`) to ensure crisp section hierarchy, copy-pasteable code blocks, clear installation guidance, and transparent licensing.

---

## Repository Structure

```text
markdown-buddy-harpreet-hayer/
├── README.md                              # AI-assisted, human-verified project README
├── README_Outline.md                      # Step 1 Markdown outline & tidyverse comparison
├── retail_kpi_summary.R                   # Reproducible synthetic-data R analytics script
├── retail_kpi_summary_docs.Rmd            # Executable R Markdown documentation for the R script
├── Reflection.md                          # Responses to all three assignment reflection questions
├── AI_Prompts_Appendix.md                 # Complete log of Seed, Refinement & Critique prompts
├── HarpreetHayer_BDA400_A01.pdf           # Complete compiled Assignment 1 submission PDF
├── HarpreetHayer_BDA400_A01_CoverPage.pdf # Standalone 1-page official cover page PDF
└── LICENSE                                # MIT License
```

---

## Installation

### Prerequisites
- **R (`>= 4.2`)** — tested on R 4.6.2 (Windows x64)
- **Git** — for cloning the repository
- Optional for knitting `.Rmd` documentation: `knitr`, `rmarkdown`, `ggplot2`, `scales`

### Clone & Setup

```bash
git clone https://github.com/harpreet-hayer/markdown-buddy-harpreet-hayer.git
cd markdown-buddy-harpreet-hayer
```

Install optional R Markdown rendering packages in R:

```r
install.packages(c("knitr", "rmarkdown", "ggplot2", "scales"))
```

---

## Example Code & Usage

### Run the Core R Script (Pure Base R)

```r
# Source the module
source("retail_kpi_summary.R")

# 1. Generate 240 reproducible synthetic retail transactions
retail_df <- generate_synthetic_retail(n = 240L, seed = 400L)

# 2. Compute regional KPI summary table
kpi_summary <- summarize_regional_kpis(retail_df)
print(kpi_summary)
```

### Knit the R Markdown Script Documentation

```r
rmarkdown::render("retail_kpi_summary_docs.Rmd")
```

---

## License

This project is licensed under the **MIT License** — see the [`LICENSE`](LICENSE) file for full details.

---

## AI Assistance Disclosure

- **AI Tool Used:** Google Gemini (`Gemini 2.5 Pro`, January 2027).
- **Main Prompts Given:**
  1. *Step 1 (Outline):* Asked for standard GitHub README sections for an R data analysis project, refined into concise Markdown headers/bullets, and validated syntax against `tidyverse/dplyr`.
  2. *Step 2 (README Draft):* Provided a summary of `retail_kpi_summary.R` to draft `README.md`, refined to add Installation, Example Code, and License sections, and ran a critique pass for syntax and clarity improvements.
  3. *Step 3 (R Markdown):* Prompted for `.Rmd` formatting with `# Purpose`, `## Inputs`, `## Outputs`, syntax-highlighted R code chunks, and R Markdown best-practice review.
- **Human Edits & Verification Made After Reviewing Outputs:**
  - Replaced placeholder package names and generic paths from the AI draft with exact filenames (`retail_kpi_summary.R`, `retail_kpi_summary_docs.Rmd`), verified R 4.6.2 compatibility, and removed unnecessary boilerplate sections.
  - Added programmatic `stopifnot()` validation chunks inside `retail_kpi_summary_docs.Rmd` and executed both `Rscript retail_kpi_summary.R` and `knitr::knit()` to confirm zero syntax or runtime errors.
  - Audited rendered Markdown directly on GitHub to confirm headings, fenced `r` and `bash` code blocks, tables, and relative links render cleanly.
