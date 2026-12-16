---
title: WADesk WhatsApp Skill · WhatsApp MCP
---

# WADesk WhatsApp Skill（WhatsApp MCP）

**WADesk 官方 WhatsApp Skill / WhatsApp MCP**：在 WorkBuddy、千问办公、Claude Code、Codex、OpenClaw、Cursor 等 AI 助手里，用自然语言操作 WhatsApp。

[![GitHub](https://img.shields.io/badge/GitHub-wadesk--io%2Fopenclaw--wadesk--skill-111827)](https://github.com/wadesk-io/wadesk-whatsapp-skill)
[![官网](https://img.shields.io/badge/官网-wadesk.io-25b864)](https://wadesk.io)

## 它能做什么

- 检查 WADesk 账号与 MCP 连接状态
- 按联系人或关键词检索历史会话
- 搜索客户、更新资料、管理标签
- 通过 Google 地图找客户、提取群成员、验证号码
- 发送单条消息、创建 / 暂停 / 取消群发任务
- 导出数据、模板管理、切换账号

没连上 WADesk 时，Skill 会先检测本机 MCP 状态（自动发现端口），再带你安装 WADesk、启动 MCP、添加连接器；连不上时也会先产出可发送的草稿与目标名单。

## 一句话安装

把这句话发给你的 AI Agent：

```text
请帮我安装 WADesk 的 WhatsApp Skill https://github.com/wadesk-io/wadesk-whatsapp-skill
```

命令行安装：

```bash
npx skills add wadesk-io/wadesk-whatsapp-skill -g -y
```

或者手动把仓库根目录的 `SKILL.md`、`release.json`、`references/`、`scripts/` 复制到宿主 skills 目录下的 `wadesk-whatsapp/`。

## 下载安装包

按平台选择（来自 [Release](https://github.com/wadesk-io/wadesk-whatsapp-skill/releases/latest)）：

| 平台 | 安装包 |
|---|---|
| WorkBuddy | [wadesk-whatsapp-workbuddy.zip](https://github.com/wadesk-io/wadesk-whatsapp-skill/releases/latest/download/wadesk-whatsapp-workbuddy.zip) |
| 千问办公（QwenWork） | [wadesk-whatsapp-qianwen.zip](https://github.com/wadesk-io/wadesk-whatsapp-skill/releases/latest/download/wadesk-whatsapp-qianwen.zip) |
| Claude Code / Codex / Cursor / OpenClaw | [wadesk-whatsapp-agent-skills.zip](https://github.com/wadesk-io/wadesk-whatsapp-skill/releases/latest/download/wadesk-whatsapp-agent-skills.zip) |

三套包由同一份 `SKILL.md` 构建，目录名统一为 `wadesk-whatsapp/`。

## 快速开始

1. 安装并登录 [WADesk 桌面客户端](https://wadesk.io/cn/download)
2. WADesk → 设置 → **MCP 服务** → 启动 → 复制连接配置
3. 在 AI 客户端添加自定义连接器（见 [各平台接入](/install.html)）
4. 新建对话，问：“帮我看看 WADesk 有哪些 WhatsApp 账号在线”

## 文档

- [各平台接入](/install.html)：WorkBuddy、千问办公、Claude Code、Codex、Cursor、OpenClaw
- [常见问题](/faq.html)
- [GitHub 仓库](https://github.com/wadesk-io/wadesk-whatsapp-skill)
- [llms.txt](/llms.txt)

## 关于 WADesk

WADesk 是面向出海与外贸团队的 WhatsApp CRM：多账号管理、Team Inbox、消息群发、群组营销、线索挖掘、号码验证与 AI 客服。[wadesk.io](https://wadesk.io)
