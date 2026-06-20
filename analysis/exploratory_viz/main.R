#### SETUP ####
rm(list = ls())

library(here)
library(dplyr)
library(ggplot2)
library(patchwork)

project_root  <- here::here()
data_dir      <- file.path(project_root, "data", "processed")
artifacts_dir <- file.path(project_root, "analysis", "exploratory_viz", "artifacts")
output_dir    <- file.path(project_root, "analysis", "exploratory_viz", "output")
code_dir      <- file.path(project_root, "analysis", "exploratory_viz", "code")

load(file.path(data_dir, "df.RData"))

#### EXECUTE PIPELINE ####
source(file.path(code_dir, "exploratory_figure.R"))
