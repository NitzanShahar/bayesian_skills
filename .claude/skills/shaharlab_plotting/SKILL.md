# shaharlab_plotting Skill

## ⚠️ MANDATORY USAGE: `/plot-posterior` for ALL Posterior Visualizations

**This skill is REQUIRED for all posterior distribution plots.** Do not write raw ggplot code for posteriors. All parameter summary visualizations, credible interval plots, and MCMC posterior draws must use this skill.

## When to Invoke

Use this skill when the user requests help with:
- Creating publication-quality plots from Bayesian models
- **Visualizing posterior distributions and parameter estimates** ← MANDATORY, never use raw ggplot
- Making convergence diagnostic plots (trace plots, Rhat)
- Plotting behavioral data (choice proportions, reaction times, etc.)
- Creating effect plots (interactions, main effects, predictions)
- Visualizing parameter recovery validation
- Making plots of individual differences (random effects)
- Customizing plots with Shahar Lab styling preferences
- Comparing multiple models visually

**Triggers:** "make a plot", "plot posterior", "visualize", "create figure", "diagnostic plots", "effect plot", "behavioral plot"

**MANDATORY TRIGGER:** Any request for posterior distribution plots, parameter summaries, or credible interval visualizations → MUST use `/plot-posterior`

## Skill Overview

This skill provides reusable plotting patterns and examples for common visualization tasks in Shahar Lab research. Each plot type has its own folder with:

- **instructions.md** — Detailed guide on how to create the plot type
- **example_*.R** — Runnable examples demonstrating the approach

## Available Plot Types

### 1. posterior_distributions/
Visualizing posterior samples from Bayesian regression models (brms).

**Use for:**
- Showing parameter estimates with credible intervals
- Comparing posterior distributions across groups
- Publication-quality posterior visualizations

**Key plots:** Area plots, violin plots, density ridges

---

### 2. convergence_diagnostics/
MCMC convergence checks and diagnostics visualization.

**Use for:**
- Verifying models converged properly
- Documenting chain mixing (trace plots)
- Rhat diagnostics, effective sample size

**Key plots:** Trace plots, Rhat summaries, autocorrelation

---

### 3. effect_plots/
Main effects and interactions from models.

**Use for:**
- Showing predicted effects with uncertainty bands
- Plotting interactions between predictors
- Conditional predictions for publication

**Key plots:** Line plots with ribbons, faceted interactions, prediction intervals

---

### 4. behavioral_data/
Descriptive plots of behavioral measures.

**Use for:**
- Showing raw choice proportions and reaction times
- Plotting trial-by-trial data
- Group comparisons of behavior

**Key plots:** Bar plots, violin/box plots, scatter plots, time series

---

### 5. parameter_recovery/
Validation plots for parameter recovery studies.

**Use for:**
- Scatter plots of true vs. recovered parameters
- Recovery accuracy metrics
- Bias and noise assessment

**Key plots:** Scatter with diagonal, violin plots of recovery error, 2D density plots

---

### 6. individual_differences/
Visualizing random effects and subject-level variation.

**Use for:**
- Plotting individual intercepts and slopes
- Comparing subjects on estimated parameters
- Showing heterogeneity across subjects/groups

**Key plots:** Forest plots, rank plots, scatter of random effects

---

### 7. model_comparison/
Comparing multiple models and their outputs.

**Use for:**
- Showing LOO/WAIC model comparison
- Posterior predictive checks
- Comparing fits across models

**Key plots:** Model weight plots, PPC plots, prediction accuracy

---

## How to Use

1. Identify which plot type matches your need (see list above)
2. Read the **instructions.md** in that folder
3. Review the **example_*.R** files for runnable code
4. Adapt examples to your data and styling preferences
5. Save plots to `analysis/YOUR_ANALYSIS/output/` using path variables from `main.R`

## Recommended Styling

All examples follow Shahar Lab plotting conventions:
- Use `bayesplot` and `ggplot2` as primary tools
- Consistent color palettes
- Publication-ready resolution and sizing
- Clear labels and legends
- Readable fonts at typical print sizes

## Common Libraries

All examples use these libraries (install if needed):

```r
library(tidyverse)      # Data manipulation and ggplot2
library(brms)           # Bayesian models
library(bayesplot)      # Posterior visualization
library(tidybayes)      # Tidy extraction of posteriors
library(ggdist)         # Distribution visualization
```

## File Organization

Save all plots to your analysis folder using the `output_dir` variable from `main.R`:

```
analysis/YOUR_ANALYSIS/
└── output/
    ├── posterior_distributions.png
    ├── trace_plots.png
    ├── effect_plot_condition.png
    ├── behavioral_choices.png
    └── parameter_recovery.png
```

**Path Construction in Code Scripts:**
```r
# In your plotting script (sourced from main.R):
output_dir <- file.path(project_root, "analysis", "YOUR_ANALYSIS", "output")
ggsave(file.path(output_dir, "posterior_distributions.png"), plot = p, width = 10, height = 6, dpi = 300)
```

Update your `summary.md` to reference these figures.
