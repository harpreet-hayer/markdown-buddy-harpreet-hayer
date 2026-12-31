# Reflection on AI-Assisted R Documentation — BDA400 Assignment 1

> **AI Assistance Declaration:** I used Google Gemini (Gemini 2.5 Pro, Jan 2027) for Markdown structure ideation, `README.md` drafting, and R Markdown (`.Rmd`) formatting suggestions. Prompts used are documented verbatim in `AI_Prompts_Appendix.md`. This reflection was written in my own words based on my hands-on verification experience. I am responsible for the accuracy and originality of this work.

**Student:** Harpreet Hayer | **Student ID:** 664432833  
**Course:** BDA400 — Data Science Tools and Techniques (CDI College) | **Assignment 1**

---

## Reflection Question 1: What are the strengths and weaknesses of using AI tools to draft Markdown and R Markdown documentation?

AI was most effective at overcoming blank-page friction and producing clean structural scaffolding quickly. With a single seed prompt, it organized standard GitHub README sections (`Overview`, `Installation`, `Example Code`, `License`) and suggested clean R Markdown YAML headers and fenced code chunk syntax (` ```{r} `). However, its main weakness was producing generic, overly verbose boilerplate that did not match my exact files—such as inventing placeholder script names, adding unnecessary multi-maintainer contribution sections, and writing unverified example code chunks. Without manual editing and local execution, an AI draft can look visually polished while containing broken file links or non-runnable R examples.

---

## Reflection Question 2: How did iterative prompting, comparison with real repositories, and preview validation improve your final documentation?

Using a structured three-step prompt pattern (Seed → Refinement → Critique) noticeably sharpened both files. The refinement prompts tightened the tone, enforced consistent heading hierarchy (`# Purpose`, `## Inputs`, `## Outputs`), and added proper language tags (`r`, `bash`) for syntax highlighting. Benchmarking the outline against the real `tidyverse/dplyr` README showed me how top R repositories keep installation and usage examples minimal and copy-pasteable rather than overwhelming readers with filler text. Most importantly, actually executing `retail_kpi_summary.R`, knitting `retail_kpi_summary_docs.Rmd` in R 4.6.2, and previewing `README.md` live on GitHub caught formatting mismatches and confirmed that every code block, table, badge, and relative link rendered cleanly.

---

## Reflection Question 3: What ethical practices and verification habits are essential when collaborating with AI in data science workflows?

Ethical AI collaboration in analytics rests on three non-negotiable habits: privacy, independent verification, and transparent attribution. First, I used strictly synthetic data (`generate_synthetic_retail()`) so no real customer or proprietary company information was ever shared with an AI model. Second, I treated every AI suggestion as an unverified draft—executing every R chunk myself and adding `stopifnot()` assertions to confirm numerical totals rather than letting AI compute or fabricate outputs. Finally, including the AI Assistance Declaration at the top of every deliverable, an explicit AI Assistance Disclosure in `README.md`, and a complete prompt log in `AI_Prompts_Appendix.md` ensures evaluators and teammates know exactly which elements were AI-assisted and which were human-verified.
