# Phase 5 Installer Contract

Date: 2026-04-24
Phase: Phase 5 - Repository Installer and README
Status: Complete

## Purpose

The repository installer should make this repo usable outside the Frugent workflow. A user should be able to run one script from the repo root and get the improved Codex `skill-creator` installed with its validation dependency environment prepared.

## Source and Target

Install source:

- `staged-skill/skill-creator`

Default Codex home:

- `${CODEX_HOME:-$HOME/.codex}`

Install target:

- `${CODEX_HOME:-$HOME/.codex}/skills/.system/skill-creator`

Validation venv:

- `${CODEX_HOME:-$HOME/.codex}/.venv`

Validation dependency:

- `PyYAML`

Validation command after install:

```bash
"${CODEX_HOME:-$HOME/.codex}/.venv/bin/python" \
  "${CODEX_HOME:-$HOME/.codex}/skills/.system/skill-creator/scripts/quick_validate.py" \
  "${CODEX_HOME:-$HOME/.codex}/skills/.system/skill-creator"
```

## Repo Layout Decision

The installer should live at:

- `scripts/install.sh`

This is a repo-level script, not part of the installed skill. The installed skill should still contain only the skill files from `staged-skill/skill-creator`.

## Installer Behavior

The installer should:

1. Resolve the repo root from its own location.
2. Confirm `staged-skill/skill-creator/SKILL.md` exists.
3. Resolve `CODEX_HOME`, defaulting to `$HOME/.codex`.
4. Create the target parent directory.
5. Copy the staged skill into `${CODEX_HOME}/skills/.system/skill-creator`.
6. Create or reuse `${CODEX_HOME}/.venv`.
7. Install or confirm `PyYAML` in that venv.
8. Validate the installed skill through the venv.
9. Print the installed path and validation result.

## Idempotency Expectations

The installer should be safe to run repeatedly. Re-running should refresh the installed skill from the staged source and reuse the existing Codex venv when possible.

If `rsync` is available, it is acceptable to mirror the staged source into the target. If `rsync` is not available, the script should use a simple fallback copy strategy.

## Non-Goals

The installer should not:

- commit git changes
- install Frugent docs into Codex
- copy the repo-local `.codex` file
- install Claude-specific eval runners or viewer tooling
- manage unrelated Codex skills
- remove the user's entire Codex home

## Verification Requirements

Phase 5 verification should confirm:

- `scripts/install.sh` runs successfully
- live installed skill matches `staged-skill/skill-creator`
- `${CODEX_HOME:-$HOME/.codex}/.venv/bin/python` can import `yaml`
- installed skill validates through the Codex venv

## Verification Result

Result: Passed

- `scripts/install.sh` is executable and passes `bash -n`
- `scripts/install.sh` ran successfully against `/home/ikktaa/.codex`
- installed skill matches `staged-skill/skill-creator`
- `/home/ikktaa/.codex/.venv/bin/python` imports `yaml` version `6.0.3`
- installed skill validates through `/home/ikktaa/.codex/.venv/bin/python`
