#### DESCRIPTIVE STATISTICS ####
summary_stats <- df |>
  select(code, revise, exam, anxiety) |>
  pivot_longer(everything(), names_to = "variable", values_to = "value") |>
  group_by(variable) |>
  summarise(
    mean   = mean(value, na.rm = TRUE),
    sd     = sd(value, na.rm = TRUE),
    min    = min(value, na.rm = TRUE),
    max    = max(value, na.rm = TRUE),
    .groups = "drop"
  ) |>
  mutate(
    mean   = round(mean, 2),
    sd     = round(sd, 2),
    min    = round(min, 2),
    max    = round(max, 2),
    range  = paste0("[", min, ", ", max, "]")
  ) |>
  select(variable, mean, sd, range)

write_csv(summary_stats, file.path(output_dir, "summary_statistics.csv"))
