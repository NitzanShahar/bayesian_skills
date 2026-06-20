# Reference: Parameter Summary Text Output

Guidelines for generating parameter summary PDFs from fitted brms models using `describe_posterior()`.

## Core Pattern

All parameter summary scripts follow this structure:

1. **Load model** — read from `artifacts_dir`
2. **Open PDF device** — single file for parameter summary
3. **Extract posterior with describe_posterior()** — compute HDI, probability of direction, and other summaries
4. **Format as table** — include all population-level and group-level parameters
5. **Render to PDF** — clean, readable table output
6. **Close PDF** — comprehensive parameter reference

## Example Structure

```r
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
grid.table(
  as.data.frame(posterior_summary),
  rows = NULL,
  gp = gpar(fontsize = 9, fontfamily = "monospace")
)

dev.off()
```

## Key Points

- **HDI (Highest Density Interval)** — Bayesian credible interval
- **Probability of Direction (pd)** — P(parameter > 0) or P(parameter < 0), useful for directional inference
- **Median** — robust point estimate for non-normal posteriors
- **Dispersion** — includes MAD (Median Absolute Deviation) for spread
- Includes all fixed effects, random effect SDs, and correlations
- Single PDF provides complete parameter reference for interpretation