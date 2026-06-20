#### GENERATE PDF REPORT ####
library(grid)
library(gridExtra)

summary_stats <- read_csv(file.path(output_dir, "summary_statistics.csv"))

theme_table <- ttheme_default(
  core = list(
    fg_params = list(fontsize = 10, fontface = "plain"),
    bg_params = list(fill = c("#f5f5f5", "white"))
  ),
  colhead = list(
    fg_params = list(fontsize = 11, fontface = "bold"),
    bg_params = list(fill = "#404040", col = "#404040"),
    fg_params = list(col = "white")
  )
)

table_grob <- tableGrob(
  summary_stats,
  rows = NULL,
  theme = theme_table
)

pdf(file.path(output_dir, "exam_anxiety_report.pdf"), width = 11, height = 8.5)

grid.arrange(
  textGrob("Exam Anxiety Exploratory Analysis",
           gp = gpar(fontsize = 18, fontface = "bold")),
  textGrob("Summary Statistics",
           gp = gpar(fontsize = 14, fontface = "bold"),
           x = 0.1, hjust = 0),
  table_grob,
  ncol = 1,
  heights = c(0.08, 0.05, 0.3),
  vp = viewport(width = 0.95, height = 0.95)
)

plot(ggplot(df, aes(x = anxiety, y = exam, color = gender, shape = gender)) +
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
  ))

dev.off()
