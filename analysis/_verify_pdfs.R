suppressMessages({
  library(here); library(tidyverse); library(brms)
  library(bayesplot); library(posterior); library(gridExtra)
})
ad <- here::here("analysis", "anxiety_exam_bayes", "artifacts")
model_fit <- readRDS(file.path(ad, "model_fit.rds"))

# Diagnostics table (same as report)
ds <- summarise_draws(as_draws_df(model_fit), mean, median, sd,
                      ~quantile(.x, c(0.025, 0.975)), rhat, ess_bulk, ess_tail)
print(ds |> filter(variable %in% c("b_Intercept","b_Anxiety","sigma")) |>
        mutate(across(where(is.numeric), ~round(.x, 3))))

# Posterior summary numbers (same as summary_report)
post <- as_draws_df(model_fit)
cat("\nslope median:", round(median(post$b_Anxiety),3),
    "95% CrI:", round(quantile(post$b_Anxiety, c(.025,.975)),3),
    "pd:", round(max(mean(post$b_Anxiety>0), mean(post$b_Anxiety<0))*100,1), "%\n")

# Render PPC + table to PNG so we can eyeball them
out <- here::here("analysis", "_verify_diag.png")
png(out, width = 1000, height = 700)
print(pp_check(model_fit, ndraws = 100) + ggtitle("PPC density overlay"))
dev.off()
cat("wrote", out, "\n")
