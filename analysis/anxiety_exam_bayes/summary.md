# Analysis Notebook: Anxiety → Exam (Bayesian regression)

**Regression Formula:** `Exam ~ 1 + Anxiety`
**Date Created:** 2026-06-20

## 1. Hypotheses
* Does exam-related anxiety predict exam score? Tested with a single fixed-effect
  Bayesian linear regression using widely informative priors.

## 2. Variables
* **Outcome (y):** `Exam` — exam score (0–100).
* **Predictor (x):** `Anxiety` — self-reported exam anxiety.

## 3. Model Specification
* **Formula:** `Exam ~ 1 + Anxiety`
* **Family:** Gaussian
* **Priors (widely informative):**
  * Intercept ~ Normal(50, 25)
  * Anxiety slope ~ Normal(0, 25)
  * sigma ~ half-Normal(0, 25)  *(brms lower-bounds sigma at 0)*
* **Sampling:** 4 chains, 2000 iterations (1000 warmup), cmdstanr backend.

## 4. Pipeline Overview
1. `load_data.R` — load `data/processed/df.RData`, keep `Exam` + `Anxiety`.
2. `fit_model.R` — fit the model with the priors above; save fit to `artifacts/`.
3. `diagnostics_report.R` — R-hat/ESS table, trace + rank plots, PPC → `output/diagnostics.pdf`.
4. `summary_report.R` — text report of estimates and interpretation → `output/summary.pdf`.
5. `plot_figure.R` — composite figure → `output/anxiety_exam_figure.{pdf,png}`:
   * Panel A: empirical scatter (Anxiety vs Exam).
   * Panel B: posterior of the Anxiety slope.
   * Panel C: posterior-predictive scatter (Exam drawn from the posterior).

## 5. Outputs
* **Artifacts:** `model_fit.rds`
* **Figures/Reports:** `diagnostics.pdf`, `summary.pdf`, `anxiety_exam_figure.pdf`, `anxiety_exam_figure.png`

## 6. Findings / Summary
* See `output/summary.pdf` after running (auto-generated estimates and interpretation).

## How to Run
```r
source("main.R")
```
