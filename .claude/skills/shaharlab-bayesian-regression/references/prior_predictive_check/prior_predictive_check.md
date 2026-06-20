# Reference: Prior Predictive Check

Guidelines for generating prior predictive check plots from brms priors.

## Core Pattern

All prior predictive check scripts follow this structure:

1. **Define priors** — same prior specification used in main model
2. **Fit prior-only model** — use `sample_prior = "only"` in `brm()`
3. **Open PDF device** — single file for prior predictive check output
4. **Generate PPC plots** — overlay prior simulations on observed data
5. **Multiple visualizations** — different plot types reveal prior assumptions
6. **Close PDF** — comprehensive prior predictive check reference

## Example Structure

```r
df <- read_csv(data_path)

formula <- bf(y ~ 1 + x + (1 + x | subject))

priors <- c(
  prior(normal(0, 1),   class = "b"),
  prior(exponential(1), class = "sigma"),
  prior(exponential(1), class = "sd"),
  prior(lkj(2),         class = "cor")
)

prior_model <- brm(
  formula = formula,
  data    = df,
  family  = gaussian(),
  prior   = priors,
  chains  = 4,
  iter    = 2000,
  warmup  = 1000,
  cores   = parallel::detectCores(),
  backend = "cmdstanr",
  sample_prior = "only",
  refresh = 100
)

pdf(file.path(output_dir, "prior_predictive_check.pdf"), width = 11, height = 8.5)

#### DENSITY OVERLAY ####

pp_check(prior_model, ndraws = 100)

#### STAT: MEAN ####

pp_check(prior_model, type = "stat", stat = "mean")

#### STAT: SD ####

pp_check(prior_model, type = "stat", stat = "sd")

dev.off()
```

## Key Points

- **sample_prior = "only"** — samples from prior without data likelihood
- **Prior predictive** — simulated data under prior assumptions alone
- If prior sims look unreasonable (far outside observed range), priors may be too vague or too restrictive
- Check that prior allows plausible data values before fitting to data
- Mismatch between prior and observed data is expected, but extreme mismatch suggests prior needs revision