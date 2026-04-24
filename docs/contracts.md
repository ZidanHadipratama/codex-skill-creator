# Contracts

Date: 2026-04-24
Active phase: Phase 1 - Analysis

## Contract Summary

The active phase contains four task contracts:

1. Map source inputs and staging assumptions
2. Produce the structured gap analysis
3. Convert the analysis into a prioritized backlog
4. Define verification and install-readiness criteria

## Contract Rules

- Contracts specify intent and acceptance criteria, not line-by-line implementation.
- Execution should complete the contracts in order unless a blocker is logged.
- Scope changes that alter the phase goal should trigger replanning instead of ad hoc drift.
- Roadmap changes should remain stable unless the actual project structure changes.

## Acceptance Shape for Phase 1

Phase 1 is now complete. It required all of the following:

- A structured analysis artifact that compares Codex and Claude `skill-creator`
- A disposition for major Claude capabilities:
  - keep
  - adapt
  - reject
  - defer
- A prioritized backlog for Phase 2 staged implementation
- A verification plan for the staged workspace version
- Install-readiness criteria for the live Codex skill directory

## Blocker Policy

- If an execution path depends on missing local staging files, log the blocker and either create the staging structure in-scope or request replanning.
- If a Claude capability is not portable to Codex without major redesign, mark it as `adapt` or `reject` with reasoning instead of forcing parity.
