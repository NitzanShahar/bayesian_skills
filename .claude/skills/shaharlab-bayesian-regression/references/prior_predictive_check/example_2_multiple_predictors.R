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
