#### DIAGNOSTICS REPORT ####

draws_summary <- summarise_draws(
  as_draws_df(model_fit),
  mean, median, sd,
  ~quantile(.x, probs = c(0.025, 0.975)),
  rhat, ess_bulk, ess_tail
)

diag_pars   <- c("b_Intercept", "b_Anxiety", "sigma")
diag_table  <- draws_summary |> filter(variable %in% diag_pars)

trace_plot <- mcmc_trace(model_fit, pars = diag_pars) +
  ggtitle("Trace plots (chain mixing)")

rank_plot <- mcmc_rank_overlay(model_fit, pars = diag_pars) +
  ggtitle("Rank plots (chain agreement)")

ppc_plot <- pp_check(model_fit, ndraws = 100) +
  ggtitle("Posterior predictive check (density overlay)")

pdf(file.path(output_dir, "diagnostics.pdf"), width = 10, height = 8)

grid.table(
  diag_table |> mutate(across(where(is.numeric), ~round(.x, 3))),
  rows = NULL
)

print(trace_plot)
print(rank_plot)
print(ppc_plot)

dev.off()
