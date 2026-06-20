model <- readRDS(file.path(artifacts_dir, "model.rds"))

posterior_summary <- describe_posterior(
  model,
  centrality = "median",
  dispersion = TRUE,
  ci = 0.95,
  ci_method = "HDI",
  test = "pd"
)

pdf(file.path(output_dir, "parameters_summary.pdf"), width = 11, height = 8.5)

plot.new()
gridExtra::grid.table(
  as.data.frame(posterior_summary),
  rows = NULL,
  gp = grid::gpar(fontsize = 9, fontfamily = "monospace")
)

dev.off()
