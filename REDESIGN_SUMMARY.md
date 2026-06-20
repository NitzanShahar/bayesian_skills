# Bayesian Regression Skill — Comprehensive Redesign Summary

## Executive Summary

Joe and Mark conducted a DEEP CONTEXTUAL ANALYSIS of the shaharlab-bayesian-regression skill and identified **5 CRITICAL RED FLAGS** that break the architecture:

1. **TOPOLOGY-ENFORCEMENT.md duplicates shaharlab_project_rules.md** — violates single source of truth
2. **References folder gutted** — 21 of 22 files deleted; sub-agent has zero examples
3. **Plotting skill integration missing** — no contract for handing off to shaharlab_plotting
4. **getwd() vs here::here() inconsistency** — portability bug across templates
5. **EXPERT-INSTRUCTIONS.md references deleted files** — stale, broken documentation

Mark's comprehensive redesign eliminates ALL five red flags and establishes a clean, maintainable architecture.

---

## The Problems (Joe's Analysis)

### 🚩 RED FLAG 1: TOPOLOGY Duplication

**What's broken:**
- `workflow/TOPOLOGY-ENFORCEMENT.md` reproduces the entire folder structure rules from `.claude/context/shaharlab_project_rules.md`
- Lines 1-150 in TOPOLOGY-ENFORCEMENT.md duplicate lines 5-50 in project_rules.md
- When rules change, BOTH files must be updated or inconsistency results

**Why it matters:**
- Violates "Single Source of Truth" principle
- Creates maintenance burden
- Future changes will be missed in one file or the other

### 🚩 RED FLAG 2: References Folder Gutted

**What's broken:**
- 21 of 22 reference files DELETED (according to git status)
- Missing: diagnostics examples, PPC examples, summary examples
- Only 1 file remains: `01_sampling_and_priors.md`
- `02_diagnostics/` folder exists but is empty

**Why it matters:**
- Sub-agent has ZERO code examples to reference
- EXPERT-INSTRUCTIONS.md points to deleted files (references/diagnostics/diagnostics.md, etc.)
- Sub-agent forced to invent workflows from scratch → inconsistency risk
- Violates the "Reference-First" mandate in shaharlab-brms-expert.md

### 🚩 RED FLAG 3: Plotting Skill Integration Missing

**What's broken:**
- No contract defining data format handoff (what format should posterior_draws be in?)
- No guidance on when to invoke /plot-posterior skill
- No examples of calling shaharlab_plotting
- Sub-agent would generate plotting code inline instead of delegating

**Why it matters:**
- Violates SEPARATION OF CONCERNS (plotting rules live in shaharlab_plotting)
- Duplication of plotting logic
- Inconsistent with system design (plotting skill should be a utility)

### 🚩 RED FLAG 4: getwd() vs here::here() Bug

**What's broken:**
- TOPOLOGY-ENFORCEMENT.md says: use `getwd()`
- shaharlab_project_rules.md says: use `here::here()`
- Inconsistency across templates and examples
- Scripts will break unless user remembers to `setwd()`

**Why it matters:**
- Portability bug (getwd() only works if user is in correct directory)
- `here::here()` is the right pattern (works from anywhere in repo)
- Sub-agent will generate broken scripts

### 🚩 RED FLAG 5: Stale References in Instructions

**What's broken:**
- EXPERT-INSTRUCTIONS.md (lines 44-48) says: "Read references/diagnostics/diagnostics.md"
- But references/diagnostics/ is DELETED
- Same for posterior_predictive_check/, prior_predictive_check/, parameters_summary_plots/
- Instructions point to non-existent files

**Why it matters:**
- Sub-agent reads instructions, tries to find files, fails
- Broken reference breaks the workflow documentation
- Trust in the skill is lost

---

## The Solution (Mark's Comprehensive Redesign)

### New File Structure

