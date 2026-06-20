#### LOAD POSTERIOR DRAWS ####
model <- readRDS(file.path(artifacts_dir, "bayesian_regression_model.rds"))

#### PLOT POSTERIOR USING SHAHARLAB SKILL ####
# Plot posterior distributions using /plot-posterior skill
# Model summary for reference
posterior_summary <- posterior_summary(model)
print(posterior_summary)

#### SUMMARY STATISTICS ####
slope_draws <- as_draws_df(model) |> pull(b_anxiety)
cat("\n=== Posterior Summary for Anxiety Slope ===\n")
cat("Mean:", mean(slope_draws), "\n")
cat("Median:", median(slope_draws), "\n")
cat("SD:", sd(slope_draws), "\n")
cat("95% Credible Interval:", quantile(slope_draws, c(0.025, 0.975)), "\n")
