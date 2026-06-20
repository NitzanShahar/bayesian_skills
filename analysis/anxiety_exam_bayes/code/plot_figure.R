#### PLOT FIGURE (A: empirical scatter, B: slope posterior, C: posterior-predictive scatter) ####

# Shared scale: both Anxiety and Exam live on a 0-100 range.
shared_limits <- c(0, 100)
axis_breaks   <- seq(0, 100, length.out = 5)

scatter_layers <- function(plot_df, x_lab, y_lab, limits, breaks) {
  pearson_r <- cor(plot_df$x, plot_df$y, method = "pearson")
  ggplot(plot_df, aes(x = x, y = y)) +
    geom_point(colour = "#4477AA", alpha = 0.75, size = 2) +
    geom_smooth(method = "lm", se = FALSE, colour = "#EE6677", linewidth = 0.8) +
    geom_abline(slope = 1, intercept = 0, linetype = "dashed", colour = "grey60") +
    annotate("text", x = Inf, y = Inf,
             label = sprintf("[Pearson r = %.2f]", pearson_r),
             hjust = 1.05, vjust = 1.4, size = 3.5, colour = "grey30") +
    scale_x_continuous(breaks = breaks) +
    scale_y_continuous(breaks = breaks) +
    coord_equal(xlim = limits, ylim = limits, clip = "off") +
    theme_minimal(base_size = 13) +
    theme(panel.grid.minor = element_blank()) +
    labs(x = x_lab, y = y_lab)
}

# Panel A — empirical scatter on the clean 0-100 grid.
p_a <- scatter_layers(
  data.frame(x = df$Anxiety, y = df$Exam),
  "Anxiety", "Exam score", shared_limits, axis_breaks
)

# Panel B — slope posterior (effect posterior: centred reference at zero).
slope_draws <- as_draws_df(model_fit)$b_Anxiety
max_abs     <- max(abs(range(slope_draws)))
slope_med   <- median(slope_draws)
pd_slope    <- max(mean(slope_draws > 0), mean(slope_draws < 0)) * 100

p_b <- ggplot(data.frame(theta = slope_draws), aes(x = theta, y = 0)) +
  stat_slab(fill = "gray80") +
  stat_pointinterval(.width = c(0.80, 0.90), point_size = 3, linewidth = c(2, 1)) +
  geom_vline(xintercept = 0, linetype = "dashed", colour = "grey40", linewidth = 0.7) +
  geom_vline(xintercept = slope_med, linetype = "dashed", colour = "grey65", linewidth = 0.4) +
  annotate("text", x = slope_med, y = Inf,
           label = sprintf("[median = %.2f, pd = %.2f%%]", slope_med, pd_slope),
           hjust = -0.05, vjust = 1.4, size = 3.2, colour = "grey40") +
  theme_minimal(base_size = 13) +
  theme(
    panel.grid   = element_blank(),
    axis.title.y = element_blank(),
    axis.text.y  = element_blank(),
    axis.ticks.y = element_blank(),
    axis.line.y  = element_blank(),
    axis.line.x  = element_line(colour = "grey30")
  ) +
  labs(x = "Anxiety slope (points per anxiety unit)") +
  coord_cartesian(xlim = c(-max_abs, max_abs), ylim = c(0, 1.3), clip = "off")

# Panel C — posterior-predictive scatter: one PP draw of Exam per observed Anxiety.
# Use data-driven shared limits so simulated values outside 0-100 are not clipped.
pp_draw <- posterior_predict(model_fit, ndraws = 1)[1, ]
pp_limits <- range(c(df$Anxiety, pp_draw), na.rm = TRUE)
pp_breaks <- round(seq(pp_limits[1], pp_limits[2], length.out = 5))

p_c <- scatter_layers(
  data.frame(x = df$Anxiety, y = pp_draw),
  "Anxiety", "Exam score (posterior predictive)", pp_limits, pp_breaks
)

p_final <- (p_a | p_b) / p_c +
  plot_layout(heights = c(1, 1.1)) +
  plot_annotation(tag_levels = "A") &
  theme(plot.tag = element_text(face = "bold", size = 14))

plot_name <- "anxiety_exam_figure"

ggsave(file.path(output_dir, paste0(plot_name, ".pdf")), plot = p_final,
       width = 10, height = 8, bg = "white")
ggsave(file.path(output_dir, paste0(plot_name, ".png")), plot = p_final,
       width = 10, height = 8, dpi = 300, bg = "white")