```
.claude/skills/shaharlab-bayesian-regression/
├── SKILL.md                              [Router + reading order]
├── ASSUMPTIONS.md                        [Explicit calling contract (NEW)]
├── workflow/
│   ├── VALIDATION.md                    [Formula/priors/plan approval]
│   └── EXPERT-INSTRUCTIONS.md           [Sub-agent code generation (REVISED)]
│
├── standards/                            [NEW: Flat standards folder]
│   ├── FOLDER_TOPOLOGY.md               [NEW: Defers to project_rules.md]
│   ├── SAMPLING_AND_PRIORS.md           [NEW: When to fit, priors defaults]
│   ├── WORKFLOW_PATTERNS.md             [NEW: Script organization rules]
│   └── INTEGRATION_CHECKPOINTS.md       [NEW: Plotting skill handoff]
│
├── references/                           [SIMPLIFIED: 3 files instead of 22]
│   ├── simple_linear.R                  [NEW: Complete simple example]
│   ├── hierarchical.R                   [NEW: Complete mixed-effects example]
│   └── EXAMPLES_GUIDE.md                [NEW: When to use which example]
│
└── (DELETE THESE):
    ✗ workflow/TOPOLOGY-ENFORCEMENT.md   [Duplication]
    ✗ agents/ folder                     [Not needed]
    ✗ references/02_diagnostics/         [Empty]
```

### Critical Fix Checklist

| Red Flag | Fix | Where | Status |
|----------|-----|-------|--------|
| TOPOLOGY duplication | Delete TOPOLOGY-ENFORCEMENT.md; add FOLDER_TOPOLOGY.md (defers to project_rules.md) | standards/ | ✅ |
| References gutted | Recreate 2 complete examples (simple_linear, hierarchical) | references/ | ✅ |
| Plotting missing | Add INTEGRATION_CHECKPOINTS.md with explicit handoff contract | standards/ | ✅ |
| getwd() bug | Standardize on `here::here()` everywhere | EXPERT-INSTRUCTIONS, all examples | ✅ |
| Stale references | Update EXPERT-INSTRUCTIONS.md to point to EXISTING files only | workflow/ | ✅ |

---

## Key Design Decisions

### 1. Folder Handling: Single Source of Truth

**OLD (BROKEN):**
- shaharlab_project_rules.md (global)
- TOPOLOGY-ENFORCEMENT.md (skill-specific duplicate)
- When rules change → update TWO places

**NEW (FIXED):**
- shaharlab_project_rules.md (global MASTER SOURCE)
- standards/FOLDER_TOPOLOGY.md (skill-specific DEFER pattern)
- When rules change → update ONE place only

**Pattern (from shaharlab_plotting):**

```markdown
# standards/FOLDER_TOPOLOGY.md

For the "one model, one folder" principle, artifact isolation, and path 
construction rules, see: .claude/context/shaharlab_project_rules.md sections 1-4.

THIS FILE DOES NOT REPEAT those rules. Instead, it clarifies how 
bayesian-regression APPLIES them in context.
```

### 2. Plotting Integration: Explicit Contract

**NEW FILE: standards/INTEGRATION_CHECKPOINTS.md**

Defines THREE checkpoints:

**Checkpoint 1: After Model Fitting → Extract Draws**
```r
draws <- as_draws_df(model_fit) |> as.data.frame()
saveRDS(draws, file.path(artifacts_dir, "posterior_draws.rds"))
```

**Format Contract:** posterior_draws.rds is as_draws_df output (one row = one MCMC sample)

**Checkpoint 2: Plot Posterior Distributions → Call /plot-posterior**
- User: "Show the posterior distributions"
- Agent: "I'll use the /plot-posterior skill"
- Never write plotting code inline

**Checkpoint 3: Diagnostics → Separate Concern**
- Diagnostic plots (Rhat, trace, ESS) are NOT posterior plots
- Use bayesplot package, NOT ggdist
- Keep separate from /plot-posterior calls

**Result:**
- ✅ Separation of concerns
- ✅ Consistency (all posterior plots use same style)
- ✅ Modularity (user can re-plot without re-fitting)

### 3. References Strategy: Simplified

**OLD (BROKEN):** 22 files total, 21 deleted, sub-agent has zero examples

**NEW (FIXED):** 3 files total

**simple_linear.R** (~50 lines)
- Purpose: Simple regression (no grouping)
- Covers: Load data → Define priors → Fit model → Extract draws
- Copy & adapt: substitute formula/priors/data_path

