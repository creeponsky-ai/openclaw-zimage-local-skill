#!/usr/bin/env bash
set -euo pipefail

ROOT="${ZIMAGE_ROOT:-$HOME/.local/zimage-local}"
REPO_DIR="${REPO_DIR:-$ROOT/Z-Image}"
VENV_DIR="${VENV_DIR:-$ROOT/.venv-zimage}"

if [ ! -f "$REPO_DIR/benchmark_models.py" ]; then
  echo "[zimage] benchmark_models.py not found: $REPO_DIR/benchmark_models.py" >&2
  echo "[zimage] run scripts/setup_zimage_local.sh first" >&2
  exit 1
fi

# shellcheck disable=SC1090
source "$VENV_DIR/bin/activate"
cd "$REPO_DIR"
python benchmark_models.py
