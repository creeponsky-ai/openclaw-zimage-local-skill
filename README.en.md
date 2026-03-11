# OpenClaw Z-Image Local Skill (English)

This skill helps you deploy `Tongyi-MAI/Z-Image` locally and connect it to an OpenClaw local image-generation workflow (including Feishu-deliverable local media paths).

## What It Provides

- One-command Z-Image setup (repo + venv + dependencies)
- Local image generation (`Z-Image-Turbo` / `Z-Image`)
- OpenClaw config patch for `channels.feishu.mediaLocalRoots`
- `MEDIA:/absolute/path` output contract for OpenClaw/Feishu delivery
- Local benchmark runner for both models

## Quick Start

```bash
cd skills/openclaw-zimage-local
scripts/setup_zimage_local.sh
scripts/openclaw_patch_config.sh
python scripts/generate_zimage_image.py \
  --prompt "A cinematic portrait in neon lighting" \
  --model turbo \
  --output ~/.local/zimage-local/output/zimage_test.png
```

Script output includes:
- `OUTPUT=/absolute/path/...`
- `MEDIA:/absolute/path/...`

## Benchmark

```bash
scripts/benchmark_zimage.sh
```

Summary JSON:
- `~/.local/zimage-local/output/benchmark-summary.json`

## Structure

- `SKILL.md`: trigger and workflow policy
- `scripts/`: install/generate/patch/benchmark scripts
- `references/integration-notes.md`: integration caveats and failure modes

## Open Source + Publishing

This skill is ready for:
- public GitHub repository
- ClawHub publishing via `clawhub publish`
