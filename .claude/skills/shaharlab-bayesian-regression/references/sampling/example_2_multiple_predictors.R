df <- read_csv(data_path)

df <- df |>
  mutate(
    hp_scaled = (hp - mean(hp)) / sd(hp),
    wt_scaled = (wt - mean(wt)) / sd(wt)
  )

formula <- bf(y ~ 1 + hp_scaled + wt_scaled + cyl + am)

priors <- c(
  prior(normal(0, 2), class = "b"),
  prior(exponential(1), class = "sigma")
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
