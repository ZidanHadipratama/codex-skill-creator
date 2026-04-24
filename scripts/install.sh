#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd -- "${SCRIPT_DIR}/.." && pwd)"

CODEX_HOME="${CODEX_HOME:-$HOME/.codex}"
SKILL_SOURCE="${REPO_ROOT}/staged-skill/skill-creator"
SKILL_TARGET="${CODEX_HOME}/skills/.system/skill-creator"
VENV_DIR="${CODEX_HOME}/.venv"
PYTHON_BIN="${VENV_DIR}/bin/python"

log() {
  printf '[install] %s\n' "$*"
}

die() {
  printf '[install] error: %s\n' "$*" >&2
  exit 1
}

copy_skill() {
  mkdir -p "$(dirname "$SKILL_TARGET")"

  if command -v rsync >/dev/null 2>&1; then
    rsync -a --delete "${SKILL_SOURCE}/" "${SKILL_TARGET}/"
    return
  fi

  rm -rf "$SKILL_TARGET"
  mkdir -p "$SKILL_TARGET"
  cp -a "${SKILL_SOURCE}/." "$SKILL_TARGET/"
}

ensure_venv() {
  if [[ ! -x "$PYTHON_BIN" ]]; then
    log "creating validation venv at ${VENV_DIR}"
    python3 -m venv "$VENV_DIR"
  fi

  if ! "$PYTHON_BIN" -c 'import yaml' >/dev/null 2>&1; then
    log "installing PyYAML into ${VENV_DIR}"
    "$PYTHON_BIN" -m pip install PyYAML
  fi
}

validate_install() {
  "$PYTHON_BIN" \
    "${SKILL_TARGET}/scripts/quick_validate.py" \
    "$SKILL_TARGET"
}

main() {
  [[ -f "${SKILL_SOURCE}/SKILL.md" ]] || die "missing staged skill at ${SKILL_SOURCE}"
  command -v python3 >/dev/null 2>&1 || die "python3 is required"

  log "repo root: ${REPO_ROOT}"
  log "Codex home: ${CODEX_HOME}"
  log "installing skill to ${SKILL_TARGET}"
  copy_skill

  ensure_venv

  log "validating installed skill"
  validate_install

  log "installed skill-creator successfully"
  log "validation Python: ${PYTHON_BIN}"
}

main "$@"
