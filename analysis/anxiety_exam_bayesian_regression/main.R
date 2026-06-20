rm(list = ls())

#### SETUP ####
library(here)
library(brms)
library(tidyverse)
library(bayesplot)
library(posterior)
library(tidybayes)

project_root <- here::here()
artifacts_dir <- file.path(project_root, "analysis", "anxiety_exam_bayesian_regression", "artifacts")
output_dir    <- file.path(project_root, "analysis", "anxiety_exam_bayesian_regression", "output")
code_dir      <- file.path(project_root, "analysis", "anxiety_exam_bayesian_regression", "code")

#### EXECUTE PIPELINE ####
source(file.path(code_dir, "fit_model.R"))
source(file.path(code_dir, "plot_posterior.R"))
