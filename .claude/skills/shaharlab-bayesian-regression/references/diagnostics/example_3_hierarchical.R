model <- readRDS(file.path(artifacts_dir, "model.rds"))

pdf(file.path(output_dir, "diagnostics.pdf"), width = 11, height = 8.5)

#### TRACE PLOTS ####

plot(model)

#### PAIRS PLOT ####

pairs(model, ask = FALSE)

#### CONVERGENCE SUMMARY ####

plot.new()
summary_text <- capture.output(print(summary(model)))
text(0.5, 0.5, paste(summary_text, collapse = "\n"),
     family = "monospace", cex = 0.6, adj = c(0.5, 0.5))

#### RHAT & ESS ####

rhat_vals <- rhat(model)
plot.new()
rhat_text <- capture.output({
  cat("Rhat (convergence diagnostic - target < 1.01):\n")
  print(rhat_vals)
})
text(0.05, 0.95, paste(rhat_text, collapse = "\n"),
     family = "monospace", cex = 0.7, adj = c(0, 1))

dev.off()
