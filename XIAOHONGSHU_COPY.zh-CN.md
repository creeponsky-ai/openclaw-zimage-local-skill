# 小红书宣发文案（OpenClaw x 本地 Z-Image）

## 标题备选

1. 我把 Z-Image 接进 OpenClaw 了，本地就能生图
2. 不走云端，我在 Mac mini 上跑通 OpenClaw 本地生图
3. 开源实测：Z-Image-Turbo / Z-Image 接入 OpenClaw

## 正文

这周把一个实用能力做成了开源 Skill：
`OpenClaw Z-Image Local`

它解决的是一个很实际的问题：
怎么把 `Tongyi-MAI/Z-Image` 部署到本地，然后接入 OpenClaw 做生图，并且可以直接在消息里回传图片路径（`MEDIA:/绝对路径`）。

我把流程做成了可复用脚本：
- 一键安装 Z-Image（repo + venv + 依赖）
- 一键 patch OpenClaw 配置（飞书本地媒体目录）
- 一键本地生图（Turbo/Base 两模型）
- 一键基准测速（输出 JSON 结果）

适合这些场景：
- 想要本地可控生图，不依赖外部 SaaS
- 希望把生图能力接进 OpenClaw 工作流
- 需要稳定可复现的部署步骤（不是“玄学环境”）

如果你也在做本地 AI Agent / OpenClaw 工作流，这个 Skill 可以直接拿去用。

评论区留个「想要」，我把仓库地址和 ClawHub 链接发你。

## 话题建议

#OpenClaw #AIAgent #ZImage #本地部署 #开源项目 #生图 #自动化 #MacMini #ClawHub
