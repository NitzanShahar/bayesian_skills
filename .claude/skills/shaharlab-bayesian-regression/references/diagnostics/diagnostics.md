# Reference: Bayesian Regression Diagnostics

Guidelines for generating diagnostic PDFs from fitted brms models.

## Core Pattern

All diagnostic scripts follow this structure:

1. **Load model** — read from `artifacts_dir`
2. **Open PDF device** — single file for all diagnostics
3. **Trace plots** — MCMC chain mixing visualization
4. **Pairs plot** — posterior correlation structure
5. **Convergence summary** — printed model summary
6. **Rhat & ESS table** — convergence diagnostics
7. **Close PDF** — single comprehensive output file

## Example Structure

```r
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
```

## Key Points

- Single PDF file captures all essential diagnostics at a glance
- **Trace plots** show chain mixing (flat, overlapping traces = good)
- **Pairs plot** reveals posterior correlations and potential issues
- **Rhat < 1.01** indicates good convergence (ESS automatically reported in summary)
- `capture.output()` embeds text summaries directly into PDF pages for reference