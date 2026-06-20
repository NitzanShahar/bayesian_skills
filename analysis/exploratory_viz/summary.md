# Exploratory Visualization: Exam Anxiety

## Purpose
Exploratory, descriptive visualization of the Exam Anxiety dataset by gender. No model fitting — this folder produces a single multi-panel figure to inspect relationships before any analysis.

## Data
- **Source:** `data/processed/df.RData` (cleaned in `analysis_preprocess_df.R` from `data/Exam Anxiety.csv`).
- **Variables used:** `Anxiety`, `Exam` (exam score), `Revise` (revision time), `Gender` (Female / Male).

## Figure
`output/exploratory_figure.png` — three panels:

1. Scatter: Anxiety (x) vs Exam score (y), colored by Gender with legend.
2. Scatter: Anxiety (x) vs Revision time (y), colored by Gender with legend.
3. Overlaid histogram (alpha = 0.5) of Exam score by Gender with legend.

## Observations
- Panel 2 shows a clear negative relationship between anxiety and revision time.
- Panels 1 and 3 show no strong visual separation between genders.
- These are descriptive impressions only — no statistical claims, no models fit.

## Files
- `main.R` — orchestrator (SETUP + path definitions, sources the figure script).
- `code/exploratory_figure.R` — builds and saves the figure.
- `output/exploratory_figure.png` — rendered figure.
- `artifacts/` — empty (no derived objects generated).

## Reproduce
```r
source("analysis/exploratory_viz/main.R")
```
