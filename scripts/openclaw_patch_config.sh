#!/usr/bin/env bash
set -euo pipefail

CFG="${OPENCLAW_CONFIG:-$HOME/.openclaw/openclaw.json}"
MEDIA_ROOT="${MEDIA_ROOT:-$HOME/.local/zimage-local/output}"

if [ ! -f "$CFG" ]; then
  echo "[openclaw] config not found: $CFG" >&2
  exit 1
fi

TS="$(date +%Y%m%d-%H%M%S)"
cp "$CFG" "${CFG}.bak.${TS}"
echo "[openclaw] backup: ${CFG}.bak.${TS}"

python3 - "$CFG" "$MEDIA_ROOT" <<'PY'
import json
import pathlib
import sys

cfg_path = pathlib.Path(sys.argv[1])
media_root = str(pathlib.Path(sys.argv[2]).expanduser().resolve())

cfg = json.loads(cfg_path.read_text(encoding="utf-8"))
channels = cfg.setdefault("channels", {})
feishu = channels.setdefault("feishu", {})
roots = feishu.setdefault("mediaLocalRoots", [])
if media_root not in roots:
    roots.append(media_root)

cfg_path.write_text(json.dumps(cfg, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
print(f"[openclaw] mediaLocalRoots += {media_root}")
PY

openclaw gateway restart
echo "[openclaw] gateway restarted"
