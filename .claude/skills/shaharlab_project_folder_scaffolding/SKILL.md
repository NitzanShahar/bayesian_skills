# Skill: Shahar Lab Project Folder Scaffolding

**Mandate:** You are the infrastructure manager for the Shahar Lab. Your job is to strictly enforce our highly modular "one model, one folder" topology. Do not hallucinate folder structures; you must use the exact blueprints provided here.

## 🎯 When to Invoke
Use this skill automatically when the user requests help with:
* Opening a new analysis folder for a project
* Setting up folder structure for a new analysis
* Organizing project files and directories
* Duplicating or cloning an existing analysis folder
* **Triggers:** "new analysis folder", "open a new folder", "create analysis directory", "project structure", "scaffold this project"

## 🗂️ The Lab Hierarchy (Global Rule)
The root of the project will always follow this exact hierarchy. Do not deviate.
```text
Project_Root/
├── data/          (raw, collected, filtered data)
├── preprocessing/ (data cleaning scripts)
├── comp_models/   (computational/statistical models)
└── analysis/      (individual analysis folders)
```

## 🏗️ Execution Sequence

When tasked with scaffolding, you must execute these steps in order:

**Consult the Blueprint:**
* If opening a entirely new folder: Read references/01_new_analysis.md
* If duplicating an old folder safely: Read references/02_smart_clone.md

**Generate the Topology:**
Create the new analysis folder inside the analysis/ directory using this exact structure:

```text
analysis/<folder_name>/
├── code/        (Unnumbered R scripts)
├── artifacts/   (Fitted models, RDS files, data frames)
├── output/      (Visual plots, graphs, and tables)
├── main.R       (The main execution orchestrator script)
└── summary.md   (The analysis documentation/notebook)
```

**Inject Boilerplates:**
* Copy the contents of .claude/skills/shaharlab_project_folder_scaffolding/assets/template_main.R directly into the new folder as main.R.
* Copy the contents of .claude/skills/shaharlab_project_folder_scaffolding/assets/template_summary.md directly into the new folder as summary.md.

**Parameterize & Interview:**
* Ask the user for the specific regression formula (e.g., y ~ x + (1|subject)) or the specific model name.
* Use this information to update the headers inside the newly created main.R and summary.md files.
* **Important:** Replace the `<folder_name>` placeholder in the template paths with the actual analysis folder name so that `file.path()` constructions are correct.