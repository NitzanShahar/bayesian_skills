#### FIT MODEL ####

# sigma is lower-bounded at 0 in brms, so normal(0, 25) acts as a half-normal.
model_priors <- c(
  prior(normal(50, 25), class = "Intercept"),
  prior(normal(0, 25),  class = "b", coef = "Anxiety"),
  prior(normal(0, 25),  class = "sigma")
)

model_fit <- brm(
  formula = Exam ~ 1 + Anxiety,
  data    = df,
  family  = gaussian(),
  prior   = model_priors,
  chains  = 4,
  iter    = 2000,
  warmup  = 1000,
  cores   = 4,
  backend = "cmdstanr"
)

saveRDS(model_fit, file.path(artifacts_dir, "model_fit.rds"))
