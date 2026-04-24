# Contracts

Date: 2026-04-24
Active phase: Phase 2 - Staged Improvement

## Contract Summary

The active phase contains four task contracts:

1. Create the staged local skill copy
2. Upgrade the skill workflow in `SKILL.md`
3. Add lightweight evaluation support artifacts
4. Verify the staged skill and prepare install readiness

## Contract Rules

- Contracts specify intent and acceptance criteria, not line-by-line implementation.
- Execution should complete the contracts in order unless a blocker is logged.
- Scope changes that alter the phase goal should trigger replanning instead of ad hoc drift.
- Roadmap changes should remain stable unless the actual project structure changes.

## Acceptance Shape for Phase 2

Phase 2 is complete only when all of the following exist:

- A local staged copy of the Codex `skill-creator`
- A staged `SKILL.md` with stronger evaluation-oriented workflow guidance
- Lightweight supporting artifacts or helper updates justified by the Phase 1 backlog
- Verification results showing the staged skill is structurally sound and practically actionable
- A clear install-readiness state for the later live install phase

## Blocker Policy

- If an execution path depends on missing local staging files, log the blocker and either create the staging structure in-scope or request replanning.
- If a Claude capability is not portable to Codex without major redesign, mark it as `adapt` or `reject` with reasoning instead of forcing parity.
