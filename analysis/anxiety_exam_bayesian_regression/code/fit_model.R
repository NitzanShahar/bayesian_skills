#### LOAD AND PREPARE DATA ####
df <- read_csv(file.path(project_root, "data", "Exam Anxiety.csv"))

# Clean column names
names(df) <- tolower(gsub("\\s+", "_", names(df)))

#### FIT BAYESIAN REGRESSION ####
# Non-informative priors: flat priors for intercept and slope, exponential for sigma
model <- brm(
  exam ~ anxiety,
  data = df,
  family = gaussian(),
  prior = c(
    prior(uniform(-1000, 1000), class = "b"),
    prior(uniform(-1000, 1000), class = "Intercept"),
    prior(exponential(0.01), class = "sigma")
  ),
  iter = 2000,
  warmup = 1000,
  chains = 4,
  cores = 4,
  refresh = 0,
  backend = "cmdstanr"
)

#### SAVE MODEL ####
saveRDS(model, file.path(artifacts_dir, "bayesian_regression_model.rds"))

#### EXTRACT SLOPE POSTERIOR ####
slope_posterior <- as_draws_df(model) |>
  select(starts_with("b_anxiety"))

saveRDS(slope_posterior, file.path(artifacts_dir, "slope_posterior_draws.rds"))
