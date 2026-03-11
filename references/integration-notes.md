# OpenClaw + Z-Image Integration Notes

## What This Skill Integrates

This skill integrates Z-Image as a **local image backend workflow** for OpenClaw:
- deploy model locally;
- generate images from local scripts;
- return absolute `MEDIA:` file path for OpenClaw/Feishu delivery;
- patch `channels.feishu.mediaLocalRoots` to allow local file upload.

## Why This Path

Z-Image official repo provides native model inference scripts/checkpoints.  
OpenClaw image delivery in Feishu depends on local media root allowlist.  
This workflow is deterministic and easy to recover.

## Expected Output Contract

When generating image, scripts should output:
- model used;
- timing (load/inference/total);
- absolute output path;
- `MEDIA:/abs/path/to/file.png`

## Common Failure Modes

1. `LocalMediaAccessError`: image path not in `channels.feishu.mediaLocalRoots`.
2. Python env mismatch: `python` not found, wrong venv activated.
3. First-run delay: checkpoint download and initial load can take minutes.
4. Apple Silicon performance: MPS works but is much slower than modern CUDA cards.
