df <- read_csv(data_path)

formula <- bf(y ~ 1 + x + (1 + x | subject))

priors <- c(
  prior(normal(0, 1),   class = "b"),
  prior(exponential(1), class = "sigma"),
  prior(exponential(1), class = "sd"),
  prior(lkj(2),         class = "cor")
)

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
