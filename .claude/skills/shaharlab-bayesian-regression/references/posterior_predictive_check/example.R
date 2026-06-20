model <- readRDS(file.path(artifacts_dir, "model.rds"))

pdf(file.path(output_dir, "posterior_predictive_check.pdf"), width = 11, height = 8.5)

#### DENSITY OVERLAY ####

pp_check(model, ndraws = 100)

#### STAT: MEAN ####

pp_check(model, type = "stat", stat = "mean")

#### STAT: SD ####

pp_check(model, type = "stat", stat = "sd")

#### ERROR BINNED ####

pp_check(model, type = "error_binned")

dev.off()
