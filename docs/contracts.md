# Contracts

Date: 2026-04-24
Active phase: Phase 4 - Lightweight Tooling and Validator Hardening

## Contract Summary

The phase is complete. The five task contracts were:

1. Re-baseline staged and live skill state
2. Harden validation ergonomics
3. Add lightweight Codex-native eval artifacts
4. Evaluate trigger-description helper scope
5. Verify and reinstall

## Contract Rules

- Contracts specify intent and acceptance criteria, not line-by-line implementation.
- Execution should complete the contracts in order unless a blocker is logged.
- Scope changes that add heavy benchmark runners, review viewers, or Claude-specific execution loops should trigger replanning.
- Roadmap changes should remain stable unless the actual project structure changes.

## Acceptance Shape for Phase 4

Phase 4 was complete when all of the following existed:

- The staged and live skill copies have been re-baselined before changes
- `quick_validate.py` has a clearer recovery path when `yaml` is unavailable
- Lightweight eval support exists for realistic prompts, evidence capture, and old-vs-revised comparison
- Trigger-description support is improved or explicitly deferred with rationale
- The staged skill validates through the workspace `.venv`
- The live Codex skill directory has been reinstalled from the staged source and verified to match

## Blocker Policy

- If the live and staged copies have drifted unexpectedly, stop and log a blocker before editing.
- If validator hardening requires a broader dependency or packaging strategy than planned, stop and replan.
- If eval support starts requiring Claude-specific runtime behavior, stop and narrow the design.
