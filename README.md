# Codex Skill Creator

This repository packages an improved Codex `skill-creator` skill and a small installer for placing it into a Codex home directory.

The staged skill lives in:

- `staged-skill/skill-creator`

The installer copies that staged skill into:

- `${CODEX_HOME:-$HOME/.codex}/skills/.system/skill-creator`

It also creates or reuses a shared Codex validation venv at:

- `${CODEX_HOME:-$HOME/.codex}/.venv`

## What This Skill Adds

This version keeps the core Codex skill-creation workflow and adds:

- explicit create-vs-improve modes
- a draft, test, evaluate, revise loop
- objective vs subjective evaluation guidance
- an old-vs-revised comparison worksheet
- trigger-description query-set guidance
- validation instructions that use a shared Codex venv with `PyYAML`

It intentionally does not include Claude-specific eval runners, viewer tooling, or `claude -p` trigger optimization loops.

## Requirements

- Bash
- `python3`
- Python `venv` support
- `pip` inside the created venv
- `rsync` is optional; the installer has a fallback copy path

On Debian/Ubuntu, missing venv support is usually fixed with:

```bash
sudo apt install python3-venv
```

## Install

From the repository root:

```bash
./scripts/install.sh
```

To install into a custom Codex home:

```bash
CODEX_HOME=/path/to/codex-home ./scripts/install.sh
```

The installer is safe to run repeatedly. Each run refreshes the installed `skill-creator` from `staged-skill/skill-creator` and reuses the existing Codex venv when possible.

## What The Installer Does

`scripts/install.sh` performs these steps:

1. Resolves the repository root from the script location.
2. Confirms `staged-skill/skill-creator/SKILL.md` exists.
3. Resolves `CODEX_HOME`, defaulting to `$HOME/.codex`.
4. Copies the staged skill into `${CODEX_HOME}/skills/.system/skill-creator`.
5. Creates or reuses `${CODEX_HOME}/.venv`.
6. Installs or confirms `PyYAML` in that venv.
7. Runs `quick_validate.py` against the installed skill.

## Validate Manually

After installation, validate the installed skill with:

```bash
"${CODEX_HOME:-$HOME/.codex}/.venv/bin/python" \
  "${CODEX_HOME:-$HOME/.codex}/skills/.system/skill-creator/scripts/quick_validate.py" \
  "${CODEX_HOME:-$HOME/.codex}/skills/.system/skill-creator"
```

Expected output:

```text
Skill is valid!
```

## Manual Install

If you need to install without the script:

```bash
CODEX_HOME="${CODEX_HOME:-$HOME/.codex}"
mkdir -p "$CODEX_HOME/skills/.system"
rsync -a --delete staged-skill/skill-creator/ "$CODEX_HOME/skills/.system/skill-creator/"
python3 -m venv "$CODEX_HOME/.venv"
"$CODEX_HOME/.venv/bin/python" -m pip install PyYAML
"$CODEX_HOME/.venv/bin/python" \
  "$CODEX_HOME/skills/.system/skill-creator/scripts/quick_validate.py" \
  "$CODEX_HOME/skills/.system/skill-creator"
```

If `rsync` is unavailable, copy the `staged-skill/skill-creator` directory contents into the target path using your normal file copy tool.

## Troubleshooting

`python3: command not found`

Install Python 3 and rerun the installer.

`ensurepip is not available` or venv creation fails

Install Python venv support for your OS, for example `sudo apt install python3-venv` on Debian/Ubuntu.

`ModuleNotFoundError: No module named 'yaml'`

Run the installer again, or install `PyYAML` into the Codex venv:

```bash
"${CODEX_HOME:-$HOME/.codex}/.venv/bin/python" -m pip install PyYAML
```

Permission denied while installing

Check that you can write to `${CODEX_HOME:-$HOME/.codex}` or set `CODEX_HOME` to a writable directory.

## Repository Notes

- `staged-skill/skill-creator` is the install source.
- `scripts/install.sh` is repository tooling and is not installed into the skill.
- `docs/` contains Frugent planning and verification notes for this improvement project.
- A local `.codex` file, if present in this repo, is not part of the installer flow.
