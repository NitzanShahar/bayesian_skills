rm(list = ls())

#### SETUP ####

library(here)
library(tidyverse)
library(brms)
library(bayesplot)
library(posterior)
library(ggdist)
library(patchwork)
library(gridExtra)

project_root  <- here::here()
code_dir      <- file.path(project_root, "analysis", "anxiety_exam_bayes", "code")
artifacts_dir <- file.path(project_root, "analysis", "anxiety_exam_bayes", "artifacts")
output_dir    <- file.path(project_root, "analysis", "anxiety_exam_bayes", "output")

#### EXECUTE PIPELINE ####

# 1. Load clean data (Exam ~ Anxiety) from the top-level processed data folder.
source(file.path(code_dir, "load_data.R"))

# 2. Fit the Bayesian regression and save the fit to artifacts/.
source(file.path(code_dir, "fit_model.R"))

# 3. Diagnostics report (R-hat, ESS, trace, PPC) -> output/diagnostics.pdf.
source(file.path(code_dir, "diagnostics_report.R"))

# 4. Summary text report -> output/summary.pdf.
source(file.path(code_dir, "summary_report.R"))

# 5. Composite figure (A: empirical scatter, B: slope posterior,
#    C: posterior-predictive scatter) -> output/anxiety_exam_figure.{pdf,png}.
source(file.path(code_dir, "plot_figure.R"))
