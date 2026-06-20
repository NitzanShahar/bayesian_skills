model <- readRDS(file.path(artifacts_dir, "model.rds"))

posterior_draws <- as_draws_df(model)

# Use /plot-posterior skill to visualize parameter posteriors
# See shaharlab_plotting skill documentation for full options
#
# Example invocation (in practice, use the skill directly):
# /plot-posterior posterior_draws --param "^b_" --output output_dir/parameters_posterior.pdf
