#### LOAD DATA ####
df <- read_csv(file.path(data_dir, "Exam Anxiety.csv"))
names(df) <- tolower(trimws(names(df)))
df <- df |>
  mutate(gender = factor(gender, levels = c("Male", "Female")))
