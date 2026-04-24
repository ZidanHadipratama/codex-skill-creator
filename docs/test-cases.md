# Test Cases

Date: 2026-04-24
Phase: Phase 5 - Repository Installer and README

## Purpose

These test cases validated that this repo can install the improved Codex `skill-creator` and its validation environment from a documented script.

## Phase 5 Test Cases

### TC-1: Installer path defaults

- Expectation: The installer uses `${CODEX_HOME:-$HOME/.codex}` and installs into `skills/.system/skill-creator`.
- Pass when: the installer reports or uses those paths consistently.

### TC-2: Skill copy is complete

- Expectation: The installed live skill matches `staged-skill/skill-creator`.
- Pass when: `diff -qr staged-skill/skill-creator "${CODEX_HOME:-$HOME/.codex}/skills/.system/skill-creator"` reports no differences after install.

### TC-3: Shared validation venv

- Expectation: The installer creates or reuses `${CODEX_HOME:-$HOME/.codex}/.venv` and installs `PyYAML`.
- Pass when: the venv Python can import `yaml`.

### TC-4: Installed skill validates

- Expectation: The installed skill passes `quick_validate.py` through the Codex venv.
- Pass when: `${CODEX_HOME:-$HOME/.codex}/.venv/bin/python "${CODEX_HOME:-$HOME/.codex}/skills/.system/skill-creator/scripts/quick_validate.py" "${CODEX_HOME:-$HOME/.codex}/skills/.system/skill-creator"` returns success.

### TC-5: README usability

- Expectation: A user can understand the repo and run the installer without reading Frugent docs.
- Pass when: `README.md` documents purpose, prerequisites, install command, validation command, and recovery notes.

## Notes

- Installer verification may require write access to the Codex home.
- The repo-local `.codex` file remains unrelated and should not be included in installer behavior.
- All Phase 5 test cases passed during execution.
