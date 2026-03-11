# OpenClaw Z-Image Local Skill（中文）

这个 Skill 用于把 `Tongyi-MAI/Z-Image` 本地部署到你的机器，并接入 OpenClaw 的本地生图工作流（含 Feishu 可发送图片路径）。

## 能力

- 一键拉取并安装 Z-Image（含虚拟环境）
- 本地生成图片（`Z-Image-Turbo` / `Z-Image`）
- 自动 patch OpenClaw 配置：`channels.feishu.mediaLocalRoots`
- 输出 `MEDIA:/绝对路径`，可直接用于 OpenClaw/飞书回传
- 跑两模型基准测速（本机实测）

## 快速开始

```bash
cd skills/openclaw-zimage-local
scripts/setup_zimage_local.sh
scripts/openclaw_patch_config.sh
python scripts/generate_zimage_image.py \
  --prompt "赛博朋克风格的人像" \
  --model turbo \
  --output ~/.local/zimage-local/output/zimage_test.png
```

输出里会包含：
- `OUTPUT=/absolute/path/...`
- `MEDIA:/absolute/path/...`

## 基准测试

```bash
scripts/benchmark_zimage.sh
```

输出 JSON 在：
- `~/.local/zimage-local/output/benchmark-summary.json`

## 目录说明

- `SKILL.md`：技能触发与流程
- `scripts/`：可执行脚本（安装、生成、配置、测速）
- `references/integration-notes.md`：集成注意事项

## 开源与发布

这个 Skill 可直接用于：
- GitHub 公开仓库
- ClawHub 发布（`clawhub publish`）
