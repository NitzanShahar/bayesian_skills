rm(list = ls())

#### SETUP ####

library(tidyverse)
library(brms)
library(bayesplot)
library(posterior)
library(ggdist)

# Build all paths from analysis folder using getwd()
# When setwd() is called from analysis/[analysis_name]/, getwd() is the analysis folder root
# This ensures portability: colleagues can run the script from any machine
project_root  <- getwd()
code_dir      <- file.path(project_root, "code")
artifacts_dir <- file.path(project_root, "artifacts")
output_dir    <- file.path(project_root, "output")



#### EXECUTE PIPELINE ####

# 1. Data Preparation
# source(file.path(code_dir, "prep_data.R"))

# 2. Model Fitting (Saves to artifacts/)
# source(file.path(code_dir, "fit_model.R"))

# 3. Diagnostics & Posterior Predictive Checks
# source(file.path(code_dir, "check_ppc.R"))

# 4. Plotting (Saves to output/)
# source(file.path(code_dir, "plot_posteriors.R"))