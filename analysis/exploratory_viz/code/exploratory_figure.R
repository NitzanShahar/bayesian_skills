#### EXPLORATORY FIGURE: anxiety, exam, revision by gender ####

gender_colors <- c(Female = "#D81B60", Male = "#1E88E5")

p_anxiety_exam <- ggplot(df, aes(x = Anxiety, y = Exam, color = Gender)) +
  geom_point(size = 2, alpha = 0.8) +
  scale_color_manual(values = gender_colors) +
  labs(x = "Anxiety", y = "Exam score", color = "Gender") +
  theme_minimal()

p_anxiety_revise <- ggplot(df, aes(x = Anxiety, y = Revise, color = Gender)) +
  geom_point(size = 2, alpha = 0.8) +
  scale_color_manual(values = gender_colors) +
  labs(x = "Anxiety", y = "Revision time", color = "Gender") +
  theme_minimal()

p_exam_hist <- ggplot(df, aes(x = Exam, fill = Gender)) +
  geom_histogram(position = "identity", alpha = 0.5, bins = 20) +
  scale_fill_manual(values = gender_colors) +
  labs(x = "Exam score", y = "Count", fill = "Gender") +
  theme_minimal()

fig <- (p_anxiety_exam | p_anxiety_revise) / p_exam_hist +
  plot_annotation(tag_levels = "1")

ggsave(file.path(output_dir, "exploratory_figure.png"), fig,
       width = 11, height = 8, dpi = 300)
