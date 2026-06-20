#### SCATTER PLOT: ANXIETY vs EXAM BY GENDER ####
p <- ggplot(df, aes(x = anxiety, y = exam, color = gender, shape = gender)) +
  geom_point(size = 3, alpha = 0.7) +
  scale_color_manual(values = c("Male" = "#1f77b4", "Female" = "#ff7f0e")) +
  scale_shape_manual(values = c("Male" = 16, "Female" = 17)) +
  labs(
    title    = "Exam Performance vs. Anxiety by Gender",
    x        = "Anxiety",
    y        = "Exam Score",
    color    = "Gender",
    shape    = "Gender"
  ) +
  theme_minimal() +
  theme(
    plot.title       = element_text(size = 14, face = "bold", hjust = 0.5),
    axis.title       = element_text(size = 12),
    legend.position  = "right"
  )

ggsave(file.path(output_dir, "anxiety_exam_scatter.png"),
       plot = p, width = 8, height = 6, dpi = 300)