**hierarchical.R** (~60 lines)
- Purpose: Mixed-effects model (with grouping)
- Covers: Load data → Define priors (random effects) → Fit → Extract draws
- Copy & adapt: substitute formula/priors/data_path

**EXAMPLES_GUIDE.md**
- When to use simple_linear.R: no grouping variable, fixed effects only
- When to use hierarchical.R: has clusters/repeated measures, random effects

### 4. Sub-Agent Scope: ONE Agent, Modular Scripts

**Workflow:**

```
User: "Fit a Bayesian regression"
  ↓
PHASE 1: VALIDATION (Main Claude)
  - Suggest formula → user approval
  - Suggest priors → user approval
  - Suggest plan → user approval
  ↓
PHASE 2: CODE GENERATION (Sub-Agent)
  - Read: shaharlab_project_rules.md (topology)
  - Read: EXPERT-INSTRUCTIONS.md (guidelines)
  - Read: references/EXAMPLES_GUIDE.md
  - Copy: simple_linear.R or hierarchical.R
  - Generate: main.R + code/*.R scripts
  ↓
PHASE 3: VERIFICATION (Main Claude)
  - Verify folder structure
  - Verify paths use here::here()
  - Verify scripts run
  ↓
LATER: "Plot the posteriors"
  → User invokes /plot-posterior skill
  → shaharlab_plotting reads posterior_draws.rds
  → Generates plots
```

**ONE sub-agent per analysis** (maintains context)

**MODULAR SCRIPTS**:
- code/load_data.R (~20-30 lines)
- code/fit_model.R (~30-40 lines)
- code/extract_draws.R (~20 lines)
- Each does ONE thing
- Unnumbered (per coding rules)

### 5. New ASSUMPTIONS.md Contract

Like shaharlab_plotting, bayesian-regression now defines:

**What must be true BEFORE calling this skill:**
- data_filtered/ folder exists
- Folder topology created by shaharlab_project_folder_scaffolding
- User has specified formula + priors (not using defaults)

**What this skill PROVIDES:**
- Fitted brms model (model_fit.rds)
- Posterior draws (posterior_draws.rds)
- Folder structure with code/, artifacts/, output/, main.R, summary.md

**What this skill does NOT cover:**
- Plotting (use /plot-posterior skill)
- Data transformation (must be done before)
- Complex diagnostics (optional follow-up)

### 6. Revised EXPERT-INSTRUCTIONS.md

Complete rewrite with:

**Reading Order (MANDATORY):**
1. shaharlab_project_rules.md (§1-4)
2. shaharlab-coding-rules.md
3. EXPERT-INSTRUCTIONS.md ← YOU ARE HERE
4. standards/SAMPLING_AND_PRIORS.md
5. standards/INTEGRATION_CHECKPOINTS.md
6. standards/WORKFLOW_PATTERNS.md
7. references/EXAMPLES_GUIDE.md
8. references/simple_linear.R or hierarchical.R

**Mandatory Code Rules:**
- Use `here::here()`, NOT `getwd()`
- Use `file.path()` for all paths
- Create analysis/[name]/ folder structure
- Keep scripts 50-80 lines max
- **NO plotting code** (delegate to /plot-posterior)
- No `library()` in sourced scripts (inherit from main.R)

**Template Selection:**
- Use simple_linear.R if: no grouping
- Use hierarchical.R if: random effects/clusters

**What NOT to Include:**
- ❌ Plotting code
- ❌ getwd()
- ❌ Hardcoded paths
- ❌ Numbered scripts
- ❌ library() in sourced scripts

---

## New Standards Files

### standards/FOLDER_TOPOLOGY.md (200 words)
Defers to shaharlab_project_rules.md; clarifies how bayesian-regression applies topology rules

### standards/SAMPLING_AND_PRIORS.md (400 words)
When to fit, sampling defaults, prior specification syntax, data loading patterns

### standards/WORKFLOW_PATTERNS.md (300 words)
Single-script vs. multi-script decision; typical structure; optional workflows (diagnostics, PPC)

### standards/INTEGRATION_CHECKPOINTS.md (600 words)
Three checkpoints for handing off to shaharlab_plotting skill; format contract; timing

---

## Architectural Improvements

