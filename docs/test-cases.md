# Test Cases

Date: 2026-04-24
Phase: Phase 2 - Staged Improvement

## Purpose

These test cases validate the staged Phase 2 implementation of the improved Codex `skill-creator`.

## Phase 2 Test Cases

### TC-1: Structural integrity

- Expectation: The analysis covers at least these areas:
  - staged skill folder is complete
  - `SKILL.md` is present
  - expected supporting files remain coherent
- Pass when: the staged skill validates and there is no confusion between staged and live targets.

### TC-2: New-skill authoring workflow is stronger

- Expectation: The staged `SKILL.md` provides a clearer draft, test, revise flow for creating a new skill.
- Pass when: a reader can follow the staged workflow from intent capture through evaluation without needing the old analysis docs.

### TC-3: Existing-skill improvement workflow is stronger

- Expectation: The staged `SKILL.md` now treats skill improvement as an evidence-based loop rather than only ad hoc forward-testing.
- Pass when: the staged skill clearly explains how to compare current vs revised skill behavior and what evidence to retain.

### TC-4: Evaluation support is practical and lightweight

- Expectation: Any added artifacts, references, or helper updates improve evaluation practicality without importing heavy Claude-only machinery.
- Pass when: the staged skill supports realistic test prompts and evaluation notes with minimal unnecessary complexity.

### TC-5: Install gate remains explicit

- Expectation: The staged implementation does not blur staging and live installation.
- Pass when: the project state still makes it obvious that the live Codex skill must not be updated until Phase 3.

## Notes

- `docs/phase-1-analysis.md` remains the source of truth for why these tests exist.
- Phase 3 should replace these with live-install and handoff checks once staged verification is complete.
