# Active Phase Plan

Date: 2026-04-24
Active phase: Phase 4 - Lightweight Tooling and Validator Hardening
Plan status: Completed
Planner: `gpt-5.5`
Executor: `gpt-5.4`

## Phase Goal

Add a small Codex-native tooling layer around the improved `skill-creator`, focused on practical eval support and removing the `yaml` dependency trap without importing Claude-specific benchmark or viewer machinery.

## Task Progress

- `P4-T1`: complete
- `P4-T2`: complete
- `P4-T3`: complete
- `P4-T4`: complete
- `P4-T5`: complete

## Task Contracts

```xml
<task id="P4-T1">
  <title>Re-baseline staged and live skill state</title>
  <intent>Confirm the staged and live skill copies still match and record the current validator behavior under system Python and the workspace venv.</intent>
  <inputs>
    <input>/home/ikktaa/app/codex-skill-creator/staged-skill/skill-creator</input>
    <input>/home/ikktaa/.codex/skills/.system/skill-creator</input>
    <input>/home/ikktaa/app/codex-skill-creator/.venv</input>
  </inputs>
  <deliverables>
    <deliverable>Current staged-vs-live baseline</deliverable>
    <deliverable>Current validator behavior notes</deliverable>
  </deliverables>
  <done_when>
    <criterion>The staged and live copies are compared before new edits begin.</criterion>
    <criterion>The plain Python and venv validator paths are explicitly documented.</criterion>
  </done_when>
  <owner>Executor</owner>
</task>
```

```xml
<task id="P4-T2">
  <title>Harden validation ergonomics</title>
  <intent>Make the `PyYAML` dependency path clearer or easier to handle for users running `quick_validate.py`.</intent>
  <inputs>
    <input>staged-skill/skill-creator/scripts/quick_validate.py</input>
    <input>staged-skill/skill-creator/SKILL.md</input>
  </inputs>
  <deliverables>
    <deliverable>Improved validator dependency handling or documentation</deliverable>
    <deliverable>Validation instructions aligned with the chosen approach</deliverable>
  </deliverables>
  <done_when>
    <criterion>A user who lacks `yaml` gets a clear recovery path.</criterion>
    <criterion>The staged validator still passes when run through the workspace venv.</criterion>
  </done_when>
  <owner>Executor</owner>
</task>
```

```xml
<task id="P4-T3">
  <title>Add lightweight Codex-native eval artifacts</title>
  <intent>Add small file-based artifacts that help compare old vs revised skill behavior without creating a heavy benchmark framework.</intent>
  <inputs>
    <input>staged-skill/skill-creator/references/evaluation.md</input>
    <input>staged-skill/skill-creator/SKILL.md</input>
  </inputs>
  <deliverables>
    <deliverable>Lightweight prompt-set or evidence template support</deliverable>
    <deliverable>Discoverable guidance from the main skill file</deliverable>
  </deliverables>
  <done_when>
    <criterion>The added artifact supports realistic prompt design and evidence capture.</criterion>
    <criterion>The solution stays tool-agnostic and lightweight.</criterion>
  </done_when>
  <owner>Executor</owner>
</task>
```

```xml
<task id="P4-T4">
  <title>Evaluate trigger-description helper scope</title>
  <intent>Decide whether trigger-description support should be guidance-only or include a small scaffold, then implement only the minimal justified support.</intent>
  <inputs>
    <input>docs/phase-1-analysis.md</input>
    <input>staged-skill/skill-creator/SKILL.md</input>
    <input>staged-skill/skill-creator/references/evaluation.md</input>
  </inputs>
  <deliverables>
    <deliverable>Trigger-description improvement guidance or scaffold</deliverable>
    <deliverable>Explicit deferral of heavy trigger eval automation if not implemented</deliverable>
  </deliverables>
  <done_when>
    <criterion>The staged skill gives a practical path for trigger query-set design.</criterion>
    <criterion>No Claude-specific runtime assumptions are introduced.</criterion>
  </done_when>
  <owner>Executor</owner>
</task>
```

```xml
<task id="P4-T5">
  <title>Verify and reinstall</title>
  <intent>Validate the staged Phase 4 changes, install them into the live Codex skill directory, and confirm the live install matches staging.</intent>
  <inputs>
    <input>/home/ikktaa/app/codex-skill-creator/staged-skill/skill-creator</input>
    <input>/home/ikktaa/.codex/skills/.system/skill-creator</input>
    <input>/home/ikktaa/app/codex-skill-creator/.venv</input>
  </inputs>
  <deliverables>
    <deliverable>Validator result</deliverable>
    <deliverable>Updated live Codex skill directory</deliverable>
    <deliverable>Live-vs-staged verification result</deliverable>
  </deliverables>
  <done_when>
    <criterion>The staged skill validates through the workspace venv.</criterion>
    <criterion>The live install matches the staged source after reinstall.</criterion>
    <criterion>The Phase 4 outcome is recorded in Frugent docs.</criterion>
  </done_when>
  <owner>Executor</owner>
</task>
```

## Phase Exit Criteria

- Validator dependency handling is clear enough for a user running `quick_validate.py`
- Lightweight eval artifacts support practical old-vs-revised comparison
- Trigger-description support is improved or explicitly deferred with rationale
- The staged skill validates through the workspace `.venv`
- The live Codex skill directory matches the staged source after reinstall
- The phase can be checkpoint-committed cleanly

## Next Command

Run `$frugent-handoff` if you want a session handoff note.
