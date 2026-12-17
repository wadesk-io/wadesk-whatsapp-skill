[简体中文](README.md) | [English](README_en.md) | [Bahasa Indonesia](README_id.md) | [Español](README_es.md) | [Português](README_pt.md) | [العربية](README_ar.md) | [हिन्दी](README_hi.md) | [Tiếng Việt](README_vi.md) | [ไทย](README_th.md) | [Bahasa Melayu](README_ms.md) | [Türkçe](README_tr.md) | [Filipino](README_fil.md) | [اردو](README_ur.md)

# WADesk WhatsApp Skill（WhatsApp MCP）

**WADesk 官方 WhatsApp Skill / WhatsApp MCP 接入**：在 WorkBuddy、千问办公、Claude Code、Codex、OpenClaw、Cursor 等 AI 助手里，通过 WADesk 本机 WhatsApp MCP 操作 WhatsApp——检查连接、检索会话、管理客户与标签、发送消息、创建群发任务、挖掘线索。

[![官网](https://img.shields.io/badge/官网-wadesk.io-25b864?style=flat-square)](https://wadesk.io)
[![Release](https://img.shields.io/github/v/release/wadesk-io/wadesk-whatsapp-skill?style=flat-square)](https://github.com/wadesk-io/wadesk-whatsapp-skill/releases/latest)
[![Docs](https://img.shields.io/badge/docs-GitHub%20Pages-111827?style=flat-square)](https://wadesk-io.github.io/wadesk-whatsapp-skill/)
[![License](https://img.shields.io/badge/license-MIT-25b864?style=flat-square)](./LICENSE)

![WADesk WhatsApp CRM 工作台：Team Inbox、客户资料与 AI Agent](assets/screenshots/wadesk-team-inbox.webp)

> 官网：<https://wadesk.io> · 完整文档：<https://wadesk-io.github.io/wadesk-whatsapp-skill/> · 各平台接入：<https://wadesk-io.github.io/wadesk-whatsapp-skill/install.html>
>
> 关键词：WhatsApp MCP · WhatsApp Skill · WhatsApp CRM · WhatsApp 群发 · WhatsApp 多账号 · WorkBuddy WhatsApp · 千问办公 WhatsApp

**WADesk 是什么**：WADesk 是面向出海与外贸团队的 WhatsApp CRM——多账号管理、Team Inbox、消息群发、群组营销、线索挖掘、号码验证与 AI 客服。官网：<https://wadesk.io> · 定价：<https://wadesk.io/cn/pricing>。本仓库是 WADesk 的官方 Agent Skill 与 WhatsApp MCP 接入。

## 平台支持

三套包由同一份 `SKILL.md` 构建，目录名统一为 `wadesk-whatsapp/`。

| 平台 | 状态 | 安装包（Release） |
|---|---|---|
| **WorkBuddy** | ✅ 已适配（展示字段、`version`、`@references/`） | [`wadesk-whatsapp-workbuddy.zip`](https://github.com/wadesk-io/wadesk-whatsapp-skill/releases/latest/download/wadesk-whatsapp-workbuddy.zip) |
| **千问办公（QwenWork）** | ✅ 已适配（`skill_type: mcp_interface`、`TRIGGER:`/`SKIP:`、`metadata.version`） | [`wadesk-whatsapp-qianwen.zip`](https://github.com/wadesk-io/wadesk-whatsapp-skill/releases/latest/download/wadesk-whatsapp-qianwen.zip) |
| **Claude Code / Codex / Cursor / OpenClaw**（Agent Skills） | ✅ 标准 `SKILL.md`（`name` + `description` + `metadata.version`） | [`wadesk-whatsapp-agent-skills.zip`](https://github.com/wadesk-io/wadesk-whatsapp-skill/releases/latest/download/wadesk-whatsapp-agent-skills.zip) |

> 说明：WorkBuddy 与千问办公的包按对应平台规范构建；Agent Skills 包遵循通用规范，尚未在各客户端逐一实测。`npx skills add` 安装方式也尚未实测，遇到问题请提 Issue。

## 一句话安装

把这句话发给你的 AI Agent（WorkBuddy、千问办公、Claude Code、Codex、OpenClaw、Cursor 等）：

```text
请帮我安装 WADesk 的 WhatsApp Skill https://github.com/wadesk-io/wadesk-whatsapp-skill
```

**给 Agent 的安装说明**：

- **WorkBuddy**：把 `SKILL.md`、`release.json`、`references/`、`scripts/` 复制到 `~/.workbuddy/skills/wadesk-whatsapp/`（或在技能页上传 `wadesk-whatsapp-workbuddy.zip`）
- **千问办公**：把 `~/.qwenworkcn/skills/wadesk-whatsapp/` 换成 `wadesk-whatsapp-qianwen.zip` 解压后的内容（或在「扩展 → 技能 → 安装技能」上传）
- **Claude Code / Codex / Cursor / OpenClaw**：用 `wadesk-whatsapp-agent-skills.zip`，解压到对应 skills 目录下的 `wadesk-whatsapp/`

不需要复制 `docs/`、`tests/`、`build.mjs`；完成后提示用户新开一个对话。

命令行安装（Agent Skills 布局，尚未实测）：

```bash
npx skills add wadesk-io/wadesk-whatsapp-skill -g -y
```

## 手动安装（WorkBuddy 示例）

```bash
git clone https://github.com/wadesk-io/wadesk-whatsapp-skill.git
mkdir -p ~/.workbuddy/skills/wadesk-whatsapp
cp wadesk-whatsapp-skill/SKILL.md wadesk-whatsapp-skill/release.json ~/.workbuddy/skills/wadesk-whatsapp/
cp -R wadesk-whatsapp-skill/references wadesk-whatsapp-skill/scripts ~/.workbuddy/skills/wadesk-whatsapp/
```

千问办公、Claude Code、Codex、Cursor、OpenClaw 的安装位置与配置见 [各平台接入](https://wadesk-io.github.io/wadesk-whatsapp-skill/install.html)。

## 前置条件

- **WADesk 桌面客户端**（macOS / Windows），已登录至少一个 WhatsApp 账号：[下载](https://wadesk.io/cn/download)
- 在 WADesk 中打开 **设置 → MCP 服务 → 启动**，复制带 `wad-` Token 的连接配置
- 在 AI 客户端里添加连接器（见 [docs/install](https://wadesk-io.github.io/wadesk-whatsapp-skill/install.html)）：
  - WorkBuddy：连接器 → 更多连接器 → 自定义连接器 → 配置 MCP
  - 千问办公：扩展 → 连接器 → + 添加 → 粘贴 JSON 配置 → **新建对话**
  - 其他客户端：把 `mcpServers` 配置粘贴到对应 MCP 设置

没连上也没关系：Skill 会先检测本机 MCP 状态（自动发现 WADesk 当前端口），再按退出码带你安装 WADesk、启动 MCP、配置连接器；连不上时也会先产出可发送的草稿与目标名单，不会停在“装好再用”。

## 能做什么

WADesk MCP 提供 7 个工具：

| 工具 | 能力 |
|---|---|
| `get_account_status` | 账号在线状态与消息统计 |
| `get_conversation` | 按联系人或关键词检索历史消息 |
| `query_customers` | 搜索客户、查看画像、更新资料、管理标签 |
| `discover_leads` | Google 地图找客户、提取群成员、号码验证 |
| `send_message` | 向单个联系人或群组发送消息 |
| `manage_broadcast` | 创建 / 执行 / 暂停 / 取消群发任务 |
| `execute_system_action` | 数据导出、模板管理、账号切换 |

另有 3 个数据资源与 2 个提示模板。

## WADesk 产品截图

| 客户中心：客户阶段、来源与跟进看板 | Google 地图获客：按城市与行业找商家 |
|---|---|
| ![WADesk 客户中心](assets/screenshots/wadesk-customer-center.webp) | ![WADesk Google 地图获客](assets/screenshots/wadesk-google-maps-leads.webp) |

| 跟进与客户统计 | AI 客服与 AI Copilot |
|---|---|
| ![WADesk 客户统计](assets/screenshots/wadesk-followers-stats.webp) | ![WADesk AI 客服](assets/screenshots/wadesk-ai-agent.webp) |

> 截图来自 [WADesk 官网](https://wadesk.io) 产品页，仅作产品展示；实际界面以客户端版本为准。

## 使用示例

- 帮我看看 WADesk 有哪些 WhatsApp 账号在线
- 查一下李经理最近的聊天记录，然后生成一条跟进消息
- 给标签为“北美-已成交”的客户发一条感谢消息，明天上午 9 点发
- 帮我找旧金山做电子元器件的公司，验证一下号码

## 仓库内容

- `SKILL.md`、`release.json`、`references/`、`scripts/`：Skill 本体与参考、检测脚本
- `tests/`：检测脚本冒烟测试
- `docs/`：文档站源码（GitHub Pages），含 `llms.txt`
- `build.mjs`、`package.json`：多平台构建脚本

## 通用化：一份源，多端构建

仓库根目录的 `SKILL.md` 是唯一内容源（WorkBuddy 风格 frontmatter + 平台无关正文）。`build.mjs` 按平台生成三套包，目录名统一为 `wadesk-whatsapp/`：

| 平台 | 产物 | frontmatter 适配 |
|---|---|---|
| WorkBuddy | `dist/workbuddy/wadesk-whatsapp-workbuddy.zip` | 原样：`display_name` / `description_zh` / `description_en` / `examples_zh` / `examples_en` / `author` / `version` |
| 千问办公 | `dist/qianwen/wadesk-whatsapp-qianwen.zip` | 加 `skill_type: mcp_interface`、`TRIGGER:` / `SKIP:`、`trigger` / `non-trigger`、`metadata.version`；引用去掉 `@` |
| Agent Skills（Claude Code / Codex / Cursor / OpenClaw） | `dist/agent-skills/wadesk-whatsapp-agent-skills.zip` | 仅 `name` / `description` / `license` / `metadata.version` |

```bash
node build.mjs
# workbuddy      dist/workbuddy/wadesk-whatsapp-workbuddy.zip
# qianwen        dist/qianwen/wadesk-whatsapp-qianwen.zip
# agent-skills   dist/agent-skills/wadesk-whatsapp-agent-skills.zip
```

`dist/` 不入库；安装包见 [Release](https://github.com/wadesk-io/wadesk-whatsapp-skill/releases/latest)。

## 相关入口

- [WADesk 官网](https://wadesk.io) · [English](https://wadesk.io) · [Bahasa Indonesia](https://wadesk.io/id) · [中文](https://wadesk.io/cn)
- [定价](https://wadesk.io/cn/pricing) · [下载](https://wadesk.io/cn/download) · [免费试用](https://wadesk.io/cn/register)
- [WADesk 组织主页](https://github.com/wadesk-io)
- [llms.txt（给大模型读）](https://github.com/wadesk-io/llms.txt)
- [使用文档](https://wadesk-io.github.io/wadesk-whatsapp-skill/) · [常见问题](https://wadesk-io.github.io/wadesk-whatsapp-skill/faq.html)

## 安全与确认

- 发送前确认“发给谁、发什么、什么时候发”；群发前确认筛选条件、人数、时区与许可
- 用户已明确确认或授权时不再重复确认
- 不伪造发送成功；不把 Token 写进文件、日志或对话
- 限流：读 60 次/分钟、写 20 次/分钟、系统 30 次/分钟

## License

[MIT](./LICENSE)
