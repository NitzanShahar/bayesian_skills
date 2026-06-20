#### LOAD DATA ####

load(file.path(project_root, "data", "processed", "df.RData"))

df <- df |>
  select(Exam, Anxiety) |>
  filter(complete.cases(Exam, Anxiety))
