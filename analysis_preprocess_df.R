#### PREPROCESS: Exam Anxiety -> df.RData ####

library(here)
library(dplyr)

project_root  <- here::here()
data_dir      <- file.path(project_root, "data")
processed_dir <- file.path(data_dir, "processed")
dir.create(processed_dir, showWarnings = FALSE, recursive = TRUE)

raw <- read.csv(file.path(data_dir, "Exam Anxiety.csv"), strip.white = TRUE)

df <- raw |>
  mutate(
    Code    = as.character(Code),
    Gender  = factor(Gender, levels = c("Female", "Male")),
    Revise  = as.numeric(Revise),
    Exam    = as.numeric(Exam),
    Anxiety = as.numeric(Anxiety)
  )

# Validation
cat("Raw rows:  ", nrow(raw), "\n")
cat("Clean rows:", nrow(df), "\n")
cat("Missing values per column:\n"); print(colSums(is.na(df)))
cat("\nStructure:\n"); str(df)

save(df, file = file.path(processed_dir, "df.RData"))
cat("\nSaved to:", file.path(processed_dir, "df.RData"), "\n")
