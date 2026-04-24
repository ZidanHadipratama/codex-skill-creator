# Contracts

Date: 2026-04-24
Active phase: Phase 5 - Repository Installer and README

## Contract Summary

The phase is complete. The four task contracts were:

1. Design installer contract and repo layout
2. Implement installer script
3. Add repository README
4. Verify installer and close phase

## Contract Rules

- Contracts specify intent and acceptance criteria, not line-by-line implementation.
- Execution should complete the contracts in order unless a blocker is logged.
- Installer behavior should remain idempotent and explicit.
- The installer must not commit, copy, or depend on local `.codex` repo state.

## Acceptance Shape for Phase 5

Phase 5 was complete when all of the following existed:

- A repo-level installer script
- README installation and validation instructions
- Verified installation into `${CODEX_HOME:-$HOME/.codex}/skills/.system/skill-creator`
- Verified shared validation venv at `${CODEX_HOME:-$HOME/.codex}/.venv`
- Installed skill validation through the Codex venv
- A local checkpoint commit for the completed phase

## Blocker Policy

- If installer verification would overwrite unexpected user data outside the skill target, stop and log a blocker.
- If `python3 -m venv` is unavailable, document the environment blocker and do not claim installer completion.
- If `PyYAML` cannot be installed due to network or package access, record the blocker and the recovery command.
