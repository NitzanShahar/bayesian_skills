# Reference: Posterior Predictive Check

Guidelines for generating posterior predictive check (PPC) plots from fitted brms models.

## Core Pattern

All PPC scripts follow this structure:

1. **Load model** — read from `artifacts_dir`
2. **Open PDF device** — single file for PPC output
3. **Generate PPC plots** — overlay simulated data from posterior on observed data
4. **Multiple visualizations** — different plot types reveal different aspects of model fit
5. **Close PDF** — comprehensive posterior predictive check reference

## Example Structure

```r
model <- readRDS(file.path(artifacts_dir, "model.rds"))

pdf(file.path(output_dir, "posterior_predictive_check.pdf"), width = 11, height = 8.5)

#### DENSITY OVERLAY ####

pp_check(model, ndraws = 100)

#### STAT: MEAN ####

pp_check(model, type = "stat", stat = "mean")

#### STAT: SD ####

pp_check(model, type = "stat", stat = "sd")

#### ERROR BINNED ####

pp_check(model, type = "error_binned")

dev.off()
```

## Key Points

- **Default plot** — overlays observed data (dark line) against draws from posterior (light lines)
- **Density overlay** — visual check that model captures data distribution
- **Stat plots** — verify model captures marginal statistics (mean, SD, etc.)
- **Error binned** — standardized residuals grouped by predicted value
- If observed data lies within posterior simulations, model fit is good
- Large discrepancies suggest model misspecification or missing predictors