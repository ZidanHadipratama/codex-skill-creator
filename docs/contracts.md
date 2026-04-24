# Contracts

Date: 2026-04-24
Active phase: Phase 3 - Install and Handoff

## Contract Summary

The phase is complete. The four task contracts were:

1. Validate install source and target boundary
2. Install the staged skill into the live Codex path
3. Verify live install matches staged source
4. Write the final handoff state

## Contract Rules

- Contracts specify intent and acceptance criteria, not line-by-line implementation.
- Execution should complete the contracts in order unless a blocker is logged.
- Scope changes that alter the phase goal should trigger replanning instead of ad hoc drift.
- Roadmap changes should remain stable unless the actual project structure changes.

## Acceptance Shape for Phase 3

Phase 3 was complete when all of the following existed:

- The live Codex skill directory has been updated from the verified staged source
- The live install has been checked against the staged source
- The final project state and any deferred items are recorded
- The project can be closed or handed off without ambiguity

## Blocker Policy

- If the live install target differs unexpectedly from the staged source boundary, stop and log a blocker instead of improvising.
- If the live install cannot be cleanly verified after copy, stop and log a blocker instead of claiming completion.
