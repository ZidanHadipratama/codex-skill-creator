# Test Cases

Date: 2026-04-24
Phase: Phase 4 - Lightweight Tooling and Validator Hardening

## Purpose

These test cases validated the next improvement pass for the Codex `skill-creator`: better validator ergonomics, lightweight eval support, and a verified live reinstall.

## Phase 4 Test Cases

### TC-1: Staged and live baseline

- Expectation: The executor knows whether staged and live copies match before editing.
- Pass when: `diff -qr` or equivalent comparison is recorded before implementation changes.

### TC-2: Plain Python validator failure is explainable

- Expectation: A user running `quick_validate.py` without `yaml` gets a clear recovery path.
- Pass when: system Python behavior is tested or documented, and the error path points users to the required dependency or venv path.

### TC-3: Venv validator still passes

- Expectation: The existing workspace `.venv` remains a working validation path.
- Pass when: `.venv/bin/python staged-skill/skill-creator/scripts/quick_validate.py staged-skill/skill-creator` returns success.

### TC-4: Lightweight eval support is usable

- Expectation: A future skill improvement can record prompts, expected criteria, observed behavior, and revision notes without a benchmark framework.
- Pass when: the staged skill includes a discoverable artifact or reference for practical old-vs-revised comparison.

### TC-5: Trigger-description support stays scoped

- Expectation: Trigger-description improvements help query-set design without adding Claude-specific machinery.
- Pass when: the staged skill has practical trigger-description guidance or a small scaffold, and heavy automation remains deferred unless justified.

### TC-6: Live reinstall is verified

- Expectation: The live Codex skill is updated only after staged verification passes.
- Pass when: the live target matches the staged source after reinstall.

## Notes

- Phase 4 should improve tooling ergonomics and support artifacts, not reopen the full Claude benchmark/viewer feature set.
- `docs/phase-1-analysis.md` remains the source for deferred Claude capabilities.
- All Phase 4 test cases passed during execution.
