---
name: openclaw-zimage-local
description: Deploy Tongyi-MAI/Z-Image locally, wire it into OpenClaw image workflow, generate local images, benchmark Z-Image vs Z-Image-Turbo, and return MEDIA paths for Feishu/OpenClaw replies.
---

# OpenClaw Z-Image Local

## Overview

Use this skill when the user asks to:
- deploy `Tongyi-MAI/Z-Image` locally;
- use local Z-Image as OpenClaw image generation backend;
- benchmark local generation speed on this machine;
- troubleshoot OpenClaw local image delivery (`MEDIA:` path / Feishu upload path).

This skill is tool-first: it uses deterministic local scripts and only then updates OpenClaw config.

## Trigger Conditions

Activate this skill when user mentions one or more of:
- `Z-Image`, `Tongyi-MAI/Z-Image`, `Z-Image-Turbo`;
- `OpenClaw 生图`, `本地生图模型`, `local image model`;
- `MEDIA:`, `飞书发图`, `local image path`.

## Workflow

1. Install/prepare local runtime:
```bash
scripts/setup_zimage_local.sh
```

2. Patch OpenClaw config for local image output roots:
```bash
scripts/openclaw_patch_config.sh
```

3. Generate image locally:
```bash
python scripts/generate_zimage_image.py \
  --prompt "A cinematic portrait of a software engineer" \
  --model turbo \
  --output ~/.local/zimage-local/output/zimage_test.png
```

4. If user asks performance numbers, run benchmark:
```bash
scripts/benchmark_zimage.sh
```

5. Reply with local media path in OpenClaw/Feishu format:
- Include `MEDIA:/absolute/path/to/image.png` in final message.

## Response Requirements

- Always provide:
  - installed path;
  - model used (`z-image` or `z-image-turbo`);
  - generation time (if measured);
  - absolute output path;
  - `MEDIA:` line.
- If installation fails, provide exact failing command and next fix command.
- Never claim OpenClaw config patched unless `openclaw gateway restart` succeeded.

## Resources (optional)

### scripts/
- `setup_zimage_local.sh`: clone+venv+install Z-Image.
- `generate_zimage_image.py`: single image generation entrypoint.
- `openclaw_patch_config.sh`: update `~/.openclaw/openclaw.json` media roots.
- `benchmark_zimage.sh`: run model benchmark and summary.

### references/
- `integration-notes.md`: OpenClaw integration modes and caveats.

### assets/
- optional place for demo images before publishing.
