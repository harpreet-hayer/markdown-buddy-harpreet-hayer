# AI Prompts and Key Responses Appendix — BDA400 Assignment 1

> **AI Assistance Declaration:** I used Google Gemini (Gemini 2.5 Pro, Jan 2027) for Markdown structure ideation, `README.md` drafting, and R Markdown (`.Rmd`) formatting suggestions. All prompts used across Steps 1–3 are documented verbatim below. I verified all outputs by executing `retail_kpi_summary.R`, knitting `retail_kpi_summary_docs.Rmd` in R 4.6.2, and previewing rendered Markdown on GitHub. All final calculations and edits were completed by myself.

**Student:** Harpreet Hayer (ID: `664432833`) | **Course:** BDA400 — Assignment 1

---

## Step 1 Prompts — README Structure & Markdown Goals

1. **Seed Prompt:**
   > "Explain what sections a good GitHub README for an R data analysis project should include."
   - *Key Response:* Recommended Title/Description, Overview, Data Source, Dependencies/Installation, Usage Examples, Project Structure, Output/Results, Contributing, and License.
2. **Refinement Prompt:**
   > "Revise the sections list so it's concise and uses Markdown headers and bullet formatting."
   - *Key Response:* Condensed into clean H2 headers with brief bullet descriptions.
3. **Critique / Validation Prompt:**
   > "Check the Markdown syntax for correctness and readability."
   - *Key Response:* Verified balanced backticks, proper header spacing (`## `), and consistent bullet indentation.
   - *Human Comparison:* Benchmarked against `tidyverse/dplyr` and trimmed unnecessary `Contributing` boilerplate (documented in `README_Outline.md`).

---

## Step 2 Prompts — Drafting & Refining `README.md`

4. **Seed Prompt:**
   > "Here's a summary of my R project: A self-contained synthetic retail KPI analysis script (`retail_kpi_summary.R`) that generates 240 reproducible transactions across 4 regions and calculates regional Orders, Total Units, Total Revenue, Mean, and Median order values using Base R, documented with an executable `.Rmd` file. Generate a professional README.md file using Markdown."
   - *Key Response:* Drafted an initial README with Overview, Features, and Usage sections.
5. **Refinement Prompt:**
   > "Add sections for Installation, Example Code, and License. Keep tone concise and professional."
   - *Key Response:* Added fenced `bash` clone steps, `r` package installation, runnable R code snippets, and MIT License section.
6. **Critique / Validation Prompt:**
   > "Review the Markdown for syntax errors and suggest 2 improvements for clarity."
   - *Key Response:* Suggested (1) adding a visual directory tree block (` ```text `) so reviewers can locate files immediately, and (2) adding R/License status badges and relative file hyperlinks. Both improvements were adopted alongside the required bottom AI Assistance Disclosure.

---

## Step 3 Prompts — Documenting One R Script with R Markdown (`.Rmd`)

7. **Seed Prompt:**
   > "Here's my R script description (`retail_kpi_summary.R` with `generate_synthetic_retail()` and `summarize_regional_kpis()`). Suggest Markdown formatting and code block examples."
   - *Key Response:* Proposed a YAML header, setup chunk, input parameter descriptions, and runnable example chunks.
8. **Refinement Prompt:**
   > "Add syntax highlighting and improve section organization (e.g., # Purpose, ## Inputs, ## Outputs)."
   - *Key Response:* Structured cleanly with `highlight: tango`, `toc: true`, `# Purpose`, `## Inputs` (parameter table), `## Processing Logic & Example Execution`, `## Outputs`, and `## Dependencies & How to Run`.
9. **Critique / Validation Prompt:**
   > "Is the Markdown consistent with RMarkdown best practices?"
   - *Key Response:* Recommended explicit chunk names (`{r generate-data}`), global `knitr::opts_chunk$set()`, `knitr::kable()` for formatted tables, and separating setup from display chunks. Verified by knitting cleanly in R 4.6.2.
