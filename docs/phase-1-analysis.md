# Phase 1 Analysis Package

Date: 2026-04-24
Phase: Phase 1 - Analysis
Status: Complete

## Executive Summary

The Codex `skill-creator` is already strong at authoring discipline, progressive disclosure, scaffolding, and OpenAI/Codex-specific metadata generation. The Claude `skill-creator` is materially stronger at evaluation, iterative review, comparison against baselines, and description-trigger optimization.

The best improvement direction is not to copy Claude's system wholesale. The Codex version should keep its lean authoring model and Codex/OpenAI product fit, then selectively adapt the highest-value parts of Claude's empirical workflow:

1. A stronger evaluation loop for skill improvements
2. Better analysis of whether a skill revision actually helped
3. Better trigger-description guidance and possibly optional trigger eval tooling
4. A clearer packaging/install story where it fits Codex

The highest-risk mistake would be importing Claude-specific runtime assumptions directly into the Codex skill. Several Claude capabilities depend on tooling or UX primitives that do not map cleanly to this environment and should be adapted or deferred rather than copied literally.

## P1-T1: Source Inventory and Staging Assumptions

## Live Source Inputs

- Codex source skill:
  - `/home/ikktaa/.codex/skills/.system/skill-creator`
- Claude reference skill:
  - `/home/ikktaa/.claude/plugins/marketplaces/claude-plugins-official/plugins/skill-creator/skills/skill-creator`

## Current Staging Workspace

- Staging workspace:
  - `/home/ikktaa/app/codex-skill-creator`
- Current local state:
  - Frugent docs
  - `.git/`
  - no staged local copy of the skill yet

## Staging Model for Phase 2

Phase 2 should work against a local staged copy of the Codex `skill-creator` inside this workspace rather than editing the live Codex skill in place.

Recommended staged layout:

```text
/home/ikktaa/app/codex-skill-creator/
├── docs/
└── staged-skill/
    └── skill-creator/
        ├── SKILL.md
        ├── agents/
        ├── scripts/
        ├── references/
        └── assets/
```

This separates:

- live source of truth for current Codex behavior
- reference source for Claude ideas
- staged target for implementation and verification

## Phase 2 Working Assumptions

1. The staged skill starts as a local copy of the current Codex skill.
2. Improvements are applied in the staged copy only until verification passes.
3. Live installation into `/home/ikktaa/.codex/skills/.system/skill-creator` is a separate final step.
4. Phase 2 should preserve Codex/OpenAI-specific behavior unless there is a clear reason to change it.

## P1-T2: Structured Gap Analysis

## Capability Areas

### 1. Core Positioning

Codex strengths:

- Keeps the skill focused on how to author good skills
- Emphasizes token discipline and progressive disclosure
- Stays close to Codex/OpenAI skill structure

Claude strengths:

- Treats skill creation as an empirical optimization loop, not just a writing task
- Pushes toward measurable performance and repeated iteration

Gap:

- Codex is better at authoring principles
- Claude is better at proving whether the authored skill actually works

### 2. New Skill Scaffolding

Codex strengths:

- `scripts/init_skill.py` creates the initial folder structure
- Supports optional resource directories
- Supports `agents/openai.yaml` generation during init

Claude strengths:

- No equally visible initializer in the analyzed skill package
- More manual draft-first workflow

Gap:

- Codex already wins here for this environment

### 3. Metadata and Product Fit

Codex strengths:

- Explicit `agents/openai.yaml` guidance
- Deterministic metadata generation with `generate_openai_yaml.py`
- Clear constraints for display name, short description, and prompt metadata

Claude strengths:

- Stronger emphasis on trigger accuracy
- Better guidance on how descriptions compete for invocation

Gap:

- Codex has better product-specific metadata support
- Claude has better trigger-optimization strategy

### 4. Validation

Codex strengths:

- `quick_validate.py`
- Guidance to run scripts and validate generated artifacts
- Validation-integrity language around subagent testing

Claude strengths:

- Similar `quick_validate.py`
- More integration of validation into a broader evaluation workflow

Gap:

- Codex has folder validation
- Claude has workflow validation

### 5. Evaluation and Benchmarking

Codex strengths:

- Encourages forward-testing
- Advises clean validation prompts and leakage avoidance

Claude strengths:

