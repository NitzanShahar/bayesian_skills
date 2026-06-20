# Exam Anxiety Exploratory Analysis

## Overview

This folder contains exploratory visualizations and descriptive statistics for the Exam Anxiety dataset.

## Contents

- **main.R** — Pipeline orchestrator
- **code/** — Sourced scripts:
  - `01_load_data.R` — Load and clean data
  - `02_descriptive_stats.R` — Generate summary statistics table
  - `03_scatter_plot.R` — Create scatter plot of anxiety vs. exam by gender
- **output/** — Generated visualizations and statistics:
  - `anxiety_exam_scatter.png` — Scatter plot showing the relationship between anxiety and exam performance, stratified by gender
  - `summary_statistics.csv` — Summary statistics (mean, SD, range) for all numeric variables

## Running the Analysis

Execute from the project root:

```r
source("analysis/exam_anxiety_exploration/main.R")
```

## Key Findings

The scatter plot shows the bivariate relationship between exam anxiety and exam performance, with gender differentiated by color and shape. Summary statistics table provides descriptive metrics across all variables in the dataset.
