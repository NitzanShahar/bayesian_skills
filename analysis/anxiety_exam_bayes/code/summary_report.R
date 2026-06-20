#### SUMMARY REPORT ####

post     <- as_draws_df(model_fit)
slope    <- post$b_Anxiety
intercept <- post$b_Intercept

slope_median <- median(slope)
slope_ci     <- quantile(slope, c(0.025, 0.975))
pd_slope     <- max(mean(slope > 0), mean(slope < 0)) * 100

int_median <- median(intercept)
int_ci     <- quantile(intercept, c(0.025, 0.975))

direction <- if (slope_median < 0) "negative" else "positive"

report_lines <- c(
  "Bayesian Regression Summary: Exam ~ 1 + Anxiety",
  "",
  "Model",
  "  Family: Gaussian",
  "  Formula: Exam ~ 1 + Anxiety",
  "  Priors: Intercept ~ Normal(50, 25); Anxiety slope ~ Normal(0, 25);",
  "          sigma ~ half-Normal(0, 25)",
  "  Sampling: 4 chains, 2000 iter (1000 warmup)",
  "",
  "Posterior estimates (median [95% CrI])",
  sprintf("  Intercept: %.2f [%.2f, %.2f]", int_median, int_ci[1], int_ci[2]),
  sprintf("  Anxiety slope: %.3f [%.3f, %.3f]", slope_median, slope_ci[1], slope_ci[2]),
  sprintf("  Probability of direction (slope): %.1f%%", pd_slope),
  "",
  "Interpretation",
  strwrap(sprintf(
    paste0("Each one-point increase in anxiety is associated with a %s change of ",
           "about %.3f points in exam score (median estimate). The 95%% credible ",
           "interval is [%.3f, %.3f], and the posterior places %.1f%% of its mass ",
           "on a %s slope."),
    direction, slope_median, slope_ci[1], slope_ci[2], pd_slope, direction
  ), width = 90)
)

pdf(file.path(output_dir, "summary.pdf"), width = 10, height = 8)
plot.new()
text(0, 1, paste(report_lines, collapse = "\n"), adj = c(0, 1), family = "mono", cex = 0.9)
dev.off()
