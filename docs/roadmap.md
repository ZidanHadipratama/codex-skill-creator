# Roadmap

Date: 2026-04-24
Project: Codex Skill Creator Improvement

## Phase Summary

| Phase | Status | Goal | Primary Output | Planner | Executor | Dependency | Checkpoint |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Phase 1 - Analysis | completed | Turn the Codex vs Claude comparison into implementation-ready artifacts | Gap analysis, prioritized backlog, verification plan, install-readiness criteria | `gpt-5.5` | `gpt-5.4` | External skill source paths available | Analysis artifacts approved |
| Phase 2 - Staged Improvement | completed | Build and verify an improved staged version of the Codex `skill-creator` in this workspace | Updated local staged skill plus local verification results | `gpt-5.5` | `gpt-5.4` | Phase 1 outputs complete | Staged implementation verified |
| Phase 3 - Install and Handoff | completed | Install the verified staged skill into the live Codex skill directory and document the result | Installed live skill, final notes, handoff state | `gpt-5.5` | `gpt-5.4` | Phase 2 verification complete | Live install complete |
| Phase 4 - Lightweight Tooling and Validator Hardening | completed | Add small Codex-native eval support and resolve the validator dependency trap | Hardened validator ergonomics, lightweight eval artifacts, verified live reinstall | `gpt-5.5` | `gpt-5.4` | Phase 3 install complete | Tooling support verified |
| Phase 5 - Repository Installer and README | completed | Make the repo usable for installing the improved skill and validation venv | Installer script, README, verified repo install flow | `gpt-5.5` | `gpt-5.4` | Phase 4 tooling support complete | Installer verified |

## Phase Details

### Phase 1 - Analysis

- Scope:
  - identify structural gaps
  - identify portable Claude capabilities
  - identify non-portable Claude capabilities
  - define how staged verification should work
- Exits when:
  - the analysis package is complete
  - the backlog is prioritized
  - Phase 2 has clear acceptance criteria

### Phase 2 - Staged Improvement

- Scope:
  - create a local staged copy or equivalent workspace version of the Codex skill
  - implement approved changes from the backlog
  - verify the staged version locally
- Exits when:
  - the staged version satisfies the Phase 1 verification plan
  - installation risk is understood and acceptable

### Phase 3 - Install and Handoff

- Scope:
  - copy the verified staged result into the live Codex skill directory
  - confirm expected files and metadata are present
  - document the final state and any remaining gaps
- Exits when:
  - the live skill is updated
  - the handoff is recorded

### Phase 3 Result

- The live Codex skill directory has been updated from the staged source.
- The live install matches the staged source.
- The final handoff state is recorded in the Frugent docs.

### Phase 4 - Lightweight Tooling and Validator Hardening

- Scope:
  - re-baseline the staged and live skill copies
  - improve validator ergonomics around the `PyYAML` dependency
  - add lightweight Codex-native evaluation artifacts
  - evaluate a small trigger-description helper scope
  - verify and reinstall the staged skill if the new tooling passes
- Exits when:
  - the validation dependency path is clear and usable
  - lightweight eval support is documented and scoped
  - the staged skill validates
  - the live install matches the staged source after reinstall

### Phase 4 Result

- A shared Codex validation venv exists at `/home/ikktaa/.codex/.venv` with `PyYAML` installed.
- The skill validation instructions now use the shared Codex venv.
- The evaluation reference includes old-vs-revised comparison and trigger-description query-set scaffolds.
- The live Codex skill directory matches the staged source after reinstall.

### Phase 5 - Repository Installer and README

- Scope:
  - define the repository install contract
  - add a repo-level installer script
  - create a README for users who want to install the improved skill
  - verify the installer against the current Codex home
- Exits when:
  - a user can run one documented installer command
  - the installer creates or reuses the Codex validation venv
  - the installer installs the staged skill into the expected Codex home
  - validation passes after install

### Phase 5 Result

- Added `scripts/install.sh` as the repo-level installer.
- Added `README.md` with install, validation, manual install, and troubleshooting guidance.
- Verified the installer against `/home/ikktaa/.codex`.
- Verified the installed skill matches `staged-skill/skill-creator`.
- Verified the installed skill validates through `/home/ikktaa/.codex/.venv/bin/python`.

## Role Mapping Guidance

- Planner should own roadmap decisions, prioritization, and acceptance criteria.
- Executor should own artifact production, staged implementation work, and verification.
- If a later phase requires broader experimentation, keep the role mapping but update task contracts rather than rewriting the roadmap structure.
