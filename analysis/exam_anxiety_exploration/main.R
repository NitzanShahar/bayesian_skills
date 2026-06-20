rm(list = ls())

#### SETUP ####
library(tidyverse)
library(ggplot2)

project_root <- "d:/OneDrive - Tel-Aviv University/github/bayesian_skills"
data_dir     <- file.path(project_root, "data")
output_dir   <- file.path(project_root, "analysis", "exam_anxiety_exploration", "output")

dir.create(output_dir, showWarnings = FALSE, recursive = TRUE)

#### EXECUTE PIPELINE ####
source(file.path(project_root, "analysis", "exam_anxiety_exploration", "code", "01_load_data.R"))
source(file.path(project_root, "analysis", "exam_anxiety_exploration", "code", "02_descriptive_stats.R"))
source(file.path(project_root, "analysis", "exam_anxiety_exploration", "code", "03_scatter_plot.R"))
source(file.path(project_root, "analysis", "exam_anxiety_exploration", "code", "04_generate_report.R"))
