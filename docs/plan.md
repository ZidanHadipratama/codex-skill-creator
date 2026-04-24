# Active Phase Plan

Date: 2026-04-24
Active phase: Phase 5 - Repository Installer and README
Plan status: Completed
Planner: `gpt-5.5`
Executor: `gpt-5.4`

## Phase Goal

Turn this workspace into a usable distribution repo for the improved Codex `skill-creator`, so a user can clone or download it, run one installer script, get the skill installed into their Codex home, get the shared validation venv set up, and understand the repo from a README.

## Task Progress

- `P5-T1`: complete
- `P5-T2`: complete
- `P5-T3`: complete
- `P5-T4`: complete

## Task Contracts

```xml
<task id="P5-T1">
  <title>Design installer contract and repo layout</title>
  <intent>Confirm the install source, target paths, validation environment, and expected installer behavior before writing the script.</intent>
  <inputs>
    <input>staged-skill/skill-creator</input>
    <input>docs/roadmap.md</input>
    <input>docs/briefing.md</input>
  </inputs>
  <deliverables>
    <deliverable>Documented installer contract</deliverable>
    <deliverable>Confirmed repo-level script location</deliverable>
  </deliverables>
  <done_when>
    <criterion>The install source and target path defaults are explicit.</criterion>
    <criterion>The installer behavior is scoped before implementation.</criterion>
  </done_when>
  <owner>Executor</owner>
</task>
```

```xml
<task id="P5-T2">
  <title>Implement installer script</title>
  <intent>Create a repo-level installer that installs the staged skill and prepares the shared Codex validation venv.</intent>
  <inputs>
    <input>staged-skill/skill-creator</input>
    <input>scripts/install.sh</input>
  </inputs>
  <deliverables>
    <deliverable>Repo-level installer script</deliverable>
    <deliverable>Idempotent skill copy and venv setup behavior</deliverable>
  </deliverables>
  <done_when>
    <criterion>The installer copies the staged skill into `${CODEX_HOME:-$HOME/.codex}/skills/.system/skill-creator`.</criterion>
    <criterion>The installer creates or reuses `${CODEX_HOME:-$HOME/.codex}/.venv` and installs `PyYAML`.</criterion>
    <criterion>The installer validates the installed skill through the Codex venv.</criterion>
  </done_when>
  <owner>Executor</owner>
</task>
```

```xml
<task id="P5-T3">
  <title>Add repository README</title>
  <intent>Document what this repo contains, how installation works, and how to validate or troubleshoot the installed skill.</intent>
  <inputs>
    <input>README.md</input>
    <input>scripts/install.sh</input>
    <input>staged-skill/skill-creator</input>
  </inputs>
  <deliverables>
    <deliverable>Repository README</deliverable>
    <deliverable>Install, validation, and troubleshooting instructions</deliverable>
  </deliverables>
  <done_when>
    <criterion>The README explains the installer command and expected target paths.</criterion>
    <criterion>The README explains prerequisites, validation, and manual recovery notes.</criterion>
  </done_when>
  <owner>Executor</owner>
</task>
```

```xml
<task id="P5-T4">
  <title>Verify installer and close phase</title>
  <intent>Run the installer from this repo, verify the live install and validation venv, update Frugent state, and create a checkpoint commit.</intent>
  <inputs>
    <input>scripts/install.sh</input>
    <input>README.md</input>
    <input>/home/ikktaa/.codex/skills/.system/skill-creator</input>
  </inputs>
  <deliverables>
    <deliverable>Installer verification result</deliverable>
    <deliverable>Completed Phase 5 docs</deliverable>
    <deliverable>Checkpoint commit</deliverable>
  </deliverables>
  <done_when>
    <criterion>The installer runs successfully against the current Codex home.</criterion>
    <criterion>The live skill matches the staged source after installer execution.</criterion>
    <criterion>The installed skill validates through the Codex venv.</criterion>
    <criterion>The phase is checkpoint-committed cleanly.</criterion>
  </done_when>
  <owner>Executor</owner>
</task>
```

## Phase Exit Criteria

- A repo-level installer script exists and is executable
- The installer is idempotent for repeated local runs
- The installer installs the staged skill into the expected Codex home path
- The installer creates or reuses the shared Codex validation venv and installs `PyYAML`
- The installed skill validates through the Codex venv
- README instructions describe install, validation, prerequisites, and recovery
- The phase can be checkpoint-committed cleanly

## Next Command

Run `$frugent-handoff` if you want a session handoff note.
