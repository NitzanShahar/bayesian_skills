# Reference: Parameter Summary Plots

**MANDATORY:** All parameter summary plot scripts use the **shaharlab_plotting** skill, specifically the `/plot-posterior` command, to visualize posterior distributions of model parameters.

This is a non-negotiable requirement. Do not write raw ggplot code for posterior visualization.

Note: Libraries and path variables are defined in `main.R` and inherited by this script.

## Workflow

1. **Load model** — read from `artifacts_dir` (defined in main.R)
2. **Extract posterior draws** — use `as_draws_df()` to get MCMC samples
3. **Use /plot-posterior skill** — invoke the shaharlab plotting skill to visualize posteriors
4. **Customize as needed** — adjust aesthetics, credible intervals, etc. via skill parameters
5. **Save plots** — skill handles PDF/PNG output to `output_dir` (defined in main.R)

## Example Structure

```r
#### LOAD MODEL AND EXTRACT POSTERIOR ####

model <- readRDS(file.path(artifacts_dir, "model.rds"))

posterior_draws <- as_draws_df(model)

#### VISUALIZE POSTERIORS ####

# Use /plot-posterior skill to visualize
# This will generate publication-quality posterior plots
# See shaharlab_plotting skill documentation for detailed options
```

## Integration with shaharlab_plotting

The **shaharlab_plotting** skill provides specialized functions for:
- **Posterior density plots** — visualize credible intervals and distributions
- **Custom aesthetics** — colors, themes, faceting options
- **Multiple parameter groups** — fixed effects, random effects, correlations
- **Publication-ready output** — high-resolution PDF/PNG with proper labeling

### To use the skill:

Invoke `/plot-posterior` with the posterior draws and specify:
- Which parameters to plot (e.g., all fixed effects, specific random effects)
- Visualization style (density, violin, ridge, etc.)
- Credible interval width (95%, 89%, etc.)
- Output path and format

See the shaharlab_plotting skill documentation for full parameter reference.

## Key Points

- **MANDATORY:** All posterior visualization is delegated to the dedicated `/plot-posterior` skill
- **DO NOT write raw ggplot code** — use the skill instead
- Skill handles all styling, labeling, and output management
- Parameter summaries and plots are separate concerns:
  - **parameters_summary_text** → Parameter table with HDI, pd, etc.
  - **parameters_summary_plots** → Visual distributions of posteriors (use `/plot-posterior`)

## Enforcement

This is a required pattern for all parameter summary plot workflows. When working with posterior distributions, always invoke the `/plot-posterior` skill. Failure to use the skill violates lab architecture standards.