✅ **Single Source of Truth**
- Folder rules: ONE place (shaharlab_project_rules.md)
- Plotting contract: ONE place (INTEGRATION_CHECKPOINTS.md)
- Examples: ONE guide (EXAMPLES_GUIDE.md)

✅ **Flat & Fat Structure**
- standards/ at reference level (not nested)
- 3 reference files (not 22)
- Clear routing via SKILL.md

✅ **Separation of Concerns**
- Validation separate from code generation
- Plotting delegated to skill (not inline)
- Diagnostics optional follow-up (not core)

✅ **Clear Integration Contracts**
- ASSUMPTIONS.md: what must be true
- INTEGRATION_CHECKPOINTS.md: how to call /plot-posterior
- FOLDER_TOPOLOGY.md: defer to central authority

✅ **Explicit Reading Order**
- SKILL.md tells exactly what to read
- Mandatory sequence for sub-agent
- No guessing about dependencies

✅ **Portability Fixed**
- All examples use `here::here()` (not `getwd()`)
- Consistent across all templates
- Works from any working directory

✅ **Working Documentation**
- All references are live (no dead links)
- Examples match actual usage patterns
- No references to deleted files

---

## Integration with Broader System

This redesign makes bayesian-regression a GOOD CITIZEN:

1. **With shaharlab_project_rules.md**
   - Defers all topology rules (no duplication)
   - Sub-agent reads it before code generation

2. **With shaharlab_plotting skill**
   - Defines explicit handoff contract
   - Specifies data format (as_draws_df output)
   - Explains when to invoke /plot-posterior

3. **With shaharlab-coding-rules.md**
   - EXPERT-INSTRUCTIONS.md references it
   - Sub-agent reads before code generation

4. **With shaharlab_project_folder_scaffolding**
   - Assumes folder structure exists
   - Uses same path construction rules
   - No logic duplication

5. **With overall system**
   - Follows "Flat and Fat" principle
   - Single source of truth throughout
   - Clear skill invocation contracts
   - Explicit separation of concerns

---

## Key Insight: The "Folder Handling" Solution

The user said: *"I keep telling skills how to handle folders. I want ONE PLACE to show how to handle folders."*

**Solution:** `shaharlab_project_rules.md` IS that one place.

Skills should:
1. **Read it** (to understand folder topology)
2. **Defer to it** (if someone asks how folders work)
3. **Never duplicate it** (keep single source of truth)

Example (shaharlab_plotting model):

ASSUMPTIONS.md says:
```
For folder paths and structure, see shaharlab_project_rules.md section 4.
```

That's it. No duplication. One source of truth.

bayesian-regression now follows this pattern:
- FOLDER_TOPOLOGY.md defers to shaharlab_project_rules.md
- Sub-agent reads both documents before code generation
- No duplication anywhere

---

## Files to Create/Edit/Delete

### CREATE:
1. `ASSUMPTIONS.md` (500 words)
2. `standards/FOLDER_TOPOLOGY.md` (200 words)
3. `standards/SAMPLING_AND_PRIORS.md` (400 words)
4. `standards/WORKFLOW_PATTERNS.md` (300 words)
5. `standards/INTEGRATION_CHECKPOINTS.md` (600 words)
6. `references/simple_linear.R` (50 lines)
7. `references/hierarchical.R` (60 lines)
8. `references/EXAMPLES_GUIDE.md` (300 words)

### EDIT:
1. `SKILL.md` — add reading order, clarify sub-agent scope
2. `workflow/EXPERT-INSTRUCTIONS.md` — complete rewrite

### DELETE:
1. `workflow/TOPOLOGY-ENFORCEMENT.md` (duplication)
2. `agents/` folder (not needed)
3. `references/02_diagnostics/` (empty)

---

## Status: Ready for Implementation

This redesign:
- ✅ Eliminates all 5 critical red flags
- ✅ Restores broken functionality (references, integration)
- ✅ Fixes portability bugs (getwd() → here::here())
- ✅ Establishes single source of truth (folder handling)
- ✅ Adds explicit skill integration (plotting contract)
- ✅ Follows system-wide patterns (like plotting skill)
- ✅ Clarifies sub-agent scope and responsibilities
- ✅ Creates modular, maintainable structure

**Next step: Implementation**
