#!/usr/bin/env bash
set -euo pipefail

ROOT="${ZIMAGE_ROOT:-$HOME/.local/zimage-local}"
REPO_DIR="${REPO_DIR:-$ROOT/Z-Image}"
VENV_DIR="${VENV_DIR:-$ROOT/.venv-zimage}"

echo "[zimage] root: $ROOT"
mkdir -p "$ROOT"

if [ ! -d "$REPO_DIR/.git" ]; then
  git clone https://github.com/Tongyi-MAI/Z-Image.git "$REPO_DIR"
else
  echo "[zimage] repo exists, pulling latest..."
  git -C "$REPO_DIR" pull --ff-only
fi

PY_BIN=""
for c in python3.13 python3.12 python3.11 python3.10 python3; do
  if command -v "$c" >/dev/null 2>&1; then
    PY_BIN="$(command -v "$c")"
    break
  fi
done

if [ -z "$PY_BIN" ]; then
  echo "[zimage] python3 not found" >&2
  exit 1
fi

echo "[zimage] using python: $PY_BIN"
"$PY_BIN" -m venv "$VENV_DIR"

# shellcheck disable=SC1090
source "$VENV_DIR/bin/activate"
python --version
pip install -U pip setuptools wheel
pip install -e "$REPO_DIR"

echo "[zimage] install complete"
echo "[zimage] repo: $REPO_DIR"
echo "[zimage] venv: $VENV_DIR"
