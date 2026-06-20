# Shahar Lab Plotting Skill

Complete collection of plotting templates, examples, and guides for creating publication-quality figures from Bayesian models and behavioral data.

## Quick Navigation

### Plot Types

| Plot Type | What It Shows | When to Use | Folder |
|-----------|---------------|-----------|--------|
| **Posterior Distributions** | Parameter estimates with credible intervals | Publishing Bayesian results | `posterior_distributions/` |
| **Convergence Diagnostics** | MCMC chain mixing and sampling quality | Validating model fit | `convergence_diagnostics/` |
| **Effect Plots** | Predicted effects across predictors | Showing model predictions | `effect_plots/` |
| **Behavioral Data** | Descriptive choice/RT/accuracy plots | Showing raw behavior | `behavioral_data/` |
| **Parameter Recovery** | True vs. recovered parameters | Validating recovery | `parameter_recovery/` |
| **Individual Differences** | Random effects variation | Showing heterogeneity | `individual_differences/` |
| **Model Comparison** | Comparing multiple models | Showing model fit | `model_comparison/` |

## Typical Workflow

### 1. Fit a Model
Use `brms-bayesian-regression` skill (or fit your own model in Stan/JAGS/etc.)

### 2. Check Convergence
Run `convergence_diagnostics/example_diagnostic_summary.R`
- Creates trace plots
- Computes Rhat values
- Posterior predictive check
- Verifies model converged ✓

### 3. Visualize Posteriors
Run `posterior_distributions/example_simple.R`
- Creates density ridge plots
- Forest plots of parameters
- Publication-ready format

### 4. Show Predictions
Run `effect_plots/example_simple_effect.R`
- Main effects of continuous predictors
- Categorical comparisons
- Interaction effects

### 5. Display Behavior
Run `behavioral_data/example_choice_behavior.R`
- Group-level summaries
- Individual variation
- Within-subject effects

## File Structure

```
shaharlab_plotting/
├── SKILL.md                          # When to invoke skill
├── README.md                         # This file
│
├── posterior_distributions/
│   ├── instructions.md              # How to create posterior plots
│   └── example_simple.R              # Complete working example
│
├── convergence_diagnostics/
│   ├── instructions.md              # Convergence checks
│   └── example_diagnostic_summary.R  # Complete diagnostic report
│
├── effect_plots/
│   ├── instructions.md              # Prediction plots
│   └── example_simple_effect.R       # Main effects + interactions
│
├── behavioral_data/
│   ├── instructions.md              # Behavioral visualization
│   └── example_choice_behavior.R     # Choice proportions
│
├── parameter_recovery/
│   ├── instructions.md              # Recovery validation
│   └── example_*.R                   # (coming soon)
│
├── individual_differences/
│   ├── instructions.md              # Random effects plots
│   └── example_*.R                   # (coming soon)
│
└── model_comparison/
    ├── instructions.md              # Model comparison
    └── example_*.R                   # (coming soon)
```

## Getting Started

### Option A: Copy an Example
1. Pick a plot type from the table above
2. Copy the `example_*.R` file from that folder
3. Edit paths and variable names for your data
4. Run and customize

### Option B: Follow the Instructions
1. Read `instructions.md` in the relevant folder
2. Understand the pattern
3. Write your own code from scratch
4. Reference examples as needed

## Common Libraries

All examples use these (install if needed):

```r
install.packages(c("tidyverse", "brms", "bayesplot", "tidybayes", "ggdist"))
```

### Quick Library Summary

- **ggplot2** (tidyverse) — Base plotting framework
- **brms** — Bayesian model fitting
- **bayesplot** — Posterior visualization
- **tidybayes** — Tidy extraction of posteriors
- **ggdist** — Distribution visualizations
- **gghalves** — Half-violin plots

## Customization

Most examples have sections for:
- **Colors** — Change `scale_fill_brewer()` palette
- **Themes** — Modify `theme_minimal()` settings
- **Size/Layout** — Adjust `width/height` in `ggsave()`
- **Uncertainty** — Change credible interval widths
- **Labels** — Edit all `labs()` fields

## Publication Tips

All examples follow best practices:

✓ **Resolution:** 300 dpi for print
✓ **Fonts:** 10-12pt for readability
✓ **Colors:** Publication-safe palettes
✓ **Clarity:** Clear axis labels and legends
✓ **Reproducibility:** All paths relative to analysis folder

## Output Organization

Save plots to your analysis folder structure:

```
analysis/your_analysis/
└── figs/
    ├── posterior_distributions.png
    ├── trace_plots.png
    ├── effect_plot_main_effect.png
    ├── behavior_choices.png
    └── [all other figures]
```

Keep data and scripts in version control; figures can be regenerated.

## Troubleshooting

### Plot Won't Display
- Check variable names match your data
- Verify data types (factors vs. numeric)
- Look for missing values (NA)

### Colors Don't Show
- Install suggested packages: `install.packages("gghalves")`
- Check RStudio graphics settings

### Paths Not Working
- Use relative paths: `./figs/` not absolute `C:/...`
- Run scripts from the analysis folder

## Next Steps

1. **Try an example** — Pick one plot type and run the example
2. **Modify for your data** — Adapt variable names and paths
3. **Explore the instructions** — Deep dive into what's possible
4. **Combine plots** — Use `patchwork` or `cowplot` to combine figures

---

**Need help?** Check the instructions.md in each folder for:
- Detailed step-by-step guides
- Theory behind each plot type
- Common customizations
- Publication tips
