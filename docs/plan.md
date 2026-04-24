# Active Phase Plan

Date: 2026-04-24
Active phase: Phase 2 - Staged Improvement
Plan status: Completed
Planner: `gpt-5.5`
Executor: `gpt-5.4`

## Phase Goal

Create a staged local copy of the Codex `skill-creator`, implement the highest-priority Codex-native improvements identified in Phase 1, and verify the staged version without touching the live install target.

## Task Contracts

```xml
<task id="P2-T1">
  <title>Create the staged local skill copy</title>
  <intent>Establish the local implementation target by copying the current Codex skill into this workspace with a clean staged structure for modification and verification.</intent>
  <inputs>
    <input>/home/ikktaa/.codex/skills/.system/skill-creator</input>
    <input>/home/ikktaa/app/codex-skill-creator</input>
    <input>docs/phase-1-analysis.md</input>
  </inputs>
  <deliverables>
    <deliverable>Local staged copy of the Codex skill</deliverable>
    <deliverable>Confirmed staged layout for later verification</deliverable>
  </deliverables>
  <done_when>
    <criterion>The workspace contains a local staged skill tree derived from the live Codex source.</criterion>
    <criterion>The staged target is clearly separated from the live install path.</criterion>
  </done_when>
  <owner>Executor</owner>
</task>
```

```xml
<task id="P2-T2">
  <title>Upgrade the skill workflow in SKILL.md</title>
  <intent>Improve the staged SKILL.md so it supports a stronger draft, test, revise workflow and better guidance for improving existing skills.</intent>
  <inputs>
    <input>Staged local skill copy</input>
    <input>docs/phase-1-analysis.md</input>
    <input>Claude reference skill concepts marked keep or adapt</input>
  </inputs>
  <deliverables>
    <deliverable>Updated staged SKILL.md</deliverable>
    <deliverable>Clearer guidance for evaluation-oriented iteration</deliverable>
  </deliverables>
  <done_when>
    <criterion>The staged SKILL.md preserves Codex strengths while adding a stronger empirical improvement loop.</criterion>
    <criterion>The staged SKILL.md clearly covers both new-skill creation and existing-skill improvement.</criterion>
  </done_when>
  <owner>Executor</owner>
</task>
```

```xml
<task id="P2-T3">
  <title>Add lightweight evaluation support artifacts</title>
  <intent>Introduce the minimum supporting files or helper updates needed to make the staged skill's evaluation workflow practical without importing Claude-specific heavy machinery.</intent>
  <inputs>
    <input>Staged local skill copy</input>
    <input>docs/phase-1-analysis.md</input>
    <input>Existing Codex scripts and references</input>
  </inputs>
  <deliverables>
    <deliverable>Lightweight evaluation templates, references, or helper updates</deliverable>
    <deliverable>Updated staged guidance for collecting evidence from revisions</deliverable>
  </deliverables>
  <done_when>
    <criterion>The staged skill includes practical support for test prompts, evaluation notes, or revision evidence.</criterion>
    <criterion>No added artifact depends on Claude-specific runtime assumptions unless clearly deferred or omitted.</criterion>
  </done_when>
  <owner>Executor</owner>
</task>
```

```xml
<task id="P2-T4">
  <title>Verify the staged skill and prepare install readiness</title>
  <intent>Validate the staged skill structure and workflow quality against the Phase 1 verification plan so Phase 3 can focus only on live installation and handoff.</intent>
  <inputs>
    <input>Staged local skill copy</input>
    <input>docs/phase-1-analysis.md</input>
    <input>Phase 2 modifications</input>
  </inputs>
  <deliverables>
    <deliverable>Verification results for the staged skill</deliverable>
    <deliverable>Install-readiness state for Phase 3</deliverable>
  </deliverables>
  <done_when>
    <criterion>The staged skill passes the intended structural and workflow checks from Phase 1.</criterion>
    <criterion>The project can enter Phase 3 without unresolved uncertainty about the staged result.</criterion>
  </done_when>
  <owner>Executor</owner>
</task>
```

## Phase Exit Criteria

- A local staged copy of the Codex skill exists in this workspace
- The staged skill contains the highest-priority workflow improvements from Phase 1
- The staged skill has practical evaluation support without unnecessary Claude-specific complexity
- Verification results are recorded and the install-readiness state is clear

## Next Command

Run `$frugent-plan` to activate Phase 3.