- Test prompts, assertions, timing capture, grading, aggregation, viewer, comparison loop
- Baseline-vs-skill framing for improvement work
- Explicit benchmark analysis for variance and discriminating assertions

Gap:

- This is the largest gap
- Codex currently lacks a first-class eval workflow

### 6. Blind Comparison and Review UX

Codex strengths:

- None beyond general forward-testing guidance

Claude strengths:

- Dedicated comparator and analyzer agents
- Dedicated review viewer for human feedback

Gap:

- Codex lacks structured human review workflow for skill iteration

### 7. Trigger Description Optimization

Codex strengths:

- Good prose guidance for frontmatter descriptions
- Good separation between trigger description and body content

Claude strengths:

- Generates trigger eval query sets
- Uses held-out test splits
- Iteratively improves description using measured trigger outcomes

Gap:

- Codex has best practices but no trigger optimization loop

### 8. Packaging and Distribution

Codex strengths:

- Good OpenAI-facing metadata handling

Claude strengths:

- Explicit packaging script that validates then creates a `.skill` artifact

Gap:

- Codex does not currently expose an equivalent packaging workflow in this skill

## Keep / Adapt / Reject / Defer Decisions

| Claude capability | Decision | Reason |
| --- | --- | --- |
| Draft from user intent, examples, and output expectations | keep | Matches Codex philosophy and improves authoring workflow immediately |
| Stronger wording around trigger descriptions and under-trigger risk | adapt | Useful, but must be balanced against Codex context discipline |
| Test prompts for realistic user utterances | keep | Low-risk, high-value improvement |
| Assertions and measurable eval criteria | adapt | Valuable, but should remain optional for subjective skills |
| With-skill vs baseline comparison | adapt | Valuable for improvement work, but needs a Codex-native execution model |
| Timing and token capture during evals | defer | Useful later, but depends on execution harness details not yet staged here |
| Dedicated grader/comparator/analyzer prompts | adapt | Strong concept; should be simplified for Codex if added |
| HTML review viewer | defer | High value, but adds scope and environment assumptions that are not required for the first improvement pass |
| Trigger-description optimization loop using repeated live runs | adapt | Valuable, but likely should start as optional guidance or lighter tooling |
| Packaging to `.skill` | adapt | Worth evaluating once the staged skill structure is stable |
| Claude.ai / Cowork environment branches | reject | Environment-specific to Claude; not appropriate to port directly |
| Compatibility frontmatter field | reject | Does not align with current Codex guidance and validator assumptions |

## Non-Portable or High-Adaptation Areas

These areas should not be copied directly:

- Any step that assumes `claude -p`
- Any viewer flow that assumes Claude-specific user review mechanics
- Any benchmarking logic that depends on Claude-specific transcript, token, or run notifications
- Any environment branches designed for Claude.ai or Cowork

## P1-T3: Prioritized Phase 2 Backlog

## Backlog Ordering Principles

- Prioritize high-value workflow improvements over UI-heavy additions
- Prefer documentation and script changes that improve repeatability
- Keep Codex-specific scaffolding and metadata strengths intact
- Defer anything that requires a large new runtime surface until the staged core is better

## Phase 2 Backlog

### B1. Strengthen the SKILL.md workflow around evaluation

Priority: Highest

Implement:

- Add a clearer “draft -> test -> revise” loop to Codex `SKILL.md`
- Introduce realistic test prompt creation as a standard step
- Introduce a stronger distinction between subjective and objective evaluation

Why first:

- Delivers most of Claude's practical value with minimal new tooling

### B2. Add Codex-native evaluation guidance for improvement of existing skills

Priority: High

Implement:

- Add a section explaining how to compare current vs revised skill behavior
- Include a Codex-native adaptation of baseline comparison
- Include guidance on what evidence to keep: prompts, outputs, diffs, notes

Why second:

- Makes the skill useful not just for creation, but for iterative improvement

### B3. Add structured artifact templates for evaluation

Priority: High

Implement:

- Add simple JSON or markdown templates for:
  - test prompts
  - evaluation notes
  - revision outcomes
- Keep them lightweight and optional

Why third:

- Raises rigor without forcing a large framework

### B4. Improve trigger-description guidance and optional optimization workflow

Priority: Medium-high

Implement:

- Expand guidance on under-triggering vs over-triggering
- Add realistic query-set design guidance
- Optionally add a light trigger-eval scaffold if it can be done without Claude-specific dependencies

