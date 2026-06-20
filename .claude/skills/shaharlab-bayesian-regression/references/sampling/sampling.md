# Reference: Bayesian Regression Sampling with brms

Guidelines for writing model-fitting scripts using brms with cmdstanr backend.

## Core Pattern

All sampling scripts follow this structure:

1. **Create/Load & prepare data** — read from `data_path` or generate, standardize if needed
2. **Define formula** — use `bf()` for clarity
3. **Set priors** — use structured `prior()` calls
4. **Fit model** — call `brm()` with MCMC config
5. **Save artifacts** — model and posterior samples only

Note: Libraries and path variables are defined in `main.R` and inherited by this script.

## Example Structure

```r
#### CREATE EXAMPLE DATA ####

df <- read_csv(data_path)

#### DEFINE FORMULA AND PRIORS ####

formula <- bf(y ~ 1 + x + (1 + x | subject))

priors <- c(
  prior(normal(0, 1),   class = "b"),
  prior(exponential(1), class = "sigma"),
  prior(exponential(1), class = "sd"),
  prior(lkj(2),         class = "cor")
)

#### FIT MODEL ####

model <- brm(
  formula = formula,
  data    = df,
  family  = gaussian(),
  prior   = priors,
  chains  = 4,
  iter    = 2000,
  warmup  = 1000,
  cores   = parallel::detectCores(),
  backend = "cmdstanr",
  refresh = 100
)

#### SAVE ARTIFACTS ####

saveRDS(model, file.path(artifacts_dir, "model.rds"))

posterior_draws <- as_draws_df(model) |> as.data.frame()
write_csv(posterior_draws, file.path(artifacts_dir, "posterior_samples.csv"))
```

## Key Points

- Use `|>` native pipe for clarity
- Use `file.path()` for cross-platform path safety
- Save model as RDS for downstream analysis (diagnostics, parameter summaries)
- Save posterior samples as CSV for custom analysis
- Keep script focused: fitting only, no summaries, plots, or diagnostics here