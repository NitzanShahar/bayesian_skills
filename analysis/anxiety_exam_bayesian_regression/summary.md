# Bayesian Regression: Anxiety Effect on Exam Score

## Objective
Estimate the association between anxiety and exam scores using Bayesian regression with non-informative priors and visualize the posterior distribution of the slope.

## Model Specification
- **Response:** Exam score
- **Predictor:** Anxiety level
- **Family:** Gaussian (normal)
- **Priors:** Non-informative
  - Intercept: Uniform(-1000, 1000)
  - Slope (anxiety): Uniform(-1000, 1000)
  - Sigma (error SD): Exponential(0.01)
- **Sampling:** 4 chains × 2000 iterations (1000 warmup)

## Data
- **Source:** data/Exam Anxiety.csv
- **N:** 103 students
- **Variables:** Exam score (0-100), Anxiety (0-100)

## Outputs
- `artifacts/bayesian_regression_model.rds` - Full brms model object
- `artifacts/slope_posterior_draws.rds` - MCMC draws for slope parameter
- `output/posterior_slope_distribution.png` - Posterior distribution plot

## Interpretation
The posterior distribution shows the plausible range of anxiety effects on exam score, given both the data and the non-informative priors.