Why fourth:

- Valuable, but should not delay the core evaluation-loop improvements

### B5. Add a Codex-native packaging/install story

Priority: Medium

Implement:

- Clarify how to stage, validate, and then install a finished skill
- Decide whether packaging should be part of this skill or remain a later concern

Why fifth:

- Useful, but less important than making the skill itself better

### B6. Evaluate whether to port limited analyzer/comparator helpers

Priority: Medium-low

Implement:

- Consider adding lightweight analysis prompts or templates
- Avoid porting the full Claude agent suite unless Phase 2 proves the need

Why later:

- Helpful, but can easily become over-engineered

### B7. Defer review UI and heavy benchmark automation

Priority: Deferred

Implement later only if needed:

- benchmark viewer
- timing aggregation
- richer report generation

Reason:

- High complexity and unclear fit for the first staged improvement pass

## Recommended Phase 2 Sequencing

1. Create staged local copy of Codex skill
2. Update `SKILL.md` workflow and evaluation guidance
3. Add lightweight evaluation artifacts/templates
4. Add targeted script support only where clearly justified
5. Validate staged skill structure and guidance quality
6. Reassess whether trigger tooling or packaging needs implementation in this phase

## P1-T4: Verification Plan and Install-Readiness Criteria

## Verification Plan for Phase 2

Phase 2 should verify four things:

### V1. Structural integrity

Check:

- Staged skill validates with `quick_validate.py`
- `agents/openai.yaml` remains valid and aligned with `SKILL.md`
- New files remain consistent with the “no extraneous docs” principle unless intentionally adopted

### V2. Workflow quality

Check:

- The staged `SKILL.md` gives a materially stronger improvement workflow than the original Codex version
- The workflow clearly distinguishes:
  - new skill creation
  - existing skill improvement
  - evaluation design
  - trigger-description decisions

### V3. Practical actionability

Check:

- A future executor can follow the staged skill to:
  - draft a skill
  - generate test prompts
  - evaluate results
  - revise based on evidence
- The process does not depend on Claude-only tooling unless clearly marked optional or deferred

### V4. Scope discipline

Check:

- The staged version preserves Codex's strengths:
  - concise context use
  - progressive disclosure
  - initializer and metadata support
- The staged version does not become a bloated clone of Claude's skill

## Suggested Phase 2 Test Cases

1. New-skill path:
   - User asks to create a skill from scratch
   - Staged skill should produce a tighter workflow than current Codex while staying concise

2. Existing-skill improvement path:
   - User asks to improve an existing skill
   - Staged skill should propose test prompts, comparison method, and revision loop

3. Trigger-description path:
   - User asks how to improve a skill's description
   - Staged skill should give stronger guidance without overcommitting to unavailable tooling

4. Codex packaging/install path:
   - User asks how to stage and install the skill
   - Staged skill should clearly separate staging from live installation

## Install-Readiness Checklist

The live install into `/home/ikktaa/.codex/skills/.system/skill-creator` is allowed only if all of the following are true:

- A staged local copy exists and is the source of the proposed install
- The staged skill passes `quick_validate.py`
- The staged `SKILL.md` has been reviewed against the Phase 2 verification cases
- Any new scripts included in the staged skill have been run and checked
- `agents/openai.yaml` is present and current if the staged version uses it
- No remaining phase blockers are open in `docs/log.md`
- The install step is a clean copy from staged target to live target
- The final diff is understandable and attributable to the approved backlog

## Recommended Phase 2 Boundaries

Safe to implement in Phase 2:

- `SKILL.md` workflow improvements
- lightweight templates or references
- helper scripts that are clearly justified
- metadata/install guidance

Prefer to defer unless Phase 2 reveals a clear need:

- full benchmark viewer
- heavy automation around run timing and token accounting
- Claude-specific execution loops

## Final Recommendation

Phase 2 should aim for a Codex-native “v2” of `skill-creator`, not a Claude clone.

The best version of this skill keeps:

- Codex's lean authoring philosophy
- Codex/OpenAI-specific metadata and scaffolding

And adds:

- a stronger empirical improvement loop
- better test and evaluation guidance
- clearer staging/install discipline

That combination is the most likely to improve actual skill quality without importing the parts of Claude's workflow that are tightly coupled to a different runtime.
