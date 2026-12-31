# Step 1: Intended README.md Markdown Outline & Tidyverse Comparison

> **AI Assistance Declaration:** I used Google Gemini (Gemini 2.5 Pro, Jan 2027) for README section ideation and Markdown syntax review. Prompts used are documented in `AI_Prompts_Appendix.md`. I manually compared the resulting outline against the official `tidyverse/dplyr` GitHub README and verified all Markdown formatting myself. All final work and verification are my own.

**Student:** Harpreet Hayer (ID: `664432833`) | **Course:** BDA400 — Assignment 1

---

## Planned README.md Section Outline (Plain-Text Markdown)

```markdown
# Project Title & Badges
## Overview
- Concise 2–3 sentence summary of project purpose and synthetic data scope
## Repository Structure
- Clean tree view listing only essential project files
## Installation
- Prerequisites (R version, Git)
- Clone instructions and optional R package install commands
## Example Code & Usage
- Copy-pasteable R code block showing primary workflow
- Command to knit the .Rmd script documentation
## License
- MIT license reference linking to LICENSE file
## AI Assistance Disclosure
- Tool name/version, main prompts used, and human edits/verification performed
```

---

## Verification Check: Comparison Against `tidyverse/dplyr` README

Comparing the AI-generated outline against a real production R repository (`https://github.com/tidyverse/dplyr`):

| Documentation Element | `tidyverse/dplyr` README | Our `README.md` Adaptation | Verification Decision |
| :--- | :--- | :--- | :--- |
| **Title & Status Badges** | Uses concise H1 + lifecycle/build badges | Concise H1 + R version, MIT License & Course badges | Adopted (improves scannability) |
| **Overview** | Short, action-oriented paragraph at the top | 2-paragraph overview describing synthetic KPI workflow | Adopted (clear entry point) |
| **Installation** | Separate fenced code blocks for CRAN/dev install | Clear `git clone` + optional `install.packages()` blocks | Adopted (reproducible setup) |
| **Usage / Example Code** | Minimal reproducible R code chunk | Self-contained 6-line R example + `rmarkdown::render()` | Adopted (immediately runnable) |
| **Contributing / CoC** | Full multi-maintainer contribution guidelines | Omitted to avoid bloat in a single-student assignment repo | Human edit (kept repo concise) |
| **AI Disclosure & License** | Standard MIT license link | Added explicit MIT `LICENSE` + required AI Disclosure | Added per assignment rubric |
